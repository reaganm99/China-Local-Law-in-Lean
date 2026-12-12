import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
列举情形择一核对
-/
def check_c3732a083d8c_52 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，有", "下列情况之一的，由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", [], none⟩
theorem rule_c3732a083d8c_52 (e : Evidence) :
    review check_c3732a083d8c_52 e = .triggered ↔ hit check_c3732a083d8c_52 e :=
  hit_iff check_c3732a083d8c_52 e
example : tests check_c3732a083d8c_52 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第四十一条（节选）　建筑垃圾处置的有关管理部门及其工作人员违反本条例规定，有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的申请人准予建筑垃圾处置许可的；（二）对符合法定条件的申请人不予建筑垃圾处置许可或者不在法定期限内准予许可的；（三）发现违法行为或者接到投诉举报未及时核查处理的；（四）包庇、纵容违法行为人的；（五）其他不依法履行监督管理职责的情形。
列举情形择一核对
-/
def check_331d1c6e4aec_41 : Rule := ⟨"建筑垃圾处置的有关管理部门及其工作人员违反本条例规定，有", "下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任",
    "对不符合法定条件的申请人准予建筑垃圾处置许可的", "对符合法定条件的申请人不予建筑垃圾处置许可或者不在法定期限内准予许可的", ["发现违法行为或者接到投诉举报未及时核查处理的", "包庇、纵容违法行为人的", "其他不依法履行监督管理职责的情形"], some "其他不依法履行监督管理职责的情形"⟩
theorem rule_331d1c6e4aec_41 (e : Evidence) :
    review check_331d1c6e4aec_41 e = .triggered ↔ hit check_331d1c6e4aec_41 e :=
  hit_iff check_331d1c6e4aec_41 e
example : tests check_331d1c6e4aec_41 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
