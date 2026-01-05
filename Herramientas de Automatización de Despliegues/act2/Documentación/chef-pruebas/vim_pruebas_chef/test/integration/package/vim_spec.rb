
if os[:family] == 'debian'  # InSpec uses 'debian' for both Debian and Ubuntu systems
    describe package('vim') do 
        it {should be_installed} 
    end
end

if os[:family] =='redhat'
    describe package('vim-minimal') do 
        it {should be_installed}
    end

    describe package('vim-enhanced') do
        it {should be_installed} 
    end
end

describe command('vim --version') do
    its (:stdout) {should match /VIM - Vi IMproved/} 
end

describe package('git') do
    it { should be_installed }
end
  
describe file('/etc/example.txt') do
    it { should exist }
end
  