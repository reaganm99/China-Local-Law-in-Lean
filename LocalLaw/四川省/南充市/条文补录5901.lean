import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十一条（节选）　建筑垃圾处置坚持减量化、资源化、无害化和谁产生、谁处置的原则。
多项原则分项复核
-/
def check_421bb1e539e8_31 : Rule :=
  ⟨"建筑垃圾处置", "坚持", "减量化", "资源化", ["无害化和谁产生", "谁处置"]⟩
theorem rule_421bb1e539e8_31 (e : Evidence) :
    review check_421bb1e539e8_31 e = .met ↔ confirmed check_421bb1e539e8_31 e :=
  met_iff check_421bb1e539e8_31 e
example : tests check_421bb1e539e8_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第四条（节选）　红色资源保护传承必须坚持中国共产党的领导，坚持尊重史实、科学认定、分类保护、分级管理、合理利用、强化教育、永续传承的原则，
多项原则分项复核
-/
def check_fc50e20508c1_4 : Rule :=
  ⟨"红色资源保护传承必须坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["分类保护", "分级管理", "合理利用", "强化教育", "永续传承"]⟩
theorem rule_fc50e20508c1_4 (e : Evidence) :
    review check_fc50e20508c1_4 e = .met ↔ confirmed check_fc50e20508c1_4 e :=
  met_iff check_fc50e20508c1_4 e
example : tests check_fc50e20508c1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
