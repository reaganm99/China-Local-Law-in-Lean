import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第三十条（节选）　右江流域水资源开发遵循统一规划、合理利用和有偿使用原则，
并列原则分项复核
-/
def check_61ffad8d2e7d_30 : Rule :=
  ⟨"右江流域水资源开发", "遵循", "统一规划", "合理利用和有偿使用", []⟩
theorem rule_61ffad8d2e7d_30 (e : Evidence) :
    review check_61ffad8d2e7d_30 e = .met ↔ confirmed check_61ffad8d2e7d_30 e :=
  met_iff check_61ffad8d2e7d_30 e
example : tests check_61ffad8d2e7d_30 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七十六条（节选）　常务委员会根据立法工作需要，按照专业门类健全、知识结构合理、人员规模适度的原则，
多项原则分项复核
-/
def check_a34a827487c2_76 : Rule :=
  ⟨"常务委员会根据立法工作需要，", "按照", "专业门类健全", "知识结构合理", ["人员规模适度"]⟩
theorem rule_a34a827487c2_76 (e : Evidence) :
    review check_a34a827487c2_76 e = .met ↔ confirmed check_a34a827487c2_76 e :=
  met_iff check_a34a827487c2_76 e
example : tests check_a34a827487c2_76 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
