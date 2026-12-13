import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第三十八条（节选）　科研机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_67c369af68a3_38 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科研机构", check who "高等学校")
theorem rule_67c369af68a3_38 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_67c369af68a3_38 i r = (some true, some false) ↔
      r i "科研机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_67c369af68a3_38]
example : listedBodies_67c369af68a3_38 2 (fun i s => some (i == 2 && s == "科研机构")) = (some true, some false) := by decide
example : listedBodies_67c369af68a3_38 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_67c369af68a3_38 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_67c369af68a3_38 2 (fun _ s => if s == "科研机构" then some true else none) = (some true, none) := by decide

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十七条（节选）　研究开发机构和高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_b231509666f4_17 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "研究开发机构", check who "高等院校")
theorem rule_b231509666f4_17 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_b231509666f4_17 i r = (some true, some false) ↔
      r i "研究开发机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_b231509666f4_17]
example : listedBodies_b231509666f4_17 2 (fun i s => some (i == 2 && s == "研究开发机构")) = (some true, some false) := by decide
example : listedBodies_b231509666f4_17 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_b231509666f4_17 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_b231509666f4_17 2 (fun _ s => if s == "研究开发机构" then some true else none) = (some true, none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十一条（节选）　宗教活动场所、宗教团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_4bc68c1b298e_51 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "宗教活动场所", check who "宗教团体")
theorem rule_4bc68c1b298e_51 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_4bc68c1b298e_51 i r = (some true, some false) ↔
      r i "宗教活动场所" = some true ∧ r i "宗教团体" = some false := by simp [listedBodies_4bc68c1b298e_51]
example : listedBodies_4bc68c1b298e_51 2 (fun i s => some (i == 2 && s == "宗教活动场所")) = (some true, some false) := by decide
example : listedBodies_4bc68c1b298e_51 2 (fun _ s => some (s == "宗教团体")) = (some false, some true) := by decide
example : listedBodies_4bc68c1b298e_51 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_4bc68c1b298e_51 2 (fun _ s => if s == "宗教活动场所" then some true else none) = (some true, none) := by decide

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十一条（节选）　国家机关或有关组织
地方条款列举的两类主体及其身份归属
-/
def listedBodies_084502eb7457_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "有关组织")
theorem rule_084502eb7457_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_084502eb7457_11 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "有关组织" = some false := by simp [listedBodies_084502eb7457_11]
example : listedBodies_084502eb7457_11 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_084502eb7457_11 2 (fun _ s => some (s == "有关组织")) = (some false, some true) := by decide
example : listedBodies_084502eb7457_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_084502eb7457_11 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
