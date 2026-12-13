import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十六条（节选）　堤防上已修建的涵闸、泵站和埋设的穿堤管道、缆线等建筑物及设施，县级以上人民政府水行政主管部门应当定期检查，
履行时间限定核对
-/
def check_01dab53e3469_26 : Rule :=
  ⟨"堤防上已修建的涵闸、泵站和埋设的穿堤管道、缆线等建筑物及设施，县级以上人民政府水行政主管部门应当", "检查", .periodic, none⟩
theorem rule_01dab53e3469_26 (e : Evidence) :
    review check_01dab53e3469_26 e = .met ↔ fulfilled check_01dab53e3469_26 e :=
  met_iff check_01dab53e3469_26 e
example : tests check_01dab53e3469_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十七条（节选）　从事接触直接入口食品工作的食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营人员应当每年进行健康检查，
履行时间限定核对
-/
def check_3ca79ad0afe8_17 : Rule :=
  ⟨"从事接触直接入口食品工作的食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营人员应当", "进行健康检查", .annual, none⟩
theorem rule_3ca79ad0afe8_17 (e : Evidence) :
    review check_3ca79ad0afe8_17 e = .met ↔ fulfilled check_3ca79ad0afe8_17 e :=
  met_iff check_3ca79ad0afe8_17 e
example : tests check_3ca79ad0afe8_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
