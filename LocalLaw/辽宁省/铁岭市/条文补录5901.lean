import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三条（节选）　新能源发展应当以习近平生态文明思想为指导，坚持绿色发展理念，遵循因地制宜、统筹规划、合理布局、有序发展的原则，
多项原则分项复核
-/
def check_4799a4c8793f_3 : Rule :=
  ⟨"新能源发展应当以习近平生态文明思想为指导，坚持绿色发展理念，", "遵循", "因地制宜", "统筹规划", ["合理布局", "有序发展"]⟩
theorem rule_4799a4c8793f_3 (e : Evidence) :
    review check_4799a4c8793f_3 e = .met ↔ confirmed check_4799a4c8793f_3 e :=
  met_iff check_4799a4c8793f_3 e
example : tests check_4799a4c8793f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第三条（节选）　气象灾害防御工作应当遵循以人民为中心、科学防御、统筹规划、分级负责的原则，
多项原则分项复核
-/
def check_fb081004fcea_3 : Rule :=
  ⟨"气象灾害防御工作应当", "遵循", "以人民为中心", "科学防御", ["统筹规划", "分级负责"]⟩
theorem rule_fb081004fcea_3 (e : Evidence) :
    review check_fb081004fcea_3 e = .met ↔ confirmed check_fb081004fcea_3 e :=
  met_iff check_fb081004fcea_3 e
example : tests check_fb081004fcea_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第三条（节选）　物业管理活动应当坚持党委领导，遵循业主自治、专业服务、社区治理、政府监管的原则。
多项原则分项复核
-/
def check_834934156f6d_3 : Rule :=
  ⟨"物业管理活动应当坚持党委领导，", "遵循", "业主自治", "专业服务", ["社区治理", "政府监管"]⟩
theorem rule_834934156f6d_3 (e : Evidence) :
    review check_834934156f6d_3 e = .met ↔ confirmed check_834934156f6d_3 e :=
  met_iff check_834934156f6d_3 e
example : tests check_834934156f6d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
