import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十四条（节选）　医疗机构、科研机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_76a53ed93c63_34 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "医疗机构", check who "科研机构")
theorem rule_76a53ed93c63_34 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_76a53ed93c63_34 i r = (some true, some false) ↔
      r i "医疗机构" = some true ∧ r i "科研机构" = some false := by simp [listedBodies_76a53ed93c63_34]
example : listedBodies_76a53ed93c63_34 2 (fun i s => some (i == 2 && s == "医疗机构")) = (some true, some false) := by decide
example : listedBodies_76a53ed93c63_34 2 (fun _ s => some (s == "科研机构")) = (some false, some true) := by decide
example : listedBodies_76a53ed93c63_34 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_76a53ed93c63_34 2 (fun _ s => if s == "医疗机构" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十条（节选）　高等院校、高级中学
地方条款列举的两类主体及其身份归属
-/
def listedBodies_256171ac2db3_30 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "高级中学")
theorem rule_256171ac2db3_30 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_256171ac2db3_30 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "高级中学" = some false := by simp [listedBodies_256171ac2db3_30]
example : listedBodies_256171ac2db3_30 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_256171ac2db3_30 2 (fun _ s => some (s == "高级中学")) = (some false, some true) := by decide
example : listedBodies_256171ac2db3_30 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_256171ac2db3_30 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十一条（节选）　高等院校、高级中学
地方条款列举的两类主体及其身份归属
-/
def listedBodies_256171ac2db3_31 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "高级中学")
theorem rule_256171ac2db3_31 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_256171ac2db3_31 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "高级中学" = some false := by simp [listedBodies_256171ac2db3_31]
example : listedBodies_256171ac2db3_31 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_256171ac2db3_31 2 (fun _ s => some (s == "高级中学")) = (some false, some true) := by decide
example : listedBodies_256171ac2db3_31 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_256171ac2db3_31 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十三条（节选）　高等院校和高级中学
地方条款列举的两类主体及其身份归属
-/
def listedBodies_256171ac2db3_33 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "高级中学")
theorem rule_256171ac2db3_33 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_256171ac2db3_33 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "高级中学" = some false := by simp [listedBodies_256171ac2db3_33]
example : listedBodies_256171ac2db3_33 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_256171ac2db3_33 2 (fun _ s => some (s == "高级中学")) = (some false, some true) := by decide
example : listedBodies_256171ac2db3_33 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_256171ac2db3_33 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十六条（节选）　高等院校、研究开发机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_5b27dbb86639_36 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等院校", check who "研究开发机构")
theorem rule_5b27dbb86639_36 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_5b27dbb86639_36 i r = (some true, some false) ↔
      r i "高等院校" = some true ∧ r i "研究开发机构" = some false := by simp [listedBodies_5b27dbb86639_36]
example : listedBodies_5b27dbb86639_36 2 (fun i s => some (i == 2 && s == "高等院校")) = (some true, some false) := by decide
example : listedBodies_5b27dbb86639_36 2 (fun _ s => some (s == "研究开发机构")) = (some false, some true) := by decide
example : listedBodies_5b27dbb86639_36 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_5b27dbb86639_36 2 (fun _ s => if s == "高等院校" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十二条（节选）　高等学校、高级中学
地方条款列举的两类主体及其身份归属
-/
def listedBodies_d3b9d52bebc2_12 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "高等学校", check who "高级中学")
theorem rule_d3b9d52bebc2_12 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_d3b9d52bebc2_12 i r = (some true, some false) ↔
      r i "高等学校" = some true ∧ r i "高级中学" = some false := by simp [listedBodies_d3b9d52bebc2_12]
example : listedBodies_d3b9d52bebc2_12 2 (fun i s => some (i == 2 && s == "高等学校")) = (some true, some false) := by decide
example : listedBodies_d3b9d52bebc2_12 2 (fun _ s => some (s == "高级中学")) = (some false, some true) := by decide
example : listedBodies_d3b9d52bebc2_12 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_d3b9d52bebc2_12 2 (fun _ s => if s == "高等学校" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第六条（节选）　主任、副主任
地方条款列举的两类主体及其身份归属
-/
def listedBodies_db5c74670888_6 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "主任", check who "副主任")
theorem rule_db5c74670888_6 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_db5c74670888_6 i r = (some true, some false) ↔
      r i "主任" = some true ∧ r i "副主任" = some false := by simp [listedBodies_db5c74670888_6]
example : listedBodies_db5c74670888_6 2 (fun i s => some (i == 2 && s == "主任")) = (some true, some false) := by decide
example : listedBodies_db5c74670888_6 2 (fun _ s => some (s == "副主任")) = (some false, some true) := by decide
example : listedBodies_db5c74670888_6 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_db5c74670888_6 2 (fun _ s => if s == "主任" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十六条（节选）　国家机关、学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c603a37ff111_16 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "学校")
theorem rule_c603a37ff111_16 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c603a37ff111_16 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "学校" = some false := by simp [listedBodies_c603a37ff111_16]
example : listedBodies_c603a37ff111_16 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_c603a37ff111_16 2 (fun _ s => some (s == "学校")) = (some false, some true) := by decide
example : listedBodies_c603a37ff111_16 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c603a37ff111_16 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十三条（节选）　法人、个人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_ae48ca3e0447_23 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "法人", check who "个人")
theorem rule_ae48ca3e0447_23 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_ae48ca3e0447_23 i r = (some true, some false) ↔
      r i "法人" = some true ∧ r i "个人" = some false := by simp [listedBodies_ae48ca3e0447_23]
example : listedBodies_ae48ca3e0447_23 2 (fun i s => some (i == 2 && s == "法人")) = (some true, some false) := by decide
example : listedBodies_ae48ca3e0447_23 2 (fun _ s => some (s == "个人")) = (some false, some true) := by decide
example : listedBodies_ae48ca3e0447_23 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_ae48ca3e0447_23 2 (fun _ s => if s == "法人" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
