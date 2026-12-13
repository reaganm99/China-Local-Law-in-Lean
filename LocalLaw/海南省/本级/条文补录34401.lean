import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十八条（节选）　人民检察院或者人民法院
地方条款列举的两类主体及其身份归属
-/
def listedBodies_0c99e12c1a6d_28 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "人民检察院", check who "人民法院")
theorem rule_0c99e12c1a6d_28 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_0c99e12c1a6d_28 i r = (some true, some false) ↔
      r i "人民检察院" = some true ∧ r i "人民法院" = some false := by simp [listedBodies_0c99e12c1a6d_28]
example : listedBodies_0c99e12c1a6d_28 2 (fun i s => some (i == 2 && s == "人民检察院")) = (some true, some false) := by decide
example : listedBodies_0c99e12c1a6d_28 2 (fun _ s => some (s == "人民法院")) = (some false, some true) := by decide
example : listedBodies_0c99e12c1a6d_28 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_0c99e12c1a6d_28 2 (fun _ s => if s == "人民检察院" then some true else none) = (some true, none) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第十二条（节选）　国家安全机关、公安机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_6023e6f6b01e_12 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家安全机关", check who "公安机关")
theorem rule_6023e6f6b01e_12 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_6023e6f6b01e_12 i r = (some true, some false) ↔
      r i "国家安全机关" = some true ∧ r i "公安机关" = some false := by simp [listedBodies_6023e6f6b01e_12]
example : listedBodies_6023e6f6b01e_12 2 (fun i s => some (i == 2 && s == "国家安全机关")) = (some true, some false) := by decide
example : listedBodies_6023e6f6b01e_12 2 (fun _ s => some (s == "公安机关")) = (some false, some true) := by decide
example : listedBodies_6023e6f6b01e_12 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_6023e6f6b01e_12 2 (fun _ s => if s == "国家安全机关" then some true else none) = (some true, none) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第四十三条（节选）　科研院所和高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_b74b4ce88ee8_43 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研院所", check who "高等院校")
theorem rule_b74b4ce88ee8_43 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_b74b4ce88ee8_43 i r = (some true, some false) ↔
      r i "科研院所" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_b74b4ce88ee8_43]
example : listedBodies_b74b4ce88ee8_43 2 (fun i s => some (i == 2 && s == "科研院所")) = (some true, some false) := by decide
example : listedBodies_b74b4ce88ee8_43 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_b74b4ce88ee8_43 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_b74b4ce88ee8_43 2 (fun _ s => if s == "科研院所" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
