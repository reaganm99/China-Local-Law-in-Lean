import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第五条（节选）　仰韶文化遗址的保护应当坚持保护第一、加强管理、挖掘价值、有效利用、让文物活起来的原则，
多项原则分项复核
-/
def check_249386732b22_5 : Rule :=
  ⟨"仰韶文化遗址的保护应当", "坚持", "保护第一", "加强管理", ["挖掘价值", "有效利用", "让文物活起来"]⟩
theorem rule_249386732b22_5 (e : Evidence) :
    review check_249386732b22_5 e = .met ↔ confirmed check_249386732b22_5 e :=
  met_iff check_249386732b22_5 e
example : tests check_249386732b22_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第四条（节选）　古树名木保护管理工作坚持中国共产党的领导，坚持保护第一、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_14725648f1b8_4 : Rule :=
  ⟨"古树名木保护管理工作坚持中国共产党的领导，", "坚持", "保护第一", "合理利用", ["分级管理"]⟩
theorem rule_14725648f1b8_4 (e : Evidence) :
    review check_14725648f1b8_4 e = .met ↔ confirmed check_14725648f1b8_4 e :=
  met_iff check_14725648f1b8_4 e
example : tests check_14725648f1b8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第四条（节选）　红色资源保护利用实行党委领导、政府负责、部门协同、社会参与的工作机制，坚持尊重史实、科学认定、依法保护、合理利用的原则，
多项原则分项复核
-/
def check_481235dcac19_4 : Rule :=
  ⟨"红色资源保护利用实行党委领导、政府负责、部门协同、社会参与的工作机制，", "坚持", "尊重史实", "科学认定", ["依法保护", "合理利用"]⟩
theorem rule_481235dcac19_4 (e : Evidence) :
    review check_481235dcac19_4 e = .met ↔ confirmed check_481235dcac19_4 e :=
  met_iff check_481235dcac19_4 e
example : tests check_481235dcac19_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
