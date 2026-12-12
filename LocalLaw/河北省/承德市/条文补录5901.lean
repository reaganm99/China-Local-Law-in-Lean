import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，遵循政府主导、突出重点、源头治理、精准施治的原则。
多项原则分项复核
-/
def check_6aecc2db863b_3 : Rule :=
  ⟨"防治大气污染，应当以改善大气环境质量为目标，", "遵循", "政府主导", "突出重点", ["源头治理", "精准施治"]⟩
theorem rule_6aecc2db863b_3 (e : Evidence) :
    review check_6aecc2db863b_3 e = .met ↔ confirmed check_6aecc2db863b_3 e :=
  met_iff check_6aecc2db863b_3 e
example : tests check_6aecc2db863b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第三条（节选）　村容村貌管理要遵循政府主导、村民主体、规划引领、生态优先、因地制宜、突出特色的原则。
多项原则分项复核
-/
def check_463ffca66613_3 : Rule :=
  ⟨"村容村貌管理要", "遵循", "政府主导", "村民主体", ["规划引领", "生态优先", "因地制宜", "突出特色"]⟩
theorem rule_463ffca66613_3 (e : Evidence) :
    review check_463ffca66613_3 e = .met ↔ confirmed check_463ffca66613_3 e :=
  met_iff check_463ffca66613_3 e
example : tests check_463ffca66613_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十九条（节选）　农业生产废弃物处理应当坚持无害化、减量化和资源化原则，
并列原则分项复核
-/
def check_29d50d881d55_19 : Rule :=
  ⟨"农业生产废弃物处理应当", "坚持", "无害化", "减量化和资源化", []⟩
theorem rule_29d50d881d55_19 (e : Evidence) :
    review check_29d50d881d55_19 e = .met ↔ confirmed check_29d50d881d55_19 e :=
  met_iff check_29d50d881d55_19 e
example : tests check_29d50d881d55_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第三条（节选）　节水工作应当坚持和落实节水优先方针，遵循统筹规划、综合施策、因地制宜、分类指导的原则，
多项原则分项复核
-/
def check_3a026e843f07_3 : Rule :=
  ⟨"节水工作应当坚持和落实节水优先方针，", "遵循", "统筹规划", "综合施策", ["因地制宜", "分类指导"]⟩
theorem rule_3a026e843f07_3 (e : Evidence) :
    review check_3a026e843f07_3 e = .met ↔ confirmed check_3a026e843f07_3 e :=
  met_iff check_3a026e843f07_3 e
example : tests check_3a026e843f07_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
