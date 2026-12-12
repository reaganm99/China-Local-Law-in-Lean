import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第三条（节选）　文化和旅游融合发展工作应当彰显玉林岭南文化特色，发挥城市品牌效应，坚持以文塑旅、以旅彰文、全域促进、共建共享的原则，
多项原则分项复核
-/
def check_7fd1e2458ee1_3 : Rule :=
  ⟨"文化和旅游融合发展工作应当彰显玉林岭南文化特色，发挥城市品牌效应，", "坚持", "以文塑旅", "以旅彰文", ["全域促进", "共建共享"]⟩
theorem rule_7fd1e2458ee1_3 (e : Evidence) :
    review check_7fd1e2458ee1_3 e = .met ↔ confirmed check_7fd1e2458ee1_3 e :=
  met_iff check_7fd1e2458ee1_3 e
example : tests check_7fd1e2458ee1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第三条（节选）　绩效管理应当坚持党的领导，遵循聚焦发展、科学规范、公开公正、注重实绩、奖惩并举、提能增效的原则。
多项原则分项复核
-/
def check_9e157b928472_3 : Rule :=
  ⟨"绩效管理应当坚持党的领导，", "遵循", "聚焦发展", "科学规范", ["公开公正", "注重实绩", "奖惩并举", "提能增效"]⟩
theorem rule_9e157b928472_3 (e : Evidence) :
    review check_9e157b928472_3 e = .met ↔ confirmed check_9e157b928472_3 e :=
  met_iff check_9e157b928472_3 e
example : tests check_9e157b928472_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
