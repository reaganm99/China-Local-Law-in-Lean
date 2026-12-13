import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十条（节选）　候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_812790524f39_50 : Rule :=
  ⟨"候选人的提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_812790524f39_50 (e : Evidence) :
    review check_812790524f39_50 e = .both ↔ e.scope = .yes ∧ e.record check_812790524f39_50.first = .yes ∧
    e.record check_812790524f39_50.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_812790524f39_50 e
example : tests check_812790524f39_50 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二十六条（节选）　勘察、设计文件中所选用的材料、构配件和设备，应当注明其规格、型号、性能等技术指标，并符合国家规定的质量标准，
明示并列义务同案核对
-/
def check_c2c080fa5a85_26 : Rule :=
  ⟨"勘察、设计文件中所选用的材料、构配件和设备，应当", "注明其规格、型号、性能等技术指标", "符合国家规定的质量标准"⟩
theorem rule_c2c080fa5a85_26 (e : Evidence) :
    review check_c2c080fa5a85_26 e = .both ↔ e.scope = .yes ∧ e.record check_c2c080fa5a85_26.first = .yes ∧
    e.record check_c2c080fa5a85_26.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_c2c080fa5a85_26 e
example : tests check_c2c080fa5a85_26 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十六条（节选）　在口岸设立的国际道路运输管理机构应当依法与有关部门联合检查国际道路运输车辆，并采用现代化科技手段，
明示并列义务同案核对
-/
def check_12453068b92d_36 : Rule :=
  ⟨"在口岸设立的国际道路运输管理机构应当", "依法与有关部门联合检查国际道路运输车辆", "采用现代化科技手段"⟩
theorem rule_12453068b92d_36 (e : Evidence) :
    review check_12453068b92d_36 e = .both ↔ e.scope = .yes ∧ e.record check_12453068b92d_36.first = .yes ∧
    e.record check_12453068b92d_36.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_12453068b92d_36 e
example : tests check_12453068b92d_36 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
