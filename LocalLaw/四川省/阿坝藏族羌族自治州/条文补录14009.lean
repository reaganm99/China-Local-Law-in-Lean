import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十九条（节选）　具备开放条件的红色资源旧址、遗址、纪念设施或者场所应当按照国家有关规定，免费或者优惠向社会公众开放，开展陈列展览、展示体验、公益讲座、阅读推广、媒体宣传等传承弘扬活动。
主语或事项与履行记录
-/
def check_2f393b72f51d_39 : Rule :=
  ⟨"具备开放条件的红色资源旧址、遗址、纪念设施或者场所", .subject, "应当按照国家有关规定，免费或者优惠向社会公众开放，开展陈列展览、展示体验、公益讲座、阅读推广、媒体宣传等传承弘扬活动"⟩
theorem rule_2f393b72f51d_39 (e : Evidence) :
    review check_2f393b72f51d_39 e = .supports ↔ e.scope check_2f393b72f51d_39.lead = .yes ∧
      e.subject check_2f393b72f51d_39.lead = .yes ∧ frameMatches check_2f393b72f51d_39 e = .yes ∧ e.excepted = .no ∧
      found check_2f393b72f51d_39 e true = true ∧ found check_2f393b72f51d_39 e false = false :=
  support_iff check_2f393b72f51d_39 e
example : tests check_2f393b72f51d_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
