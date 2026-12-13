import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第九条（节选）　常务委员会举行会议，应当在会议举行的七日前，将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员，并将会议的主要文件同时送达。
义务中的两项关联记录
-/
def check_38835c5162f5_9 : Rule :=
  ⟨"常务委员会举行会议，应当在会议举行的七日前，将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员，并将会议的主要文件同时送达。", .duty, "在会议举行的七日前，将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员", "将会议的主要文件同时送达"⟩
theorem rule_38835c5162f5_9 (e : Evidence)
    (hs : e.scope check_38835c5162f5_9.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_38835c5162f5_9 e = .both ↔
      e.recorded check_38835c5162f5_9.first = .yes ∧ e.recorded check_38835c5162f5_9.second = .yes :=
  complete_iff check_38835c5162f5_9 e hs hm
example : tests check_38835c5162f5_9 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十三条（节选）　在本市商场、超市、公园、景区、公共文化体育场馆、宾馆等公共场所，以及居住小区、商务楼宇等区域，安装图像采集、个人身份识别设备，应当为维护公共安全所必需，遵守国家有关规定，并设置显著标识。
义务中的两项关联记录
-/
def check_73ae098bb7c2_23 : Rule :=
  ⟨"在本市商场、超市、公园、景区、公共文化体育场馆、宾馆等公共场所，以及居住小区、商务楼宇等区域，安装图像采集、个人身份识别设备，应当为维护公共安全所必需，遵守国家有关规定，并设置显著标识。", .duty, "为维护公共安全所必需，遵守国家有关规定", "设置显著标识"⟩
theorem rule_73ae098bb7c2_23 (e : Evidence)
    (hs : e.scope check_73ae098bb7c2_23.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_73ae098bb7c2_23 e = .both ↔
      e.recorded check_73ae098bb7c2_23.first = .yes ∧ e.recorded check_73ae098bb7c2_23.second = .yes :=
  complete_iff check_73ae098bb7c2_23 e hs hm
example : tests check_73ae098bb7c2_23 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
