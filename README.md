
This repo is a _walkthrough_ over ZK systems that may be immediately usable to Freenet contracts. 

I wanted to find zk systems that are 

- Fast, on the order of seconds
- Not necessarily quantum proof
- Extremely easily installed (like with cargo) in the FOSS way (building)
- Preferably safe (with enough money at stake)

The result is that, you may use a full-rust groth16 prover+verifier with R1CS support but it only works with BN254 curve. 

Alternatively I can stick with the Halo2 implemenation of smt, but that is a lot of trouble/compelxity on its own too.

Sister repos

- [sparse_merkle](https://github.com/ple1n/sparse_merkle) attempt in SP1
- [contract_zk_pico](https://github.com/ple1n/contract_zk_pico) attempt in Pico

The industry is still rapidly developing, espeically the STARK/PQ-ZK segment.

It seems so far, for practical reasons for my goals Circom/snark is best suited.

The STARK based ZKVMs are still too slow (40s to 120s) and memory intensive (GBs for a proof) for frequent use.

List of VMs you can follow for updates

- [miden-vm](https://github.com/0xMiden/miden-vm)
- [pico](https://github.com/brevis-network/pico)


[Expander](https://github.com/PolyhedraZK/Expander) circom may be compiled to it, and it is quantum-safe

Nova prover, circom compatible

- [Nova-Scotia](https://github.com/nalinbhardwaj/Nova-Scotia)
- [Nova](https://github.com/microsoft/Nova)
- [circom-scotia](https://github.com/lurk-lab/circom-scotia)
- [bellpepper](https://github.com/lurk-lang/bellpepper)

bellpepper forked bellperson which forked bellman
[bellman](https://crates.io/crates/bellman) seems to be widely depended on

[neptune](https://crates.io/crates/neptune) depends on [bellpepper](https://crates.io/crates/bellpepper) Neptune has been [audited](https://github.com/lurk-lab/neptune/blob/HEAD/poseidon-in-filecoin-final-report.pdf)

[circom-scotia](https://github.com/lurk-lab/circom-scotia) compiles R1CS to Bellpepper

[Nova-Scotia](https://github.com/nalinbhardwaj/Nova-Scotia) compiles Circom to [Nova](https://github.com/microsoft/Nova) prover. Audit status unclear. 

[rings](https://github.com/RingsNetwork/rings?tab=readme-ov-file) aggregates all the nova stuff above. 

The project wants to have commercial deployment, which means there will be stake, despite unclear audit status.

Rings network claims to be supposed to be run in WASM, which can be good for porting it to Freenet.

Todo: 

- Write Circom
- Compile it to [Nova](https://github.com/microsoft/Nova) with [Nova-Scotia](https://github.com/nalinbhardwaj/Nova-Scotia) 
- Compile it to [bellpepper](https://crates.io/crates/bellpepper) with [circom-scotia](https://github.com/lurk-lab/circom-scotia)
    - I tried this. It seems to be an empty repo. 
    - I think both bellpeppr and bellperson just added some helper code, not including any major change.
- Compile it to [Expander](https://github.com/PolyhedraZK/Expander) with https://github.com/PolyhedraZK/ExpanderCompilerCollection/tree/v0.0.3/circom_preprocessor
    - It seems to be gone in master

https://eprint.iacr.org/2018/828.pdf has good summary on quantum security of latest ZK systems.

- Bellman has groth16 and is used by [ZCash](https://github.com/zcash/librustzcash/)
- https://github.com/lurk-lang/arecibo is a fork of Nova and accepts bellpeppr circuits

I have not found a R1CS adapter for Bellman. I will not use it. 

Arkworks has https://github.com/arkworks-rs/groth16 which accepts R1CS. Sp1 uses ark-groth16 at v0.5, despite arkworks saying its beta grade.

### circom-witnesscalc

https://github.com/iden3/circom-witnesscalc

cd into extensions/build-circuit, and do cargo install --path . 

### zkey

follow https://docs.circom.io/getting-started/proving-circuits/#phase-2 to make zkey

this is https://crates.io/crates/circom-prover specific

I decided to use https://github.com/arkworks-rs/circom-compat/ as it comes with trusted setup coded in rust.

The above is not needed.


bn254 is an open-source Rust implementation of aggregate signatures over the pairing-friendly elliptic curve BN254 (Barreto-Naehrig (BN)).

This curve is also known as bn256 or bn128 (alt-bn128) referred to the bits of security. The bits of security of bn254 dropped from 128 to around 100 after the new algorithms of Kim-Barbulescu.