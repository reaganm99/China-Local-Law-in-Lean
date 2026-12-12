import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十一条（节选）　城市道路路内停车泊位的设置，遵循总量控制、适度从紧的原则，
并列原则分项复核
-/
def check_c885bab9d078_21 : Rule :=
  ⟨"城市道路路内停车泊位的设置，", "遵循", "总量控制", "适度从紧", []⟩
theorem rule_c885bab9d078_21 (e : Evidence) :
    review check_c885bab9d078_21 e = .met ↔ confirmed check_c885bab9d078_21 e :=
  met_iff check_c885bab9d078_21 e
example : tests check_c885bab9d078_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第四条（节选）　朱子文化遗存保护，应当坚持科学规划、保护优先、加强管理、合理利用的原则，
多项原则分项复核
-/
def check_e2baa7a7ae66_4 : Rule :=
  ⟨"朱子文化遗存保护，应当", "坚持", "科学规划", "保护优先", ["加强管理", "合理利用"]⟩
theorem rule_e2baa7a7ae66_4 (e : Evidence) :
    review check_e2baa7a7ae66_4 e = .met ↔ confirmed check_e2baa7a7ae66_4 e :=
  met_iff check_e2baa7a7ae66_4 e
example : tests check_e2baa7a7ae66_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
