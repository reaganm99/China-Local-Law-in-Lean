import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_d4664004c6ae_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d4664004c6ae_38 (e : Evidence) :
    inspectCase check_d4664004c6ae_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4664004c6ae_38.situation = .yes ∧ e.responseScope check_d4664004c6ae_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4664004c6ae_38.branch e = .yes ∧
    e.record check_d4664004c6ae_38.branch check_d4664004c6ae_38.response = .yes :=
  documented_iff check_d4664004c6ae_38 e
example : tests check_d4664004c6ae_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十七条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_a762b80d8c52_37 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_a762b80d8c52_37 (e : Evidence) :
    inspectCase check_a762b80d8c52_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a762b80d8c52_37.situation = .yes ∧ e.responseScope check_a762b80d8c52_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a762b80d8c52_37.branch e = .yes ∧
    e.record check_a762b80d8c52_37.branch check_a762b80d8c52_37.response = .yes :=
  documented_iff check_a762b80d8c52_37 e
example : tests check_a762b80d8c52_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0955e979829f_36 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0955e979829f_36 (e : Evidence) :
    inspectCase check_0955e979829f_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0955e979829f_36.situation = .yes ∧ e.responseScope check_0955e979829f_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0955e979829f_36.branch e = .yes ∧
    e.record check_0955e979829f_36.branch check_0955e979829f_36.response = .yes :=
  documented_iff check_0955e979829f_36 e
example : tests check_0955e979829f_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十二条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_a1748d8fa2ae_42 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_a1748d8fa2ae_42 (e : Evidence) :
    inspectCase check_a1748d8fa2ae_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1748d8fa2ae_42.situation = .yes ∧ e.responseScope check_a1748d8fa2ae_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1748d8fa2ae_42.branch e = .yes ∧
    e.record check_a1748d8fa2ae_42.branch check_a1748d8fa2ae_42.response = .yes :=
  documented_iff check_a1748d8fa2ae_42 e
example : tests check_a1748d8fa2ae_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_fc4f32a08667_71 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_fc4f32a08667_71 (e : Evidence) :
    inspectCase check_fc4f32a08667_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc4f32a08667_71.situation = .yes ∧ e.responseScope check_fc4f32a08667_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc4f32a08667_71.branch e = .yes ∧
    e.record check_fc4f32a08667_71.branch check_fc4f32a08667_71.response = .yes :=
  documented_iff check_fc4f32a08667_71 e
example : tests check_fc4f32a08667_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_a95482820f0a_24 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a95482820f0a_24 (e : Evidence) :
    inspectCase check_a95482820f0a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a95482820f0a_24.situation = .yes ∧ e.responseScope check_a95482820f0a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a95482820f0a_24.branch e = .yes ∧
    e.record check_a95482820f0a_24.branch check_a95482820f0a_24.response = .yes :=
  documented_iff check_a95482820f0a_24 e
example : tests check_a95482820f0a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6bd0c9510954_49 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6bd0c9510954_49 (e : Evidence) :
    inspectCase check_6bd0c9510954_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bd0c9510954_49.situation = .yes ∧ e.responseScope check_6bd0c9510954_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bd0c9510954_49.branch e = .yes ∧
    e.record check_6bd0c9510954_49.branch check_6bd0c9510954_49.response = .yes :=
  documented_iff check_6bd0c9510954_49 e
example : tests check_6bd0c9510954_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_39c6fad0c7ba_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_39c6fad0c7ba_27 (e : Evidence) :
    inspectCase check_39c6fad0c7ba_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39c6fad0c7ba_27.situation = .yes ∧ e.responseScope check_39c6fad0c7ba_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39c6fad0c7ba_27.branch e = .yes ∧
    e.record check_39c6fad0c7ba_27.branch check_39c6fad0c7ba_27.response = .yes :=
  documented_iff check_39c6fad0c7ba_27 e
example : tests check_39c6fad0c7ba_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
