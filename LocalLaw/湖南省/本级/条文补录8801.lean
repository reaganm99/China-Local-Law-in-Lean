import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十八条（节选）　销售农村可再生能源产品或者提供技术服务的单位和个人，应当对所销售的产品质量和所提供的技术负责，并向用户传授安全操作知识，
明示并列义务同案核对
-/
def check_3c4cde2b26c8_28 : Rule :=
  ⟨"销售农村可再生能源产品或者提供技术服务的单位和个人，应当", "对所销售的产品质量和所提供的技术负责", "向用户传授安全操作知识"⟩
theorem rule_3c4cde2b26c8_28 (e : Evidence) :
    review check_3c4cde2b26c8_28 e = .both ↔ e.scope = .yes ∧ e.record check_3c4cde2b26c8_28.first = .yes ∧
    e.record check_3c4cde2b26c8_28.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_3c4cde2b26c8_28 e
example : tests check_3c4cde2b26c8_28 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第八条（节选）　社会科学界联合会应当有计划地组织创作、出版社会科学普及作品,将社会科学普及作品纳入本级社会科学成果评奖范围,评选并向公众推荐优秀社会科学普及作品。
明示并列义务同案核对
-/
def check_2944a0f4e6bb_8 : Rule :=
  ⟨"社会科学界联合会应当", "有计划地组织创作、出版社会科学普及作品,将社会科学普及作品纳入本级社会科学成果评奖范围,评选", "向公众推荐优秀社会科学普及作品"⟩
theorem rule_2944a0f4e6bb_8 (e : Evidence) :
    review check_2944a0f4e6bb_8 e = .both ↔ e.scope = .yes ∧ e.record check_2944a0f4e6bb_8.first = .yes ∧
    e.record check_2944a0f4e6bb_8.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_2944a0f4e6bb_8 e
example : tests check_2944a0f4e6bb_8 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第二十三条（节选）　发展和改革、财政行政管理部门对需要设立或者调整的与生产和生活关系密切、影响面较大的重要收费项目和收费标准，应当采取听证等形式征求各方面的意见，并向社会公布，
明示并列义务同案核对
-/
def check_0e36a742b807_23 : Rule :=
  ⟨"发展和改革、财政行政管理部门对需要设立或者调整的与生产和生活关系密切、影响面较大的重要收费项目和收费标准，应当", "采取听证等形式征求各方面的意见", "向社会公布"⟩
theorem rule_0e36a742b807_23 (e : Evidence) :
    review check_0e36a742b807_23 e = .both ↔ e.scope = .yes ∧ e.record check_0e36a742b807_23.first = .yes ∧
    e.record check_0e36a742b807_23.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0e36a742b807_23 e
example : tests check_0e36a742b807_23 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
