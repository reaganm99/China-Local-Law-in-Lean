import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_aefc36a52986_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_aefc36a52986_31 (e : Evidence) :
    inspectCase check_aefc36a52986_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aefc36a52986_31.situation = .yes ∧ e.responseScope check_aefc36a52986_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aefc36a52986_31.branch e = .yes ∧
    e.record check_aefc36a52986_31.branch check_aefc36a52986_31.response = .yes :=
  documented_iff check_aefc36a52986_31 e
example : tests check_aefc36a52986_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_9375f55d4569_45 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9375f55d4569_45 (e : Evidence) :
    inspectCase check_9375f55d4569_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9375f55d4569_45.situation = .yes ∧ e.responseScope check_9375f55d4569_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9375f55d4569_45.branch e = .yes ∧
    e.record check_9375f55d4569_45.branch check_9375f55d4569_45.response = .yes :=
  documented_iff check_9375f55d4569_45 e
example : tests check_9375f55d4569_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_fda55aeaff0f_41 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_fda55aeaff0f_41 (e : Evidence) :
    inspectCase check_fda55aeaff0f_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fda55aeaff0f_41.situation = .yes ∧ e.responseScope check_fda55aeaff0f_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fda55aeaff0f_41.branch e = .yes ∧
    e.record check_fda55aeaff0f_41.branch check_fda55aeaff0f_41.response = .yes :=
  documented_iff check_fda55aeaff0f_41 e
example : tests check_fda55aeaff0f_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_cb57d4479c58_24 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cb57d4479c58_24 (e : Evidence) :
    inspectCase check_cb57d4479c58_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb57d4479c58_24.situation = .yes ∧ e.responseScope check_cb57d4479c58_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb57d4479c58_24.branch e = .yes ∧
    e.record check_cb57d4479c58_24.branch check_cb57d4479c58_24.response = .yes :=
  documented_iff check_cb57d4479c58_24 e
example : tests check_cb57d4479c58_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_464f23542bda_20 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_464f23542bda_20 (e : Evidence) :
    inspectCase check_464f23542bda_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_464f23542bda_20.situation = .yes ∧ e.responseScope check_464f23542bda_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_464f23542bda_20.branch e = .yes ∧
    e.record check_464f23542bda_20.branch check_464f23542bda_20.response = .yes :=
  documented_iff check_464f23542bda_20 e
example : tests check_464f23542bda_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_464f23542bda_23 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_464f23542bda_23 (e : Evidence) :
    inspectCase check_464f23542bda_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_464f23542bda_23.situation = .yes ∧ e.responseScope check_464f23542bda_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_464f23542bda_23.branch e = .yes ∧
    e.record check_464f23542bda_23.branch check_464f23542bda_23.response = .yes :=
  documented_iff check_464f23542bda_23 e
example : tests check_464f23542bda_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_5354f9d80627_28 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5354f9d80627_28 (e : Evidence) :
    inspectCase check_5354f9d80627_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5354f9d80627_28.situation = .yes ∧ e.responseScope check_5354f9d80627_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5354f9d80627_28.branch e = .yes ∧
    e.record check_5354f9d80627_28.branch check_5354f9d80627_28.response = .yes :=
  documented_iff check_5354f9d80627_28 e
example : tests check_5354f9d80627_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_1b3e925060c1_47 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1b3e925060c1_47 (e : Evidence) :
    inspectCase check_1b3e925060c1_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b3e925060c1_47.situation = .yes ∧ e.responseScope check_1b3e925060c1_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b3e925060c1_47.branch e = .yes ∧
    e.record check_1b3e925060c1_47.branch check_1b3e925060c1_47.response = .yes :=
  documented_iff check_1b3e925060c1_47 e
example : tests check_1b3e925060c1_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_3a961b5359b9_30 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3a961b5359b9_30 (e : Evidence) :
    inspectCase check_3a961b5359b9_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a961b5359b9_30.situation = .yes ∧ e.responseScope check_3a961b5359b9_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a961b5359b9_30.branch e = .yes ∧
    e.record check_3a961b5359b9_30.branch check_3a961b5359b9_30.response = .yes :=
  documented_iff check_3a961b5359b9_30 e
example : tests check_3a961b5359b9_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
