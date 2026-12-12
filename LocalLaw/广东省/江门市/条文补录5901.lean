import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第三条（节选）　本市与珠海市、中山市固体废物污染协同防治坚持减量化、资源化、无害化和污染担责原则，
多项原则分项复核
-/
def check_f2f44e37ceb2_3 : Rule :=
  ⟨"本市与珠海市、中山市固体废物污染协同防治", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_f2f44e37ceb2_3 (e : Evidence) :
    review check_f2f44e37ceb2_3 e = .met ↔ confirmed check_f2f44e37ceb2_3 e :=
  met_iff check_f2f44e37ceb2_3 e
example : tests check_f2f44e37ceb2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第三条（节选）　建筑外立面管理应当遵循安全、美观、环保、协调、整洁原则，
多项原则分项复核
-/
def check_46c3ea00d35f_3 : Rule :=
  ⟨"建筑外立面管理应当", "遵循", "安全", "美观", ["环保", "协调", "整洁"]⟩
theorem rule_46c3ea00d35f_3 (e : Evidence) :
    review check_46c3ea00d35f_3 e = .met ↔ confirmed check_46c3ea00d35f_3 e :=
  met_iff check_46c3ea00d35f_3 e
example : tests check_46c3ea00d35f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合，遵循以人为本、系统推进、教育优先、奖惩并举的原则，
多项原则分项复核
-/
def check_a3288ac936e8_3 : Rule :=
  ⟨"文明行为促进工作应当坚持法治和德治相结合，", "遵循", "以人为本", "系统推进", ["教育优先", "奖惩并举"]⟩
theorem rule_a3288ac936e8_3 (e : Evidence) :
    review check_a3288ac936e8_3 e = .met ↔ confirmed check_a3288ac936e8_3 e :=
  met_iff check_a3288ac936e8_3 e
example : tests check_a3288ac936e8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第三条（节选）　海丝史迹的保护，应当遵循科学规划、保护为主、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_a943fb54a33d_3 : Rule :=
  ⟨"海丝史迹的保护，应当", "遵循", "科学规划", "保护为主", ["合理利用", "加强管理"]⟩
theorem rule_a943fb54a33d_3 (e : Evidence) :
    review check_a943fb54a33d_3 e = .met ↔ confirmed check_a943fb54a33d_3 e :=
  met_iff check_a943fb54a33d_3 e
example : tests check_a943fb54a33d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
