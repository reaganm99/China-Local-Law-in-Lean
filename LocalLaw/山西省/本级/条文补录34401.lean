import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十三条（节选）　所有人、管理人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_7d93b769f2d4_23 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "所有人", check who "管理人")
theorem rule_7d93b769f2d4_23 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_7d93b769f2d4_23 i r = (some true, some false) ↔
      r i "所有人" = some true ∧ r i "管理人" = some false := by simp [listedBodies_7d93b769f2d4_23]
example : listedBodies_7d93b769f2d4_23 2 (fun i s => some (i == 2 && s == "所有人")) = (some true, some false) := by decide
example : listedBodies_7d93b769f2d4_23 2 (fun _ s => some (s == "管理人")) = (some false, some true) := by decide
example : listedBodies_7d93b769f2d4_23 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_7d93b769f2d4_23 2 (fun _ s => if s == "所有人" then some true else none) = (some true, none) := by decide

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第三十条（节选）　研究开发机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_9ec36233b1da_30 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "研究开发机构", check who "高等院校")
theorem rule_9ec36233b1da_30 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_9ec36233b1da_30 i r = (some true, some false) ↔
      r i "研究开发机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_9ec36233b1da_30]
example : listedBodies_9ec36233b1da_30 2 (fun i s => some (i == 2 && s == "研究开发机构")) = (some true, some false) := by decide
example : listedBodies_9ec36233b1da_30 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_9ec36233b1da_30 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_9ec36233b1da_30 2 (fun _ s => if s == "研究开发机构" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
