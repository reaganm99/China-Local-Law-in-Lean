import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第五条（节选）　承担矛盾纠纷预防化解职能的单位、组织，应当将源头预防贯穿于相关工作的全过程，并按照下列规定做好矛盾纠纷预防工作：（一）建立健全排查和预警机制，定期分析研判，适时发布矛盾纠纷风险提示；（二）完善决策机制和决策程序，推进重大决策过程和结果公开，防止决策不当引发矛盾纠纷；（三）完善信息公开制度，发现引发或者可能引发矛盾纠纷的虚假或者不完整信息，及时发布准确信息予以澄清；（四）法律法规规定的其他工作。
按项核对办理要求
-/
def check_9f4c4a6d8c16_5 : Rule :=
  ⟨"承担矛盾纠纷预防化解职能的单位、组织，应当将源头预防贯穿于相关工作的全过程，并按照下列规定做好矛盾纠纷预防工作：", .duty, ["建立健全排查和预警机制，定期分析研判，适时发布矛盾纠纷风险提示", "完善决策机制和决策程序，推进重大决策过程和结果公开，防止决策不当引发矛盾纠纷", "完善信息公开制度，发现引发或者可能引发矛盾纠纷的虚假或者不完整信息，及时发布准确信息予以澄清", "法律法规规定的其他工作"]⟩
theorem rule_9f4c4a6d8c16_5 (i : Nat) (e : Evidence) :
    review check_9f4c4a6d8c16_5 i e = positive check_9f4c4a6d8c16_5.mode ↔
    e.scope check_9f4c4a6d8c16_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f4c4a6d8c16_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9f4c4a6d8c16_5 i e
example : tests check_9f4c4a6d8c16_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第十条（节选）　承担矛盾纠纷化解职能的单位、组织，收到当事人化解矛盾纠纷申请应当按照下列规定处理：（一）申请解决事项属于其职责范围的，按照职责处理；（二）申请解决事项不属于其职责范围的，移送相关单位或者告知当事人向有权处理的单位提出申请；（三）申请解决事项跨区域、跨部门、跨行业或者重大疑难复杂的，提请共同上级单位或者综治统筹协调部门解决；（四）申请解决事项无法化解的，应当逐级上报，不得迟报、漏报、瞒报。
按项核对办理要求
-/
def check_9f4c4a6d8c16_10 : Rule :=
  ⟨"承担矛盾纠纷化解职能的单位、组织，收到当事人化解矛盾纠纷申请应当按照下列规定处理：", .duty, ["申请解决事项属于其职责范围的，按照职责处理", "申请解决事项不属于其职责范围的，移送相关单位或者告知当事人向有权处理的单位提出申请", "申请解决事项跨区域、跨部门、跨行业或者重大疑难复杂的，提请共同上级单位或者综治统筹协调部门解决", "申请解决事项无法化解的，应当逐级上报，不得迟报、漏报、瞒报"]⟩
theorem rule_9f4c4a6d8c16_10 (i : Nat) (e : Evidence) :
    review check_9f4c4a6d8c16_10 i e = positive check_9f4c4a6d8c16_10.mode ↔
    e.scope check_9f4c4a6d8c16_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f4c4a6d8c16_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9f4c4a6d8c16_10 i e
example : tests check_9f4c4a6d8c16_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十条（节选）　革命遗址遗迹实行保护责任人制度，并按照下列规定确定保护责任人：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人和使用人为保护责任人；（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人。
按项核对办理规定
-/
def check_11cf1ac2f1c6_20 : Rule :=
  ⟨"革命遗址遗迹实行保护责任人制度，并按照下列规定确定保护责任人：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人和使用人为保护责任人", "权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人"]⟩
theorem rule_11cf1ac2f1c6_20 (i : Nat) (e : Evidence) :
    review check_11cf1ac2f1c6_20 i e = positive check_11cf1ac2f1c6_20.mode ↔
    e.scope check_11cf1ac2f1c6_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11cf1ac2f1c6_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11cf1ac2f1c6_20 i e
example : tests check_11cf1ac2f1c6_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
