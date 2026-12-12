import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第五十条（节选）　市容环境卫生行政主管部门、综合行政执法部门和有关部门及其工作人员有下列情形之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）对依法应当受理的申请、投诉、举报不受理，或者不依法处理的；（二）对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的；（三）包庇、纵容违法行为的；（四）有其他玩忽职守、滥用职权或者徇私舞弊行为的。
列举情形择一核对
-/
def check_4a0e015fb313_50 : Rule := ⟨"市容环境卫生行政主管部门、综合行政执法部门和有关部门及其工作人员有", "下列情形之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分",
    "对依法应当受理的申请、投诉、举报不受理，或者不依法处理的", "对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的", ["包庇、纵容违法行为的", "有其他玩忽职守、滥用职权或者徇私舞弊行为的"], some "有其他玩忽职守、滥用职权或者徇私舞弊行为的"⟩
theorem rule_4a0e015fb313_50 (e : Evidence) :
    review check_4a0e015fb313_50 e = .triggered ↔ hit check_4a0e015fb313_50 e :=
  hit_iff check_4a0e015fb313_50 e
example : tests check_4a0e015fb313_50 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第二十一条（节选）　业主大会可以在管理规约或者议事规则中规定，业主委员会成员具有下列情形之一的，业主委员会成员职务终止，由业主委员会予以公告：（一）不再是本物业管理区域业主的；（二）以书面形式向业主大会或者业主委员会提出辞职的；（三）法律、法规规定的其他情形。
列举情形择一核对
-/
def check_2a6797460486_21 : Rule := ⟨"业主大会可以在管理规约或者议事规则中规定，业主委员会成员具有", "下列情形之一的，业主委员会成员职务终止，由业主委员会予以公告",
    "不再是本物业管理区域业主的", "以书面形式向业主大会或者业主委员会提出辞职的", ["法律、法规规定的其他情形"], some "法律、法规规定的其他情形"⟩
theorem rule_2a6797460486_21 (e : Evidence) :
    review check_2a6797460486_21 e = .triggered ↔ hit check_2a6797460486_21 e :=
  hit_iff check_2a6797460486_21 e
example : tests check_2a6797460486_21 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
