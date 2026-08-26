import { getProvider, getSigner, getSignerFromAdress } from '../evm/EVMConnector';
import StablecoinWrapper from '../../models/stablecoin/StablecoinWrapper';
import STABLECOIN_ABI from "../../abis/Stablecoin.json";


// Remplacez par l'adresse du contrat Fundraiser déployé
export const stablecoinAddress = '0x5FbDB2315678afecb367f032d93F642f64180aa3';

// Adresse Owner Stablecoin
export const stablecoinOwnerAddress = '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266';

// create StablecoinWrapper
export const createStablecoinContract = async (adress: string): Promise<StablecoinWrapper> => {

    // Provider & Signer
    const provider = getProvider();
    const signer = await getSignerFromAdress(adress); 

    // Instanciation de la classe StablecoinWrapper
    const stablecoin = new StablecoinWrapper(provider, signer, stablecoinAddress, STABLECOIN_ABI);

    return stablecoin;
}

// get stablecoin wrapper to adreess
export const getStablecoinContractFromAdress = async (adress: string): Promise<StablecoinWrapper> => {
    
    return createStablecoinContract(adress);
}
