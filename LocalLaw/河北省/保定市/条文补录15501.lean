import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五十七条（节选）　违反本条例规定，扰乱快递正常生产秩序，违法封堵快递场所、扣押快件，妨碍经营快递业务的企业及人员执行快件寄递任务的，由公安机关依法处罚；
明示条件分句·处罚条件及认定核对
-/
def check_21a3c99fbc5d_57 : Rule :=
  ⟨"违反本条例规定，扰乱快递正常生产秩序，违法封堵快递场所、扣押快件，妨碍经营快递业务的企业及人员执行快件寄递任务的", "由公安机关依法处罚", .impose⟩
theorem rule_21a3c99fbc5d_57 (e : Evidence) :
    inspectCase check_21a3c99fbc5d_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21a3c99fbc5d_57.situation = .yes ∧ e.responseScope check_21a3c99fbc5d_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21a3c99fbc5d_57.branch e = .yes ∧
    e.record check_21a3c99fbc5d_57.branch check_21a3c99fbc5d_57.response = .yes :=
  documented_iff check_21a3c99fbc5d_57 e
example : tests check_21a3c99fbc5d_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五十八条（节选）　违反本条例规定，用户以牟取不正当利益为目的进行投诉的，由公安机关依法处罚；
明示条件分句·处罚条件及认定核对
-/
def check_21a3c99fbc5d_58 : Rule :=
  ⟨"违反本条例规定，用户以牟取不正当利益为目的进行投诉的", "由公安机关依法处罚", .impose⟩
theorem rule_21a3c99fbc5d_58 (e : Evidence) :
    inspectCase check_21a3c99fbc5d_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21a3c99fbc5d_58.situation = .yes ∧ e.responseScope check_21a3c99fbc5d_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21a3c99fbc5d_58.branch e = .yes ∧
    e.record check_21a3c99fbc5d_58.branch check_21a3c99fbc5d_58.response = .yes :=
  documented_iff check_21a3c99fbc5d_58 e
example : tests check_21a3c99fbc5d_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第六十条（节选）　其他违反本条例规定的行为，本条例未作出处罚规定的，依照相关法律、法规的规定执行。
明示条件分句·处理依据转引核对
-/
def check_21a3c99fbc5d_60 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚规定的", "依照相关法律、法规的规定执行", .refer⟩
theorem rule_21a3c99fbc5d_60 (e : Evidence) :
    inspectCase check_21a3c99fbc5d_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21a3c99fbc5d_60.situation = .yes ∧ e.responseScope check_21a3c99fbc5d_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21a3c99fbc5d_60.branch e = .yes ∧
    e.record check_21a3c99fbc5d_60.branch check_21a3c99fbc5d_60.response = .yes :=
  documented_iff check_21a3c99fbc5d_60 e
example : tests check_21a3c99fbc5d_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十九条（节选）　违反本条例规定，随地吐痰、便溺，随意倾倒、丢弃废弃物的，由城市管理综合执法部门或者市、县级人民政府确定的其他行政主管部门依照《保定市城市市容和环境卫生条例》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2d968b67fcb9_39 : Rule :=
  ⟨"违反本条例规定，随地吐痰、便溺，随意倾倒、丢弃废弃物的", "由城市管理综合执法部门或者市、县级人民政府确定的其他行政主管部门依照《保定市城市市容和环境卫生条例》进行处罚", .impose⟩
theorem rule_2d968b67fcb9_39 (e : Evidence) :
    inspectCase check_2d968b67fcb9_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d968b67fcb9_39.situation = .yes ∧ e.responseScope check_2d968b67fcb9_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d968b67fcb9_39.branch e = .yes ∧
    e.record check_2d968b67fcb9_39.branch check_2d968b67fcb9_39.response = .yes :=
  documented_iff check_2d968b67fcb9_39 e
example : tests check_2d968b67fcb9_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第四十一条（节选）　违反本条例规定，驾驶机动车时实施随意变道、穿插、超车，遇到行人通过人行横道时未停车让行等不文明行为的，由公安机关交通管理部门依法进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2d968b67fcb9_41 : Rule :=
  ⟨"违反本条例规定，驾驶机动车时实施随意变道、穿插、超车，遇到行人通过人行横道时未停车让行等不文明行为的", "由公安机关交通管理部门依法进行处罚", .impose⟩
theorem rule_2d968b67fcb9_41 (e : Evidence) :
    inspectCase check_2d968b67fcb9_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d968b67fcb9_41.situation = .yes ∧ e.responseScope check_2d968b67fcb9_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d968b67fcb9_41.branch e = .yes ∧
    e.record check_2d968b67fcb9_41.branch check_2d968b67fcb9_41.response = .yes :=
  documented_iff check_2d968b67fcb9_41 e
example : tests check_2d968b67fcb9_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
