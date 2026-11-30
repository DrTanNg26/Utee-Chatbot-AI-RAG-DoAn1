import {BrowserRouter, Route, Routes} from 'react-router'
import SignIn from './Pages/SignIn';
import SignUp from './Pages/SignUp';
import User from './Pages/User';
import Guest from './Pages/Guest';
import {Toaster} from 'sonner';
function App() {
  return<>
  <Toaster richColors/>
    <BrowserRouter>
      <Routes>
        {/* public routes */}
        <Route path='/signin' element={<SignIn/>}/>
          
        <Route path='/signup' element={<SignUp/>}/>

        <Route path='/guest' element={<Guest/>}/>

        {/* protect routes */}
        {/*todo: tao protect routes */}
        <Route path='/user' element={<User/>}/>
      </Routes>

    </BrowserRouter></> ;
}

export default App
