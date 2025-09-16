// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertificateStorage {
    struct Certificate {
        string hash;       // SHA-256 hash of the PDF
        address issuer;    // Who uploaded it
        uint timestamp;    // When it was stored
    }

    mapping(string => Certificate) private certificates;

    event CertificateStored(string hash, address indexed issuer);

    // Store a certificate hash + optional IPFS link
    function storeCertificate(string memory _hash) public {
        require(bytes(certificates[_hash].hash).length == 0, " Hash already stored");

        certificates[_hash] = Certificate({
            hash: _hash,
            issuer: msg.sender,
            timestamp: block.timestamp
        });

        emit CertificateStored(_hash,msg.sender);
    }

    // Verify if a certificate hash exists
    function verifyCertificate(string memory _hash) public view returns (bool) {
        return bytes(certificates[_hash].hash).length > 0;
    }

    // Get full certificate details
    function getCertificate(string memory _hash) public view returns (
        string memory hash,
        address issuer,
        uint timestamp
    ) {
        require(verifyCertificate(_hash), " Certificate not found");
        Certificate memory cert = certificates[_hash];
        return (cert.hash, cert.issuer, cert.timestamp);
    }
}
