import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第二十九条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_301026d082de_29 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_301026d082de_29 (e : Evidence) :
    review check_301026d082de_29 e = .recorded ↔ e.scope check_301026d082de_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_301026d082de_29 e = .yes ∧ e.office check_301026d082de_29.handling = .yes ∧
      e.action check_301026d082de_29.handling = .yes :=
  recorded_iff check_301026d082de_29 e
example : tests check_301026d082de_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第三十三条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、社会建设和法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_301026d082de_33 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、社会建设和法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_301026d082de_33 (e : Evidence) :
    review check_301026d082de_33 e = .recorded ↔ e.scope check_301026d082de_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_301026d082de_33 e = .yes ∧ e.office check_301026d082de_33.handling = .yes ∧
      e.action check_301026d082de_33.handling = .yes :=
  recorded_iff check_301026d082de_33 e
example : tests check_301026d082de_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第三十四条（节选）　常务委员会会议第二次审议地方性法规案，全体会议听取法制委员会关于地方性法规草案审议结果的报告后，由分组会议对地方性法规草案修改稿进行审议。
所列节点之后的承办核对
-/
def check_301026d082de_34 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，全体会议听取法制委员会关于地方性法规草案审议结果的报告后", .later, "分组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_301026d082de_34 (e : Evidence) :
    review check_301026d082de_34 e = .recorded ↔ e.scope check_301026d082de_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_301026d082de_34 e = .yes ∧ e.office check_301026d082de_34.handling = .yes ∧
      e.action check_301026d082de_34.handling = .yes :=
  recorded_iff check_301026d082de_34 e
example : tests check_301026d082de_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
