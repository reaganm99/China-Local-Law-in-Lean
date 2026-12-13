import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第十一条（节选）　节庆、文体、喜庆、丧葬等活动产生的垃圾，由活动组织者负责清洁。
明列事项的承办核对
-/
def check_7eb5eaa6fd6e_11 : Rule :=
  ⟨"节庆、文体、喜庆、丧葬等活动产生的垃圾", .matter, "活动组织者负责清洁"⟩
theorem rule_7eb5eaa6fd6e_11 (e : Evidence) :
    review check_7eb5eaa6fd6e_11 e = .recorded ↔ e.scope check_7eb5eaa6fd6e_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7eb5eaa6fd6e_11 e = .yes ∧ e.office check_7eb5eaa6fd6e_11.handling = .yes ∧
      e.action check_7eb5eaa6fd6e_11.handling = .yes :=
  recorded_iff check_7eb5eaa6fd6e_11 e
example : tests check_7eb5eaa6fd6e_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四十九条（节选）　市人大常委会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_79d7e9ae22cb_49 : Rule :=
  ⟨"市人大常委会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_79d7e9ae22cb_49 (e : Evidence) :
    review check_79d7e9ae22cb_49 e = .recorded ↔ e.scope check_79d7e9ae22cb_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79d7e9ae22cb_49 e = .yes ∧ e.office check_79d7e9ae22cb_49.handling = .yes ∧
      e.action check_79d7e9ae22cb_49.handling = .yes :=
  recorded_iff check_79d7e9ae22cb_49 e
example : tests check_79d7e9ae22cb_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第五十一条（节选）　市人大常委会会议第三次审议或者多次审议地方性法规案，在全体会议上听取法制委员会关于法规草案修改情况的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_79d7e9ae22cb_51 : Rule :=
  ⟨"市人大常委会会议第三次审议或者多次审议地方性法规案，在全体会议上听取法制委员会关于法规草案修改情况的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_79d7e9ae22cb_51 (e : Evidence) :
    review check_79d7e9ae22cb_51 e = .recorded ↔ e.scope check_79d7e9ae22cb_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79d7e9ae22cb_51 e = .yes ∧ e.office check_79d7e9ae22cb_51.handling = .yes ∧
      e.action check_79d7e9ae22cb_51.handling = .yes :=
  recorded_iff check_79d7e9ae22cb_51 e
example : tests check_79d7e9ae22cb_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第五十二条（节选）　列入市人大常委会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_79d7e9ae22cb_52 : Rule :=
  ⟨"列入市人大常委会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_79d7e9ae22cb_52 (e : Evidence) :
    review check_79d7e9ae22cb_52 e = .recorded ↔ e.scope check_79d7e9ae22cb_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79d7e9ae22cb_52 e = .yes ∧ e.office check_79d7e9ae22cb_52.handling = .yes ∧
      e.action check_79d7e9ae22cb_52.handling = .yes :=
  recorded_iff check_79d7e9ae22cb_52 e
example : tests check_79d7e9ae22cb_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
