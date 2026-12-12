import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第三十六条（节选）　市容环境卫生行政主管部门、城市管理行政执法部门和其他有关行政主管部门及其工作人员有下列情形之一的，由有权机关责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分：（一）对依法应当受理的许可申请、投诉、举报不受理，或者不依法处理的；（二）对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的；（三）包庇、纵容违法行为人的；（四）违反法定程序执法的；（五）其他玩忽职守、滥用职权、徇私舞弊的；（六）法律、法规规定的其他违法行为。
列举情形择一核对
-/
def check_a584eab4605a_36 : Rule := ⟨"市容环境卫生行政主管部门、城市管理行政执法部门和其他有关行政主管部门及其工作人员有", "下列情形之一的，由有权机关责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分",
    "对依法应当受理的许可申请、投诉、举报不受理，或者不依法处理的", "对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的", ["包庇、纵容违法行为人的", "违反法定程序执法的", "其他玩忽职守、滥用职权、徇私舞弊的", "法律、法规规定的其他违法行为"], some "法律、法规规定的其他违法行为"⟩
theorem rule_a584eab4605a_36 (e : Evidence) :
    review check_a584eab4605a_36 e = .triggered ↔ hit check_a584eab4605a_36 e :=
  hit_iff check_a584eab4605a_36 e
example : tests check_a584eab4605a_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
