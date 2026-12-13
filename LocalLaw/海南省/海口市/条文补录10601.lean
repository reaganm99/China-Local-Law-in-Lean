import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十八条（节选）　移植费用以及移植后5年内的养护费用，由申请移植的单位或个人承担。
明列事项的承办核对
-/
def check_d1ddec3364b8_18 : Rule :=
  ⟨"移植费用以及移植后5年内的养护费用", .matter, "申请移植的单位或个人承担"⟩
theorem rule_d1ddec3364b8_18 (e : Evidence) :
    review check_d1ddec3364b8_18 e = .recorded ↔ e.scope check_d1ddec3364b8_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d1ddec3364b8_18 e = .yes ∧ e.office check_d1ddec3364b8_18.handling = .yes ∧
      e.action check_d1ddec3364b8_18.handling = .yes :=
  recorded_iff check_d1ddec3364b8_18 e
example : tests check_d1ddec3364b8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十九条（节选）　主城区内私有房屋（宅基地建房）规划管理的具体办法，由市人民政府另行制定。
明列事项的承办核对
-/
def check_bfbbf9ab7d58_39 : Rule :=
  ⟨"主城区内私有房屋（宅基地建房）规划管理的具体办法", .matter, "市人民政府另行制定"⟩
theorem rule_bfbbf9ab7d58_39 (e : Evidence) :
    review check_bfbbf9ab7d58_39 e = .recorded ↔ e.scope check_bfbbf9ab7d58_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bfbbf9ab7d58_39 e = .yes ∧ e.office check_bfbbf9ab7d58_39.handling = .yes ∧
      e.action check_bfbbf9ab7d58_39.handling = .yes :=
  recorded_iff check_bfbbf9ab7d58_39 e
example : tests check_bfbbf9ab7d58_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十条（节选）　按照本条例第九条的规定无法确定房屋安全责任人的房屋，由市、区房屋行政管理部门按照职责分工实行临时代管，承担房屋安全责任。
明列事项的承办核对
-/
def check_60382a2061a4_10 : Rule :=
  ⟨"按照本条例第九条的规定无法确定房屋安全责任人的房屋", .matter, "市、区房屋行政管理部门按照职责分工实行临时代管，承担房屋安全责任"⟩
theorem rule_60382a2061a4_10 (e : Evidence) :
    review check_60382a2061a4_10 e = .recorded ↔ e.scope check_60382a2061a4_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_60382a2061a4_10 e = .yes ∧ e.office check_60382a2061a4_10.handling = .yes ∧
      e.action check_60382a2061a4_10.handling = .yes :=
  recorded_iff check_60382a2061a4_10 e
example : tests check_60382a2061a4_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
