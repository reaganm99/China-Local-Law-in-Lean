import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第五十条（节选）　市生态环境主管部门建立全市低碳发展目标责任制，制定低碳发展考核评价指标体系，明确县（区）人民政府、相关部门的任务和责任，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_ee196aaff2f9_50 : Rule := ⟨"市生态环境主管部门建立全市低碳发展目标责任制，制定低碳发展考核评价指标体系，明确县（区）人民政府、相关部门的任务和责任，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_ee196aaff2f9_50 (e : Evidence) : review check_ee196aaff2f9_50 e = .met ↔ inOrder check_ee196aaff2f9_50 e :=
  ordered_iff check_ee196aaff2f9_50 e
example : tests check_ee196aaff2f9_50 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第六条（节选）　市或者县、湾里区园林行政主管部门应当根据城市总体规划和土地利用总体规划，组织编制本辖区城市公园总体规划，经同级规划行政主管部门综合协调、审核，报同级人民政府批准后予以公布。
报批后单项程序核对
-/
def check_448c2ac7e967_6 : Rule := ⟨"市或者县、湾里区园林行政主管部门应当根据城市总体规划和土地利用总体规划，组织编制本辖区城市公园总体规划，经同级规划行政主管部门综合协调、审核，", "报", "同级人民政府", .approval, .publish, none⟩
theorem rule_448c2ac7e967_6 (e : Evidence) : review check_448c2ac7e967_6 e = .met ↔ inOrder check_448c2ac7e967_6 e :=
  ordered_iff check_448c2ac7e967_6 e
example : tests check_448c2ac7e967_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十一条（节选）　市人民政府民政主管部门会同市财政主管部门建立居家养老基本公共服务清单并报市人民政府批准后实施。
报批后单项程序核对
-/
def check_4883b5fc2504_21 : Rule := ⟨"市人民政府民政主管部门会同市财政主管部门建立居家养老基本公共服务清单并", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_4883b5fc2504_21 (e : Evidence) : review check_4883b5fc2504_21 e = .met ↔ inOrder check_4883b5fc2504_21 e :=
  ordered_iff check_4883b5fc2504_21 e
example : tests check_4883b5fc2504_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第七条（节选）　市人民政府发展改革主管部门、县（区）人民政府数字经济主管部门应当组织编制本行政区域数字经济发展规划或者计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_807617607413_7 : Rule := ⟨"市人民政府发展改革主管部门、县（区）人民政府数字经济主管部门应当组织编制本行政区域数字经济发展规划或者计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_807617607413_7 (e : Evidence) : review check_807617607413_7 e = .met ↔ inOrder check_807617607413_7 e :=
  ordered_iff check_807617607413_7 e
example : tests check_807617607413_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三十八条（节选）　市财政部门和市交通运输主管部门通过审核轨道交通经营单位经营状况，界定其运营的合理成本，提出补贴方案，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_28c96519ed73_38 : Rule := ⟨"市财政部门和市交通运输主管部门通过审核轨道交通经营单位经营状况，界定其运营的合理成本，提出补贴方案，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_28c96519ed73_38 (e : Evidence) : review check_28c96519ed73_38 e = .met ↔ inOrder check_28c96519ed73_38 e :=
  ordered_iff check_28c96519ed73_38 e
example : tests check_28c96519ed73_38 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
