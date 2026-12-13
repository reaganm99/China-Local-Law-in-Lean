import Std

/- 《晋中市养犬管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市养犬管理条例»

/- 原文
第十一条　重点管理区禁止饲养烈性犬、大型犬（导盲犬、扶助犬除外），禁止饲养的烈性犬、大型犬具体目录由市级人民政府公安机关、农业农村部门联合认定，并向社会公布。
-/

/- 重点管理区饲养禁令。重点管理区内饲养烈性犬或大型犬适用禁令，导盲犬与扶助犬例外 -/
def dogKeepingProhibited (keyZone listedFierce listedLarge guide assistance : Bool) : Bool :=
  keyZone && (listedFierce || listedLarge) && !(guide || assistance)

theorem assistanceDogExempt (keyZone fierce large guide assistance : Bool)
    (h : (guide || assistance) = true) :
    dogKeepingProhibited keyZone fierce large guide assistance = false := by
  simp [dogKeepingProhibited, h]

example : dogKeepingProhibited true false true false false = true := by decide
example : dogKeepingProhibited true true false true false = false := by decide
example : dogKeepingProhibited false true false false false = false := by decide

/- 原文
第二十五条　携带犬只进入有禁入标识区域的，禁入区域的所有权人或者管理者有权予以劝阻，劝阻无效的，可以向公安机关报告。
-/

/- 标识禁入区域的劝阻和报告。犬只被带入有禁入标识的区域时，所有权人或管理者可以劝阻，劝阻无效后可以向公安机关报告 -/
inductive DissuasionResult where
  | notAttempted | succeeded | failed

def mayDissuade (enteredWithDog postedBan owner manager : Bool) : Bool :=
  enteredWithDog && postedBan && (owner || manager)

def mayReport (enteredWithDog postedBan owner manager : Bool)
    (result : DissuasionResult) : Bool :=
  mayDissuade enteredWithDog postedBan owner manager &&
    (match result with | .failed => true | _ => false)

theorem successfulDissuasionDoesNotTriggerReport (entered posted owner manager : Bool) :
    mayReport entered posted owner manager .succeeded = false := by
  simp [mayReport]

example : mayReport true true false true .failed = true := by decide
example : mayReport true true true false .notAttempted = false := by decide
example : mayReport true false true false .failed = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市养犬管理条例»
