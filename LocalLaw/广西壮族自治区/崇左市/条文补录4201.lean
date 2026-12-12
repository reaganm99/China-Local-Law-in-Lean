import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第十条（节选）　属于下列情形之一的，不需申请建筑垃圾排放许可：（一）单位零星工程、个人自建房、房屋装饰装修以及依法不需要办理施工许可证的限额以下小型工程、文物保护建筑工程；（二）市政零星工程、维修；（三）因抢险、救灾等特殊情况需要紧急施工的建筑工程。
列举情形择一核对
-/
def check_7f7b2673f39b_10 : Rule := ⟨"属于", "下列情形之一的，不需申请建筑垃圾排放许可",
    "单位零星工程、个人自建房、房屋装饰装修以及依法不需要办理施工许可证的限额以下小型工程、文物保护建筑工程", "市政零星工程、维修", ["因抢险、救灾等特殊情况需要紧急施工的建筑工程"], none⟩
theorem rule_7f7b2673f39b_10 (e : Evidence) :
    review check_7f7b2673f39b_10 e = .triggered ↔ hit check_7f7b2673f39b_10 e :=
  hit_iff check_7f7b2673f39b_10 e
example : tests check_7f7b2673f39b_10 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第三十二条（节选）　建筑垃圾处置的有关管理部门及其工作人员违反本条例规定，有下列情形之一的，由所在单位、主管部门、上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的申请人准予建筑垃圾处置许可的；（二）对符合法定条件的申请人不予建筑垃圾处置许可或者不在法定期限内准予许可的；（三）发现违法行为或者接到投诉举报未及时核查处理的；（四）包庇、纵容违法行为人的；（五）其他不依法履行监督管理职责的情形。
列举情形择一核对
-/
def check_7f7b2673f39b_32 : Rule := ⟨"建筑垃圾处置的有关管理部门及其工作人员违反本条例规定，有", "下列情形之一的，由所在单位、主管部门、上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任",
    "对不符合法定条件的申请人准予建筑垃圾处置许可的", "对符合法定条件的申请人不予建筑垃圾处置许可或者不在法定期限内准予许可的", ["发现违法行为或者接到投诉举报未及时核查处理的", "包庇、纵容违法行为人的", "其他不依法履行监督管理职责的情形"], some "其他不依法履行监督管理职责的情形"⟩
theorem rule_7f7b2673f39b_32 (e : Evidence) :
    review check_7f7b2673f39b_32 e = .triggered ↔ hit check_7f7b2673f39b_32 e :=
  hit_iff check_7f7b2673f39b_32 e
example : tests check_7f7b2673f39b_32 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文节选
第十一条（节选）　城市管理综合执法部门和其他有关行政管理部门及其工作人员在露天烧烤经营活动管理工作中有下列行为之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）对依法应当受理的投诉、举报不予受理，或者不依法查处的；（二）对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法查处的;（三）有其他玩忽职守、滥用职权或者徇私舞弊行为的。
列举行为择一核对
-/
def check_f55dc3b3a093_11 : Rule := ⟨"城市管理综合执法部门和其他有关行政管理部门及其工作人员在露天烧烤经营活动管理工作中有", "下列行为之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分",
    "对依法应当受理的投诉、举报不予受理，或者不依法查处的", "对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法查处的", ["有其他玩忽职守、滥用职权或者徇私舞弊行为的"], some "有其他玩忽职守、滥用职权或者徇私舞弊行为的"⟩
theorem rule_f55dc3b3a093_11 (e : Evidence) :
    review check_f55dc3b3a093_11 e = .triggered ↔ hit check_f55dc3b3a093_11 e :=
  hit_iff check_f55dc3b3a093_11 e
example : tests check_f55dc3b3a093_11 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
