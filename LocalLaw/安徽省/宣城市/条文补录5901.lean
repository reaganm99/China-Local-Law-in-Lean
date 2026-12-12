import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第四条（节选）　风景区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_44669932dc69_4 : Rule :=
  ⟨"风景区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_44669932dc69_4 (e : Evidence) :
    review check_44669932dc69_4 e = .met ↔ confirmed check_44669932dc69_4 e :=
  met_iff check_44669932dc69_4 e
example : tests check_44669932dc69_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第四条（节选）　民宿促进坚持生态优先、以人为本、融合发展、规范有序的原则，
多项原则分项复核
-/
def check_ceaa559ef4f6_4 : Rule :=
  ⟨"民宿促进", "坚持", "生态优先", "以人为本", ["融合发展", "规范有序"]⟩
theorem rule_ceaa559ef4f6_4 (e : Evidence) :
    review check_ceaa559ef4f6_4 e = .met ↔ confirmed check_ceaa559ef4f6_4 e :=
  met_iff check_ceaa559ef4f6_4 e
example : tests check_ceaa559ef4f6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二十条（节选）　灌区用水按照统一调度、分级管理的原则，
并列原则分项复核
-/
def check_0ce4f9a2b610_20 : Rule :=
  ⟨"灌区用水", "按照", "统一调度", "分级管理", []⟩
theorem rule_0ce4f9a2b610_20 (e : Evidence) :
    review check_0ce4f9a2b610_20 e = .met ↔ confirmed check_0ce4f9a2b610_20 e :=
  met_iff check_0ce4f9a2b610_20 e
example : tests check_0ce4f9a2b610_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
