import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十六条（节选）　国家机关、人民团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_d97fede34703_26 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "人民团体")
theorem rule_d97fede34703_26 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_d97fede34703_26 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "人民团体" = some false := by simp [listedBodies_d97fede34703_26]
example : listedBodies_d97fede34703_26 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_d97fede34703_26 2 (fun _ s => some (s == "人民团体")) = (some false, some true) := by decide
example : listedBodies_d97fede34703_26 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_d97fede34703_26 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十一条（节选）　公安机关、人民检察院
地方条款列举的两类主体及其身份归属
-/
def listedBodies_9f21feb486e4_41 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "人民检察院")
theorem rule_9f21feb486e4_41 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_9f21feb486e4_41 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "人民检察院" = some false := by simp [listedBodies_9f21feb486e4_41]
example : listedBodies_9f21feb486e4_41 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_9f21feb486e4_41 2 (fun _ s => some (s == "人民检察院")) = (some false, some true) := by decide
example : listedBodies_9f21feb486e4_41 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_9f21feb486e4_41 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第三十六条（节选）　学校、科研院所
地方条款列举的两类主体及其身份归属
-/
def listedBodies_9a3a72d2880f_36 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "学校", check who "科研院所")
theorem rule_9a3a72d2880f_36 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_9a3a72d2880f_36 i r = (some true, some false) ↔
      r i "学校" = some true ∧ r i "科研院所" = some false := by simp [listedBodies_9a3a72d2880f_36]
example : listedBodies_9a3a72d2880f_36 2 (fun i s => some (i == 2 && s == "学校")) = (some true, some false) := by decide
example : listedBodies_9a3a72d2880f_36 2 (fun _ s => some (s == "科研院所")) = (some false, some true) := by decide
example : listedBodies_9a3a72d2880f_36 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_9a3a72d2880f_36 2 (fun _ s => if s == "学校" then some true else none) = (some true, none) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十条（节选）　所有人、经营人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_9a3a72d2880f_40 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "所有人", check who "经营人")
theorem rule_9a3a72d2880f_40 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_9a3a72d2880f_40 i r = (some true, some false) ↔
      r i "所有人" = some true ∧ r i "经营人" = some false := by simp [listedBodies_9a3a72d2880f_40]
example : listedBodies_9a3a72d2880f_40 2 (fun i s => some (i == 2 && s == "所有人")) = (some true, some false) := by decide
example : listedBodies_9a3a72d2880f_40 2 (fun _ s => some (s == "经营人")) = (some false, some true) := by decide
example : listedBodies_9a3a72d2880f_40 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_9a3a72d2880f_40 2 (fun _ s => if s == "所有人" then some true else none) = (some true, none) := by decide

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十五条（节选）　自然人、法人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_711703063382_25 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "自然人", check who "法人")
theorem rule_711703063382_25 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_711703063382_25 i r = (some true, some false) ↔
      r i "自然人" = some true ∧ r i "法人" = some false := by simp [listedBodies_711703063382_25]
example : listedBodies_711703063382_25 2 (fun i s => some (i == 2 && s == "自然人")) = (some true, some false) := by decide
example : listedBodies_711703063382_25 2 (fun _ s => some (s == "法人")) = (some false, some true) := by decide
example : listedBodies_711703063382_25 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_711703063382_25 2 (fun _ s => if s == "自然人" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
