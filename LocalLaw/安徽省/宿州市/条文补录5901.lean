import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第四条（节选）　淮海战役红色资源保护，坚持中国共产党的领导，坚持尊重史实、严格保护、规范管理、永续传承的原则，
多项原则分项复核
-/
def check_194f2de6a466_4 : Rule :=
  ⟨"淮海战役红色资源保护，坚持中国共产党的领导，", "坚持", "尊重史实", "严格保护", ["规范管理", "永续传承"]⟩
theorem rule_194f2de6a466_4 (e : Evidence) :
    review check_194f2de6a466_4 e = .met ↔ confirmed check_194f2de6a466_4 e :=
  met_iff check_194f2de6a466_4 e
example : tests check_194f2de6a466_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第三条（节选）　采石场修复坚持谁破坏谁治理、因地制宜、节约实用、绿色协调的原则。
多项原则分项复核
-/
def check_5c8d379578ef_3 : Rule :=
  ⟨"采石场修复", "坚持", "谁破坏谁治理", "因地制宜", ["节约实用", "绿色协调"]⟩
theorem rule_5c8d379578ef_3 (e : Evidence) :
    review check_5c8d379578ef_3 e = .met ↔ confirmed check_5c8d379578ef_3 e :=
  met_iff check_5c8d379578ef_3 e
example : tests check_5c8d379578ef_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
