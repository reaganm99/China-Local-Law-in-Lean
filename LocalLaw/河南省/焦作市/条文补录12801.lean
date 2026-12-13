import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会审议地方性法规案，主要就下列内容进行审议：（一）是否与宪法、法律、行政法规和本省的地方性法规相抵触；（二）是否和本市其他的地方性法规相衔接；（三）是否符合本市的具体情况和实际需要；（四）是否科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；（五）是否具有必要性和可行性；（六）是否符合立法技术规范要求。
列举事项的分项归属
-/
def check_2171a2ca3155_53 : Rule :=
  ⟨"市人民代表大会及其常务委员会审议地方性法规案，主要就下列内容进行审议：", .candidate, ["是否与宪法、法律、行政法规和本省的地方性法规相抵触", "是否和本市其他的地方性法规相衔接", "是否符合本市的具体情况和实际需要", "是否科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", "是否具有必要性和可行性", "是否符合立法技术规范要求"]⟩
theorem rule_2171a2ca3155_53 (e : Evidence) :
    confirmed check_2171a2ca3155_53 e = true ↔ e.sameCase = true ∧ e.common check_2171a2ca3155_53.head = .yes ∧
      (∃ s ∈ check_2171a2ca3155_53.items, matched check_2171a2ca3155_53 e s = true) ∧
      (requiresAll check_2171a2ca3155_53.mode = true → ∀ s ∈ check_2171a2ca3155_53.items, accounted check_2171a2ca3155_53 e s = true) :=
  confirmed_iff check_2171a2ca3155_53 e
set_option maxRecDepth 4096 in
example : tests check_2171a2ca3155_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十条（节选）　太极拳保护和发展专项经费，用于下列项目：（一）太极拳资源调查和数字化建设；（二）太极拳文献资料的整理、研究、出版和翻译；（三）与太极拳保护相关的建筑物、场所、设施、遗迹等的维护和建设；（四）对太极拳保护单位和代表性传承人的扶持以及人才的培养；（五）太极拳的交流研讨、展示展演、宣传推广以及重大赛事的组织和实施；（六）对太极拳保护和发展有突出贡献的单位和个人的奖励；（七）其他与太极拳保护和发展相关的工作。
列举事项的分项归属
-/
def check_39c6edf11b33_20 : Rule :=
  ⟨"太极拳保护和发展专项经费，用于下列项目：", .candidate, ["太极拳资源调查和数字化建设", "太极拳文献资料的整理、研究、出版和翻译", "与太极拳保护相关的建筑物、场所、设施、遗迹等的维护和建设", "对太极拳保护单位和代表性传承人的扶持以及人才的培养", "太极拳的交流研讨、展示展演、宣传推广以及重大赛事的组织和实施", "对太极拳保护和发展有突出贡献的单位和个人的奖励", "其他与太极拳保护和发展相关的工作"]⟩
theorem rule_39c6edf11b33_20 (e : Evidence) :
    confirmed check_39c6edf11b33_20 e = true ↔ e.sameCase = true ∧ e.common check_39c6edf11b33_20.head = .yes ∧
      (∃ s ∈ check_39c6edf11b33_20.items, matched check_39c6edf11b33_20 e s = true) ∧
      (requiresAll check_39c6edf11b33_20.mode = true → ∀ s ∈ check_39c6edf11b33_20.items, accounted check_39c6edf11b33_20 e s = true) :=
  confirmed_iff check_39c6edf11b33_20 e
set_option maxRecDepth 4096 in
example : tests check_39c6edf11b33_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
