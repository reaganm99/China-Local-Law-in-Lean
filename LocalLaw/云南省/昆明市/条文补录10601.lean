import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十四条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_ad2f08168a05_34 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_ad2f08168a05_34 (e : Evidence) :
    review check_ad2f08168a05_34 e = .recorded ↔ e.scope check_ad2f08168a05_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ad2f08168a05_34 e = .yes ∧ e.office check_ad2f08168a05_34.handling = .yes ∧
      e.action check_ad2f08168a05_34.handling = .yes :=
  recorded_iff check_ad2f08168a05_34 e
example : tests check_ad2f08168a05_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十七条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_ad2f08168a05_37 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_ad2f08168a05_37 (e : Evidence) :
    review check_ad2f08168a05_37 e = .recorded ↔ e.scope check_ad2f08168a05_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ad2f08168a05_37 e = .yes ∧ e.office check_ad2f08168a05_37.handling = .yes ∧
      e.action check_ad2f08168a05_37.handling = .yes :=
  recorded_iff check_ad2f08168a05_37 e
example : tests check_ad2f08168a05_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十六条（节选）　保护对象的保护层级和类型发生变化，或者严重损毁、灭失，确已失去保护意义，需要调整、撤销的，由所在地县（市、区）人民政府按照原审批程序报送审批。
明示前提的承办核对
-/
def check_1fb030bb8a9d_16 : Rule :=
  ⟨"保护对象的保护层级和类型发生变化，或者严重损毁、灭失，确已失去保护意义，需要调整、撤销的", .ifCase, "所在地县（市、区）人民政府按照原审批程序报送审批"⟩
theorem rule_1fb030bb8a9d_16 (e : Evidence) :
    review check_1fb030bb8a9d_16 e = .recorded ↔ e.scope check_1fb030bb8a9d_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1fb030bb8a9d_16 e = .yes ∧ e.office check_1fb030bb8a9d_16.handling = .yes ∧
      e.action check_1fb030bb8a9d_16.handling = .yes :=
  recorded_iff check_1fb030bb8a9d_16 e
example : tests check_1fb030bb8a9d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十五条（节选）　对需要长期照护的重度残疾人，由市、县（市、区）人民政府给予护理补贴。
明列事项的承办核对
-/
def check_dce70bc5af7f_15 : Rule :=
  ⟨"对需要长期照护的重度残疾人", .matter, "市、县（市、区）人民政府给予护理补贴"⟩
theorem rule_dce70bc5af7f_15 (e : Evidence) :
    review check_dce70bc5af7f_15 e = .recorded ↔ e.scope check_dce70bc5af7f_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dce70bc5af7f_15 e = .yes ∧ e.office check_dce70bc5af7f_15.handling = .yes ∧
      e.action check_dce70bc5af7f_15.handling = .yes :=
  recorded_iff check_dce70bc5af7f_15 e
example : tests check_dce70bc5af7f_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
