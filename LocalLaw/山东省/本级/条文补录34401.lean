import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十一条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_259f87002f4f_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_259f87002f4f_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_259f87002f4f_11 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_259f87002f4f_11]
example : listedBodies_259f87002f4f_11 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_259f87002f4f_11 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_259f87002f4f_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_259f87002f4f_11 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十三条（节选）　宗教活动场所、宗教团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_7c497a7af6eb_33 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教活动场所", check who "宗教团体")
theorem rule_7c497a7af6eb_33 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_7c497a7af6eb_33 i r = (some true, some false) ↔
      r i "宗教活动场所" = some true ∧ r i "宗教团体" = some false := by simp [listedBodies_7c497a7af6eb_33]
example : listedBodies_7c497a7af6eb_33 2 (fun i s => some (i == 2 && s == "宗教活动场所")) = (some true, some false) := by decide
example : listedBodies_7c497a7af6eb_33 2 (fun _ s => some (s == "宗教团体")) = (some false, some true) := by decide
example : listedBodies_7c497a7af6eb_33 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_7c497a7af6eb_33 2 (fun _ s => if s == "宗教活动场所" then some true else none) = (some true, none) := by decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二条（节选）　社会组织以及个人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_053f8eff7652_2 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "社会组织", check who "个人")
theorem rule_053f8eff7652_2 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_053f8eff7652_2 i r = (some true, some false) ↔
      r i "社会组织" = some true ∧ r i "个人" = some false := by simp [listedBodies_053f8eff7652_2]
example : listedBodies_053f8eff7652_2 2 (fun i s => some (i == 2 && s == "社会组织")) = (some true, some false) := by decide
example : listedBodies_053f8eff7652_2 2 (fun _ s => some (s == "个人")) = (some false, some true) := by decide
example : listedBodies_053f8eff7652_2 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_053f8eff7652_2 2 (fun _ s => if s == "社会组织" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
