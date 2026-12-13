import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十七条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_d23a15aa40df_27 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_d23a15aa40df_27 (e : Evidence) :
    inspectCase check_d23a15aa40df_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d23a15aa40df_27.situation = .yes ∧ e.responseScope check_d23a15aa40df_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d23a15aa40df_27.branch e = .yes ∧
    e.record check_d23a15aa40df_27.branch check_d23a15aa40df_27.response = .yes :=
  documented_iff check_d23a15aa40df_27 e
example : tests check_d23a15aa40df_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_d23a15aa40df_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d23a15aa40df_32 (e : Evidence) :
    inspectCase check_d23a15aa40df_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d23a15aa40df_32.situation = .yes ∧ e.responseScope check_d23a15aa40df_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d23a15aa40df_32.branch e = .yes ∧
    e.record check_d23a15aa40df_32.branch check_d23a15aa40df_32.response = .yes :=
  documented_iff check_d23a15aa40df_32 e
example : tests check_d23a15aa40df_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十八条（节选）　造成经济损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_6672fb9fa0a5_28 : Rule :=
  ⟨"造成经济损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_6672fb9fa0a5_28 (e : Evidence) :
    inspectCase check_6672fb9fa0a5_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6672fb9fa0a5_28.situation = .yes ∧ e.responseScope check_6672fb9fa0a5_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6672fb9fa0a5_28.branch e = .yes ∧
    e.record check_6672fb9fa0a5_28.branch check_6672fb9fa0a5_28.response = .yes :=
  documented_iff check_6672fb9fa0a5_28 e
example : tests check_6672fb9fa0a5_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_b9927828a38e_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b9927828a38e_38 (e : Evidence) :
    inspectCase check_b9927828a38e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9927828a38e_38.situation = .yes ∧ e.responseScope check_b9927828a38e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9927828a38e_38.branch e = .yes ∧
    e.record check_b9927828a38e_38.branch check_b9927828a38e_38.response = .yes :=
  documented_iff check_b9927828a38e_38 e
example : tests check_b9927828a38e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_ca6aba71fa52_24 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ca6aba71fa52_24 (e : Evidence) :
    inspectCase check_ca6aba71fa52_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca6aba71fa52_24.situation = .yes ∧ e.responseScope check_ca6aba71fa52_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca6aba71fa52_24.branch e = .yes ∧
    e.record check_ca6aba71fa52_24.branch check_ca6aba71fa52_24.response = .yes :=
  documented_iff check_ca6aba71fa52_24 e
example : tests check_ca6aba71fa52_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_1e26ca2df728_50 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1e26ca2df728_50 (e : Evidence) :
    inspectCase check_1e26ca2df728_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e26ca2df728_50.situation = .yes ∧ e.responseScope check_1e26ca2df728_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e26ca2df728_50.branch e = .yes ∧
    e.record check_1e26ca2df728_50.branch check_1e26ca2df728_50.response = .yes :=
  documented_iff check_1e26ca2df728_50 e
example : tests check_1e26ca2df728_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_f741a7a60715_62 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f741a7a60715_62 (e : Evidence) :
    inspectCase check_f741a7a60715_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f741a7a60715_62.situation = .yes ∧ e.responseScope check_f741a7a60715_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f741a7a60715_62.branch e = .yes ∧
    e.record check_f741a7a60715_62.branch check_f741a7a60715_62.response = .yes :=
  documented_iff check_f741a7a60715_62 e
example : tests check_f741a7a60715_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
