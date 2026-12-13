import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十四条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规法规解释草案表决稿。
所据情况和办理记录
-/
def check_e5f148387d01_54 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规法规解释草案表决稿"⟩
theorem rule_e5f148387d01_54 (e : Evidence) :
    review check_e5f148387d01_54 e = .recorded ↔ e.scope check_e5f148387d01_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e5f148387d01_54 e = .yes ∧ e.record check_e5f148387d01_54.action = .yes ∧
      e.follows check_e5f148387d01_54.basis check_e5f148387d01_54.action = .yes :=
  recorded_iff check_e5f148387d01_54 e
example : tests check_e5f148387d01_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十三条（节选）　社区居民委员会、村民委员会在街道办事处、乡镇人民政府的指导下，根据各自特点，组织居民、村民开展小型多样的健身活动。
所据情况和办理记录
-/
def check_bb68b8c52b37_13 : Rule :=
  ⟨"社区居民委员会、村民委员会在街道办事处、乡镇人民政府的指导下，", .circumstance, "根据各自特点", "组织居民、村民开展小型多样的健身活动"⟩
theorem rule_bb68b8c52b37_13 (e : Evidence) :
    review check_bb68b8c52b37_13 e = .recorded ↔ e.scope check_bb68b8c52b37_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bb68b8c52b37_13 e = .yes ∧ e.record check_bb68b8c52b37_13.action = .yes ∧
      e.follows check_bb68b8c52b37_13.basis check_bb68b8c52b37_13.action = .yes :=
  recorded_iff check_bb68b8c52b37_13 e
example : tests check_bb68b8c52b37_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五条（节选）　市、区人民政府有关主管部门按照各自职责研究制定发展循环经济政策、措施，推广循环经济技术和产品，推进循环经济的发展。
授权范围和办理记录
-/
def check_f13be06f7fe1_5 : Rule :=
  ⟨"市、区人民政府有关主管部门", .authorization, "按照各自职责", "研究制定发展循环经济政策、措施，推广循环经济技术和产品，推进循环经济的发展"⟩
theorem rule_f13be06f7fe1_5 (e : Evidence) :
    review check_f13be06f7fe1_5 e = .recorded ↔ e.scope check_f13be06f7fe1_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f13be06f7fe1_5 e = .yes ∧ e.record check_f13be06f7fe1_5.action = .yes ∧
      e.follows check_f13be06f7fe1_5.basis check_f13be06f7fe1_5.action = .yes :=
  recorded_iff check_f13be06f7fe1_5 e
example : tests check_f13be06f7fe1_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十四条（节选）　工会经审会根据年度审计工作计划，确定审计项目，制定审计实施方案，选定审计方式，成立审计组。
明示办理依据和办理记录
-/
def check_c6bac84f89d1_34 : Rule :=
  ⟨"工会经审会", .standard, "根据年度审计工作计划", "确定审计项目，制定审计实施方案，选定审计方式，成立审计组"⟩
theorem rule_c6bac84f89d1_34 (e : Evidence) :
    review check_c6bac84f89d1_34 e = .recorded ↔ e.scope check_c6bac84f89d1_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c6bac84f89d1_34 e = .yes ∧ e.record check_c6bac84f89d1_34.action = .yes ∧
      e.follows check_c6bac84f89d1_34.basis check_c6bac84f89d1_34.action = .yes :=
  recorded_iff check_c6bac84f89d1_34 e
example : tests check_c6bac84f89d1_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
