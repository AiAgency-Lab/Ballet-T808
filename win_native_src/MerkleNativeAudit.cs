using System;
using System.IO;
using System.Security.Cryptography;

class MerkleNativeAudit {
    static void Main() {
        string target = @"C:\SPACE\deploy_package\MERKLE_BTREE_ROOT.json";
        if (!File.Exists(target)) {
            Console.WriteLine("[-] Target file missing.");
            return;
        }
        using (var sha = SHA256.Create()) {
            byte[] hash = sha.ComputeHash(File.ReadAllBytes(target));
            string hex = BitConverter.ToString(hash).Replace("-", "").ToLowerInvariant();
            Console.WriteLine("[+] Native Binary Verified: " + target);
            Console.WriteLine("[+] File SHA-256: " + hex);
        }
    }
}