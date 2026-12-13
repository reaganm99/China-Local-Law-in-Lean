import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第十一条（节选）　业主委员会应当向业主公示下列情况和资料，随时接受业主查询：（一）管理规约和业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）住宅专项维修资金的筹集和使用情况；（五）物业共有部分的使用和收益情况；（六）占用业主共有道路、场地用于停放车辆的车位（库）处分情况；（七）业主大会和业主委员会工作经费的收支情况；（八）其他应当向业主公开的情况和资料。
按项核对办理要求
-/
def check_7ec2117abf3f_11 : Rule :=
  ⟨"业主委员会应当向业主公示下列情况和资料，随时接受业主查询：", .duty, ["管理规约和业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "住宅专项维修资金的筹集和使用情况", "物业共有部分的使用和收益情况", "占用业主共有道路、场地用于停放车辆的车位（库）处分情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_7ec2117abf3f_11 (i : Nat) (e : Evidence) :
    review check_7ec2117abf3f_11 i e = positive check_7ec2117abf3f_11.mode ↔
    e.scope check_7ec2117abf3f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec2117abf3f_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec2117abf3f_11 i e
example : tests check_7ec2117abf3f_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第十六条（节选）　建设单位选聘物业服务企业从事前期物业服务的，应当在发布招标公告或者发出投标邀请书的十日前，向物业所在地的区（县）住房和城乡建设行政主管部门办理招标备案，并提供下列资料：（一）建设单位工商营业执照；（二）与物业管理有关的物业项目开发建设的政府批件（包括土地使用批件或其他权属证明材料、建设用地规划许可证、建设工程规划许可证、建设工程施工许可证、物业管理区域划分意见书和物业服务用房证明）；（三）招标公告或者投标邀请书；（四）招标文件；（五）临时管理规约；（六）委托代理机构的应当提供招标代理委托合同；（七）法律、法规规定的其他资料。
按项核对办理要求
-/
def check_7ec2117abf3f_16 : Rule :=
  ⟨"建设单位选聘物业服务企业从事前期物业服务的，应当在发布招标公告或者发出投标邀请书的十日前，向物业所在地的区（县）住房和城乡建设行政主管部门办理招标备案，并提供下列资料：", .duty, ["建设单位工商营业执照", "与物业管理有关的物业项目开发建设的政府批件（包括土地使用批件或其他权属证明材料、建设用地规划许可证、建设工程规划许可证、建设工程施工许可证、物业管理区域划分意见书和物业服务用房证明）", "招标公告或者投标邀请书", "招标文件", "临时管理规约", "委托代理机构的应当提供招标代理委托合同", "法律、法规规定的其他资料"]⟩
theorem rule_7ec2117abf3f_16 (i : Nat) (e : Evidence) :
    review check_7ec2117abf3f_16 i e = positive check_7ec2117abf3f_16.mode ↔
    e.scope check_7ec2117abf3f_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec2117abf3f_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec2117abf3f_16 i e
example : tests check_7ec2117abf3f_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第十九条（节选）　新建物业在承接查验二十日前，建设单位应当向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构和设备竣工图，配套设施、地下管网工程竣工验收资料；（二）共用设施设备清单及其安装、使用和维护保养等技术资料；（三）供水、供电、供气、供热、通信等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）建设单位与专业经营单位办理的设施设备产权移交资料；（六）业主名册；（七）物业管理区域内各类建筑物、构筑物和设施设备的清单；（八）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_7ec2117abf3f_19 : Rule :=
  ⟨"新建物业在承接查验二十日前，建设单位应当向物业服务企业移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构和设备竣工图，配套设施、地下管网工程竣工验收资料", "共用设施设备清单及其安装、使用和维护保养等技术资料", "供水、供电、供气、供热、通信等准许使用文件", "物业质量保修文件和物业使用说明文件", "建设单位与专业经营单位办理的设施设备产权移交资料", "业主名册", "物业管理区域内各类建筑物、构筑物和设施设备的清单", "承接查验所必需的其他资料"]⟩
theorem rule_7ec2117abf3f_19 (i : Nat) (e : Evidence) :
    review check_7ec2117abf3f_19 i e = positive check_7ec2117abf3f_19.mode ↔
    e.scope check_7ec2117abf3f_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec2117abf3f_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec2117abf3f_19 i e
example : tests check_7ec2117abf3f_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
