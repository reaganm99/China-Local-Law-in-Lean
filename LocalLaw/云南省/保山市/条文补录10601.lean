import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十一条（节选）　节庆、文体、喜庆和丧葬等活动产生的垃圾，由活动组织者负责及时清扫保洁。
明列事项的承办核对
-/
def check_84cd01a5f514_11 : Rule :=
  ⟨"节庆、文体、喜庆和丧葬等活动产生的垃圾", .matter, "活动组织者负责及时清扫保洁"⟩
theorem rule_84cd01a5f514_11 (e : Evidence) :
    review check_84cd01a5f514_11 e = .recorded ↔ e.scope check_84cd01a5f514_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_84cd01a5f514_11 e = .yes ∧ e.office check_84cd01a5f514_11.handling = .yes ∧
      e.action check_84cd01a5f514_11.handling = .yes :=
  recorded_iff check_84cd01a5f514_11 e
example : tests check_84cd01a5f514_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第三十一条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_6ff3f224b483_31 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_6ff3f224b483_31 (e : Evidence) :
    review check_6ff3f224b483_31 e = .recorded ↔ e.scope check_6ff3f224b483_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6ff3f224b483_31 e = .yes ∧ e.office check_6ff3f224b483_31.handling = .yes ∧
      e.action check_6ff3f224b483_31.handling = .yes :=
  recorded_iff check_6ff3f224b483_31 e
example : tests check_6ff3f224b483_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第三十五条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_6ff3f224b483_35 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_6ff3f224b483_35 (e : Evidence) :
    review check_6ff3f224b483_35 e = .recorded ↔ e.scope check_6ff3f224b483_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6ff3f224b483_35 e = .yes ∧ e.office check_6ff3f224b483_35.handling = .yes ∧
      e.action check_6ff3f224b483_35.handling = .yes :=
  recorded_iff check_6ff3f224b483_35 e
example : tests check_6ff3f224b483_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十四条（节选）　跨县（市、区）的集中式饮用水水源保护区的划定，由有关县（市、区）人民政府协商提出划定方案，按照规定报批后向社会公布。
明列事项的承办核对
-/
def check_98ccfe2faed2_14 : Rule :=
  ⟨"跨县（市、区）的集中式饮用水水源保护区的划定", .matter, "有关县（市、区）人民政府协商提出划定方案，按照规定报批后向社会公布"⟩
theorem rule_98ccfe2faed2_14 (e : Evidence) :
    review check_98ccfe2faed2_14 e = .recorded ↔ e.scope check_98ccfe2faed2_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_98ccfe2faed2_14 e = .yes ∧ e.office check_98ccfe2faed2_14.handling = .yes ∧
      e.action check_98ccfe2faed2_14.handling = .yes :=
  recorded_iff check_98ccfe2faed2_14 e
example : tests check_98ccfe2faed2_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
