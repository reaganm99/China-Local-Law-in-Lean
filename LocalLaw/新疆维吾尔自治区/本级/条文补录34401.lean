import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第四条（节选）　自然人、法人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_9b4a4ddc488d_4 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "自然人", check who "法人")
theorem rule_9b4a4ddc488d_4 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_9b4a4ddc488d_4 i r = (some true, some false) ↔
      r i "自然人" = some true ∧ r i "法人" = some false := by simp [listedBodies_9b4a4ddc488d_4]
example : listedBodies_9b4a4ddc488d_4 2 (fun i s => some (i == 2 && s == "自然人")) = (some true, some false) := by decide
example : listedBodies_9b4a4ddc488d_4 2 (fun _ s => some (s == "法人")) = (some false, some true) := by decide
example : listedBodies_9b4a4ddc488d_4 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_9b4a4ddc488d_4 2 (fun _ s => if s == "自然人" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十一条（节选）　高等院校、职业学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_379f0cf36cae_11 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "职业学校")
theorem rule_379f0cf36cae_11 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_379f0cf36cae_11 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "职业学校" = some false := by simp [listedBodies_379f0cf36cae_11]
example : listedBodies_379f0cf36cae_11 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_379f0cf36cae_11 2 (fun _ s => some (s == "职业学校")) = (some false, some true) := by decide
example : listedBodies_379f0cf36cae_11 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_379f0cf36cae_11 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十七条（节选）　研究开发机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_949a73e321a1_37 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "研究开发机构", check who "高等院校")
theorem rule_949a73e321a1_37 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_949a73e321a1_37 i r = (some true, some false) ↔
      r i "研究开发机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_949a73e321a1_37]
example : listedBodies_949a73e321a1_37 2 (fun i s => some (i == 2 && s == "研究开发机构")) = (some true, some false) := by decide
example : listedBodies_949a73e321a1_37 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_949a73e321a1_37 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_949a73e321a1_37 2 (fun _ s => if s == "研究开发机构" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十三条（节选）　公安机关、国家安全机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e68acf1bd3be_13 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "国家安全机关")
theorem rule_e68acf1bd3be_13 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e68acf1bd3be_13 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "国家安全机关" = some false := by simp [listedBodies_e68acf1bd3be_13]
example : listedBodies_e68acf1bd3be_13 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_e68acf1bd3be_13 2 (fun _ s => some (s == "国家安全机关")) = (some false, some true) := by decide
example : listedBodies_e68acf1bd3be_13 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e68acf1bd3be_13 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十八条（节选）　公安机关、国家安全机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e68acf1bd3be_28 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "国家安全机关")
theorem rule_e68acf1bd3be_28 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e68acf1bd3be_28 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "国家安全机关" = some false := by simp [listedBodies_e68acf1bd3be_28]
example : listedBodies_e68acf1bd3be_28 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_e68acf1bd3be_28 2 (fun _ s => some (s == "国家安全机关")) = (some false, some true) := by decide
example : listedBodies_e68acf1bd3be_28 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e68acf1bd3be_28 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第五十九条（节选）　公安机关、国家安全机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_e68acf1bd3be_59 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "国家安全机关")
theorem rule_e68acf1bd3be_59 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_e68acf1bd3be_59 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "国家安全机关" = some false := by simp [listedBodies_e68acf1bd3be_59]
example : listedBodies_e68acf1bd3be_59 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_e68acf1bd3be_59 2 (fun _ s => some (s == "国家安全机关")) = (some false, some true) := by decide
example : listedBodies_e68acf1bd3be_59 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_e68acf1bd3be_59 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四十九条（节选）　科学技术研究开发机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_a983a44f3999_49 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等学校")
theorem rule_a983a44f3999_49 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_a983a44f3999_49 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_a983a44f3999_49]
example : listedBodies_a983a44f3999_49 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_a983a44f3999_49 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_a983a44f3999_49 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_a983a44f3999_49 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十二条（节选）　政府和有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_f5bd4de48afe_12 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "政府", check who "有关部门")
theorem rule_f5bd4de48afe_12 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_f5bd4de48afe_12 i r = (some true, some false) ↔
      r i "政府" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_f5bd4de48afe_12]
example : listedBodies_f5bd4de48afe_12 2 (fun i s => some (i == 2 && s == "政府")) = (some true, some false) := by decide
example : listedBodies_f5bd4de48afe_12 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_f5bd4de48afe_12 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_f5bd4de48afe_12 2 (fun _ s => if s == "政府" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
