import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第八条（节选）　人民政府或者街道办事处
地方条款列举的两类主体及其身份归属
-/
def listedBodies_6751b24836d2_8 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "人民政府", check who "街道办事处")
theorem rule_6751b24836d2_8 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_6751b24836d2_8 i r = (some true, some false) ↔
      r i "人民政府" = some true ∧ r i "街道办事处" = some false := by simp [listedBodies_6751b24836d2_8]
example : listedBodies_6751b24836d2_8 2 (fun i s => some (i == 2 && s == "人民政府")) = (some true, some false) := by decide
example : listedBodies_6751b24836d2_8 2 (fun _ s => some (s == "街道办事处")) = (some false, some true) := by decide
example : listedBodies_6751b24836d2_8 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_6751b24836d2_8 2 (fun _ s => if s == "人民政府" then some true else none) = (some true, none) := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十条（节选）　高等学校、医疗卫生机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_872ae7fb70a9_10 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等学校", check who "医疗卫生机构")
theorem rule_872ae7fb70a9_10 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_872ae7fb70a9_10 i r = (some true, some false) ↔
      r i "高等学校" = some true ∧ r i "医疗卫生机构" = some false := by simp [listedBodies_872ae7fb70a9_10]
example : listedBodies_872ae7fb70a9_10 2 (fun i s => some (i == 2 && s == "高等学校")) = (some true, some false) := by decide
example : listedBodies_872ae7fb70a9_10 2 (fun _ s => some (s == "医疗卫生机构")) = (some false, some true) := by decide
example : listedBodies_872ae7fb70a9_10 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_872ae7fb70a9_10 2 (fun _ s => if s == "高等学校" then some true else none) = (some true, none) := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三十四条（节选）　企业、科研机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_872ae7fb70a9_34 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "企业", check who "科研机构")
theorem rule_872ae7fb70a9_34 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_872ae7fb70a9_34 i r = (some true, some false) ↔
      r i "企业" = some true ∧ r i "科研机构" = some false := by simp [listedBodies_872ae7fb70a9_34]
example : listedBodies_872ae7fb70a9_34 2 (fun i s => some (i == 2 && s == "企业")) = (some true, some false) := by decide
example : listedBodies_872ae7fb70a9_34 2 (fun _ s => some (s == "科研机构")) = (some false, some true) := by decide
example : listedBodies_872ae7fb70a9_34 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_872ae7fb70a9_34 2 (fun _ s => if s == "企业" then some true else none) = (some true, none) := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第四十一条（节选）　企业和医疗机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_872ae7fb70a9_41 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "企业", check who "医疗机构")
theorem rule_872ae7fb70a9_41 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_872ae7fb70a9_41 i r = (some true, some false) ↔
      r i "企业" = some true ∧ r i "医疗机构" = some false := by simp [listedBodies_872ae7fb70a9_41]
example : listedBodies_872ae7fb70a9_41 2 (fun i s => some (i == 2 && s == "企业")) = (some true, some false) := by decide
example : listedBodies_872ae7fb70a9_41 2 (fun _ s => some (s == "医疗机构")) = (some false, some true) := by decide
example : listedBodies_872ae7fb70a9_41 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_872ae7fb70a9_41 2 (fun _ s => if s == "企业" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
