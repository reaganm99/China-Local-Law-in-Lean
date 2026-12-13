import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第十三条（节选）　节庆、文体、喜庆和丧葬等活动产生的垃圾、污水、废弃物等，由活动组织者负责及时清扫和处置。
明列事项的承办核对
-/
def check_27e85ef42534_13 : Rule :=
  ⟨"节庆、文体、喜庆和丧葬等活动产生的垃圾、污水、废弃物等", .matter, "活动组织者负责及时清扫和处置"⟩
theorem rule_27e85ef42534_13 (e : Evidence) :
    review check_27e85ef42534_13 e = .recorded ↔ e.scope check_27e85ef42534_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_27e85ef42534_13 e = .yes ∧ e.office check_27e85ef42534_13.handling = .yes ∧
      e.action check_27e85ef42534_13.handling = .yes :=
  recorded_iff check_27e85ef42534_13 e
example : tests check_27e85ef42534_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第三十六条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_c0867edde735_36 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_c0867edde735_36 (e : Evidence) :
    review check_c0867edde735_36 e = .recorded ↔ e.scope check_c0867edde735_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c0867edde735_36 e = .yes ∧ e.office check_c0867edde735_36.handling = .yes ∧
      e.action check_c0867edde735_36.handling = .yes :=
  recorded_iff check_c0867edde735_36 e
example : tests check_c0867edde735_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第四十条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_c0867edde735_40 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_c0867edde735_40 (e : Evidence) :
    review check_c0867edde735_40 e = .recorded ↔ e.scope check_c0867edde735_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c0867edde735_40 e = .yes ∧ e.office check_c0867edde735_40.handling = .yes ∧
      e.action check_c0867edde735_40.handling = .yes :=
  recorded_iff check_c0867edde735_40 e
example : tests check_c0867edde735_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十条（节选）　城市河道的管理和保护范围划定后，由县（市、区）住房和城乡建设部门设置界桩、公告牌。
所列节点之后的承办核对
-/
def check_92702e30a3cb_10 : Rule :=
  ⟨"城市河道的管理和保护范围划定后", .later, "县（市、区）住房和城乡建设部门设置界桩、公告牌"⟩
theorem rule_92702e30a3cb_10 (e : Evidence) :
    review check_92702e30a3cb_10 e = .recorded ↔ e.scope check_92702e30a3cb_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_92702e30a3cb_10 e = .yes ∧ e.office check_92702e30a3cb_10.handling = .yes ∧
      e.action check_92702e30a3cb_10.handling = .yes :=
  recorded_iff check_92702e30a3cb_10 e
example : tests check_92702e30a3cb_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
