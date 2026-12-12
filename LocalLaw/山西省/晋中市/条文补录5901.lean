import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第三条（节选）　农村自建房屋建筑质量管理、服务和监督坚持规划先行、安全第一、便民利民的原则。
多项原则分项复核
-/
def check_866070201625_3 : Rule :=
  ⟨"农村自建房屋建筑质量管理、服务和监督", "坚持", "规划先行", "安全第一", ["便民利民"]⟩
theorem rule_866070201625_3 (e : Evidence) :
    review check_866070201625_3 e = .met ↔ confirmed check_866070201625_3 e :=
  met_iff check_866070201625_3 e
example : tests check_866070201625_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第四条（节选）　文明行为促进工作坚持政府主导、社会协同的原则，
并列原则分项复核
-/
def check_57b87593fd10_4 : Rule :=
  ⟨"文明行为促进工作", "坚持", "政府主导", "社会协同", []⟩
theorem rule_57b87593fd10_4 (e : Evidence) :
    review check_57b87593fd10_4 e = .met ↔ confirmed check_57b87593fd10_4 e :=
  met_iff check_57b87593fd10_4 e
example : tests check_57b87593fd10_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第三条（节选）　极端天气应对工作应当坚持以人为本、预防为主、分级负责、属地管理的原则，
多项原则分项复核
-/
def check_1c19816269e7_3 : Rule :=
  ⟨"极端天气应对工作应当", "坚持", "以人为本", "预防为主", ["分级负责", "属地管理"]⟩
theorem rule_1c19816269e7_3 (e : Evidence) :
    review check_1c19816269e7_3 e = .met ↔ confirmed check_1c19816269e7_3 e :=
  met_iff check_1c19816269e7_3 e
example : tests check_1c19816269e7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第三条（节选）　集中式饮用水水源地保护工作遵循统筹规划、保护优先、预防为主、防治结合、确保安全的原则。
多项原则分项复核
-/
def check_a0f77e9bab36_3 : Rule :=
  ⟨"集中式饮用水水源地保护工作", "遵循", "统筹规划", "保护优先", ["预防为主", "防治结合", "确保安全"]⟩
theorem rule_a0f77e9bab36_3 (e : Evidence) :
    review check_a0f77e9bab36_3 e = .met ↔ confirmed check_a0f77e9bab36_3 e :=
  met_iff check_a0f77e9bab36_3 e
example : tests check_a0f77e9bab36_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第四条（节选）　餐厨废弃物管理遵循属地管理、集中收运、专业处理的原则，
多项原则分项复核
-/
def check_ec05bfbecb8b_4 : Rule :=
  ⟨"餐厨废弃物管理", "遵循", "属地管理", "集中收运", ["专业处理"]⟩
theorem rule_ec05bfbecb8b_4 (e : Evidence) :
    review check_ec05bfbecb8b_4 e = .met ↔ confirmed check_ec05bfbecb8b_4 e :=
  met_iff check_ec05bfbecb8b_4 e
example : tests check_ec05bfbecb8b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
