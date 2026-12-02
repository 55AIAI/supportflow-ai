import {defineConfig} from 'vite';
import react from '@vitejs/plugin-react';
export default defineConfig(({mode})=>({
 plugins:[react()],
 ...(mode==='demo'?{define:{'import.meta.env.VITE_DEMO_ONLY':JSON.stringify('1')}}:{}),
 server:{proxy:{'/api':'http://127.0.0.1:5080'}}
}));
