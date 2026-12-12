import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第八条（节选）　市容市貌管理执法应当遵循以人为本、依法治理、源头治理、权责一致、协调创新的原则，
多项原则分项复核
-/
def check_acb4bdf41d93_8 : Rule :=
  ⟨"市容市貌管理执法应当", "遵循", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_acb4bdf41d93_8 (e : Evidence) :
    review check_acb4bdf41d93_8 e = .met ↔ confirmed check_acb4bdf41d93_8 e :=
  met_iff check_acb4bdf41d93_8 e
example : tests check_acb4bdf41d93_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十条（节选）　市、县（市、区）人民政府按照属地管理、分级负责、责权分明、全面覆盖的原则，
多项原则分项复核
-/
def check_9baf11b4df71_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "按照", "属地管理", "分级负责", ["责权分明", "全面覆盖"]⟩
theorem rule_9baf11b4df71_10 (e : Evidence) :
    review check_9baf11b4df71_10 e = .met ↔ confirmed check_9baf11b4df71_10 e :=
  met_iff check_9baf11b4df71_10 e
example : tests check_9baf11b4df71_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十四条（节选）　革命旧址的利用，应当遵守法律法规，彰显文物价值，在确保文物安全的前提下，坚持社会效益优先、合理适度的原则。
并列原则分项复核
-/
def check_424ec1f04578_34 : Rule :=
  ⟨"革命旧址的利用，应当遵守法律法规，彰显文物价值，在确保文物安全的前提下，", "坚持", "社会效益优先", "合理适度", []⟩
theorem rule_424ec1f04578_34 (e : Evidence) :
    review check_424ec1f04578_34 e = .met ↔ confirmed check_424ec1f04578_34 e :=
  met_iff check_424ec1f04578_34 e
example : tests check_424ec1f04578_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三条（节选）　延河流域水污染防治遵循预防为主、防治结合、保护优先、科学利用、综合治理、损害担责原则，
多项原则分项复核
-/
def check_58458c5574c3_3 : Rule :=
  ⟨"延河流域水污染防治", "遵循", "预防为主", "防治结合", ["保护优先", "科学利用", "综合治理", "损害担责"]⟩
theorem rule_58458c5574c3_3 (e : Evidence) :
    review check_58458c5574c3_3 e = .met ↔ confirmed check_58458c5574c3_3 e :=
  met_iff check_58458c5574c3_3 e
example : tests check_58458c5574c3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
