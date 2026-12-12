import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第三十八条（节选）　国家机关工作人员在涑水河流域生态修复与保护中违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予行政处分；情节严重，构成犯罪的，依法追究刑事责任：（一）不执行水量配置和调度计划、指令的；（二）不执行流域关井压采实施方案的；（三）违反规定审批开发建设项目的；（四）其他滥用职权、玩忽职守、徇私舞弊的。
列举情形择一核对
-/
def check_9e1b5bf1216a_38 : Rule := ⟨"国家机关工作人员在涑水河流域生态修复与保护中违反本条例规定，有", "下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予行政处分；情节严重，构成犯罪的，依法追究刑事责任",
    "不执行水量配置和调度计划、指令的", "不执行流域关井压采实施方案的", ["违反规定审批开发建设项目的", "其他滥用职权、玩忽职守、徇私舞弊的"], some "其他滥用职权、玩忽职守、徇私舞弊的"⟩
theorem rule_9e1b5bf1216a_38 (e : Evidence) :
    review check_9e1b5bf1216a_38 e = .triggered ↔ hit check_9e1b5bf1216a_38 e :=
  hit_iff check_9e1b5bf1216a_38 e
example : tests check_9e1b5bf1216a_38 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
