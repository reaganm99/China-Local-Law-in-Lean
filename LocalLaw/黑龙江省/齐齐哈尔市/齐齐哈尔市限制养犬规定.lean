import Std

/- 《齐齐哈尔市限制养犬规定》
齐齐哈尔市人民代表大会常务委员会 · 施行日 1996-06-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市限制养犬规定»

/- 原文
第八条　无论重点限养区和一般限养区，居住楼房的公民只准饲养小型观赏犬，禁止饲养其它犬。居住平房的公民，除可饲养小型观赏犬外，经批准允许饲养其它犬。
公民养犬，应持所在地居民委员会证明，到住地公安派出所申请，报县（市）、区限制养犬工作办公室审核批准。
外国人申请养犬，由市限制养犬工作办公室审核批准。
-/

/- 限养区内公民普通养犬的申请路径，另列外国人审批权限。公民持所在地居民委员会证明向住地公安派出所申请，由县（市）、区限养办审核批准。外国人的申请由市限养办审核批准。 -/
inductive DogApprovalOffice where
  | countyOrDistrict | municipal

def dogApplicationRouteMet (foreign residentCommitteeProof localStationApplication approved : Bool)
    (office : DogApprovalOffice) : Bool :=
  match foreign, office with
  | true, .municipal => approved
  | false, .countyOrDistrict => residentCommitteeProof && localStationApplication && approved
  | _, _ => false

theorem foreignApplicationNeedsMunicipalOffice (proofFiled localApplication approved : Bool) :
    dogApplicationRouteMet true proofFiled localApplication approved .countyOrDistrict = false := rfl

example : dogApplicationRouteMet false true true true .countyOrDistrict = true := by decide
example : dogApplicationRouteMet false false true true .countyOrDistrict = false := by decide
example : dogApplicationRouteMet true false false true .municipal = true := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市限制养犬规定»
