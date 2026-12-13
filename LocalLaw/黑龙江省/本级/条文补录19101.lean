import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_c19d20ccd193_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c19d20ccd193_27 (e : Evidence) :
    inspectCase check_c19d20ccd193_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c19d20ccd193_27.situation = .yes ∧ e.responseScope check_c19d20ccd193_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c19d20ccd193_27.branch e = .yes ∧
    e.record check_c19d20ccd193_27.branch check_c19d20ccd193_27.response = .yes :=
  documented_iff check_c19d20ccd193_27 e
example : tests check_c19d20ccd193_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_864f6caba34a_43 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_864f6caba34a_43 (e : Evidence) :
    inspectCase check_864f6caba34a_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_864f6caba34a_43.situation = .yes ∧ e.responseScope check_864f6caba34a_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_864f6caba34a_43.branch e = .yes ∧
    e.record check_864f6caba34a_43.branch check_864f6caba34a_43.response = .yes :=
  documented_iff check_864f6caba34a_43 e
example : tests check_864f6caba34a_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第三十九条（节选）　给当事人造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_4291c2ce2b84_39 : Rule :=
  ⟨"给当事人造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_4291c2ce2b84_39 (e : Evidence) :
    inspectCase check_4291c2ce2b84_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4291c2ce2b84_39.situation = .yes ∧ e.responseScope check_4291c2ce2b84_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4291c2ce2b84_39.branch e = .yes ∧
    e.record check_4291c2ce2b84_39.branch check_4291c2ce2b84_39.response = .yes :=
  documented_iff check_4291c2ce2b84_39 e
example : tests check_4291c2ce2b84_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_bc1c7fcb64f3_22 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bc1c7fcb64f3_22 (e : Evidence) :
    inspectCase check_bc1c7fcb64f3_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc1c7fcb64f3_22.situation = .yes ∧ e.responseScope check_bc1c7fcb64f3_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc1c7fcb64f3_22.branch e = .yes ∧
    e.record check_bc1c7fcb64f3_22.branch check_bc1c7fcb64f3_22.response = .yes :=
  documented_iff check_bc1c7fcb64f3_22 e
example : tests check_bc1c7fcb64f3_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_eb04d6a5d824_30 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_eb04d6a5d824_30 (e : Evidence) :
    inspectCase check_eb04d6a5d824_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb04d6a5d824_30.situation = .yes ∧ e.responseScope check_eb04d6a5d824_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb04d6a5d824_30.branch e = .yes ∧
    e.record check_eb04d6a5d824_30.branch check_eb04d6a5d824_30.response = .yes :=
  documented_iff check_eb04d6a5d824_30 e
example : tests check_eb04d6a5d824_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第四十一条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_e6885318f8d5_41 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_e6885318f8d5_41 (e : Evidence) :
    inspectCase check_e6885318f8d5_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6885318f8d5_41.situation = .yes ∧ e.responseScope check_e6885318f8d5_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6885318f8d5_41.branch e = .yes ∧
    e.record check_e6885318f8d5_41.branch check_e6885318f8d5_41.response = .yes :=
  documented_iff check_e6885318f8d5_41 e
example : tests check_e6885318f8d5_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_08b29f66ad82_15 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_08b29f66ad82_15 (e : Evidence) :
    inspectCase check_08b29f66ad82_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08b29f66ad82_15.situation = .yes ∧ e.responseScope check_08b29f66ad82_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08b29f66ad82_15.branch e = .yes ∧
    e.record check_08b29f66ad82_15.branch check_08b29f66ad82_15.response = .yes :=
  documented_iff check_08b29f66ad82_15 e
example : tests check_08b29f66ad82_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0bad8bc0616e_44 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0bad8bc0616e_44 (e : Evidence) :
    inspectCase check_0bad8bc0616e_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0bad8bc0616e_44.situation = .yes ∧ e.responseScope check_0bad8bc0616e_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0bad8bc0616e_44.branch e = .yes ∧
    e.record check_0bad8bc0616e_44.branch check_0bad8bc0616e_44.response = .yes :=
  documented_iff check_0bad8bc0616e_44 e
example : tests check_0bad8bc0616e_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0bad8bc0616e_45 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0bad8bc0616e_45 (e : Evidence) :
    inspectCase check_0bad8bc0616e_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0bad8bc0616e_45.situation = .yes ∧ e.responseScope check_0bad8bc0616e_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0bad8bc0616e_45.branch e = .yes ∧
    e.record check_0bad8bc0616e_45.branch check_0bad8bc0616e_45.response = .yes :=
  documented_iff check_0bad8bc0616e_45 e
example : tests check_0bad8bc0616e_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第四十七条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_3ad135230c5a_47 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_3ad135230c5a_47 (e : Evidence) :
    inspectCase check_3ad135230c5a_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ad135230c5a_47.situation = .yes ∧ e.responseScope check_3ad135230c5a_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ad135230c5a_47.branch e = .yes ∧
    e.record check_3ad135230c5a_47.branch check_3ad135230c5a_47.response = .yes :=
  documented_iff check_3ad135230c5a_47 e
example : tests check_3ad135230c5a_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
