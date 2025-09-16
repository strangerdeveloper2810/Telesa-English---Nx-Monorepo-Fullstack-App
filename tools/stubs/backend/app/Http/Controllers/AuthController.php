<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
class AuthController extends Controller {
  public function register(Request $r){ $d=$r->validate(['name'=>'required','email'=>'required|email|unique:users','password'=>'required|min:6','role'=>'in:admin,teacher,student']); $d['password']=Hash::make($d['password']); $u=User::create($d); $t=$u->createToken('api')->plainTextToken; return response()->json(['user'=>$u,'token'=>$t],201); }
  public function login(Request $r){ $r->validate(['email'=>'required|email','password'=>'required']); $u=User::where('email',$r->email)->first(); if(!$u || !Hash::check($r->password,$u->password)) return response()->json(['message'=>'Invalid credentials'],401); $t=$u->createToken('api')->plainTextToken; return ['user'=>$u,'token'=>$t]; }
  public function me(Request $r){ return $r->user(); }
}
