import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第三条（节选）　南朝陵墓石刻保护，遵循统筹规划、科学保护、深化研究、合理利用、注重传承的原则，
多项原则分项复核
-/
def check_c90b427a2c0c_3 : Rule :=
  ⟨"南朝陵墓石刻保护，", "遵循", "统筹规划", "科学保护", ["深化研究", "合理利用", "注重传承"]⟩
theorem rule_c90b427a2c0c_3 (e : Evidence) :
    review check_c90b427a2c0c_3 e = .met ↔ confirmed check_c90b427a2c0c_3 e :=
  met_iff check_c90b427a2c0c_3 e
example : tests check_c90b427a2c0c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第三条（节选）　工业固体废物管理遵循综合利用、全程监管、损害担责的原则，
多项原则分项复核
-/
def check_422cbb0e73f5_3 : Rule :=
  ⟨"工业固体废物管理", "遵循", "综合利用", "全程监管", ["损害担责"]⟩
theorem rule_422cbb0e73f5_3 (e : Evidence) :
    review check_422cbb0e73f5_3 e = .met ↔ confirmed check_422cbb0e73f5_3 e :=
  met_iff check_422cbb0e73f5_3 e
example : tests check_422cbb0e73f5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三条（节选）　长江岸线资源保护遵循生态优先、科学规划、分区保护、集约利用的原则。
多项原则分项复核
-/
def check_6e25e1714a0c_3 : Rule :=
  ⟨"长江岸线资源保护", "遵循", "生态优先", "科学规划", ["分区保护", "集约利用"]⟩
theorem rule_6e25e1714a0c_3 (e : Evidence) :
    review check_6e25e1714a0c_3 e = .met ↔ confirmed check_6e25e1714a0c_3 e :=
  met_iff check_6e25e1714a0c_3 e
example : tests check_6e25e1714a0c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
