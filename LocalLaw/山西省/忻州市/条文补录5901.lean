import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第三条（节选）　佛光寺文化景观保护应当坚持科学规划、保护为主、合理利用、依法管理的原则，
多项原则分项复核
-/
def check_77e73790b1e4_3 : Rule :=
  ⟨"佛光寺文化景观保护应当", "坚持", "科学规划", "保护为主", ["合理利用", "依法管理"]⟩
theorem rule_77e73790b1e4_3 (e : Evidence) :
    review check_77e73790b1e4_3 e = .met ↔ confirmed check_77e73790b1e4_3 e :=
  met_iff check_77e73790b1e4_3 e
example : tests check_77e73790b1e4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第四条（节选）　机动车停车管理坚持政府主导、科学规划、依法管理、便民利民的基本原则，
多项原则分项复核
-/
def check_e15bc0ea569d_4 : Rule :=
  ⟨"机动车停车管理", "坚持", "政府主导", "科学规划", ["依法管理", "便民利民的基本"]⟩
theorem rule_e15bc0ea569d_4 (e : Evidence) :
    review check_e15bc0ea569d_4 e = .met ↔ confirmed check_e15bc0ea569d_4 e :=
  met_iff check_e15bc0ea569d_4 e
example : tests check_e15bc0ea569d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第三条（节选）　杂粮产业发展遵循规模化种植、标准化生产、商品化流通的原则，
多项原则分项复核
-/
def check_b000d7eace51_3 : Rule :=
  ⟨"杂粮产业发展", "遵循", "规模化种植", "标准化生产", ["商品化流通"]⟩
theorem rule_b000d7eace51_3 (e : Evidence) :
    review check_b000d7eace51_3 e = .met ↔ confirmed check_b000d7eace51_3 e :=
  met_iff check_b000d7eace51_3 e
example : tests check_b000d7eace51_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第三条（节选）　法兰产业发展遵循政策引导、创新驱动、统筹推进、集聚发展的原则。
多项原则分项复核
-/
def check_30a8bf37de5d_3 : Rule :=
  ⟨"法兰产业发展", "遵循", "政策引导", "创新驱动", ["统筹推进", "集聚发展"]⟩
theorem rule_30a8bf37de5d_3 (e : Evidence) :
    review check_30a8bf37de5d_3 e = .met ↔ confirmed check_30a8bf37de5d_3 e :=
  met_iff check_30a8bf37de5d_3 e
example : tests check_30a8bf37de5d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第四条（节选）　长城保护应当贯彻文物工作方针，坚持属地负责、分段管理、原状保护、合理利用的原则。
多项原则分项复核
-/
def check_b2f38f12b7e2_4 : Rule :=
  ⟨"长城保护应当贯彻文物工作方针，", "坚持", "属地负责", "分段管理", ["原状保护", "合理利用"]⟩
theorem rule_b2f38f12b7e2_4 (e : Evidence) :
    review check_b2f38f12b7e2_4 e = .met ↔ confirmed check_b2f38f12b7e2_4 e :=
  met_iff check_b2f38f12b7e2_4 e
example : tests check_b2f38f12b7e2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
