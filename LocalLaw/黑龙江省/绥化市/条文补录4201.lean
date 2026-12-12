import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十八条（节选）　城市供水行政主管部门和其他有关行政部门及其工作人员，违反本条例规定，有下列行为之一的，由所在单位或者其他有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对具有特许经营资格的公共供水单位履行特许经营协议情况监管不力的；（二）未依法履行城市供水服务监管职责的；（三）对严重影响城市供水服务的突发性事件处置不力的；（四）其他玩忽职守、滥用职权或者徇私舞弊的行为。
列举行为择一核对
-/
def check_d8e0969f6ada_38 : Rule := ⟨"城市供水行政主管部门和其他有关行政部门及其工作人员，违反本条例规定，有", "下列行为之一的，由所在单位或者其他有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任",
    "对具有特许经营资格的公共供水单位履行特许经营协议情况监管不力的", "未依法履行城市供水服务监管职责的", ["对严重影响城市供水服务的突发性事件处置不力的", "其他玩忽职守、滥用职权或者徇私舞弊的行为"], some "其他玩忽职守、滥用职权或者徇私舞弊的行为"⟩
theorem rule_d8e0969f6ada_38 (e : Evidence) :
    review check_d8e0969f6ada_38 e = .triggered ↔ hit check_d8e0969f6ada_38 e :=
  hit_iff check_d8e0969f6ada_38 e
example : tests check_d8e0969f6ada_38 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
