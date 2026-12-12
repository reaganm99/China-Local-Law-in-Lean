import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第七条（节选）　对在城市管理中做出显著成绩的公民、法人或者其他组织，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_f4b7ae0af577_7 : Rule :=
  ⟨"对在城市管理中做出显著成绩的公民、法人或者其他组织，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_f4b7ae0af577_7 (e : Evidence) :
    review check_f4b7ae0af577_7 e = .conforms ↔ aligned check_f4b7ae0af577_7 e :=
  aligned_iff check_f4b7ae0af577_7 e
example : tests check_f4b7ae0af577_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第九条（节选）　对在芜湖铁画保护和发展工作中做出显著贡献的组织和个人，按照国家和省有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_6c5f913967a1_9 : Rule :=
  ⟨"对在芜湖铁画保护和发展工作中做出显著贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "予以表彰、奖励"⟩
theorem rule_6c5f913967a1_9 (e : Evidence) :
    review check_6c5f913967a1_9 e = .conforms ↔ aligned check_6c5f913967a1_9 e :=
  aligned_iff check_6c5f913967a1_9 e
example : tests check_6c5f913967a1_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
