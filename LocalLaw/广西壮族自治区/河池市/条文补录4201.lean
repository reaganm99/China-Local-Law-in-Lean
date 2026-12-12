import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第五十条（节选）　市容和环境卫生行政主管部门和其他有关职能部门及其工作人员有下列情形之一的，由所在单位或者有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对依法应当受理的许可申请、投诉、举报不受理，或者不依法处理的；（二）对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的；（三）包庇、纵容违法行为人的；（四）有其他玩忽职守、滥用职权或者徇私舞弊行为的。
列举情形择一核对
-/
def check_95c5dd905a4d_50 : Rule := ⟨"市容和环境卫生行政主管部门和其他有关职能部门及其工作人员有", "下列情形之一的，由所在单位或者有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任",
    "对依法应当受理的许可申请、投诉、举报不受理，或者不依法处理的", "对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的", ["包庇、纵容违法行为人的", "有其他玩忽职守、滥用职权或者徇私舞弊行为的"], some "有其他玩忽职守、滥用职权或者徇私舞弊行为的"⟩
theorem rule_95c5dd905a4d_50 (e : Evidence) :
    review check_95c5dd905a4d_50 e = .triggered ↔ hit check_95c5dd905a4d_50 e :=
  hit_iff check_95c5dd905a4d_50 e
example : tests check_95c5dd905a4d_50 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
