import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三十八条（节选）　违反本条例第三十四条第二款规定，互联网租赁非机动车经营管理者未及时整理违规停放车辆，未及时回收故障、破损车辆的，由城市管理部门予以警告，并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_69a74300a38c_38 : Rule :=
  ⟨"违反本条例第三十四条第二款规定，互联网租赁非机动车经营管理者未及时整理违规停放车辆，未及时回收故障、破损车辆的", "由城市管理部门予以警告，并责令改正", .impose⟩
theorem rule_69a74300a38c_38 (e : Evidence) :
    inspectCase check_69a74300a38c_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69a74300a38c_38.situation = .yes ∧ e.responseScope check_69a74300a38c_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69a74300a38c_38.branch e = .yes ∧
    e.record check_69a74300a38c_38.branch check_69a74300a38c_38.response = .yes :=
  documented_iff check_69a74300a38c_38 e
example : tests check_69a74300a38c_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十九条（节选）　违反本条例第八条第十一项规定，构成违反治安管理行为的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_47f0f1481999_39 : Rule :=
  ⟨"违反本条例第八条第十一项规定，构成违反治安管理行为的", "由公安机关依法处罚", .impose⟩
theorem rule_47f0f1481999_39 (e : Evidence) :
    inspectCase check_47f0f1481999_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47f0f1481999_39.situation = .yes ∧ e.responseScope check_47f0f1481999_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47f0f1481999_39.branch e = .yes ∧
    e.record check_47f0f1481999_39.branch check_47f0f1481999_39.response = .yes :=
  documented_iff check_47f0f1481999_39 e
example : tests check_47f0f1481999_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第二十二条（节选）　违反本条例第十六条规定的，由林业和绿化、交通运输、综合行政执法、自然资源和规划、民政、公安等部门依据相关法律、法规进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_dfeeb3f234f6_22 : Rule :=
  ⟨"违反本条例第十六条规定的", "由林业和绿化、交通运输、综合行政执法、自然资源和规划、民政、公安等部门依据相关法律、法规进行处罚", .impose⟩
theorem rule_dfeeb3f234f6_22 (e : Evidence) :
    inspectCase check_dfeeb3f234f6_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfeeb3f234f6_22.situation = .yes ∧ e.responseScope check_dfeeb3f234f6_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfeeb3f234f6_22.branch e = .yes ∧
    e.record check_dfeeb3f234f6_22.branch check_dfeeb3f234f6_22.response = .yes :=
  documented_iff check_dfeeb3f234f6_22 e
example : tests check_dfeeb3f234f6_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
