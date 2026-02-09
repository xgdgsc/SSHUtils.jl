# ssh-copy-id.jl
function ssh_copy_id(remote_host; key_path=joinpath(homedir(), ".ssh", "id_rsa.pub"))
    if !isfile(key_path)
        error("Public key not found at $key_path. Generate one with `ssh-keygen` first.")
    end

    # Read the local public key
    pub_key = read(key_path, String) |> strip

    # Remote command to setup .ssh and append the key
    # It checks if the key already exists to avoid duplicates
    remote_cmd = """
    mkdir -p ~/.ssh && chmod 700 ~/.ssh && \
    touch ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys && \
    grep -qF "$pub_key" ~/.ssh/authorized_keys || echo "$pub_key" >> ~/.ssh/authorized_keys
    """

    println("Attempting to copy $key_path to $remote_host...")
    
    try
        # Run ssh command; this will prompt for your password if keys aren't set up
        run(`ssh $remote_host $remote_cmd`)
        println("Successfully added key to $remote_host.")
    catch e
        println("Failed to copy key: ", e)
    end
end
