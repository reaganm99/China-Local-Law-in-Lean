import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二十七条（节选）　业主委员会应当及时在物业管理区域内显著位置公示下列情况和资料，随时接受业主查询：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）住宅专项维修资金的筹集、使用情况；（五）物业共用部位、共用设施设备的使用和收益情况；（六）占用业主共有的道路或者其他场地增设的机动车车位使用和经营收支情况；（七）业主大会和业主委员会工作经费的收支情况；（八）其他应当向业主公示的情况和资料。
按项核对办理要求
-/
def check_a896823fe225_27 : Rule :=
  ⟨"业主委员会应当及时在物业管理区域内显著位置公示下列情况和资料，随时接受业主查询：", .duty, ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "住宅专项维修资金的筹集、使用情况", "物业共用部位、共用设施设备的使用和收益情况", "占用业主共有的道路或者其他场地增设的机动车车位使用和经营收支情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公示的情况和资料"]⟩
theorem rule_a896823fe225_27 (i : Nat) (e : Evidence) :
    review check_a896823fe225_27 i e = positive check_a896823fe225_27.mode ↔
    e.scope check_a896823fe225_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a896823fe225_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a896823fe225_27 i e
example : tests check_a896823fe225_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十三条（节选）　物业承接现场查验二十日前，建设单位应当向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）共用设施设备清单及其安装、使用和维护保养等技术资料；（三）供水、供电、供气、供热、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_a896823fe225_43 : Rule :=
  ⟨"物业承接现场查验二十日前，建设单位应当向物业服务企业移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "共用设施设备清单及其安装、使用和维护保养等技术资料", "供水、供电、供气、供热、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "承接查验所必需的其他资料"]⟩
theorem rule_a896823fe225_43 (i : Nat) (e : Evidence) :
    review check_a896823fe225_43 i e = positive check_a896823fe225_43.mode ↔
    e.scope check_a896823fe225_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a896823fe225_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a896823fe225_43 i e
example : tests check_a896823fe225_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
