import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三条（节选）　优化营商环境工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，以市场主体需求为导向，以深刻转变政府职能为核心，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_f5e52353b555_3 : Rule :=
  ⟨"优化营商环境工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，以市场主体需求为导向，以深刻转变政府职能为核心，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_f5e52353b555_3 (e : Evidence) :
    review check_f5e52353b555_3 e = .met ↔ confirmed check_f5e52353b555_3 e :=
  met_iff check_f5e52353b555_3 e
example : tests check_f5e52353b555_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三条（节选）　小米产业发展应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持市场主导、政府支持、品牌引领、创新驱动、融合发展、联农带农的原则，
多项原则分项复核
-/
def check_d2e50ce4c58f_3 : Rule :=
  ⟨"小米产业发展应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "市场主导", "政府支持", ["品牌引领", "创新驱动", "融合发展", "联农带农"]⟩
theorem rule_d2e50ce4c58f_3 (e : Evidence) :
    review check_d2e50ce4c58f_3 e = .met ↔ confirmed check_d2e50ce4c58f_3 e :=
  met_iff check_d2e50ce4c58f_3 e
example : tests check_d2e50ce4c58f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第七条（节选）　嘎查村民委员会按照自我管理、互相监督的原则，
并列原则分项复核
-/
def check_eb9d6bd10dd5_7 : Rule :=
  ⟨"嘎查村民委员会", "按照", "自我管理", "互相监督", []⟩
theorem rule_eb9d6bd10dd5_7 (e : Evidence) :
    review check_eb9d6bd10dd5_7 e = .met ↔ confirmed check_eb9d6bd10dd5_7 e :=
  met_iff check_eb9d6bd10dd5_7 e
example : tests check_eb9d6bd10dd5_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第三条（节选）　长城保护应当坚持中国共产党的领导，以社会主义核心价值观为引领，以铸牢中华民族共同体意识为工作主线，落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，坚持科学规划、原状保护的原则，
并列原则分项复核
-/
def check_f87695877851_3 : Rule :=
  ⟨"长城保护应当坚持中国共产党的领导，以社会主义核心价值观为引领，以铸牢中华民族共同体意识为工作主线，落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，", "坚持", "科学规划", "原状保护", []⟩
theorem rule_f87695877851_3 (e : Evidence) :
    review check_f87695877851_3 e = .met ↔ confirmed check_f87695877851_3 e :=
  met_iff check_f87695877851_3 e
example : tests check_f87695877851_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
