import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8db0bf5a8a17_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8db0bf5a8a17_38 (e : Evidence) :
    inspectCase check_8db0bf5a8a17_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8db0bf5a8a17_38.situation = .yes ∧ e.responseScope check_8db0bf5a8a17_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8db0bf5a8a17_38.branch e = .yes ∧
    e.record check_8db0bf5a8a17_38.branch check_8db0bf5a8a17_38.response = .yes :=
  documented_iff check_8db0bf5a8a17_38 e
example : tests check_8db0bf5a8a17_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_700b1c6fe47b_21 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_700b1c6fe47b_21 (e : Evidence) :
    inspectCase check_700b1c6fe47b_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_700b1c6fe47b_21.situation = .yes ∧ e.responseScope check_700b1c6fe47b_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_700b1c6fe47b_21.branch e = .yes ∧
    e.record check_700b1c6fe47b_21.branch check_700b1c6fe47b_21.response = .yes :=
  documented_iff check_700b1c6fe47b_21 e
example : tests check_700b1c6fe47b_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_20cb3e65ad13_28 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_20cb3e65ad13_28 (e : Evidence) :
    inspectCase check_20cb3e65ad13_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_20cb3e65ad13_28.situation = .yes ∧ e.responseScope check_20cb3e65ad13_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_20cb3e65ad13_28.branch e = .yes ∧
    e.record check_20cb3e65ad13_28.branch check_20cb3e65ad13_28.response = .yes :=
  documented_iff check_20cb3e65ad13_28 e
example : tests check_20cb3e65ad13_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_60583ffdd8c4_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_60583ffdd8c4_38 (e : Evidence) :
    inspectCase check_60583ffdd8c4_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60583ffdd8c4_38.situation = .yes ∧ e.responseScope check_60583ffdd8c4_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60583ffdd8c4_38.branch e = .yes ∧
    e.record check_60583ffdd8c4_38.branch check_60583ffdd8c4_38.response = .yes :=
  documented_iff check_60583ffdd8c4_38 e
example : tests check_60583ffdd8c4_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_423421a802a5_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_423421a802a5_32 (e : Evidence) :
    inspectCase check_423421a802a5_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_423421a802a5_32.situation = .yes ∧ e.responseScope check_423421a802a5_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_423421a802a5_32.branch e = .yes ∧
    e.record check_423421a802a5_32.branch check_423421a802a5_32.response = .yes :=
  documented_iff check_423421a802a5_32 e
example : tests check_423421a802a5_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_423421a802a5_36 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_423421a802a5_36 (e : Evidence) :
    inspectCase check_423421a802a5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_423421a802a5_36.situation = .yes ∧ e.responseScope check_423421a802a5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_423421a802a5_36.branch e = .yes ∧
    e.record check_423421a802a5_36.branch check_423421a802a5_36.response = .yes :=
  documented_iff check_423421a802a5_36 e
example : tests check_423421a802a5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四十三条（节选）　情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分条件和处分记录
-/
def check_e8176409a317_43 : Rule :=
  ⟨"情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e8176409a317_43 (e : Evidence) :
    inspectCase check_e8176409a317_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8176409a317_43.situation = .yes ∧ e.responseScope check_e8176409a317_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8176409a317_43.branch e = .yes ∧
    e.record check_e8176409a317_43.branch check_e8176409a317_43.response = .yes :=
  documented_iff check_e8176409a317_43 e
example : tests check_e8176409a317_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_401aef5601ea_36 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_401aef5601ea_36 (e : Evidence) :
    inspectCase check_401aef5601ea_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_401aef5601ea_36.situation = .yes ∧ e.responseScope check_401aef5601ea_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_401aef5601ea_36.branch e = .yes ∧
    e.record check_401aef5601ea_36.branch check_401aef5601ea_36.response = .yes :=
  documented_iff check_401aef5601ea_36 e
example : tests check_401aef5601ea_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_401aef5601ea_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_401aef5601ea_37 (e : Evidence) :
    inspectCase check_401aef5601ea_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_401aef5601ea_37.situation = .yes ∧ e.responseScope check_401aef5601ea_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_401aef5601ea_37.branch e = .yes ∧
    e.record check_401aef5601ea_37.branch check_401aef5601ea_37.response = .yes :=
  documented_iff check_401aef5601ea_37 e
example : tests check_401aef5601ea_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_401aef5601ea_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_401aef5601ea_38 (e : Evidence) :
    inspectCase check_401aef5601ea_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_401aef5601ea_38.situation = .yes ∧ e.responseScope check_401aef5601ea_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_401aef5601ea_38.branch e = .yes ∧
    e.record check_401aef5601ea_38.branch check_401aef5601ea_38.response = .yes :=
  documented_iff check_401aef5601ea_38 e
example : tests check_401aef5601ea_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_213c6e873c81_41 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_213c6e873c81_41 (e : Evidence) :
    inspectCase check_213c6e873c81_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_213c6e873c81_41.situation = .yes ∧ e.responseScope check_213c6e873c81_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_213c6e873c81_41.branch e = .yes ∧
    e.record check_213c6e873c81_41.branch check_213c6e873c81_41.response = .yes :=
  documented_iff check_213c6e873c81_41 e
example : tests check_213c6e873c81_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
