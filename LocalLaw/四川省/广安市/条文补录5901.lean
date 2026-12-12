import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第四条（节选）　红色资源保护传承必须坚持中国共产党的领导，坚持尊重史实、科学认定、分类保护、分级管理、合理利用、强化教育、永续传承的原则，
多项原则分项复核
-/
def check_f9e301db3516_4 : Rule :=
  ⟨"红色资源保护传承必须坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["分类保护", "分级管理", "合理利用", "强化教育", "永续传承"]⟩
theorem rule_f9e301db3516_4 (e : Evidence) :
    review check_f9e301db3516_4 e = .met ↔ confirmed check_f9e301db3516_4 e :=
  met_iff check_f9e301db3516_4 e
example : tests check_f9e301db3516_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第四条（节选）　西溪河岸线保护遵循科学规划、保护优先、合理利用、规范管理、绿色发展的原则。
多项原则分项复核
-/
def check_35c5acb87b53_4 : Rule :=
  ⟨"西溪河岸线保护", "遵循", "科学规划", "保护优先", ["合理利用", "规范管理", "绿色发展"]⟩
theorem rule_35c5acb87b53_4 (e : Evidence) :
    review check_35c5acb87b53_4 e = .met ↔ confirmed check_35c5acb87b53_4 e :=
  met_iff check_35c5acb87b53_4 e
example : tests check_35c5acb87b53_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
