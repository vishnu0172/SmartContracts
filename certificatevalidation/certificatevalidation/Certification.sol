// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract Certification {
    struct Certificate {
        string candidateName;
        string courseName;
        address issuer; // institute's wallet
    }

    mapping(bytes32 => Certificate) public certificates;

    event CertificateIssued(bytes32 certificateId, string candidateName, string courseName, address issuer);

    /// @notice Issue a new certificate
    function issueCertificate(
        string memory _candidateName,
        string memory _courseName
    ) public returns (bytes32) {
        // Generate a unique certificate ID (hash of candidate + course + sender address + timestamp)
        bytes32 certId = keccak256(
            abi.encodePacked(_candidateName, _courseName, msg.sender, block.timestamp)
        );

        certificates[certId] = Certificate({
            candidateName: _candidateName,
            courseName: _courseName,
            issuer: msg.sender
        });

        emit CertificateIssued(certId, _candidateName, _courseName, msg.sender);

        return certId;
    }

    /// @notice Verify a certificate by ID
    function verifyCertificate(bytes32 _certId) public view returns (
        string memory candidateName,
        string memory courseName,
        address issuer
    ) {
        Certificate memory cert = certificates[_certId];
        require(cert.issuer != address(0), "Certificate does not exist");
        return (cert.candidateName, cert.courseName, cert.issuer);
    }
}
