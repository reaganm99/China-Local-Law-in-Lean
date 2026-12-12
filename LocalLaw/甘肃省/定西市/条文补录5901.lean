import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第三条（节选）　城镇供热遵循政府主导、民生优先、保障安全、节能环保、优质服务的原则。
多项原则分项复核
-/
def check_f61ebcd47d51_3 : Rule :=
  ⟨"城镇供热", "遵循", "政府主导", "民生优先", ["保障安全", "节能环保", "优质服务"]⟩
theorem rule_f61ebcd47d51_3 (e : Evidence) :
    review check_f61ebcd47d51_3 e = .met ↔ confirmed check_f61ebcd47d51_3 e :=
  met_iff check_f61ebcd47d51_3 e
example : tests check_f61ebcd47d51_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第四条（节选）　马家窑遗址、辛店遗址和寺洼遗址的保护应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_d193f1f3c781_4 : Rule :=
  ⟨"马家窑遗址、辛店遗址和寺洼遗址的保护应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_d193f1f3c781_4 (e : Evidence) :
    review check_d193f1f3c781_4 e = .met ↔ confirmed check_d193f1f3c781_4 e :=
  met_iff check_d193f1f3c781_4 e
example : tests check_d193f1f3c781_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
