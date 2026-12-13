import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第六条（节选）　农业科研单位与有关学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_32defba479e6_6 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "农业科研单位", check who "有关学校")
theorem rule_32defba479e6_6 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_32defba479e6_6 i r = (some true, some false) ↔
      r i "农业科研单位" = some true ∧ r i "有关学校" = some false := by simp [listedBodies_32defba479e6_6]
example : listedBodies_32defba479e6_6 2 (fun i s => some (i == 2 && s == "农业科研单位")) = (some true, some false) := by decide
example : listedBodies_32defba479e6_6 2 (fun _ s => some (s == "有关学校")) = (some false, some true) := by decide
example : listedBodies_32defba479e6_6 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_32defba479e6_6 2 (fun _ s => if s == "农业科研单位" then some true else none) = (some true, none) := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十七条（节选）　所有人和使用人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_4b4d8eff6f11_37 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "所有人", check who "使用人")
theorem rule_4b4d8eff6f11_37 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_4b4d8eff6f11_37 i r = (some true, some false) ↔
      r i "所有人" = some true ∧ r i "使用人" = some false := by simp [listedBodies_4b4d8eff6f11_37]
example : listedBodies_4b4d8eff6f11_37 2 (fun i s => some (i == 2 && s == "所有人")) = (some true, some false) := by decide
example : listedBodies_4b4d8eff6f11_37 2 (fun _ s => some (s == "使用人")) = (some false, some true) := by decide
example : listedBodies_4b4d8eff6f11_37 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_4b4d8eff6f11_37 2 (fun _ s => if s == "所有人" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
