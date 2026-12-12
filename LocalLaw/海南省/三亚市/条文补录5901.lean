import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第四条（节选）　乡村民宿产业发展坚持生态优先、科学规划、便利准入、依法监管、凸显特色、共享发展的原则，
多项原则分项复核
-/
def check_c97512fdbe0e_4 : Rule :=
  ⟨"乡村民宿产业发展", "坚持", "生态优先", "科学规划", ["便利准入", "依法监管", "凸显特色", "共享发展"]⟩
theorem rule_c97512fdbe0e_4 (e : Evidence) :
    review check_c97512fdbe0e_4 e = .met ↔ confirmed check_c97512fdbe0e_4 e :=
  met_iff check_c97512fdbe0e_4 e
example : tests check_c97512fdbe0e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第二条（节选）　本市文明行为促进工作应当与城市发展战略定位相契合，坚持个人自律、社会共治、奖惩结合、统筹推进的原则，
多项原则分项复核
-/
def check_0dba877a5a9f_2 : Rule :=
  ⟨"本市文明行为促进工作应当与城市发展战略定位相契合，", "坚持", "个人自律", "社会共治", ["奖惩结合", "统筹推进"]⟩
theorem rule_0dba877a5a9f_2 (e : Evidence) :
    review check_0dba877a5a9f_2 e = .met ↔ confirmed check_0dba877a5a9f_2 e :=
  met_iff check_0dba877a5a9f_2 e
example : tests check_0dba877a5a9f_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
