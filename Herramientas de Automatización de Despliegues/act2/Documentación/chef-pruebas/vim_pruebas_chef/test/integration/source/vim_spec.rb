
describe command('vim --version') do
  its(:stdout) {should match /VIM - Vi IMproved/} 
  its(:stdout) {should match /Compiled by vagrant@source-/}
end

describe package('git') do
  it { should be_installed }
end

describe package('apache2') do
  it { should be_installed }
end