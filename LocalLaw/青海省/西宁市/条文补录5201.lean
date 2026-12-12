import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十条（节选）　资本金占项目总投资的比例按照国家规定执行。
单类引用要求核对
-/
def check_9fb75a0608cc_10 : Rule :=
  ⟨"资本金占项目总投资的比例", "按照国家规定", .national, none, "执行"⟩
theorem rule_9fb75a0608cc_10 (e : Evidence) :
    review check_9fb75a0608cc_10 e = .conforms ↔ aligned check_9fb75a0608cc_10 e :=
  aligned_iff check_9fb75a0608cc_10 e
example : tests check_9fb75a0608cc_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十八条（节选）　从事技术经纪、专利代理和科技评估的人员，应当按照国家有关规定取得相应执业资格后，方可从业。
单类引用要求核对
-/
def check_c66e1fa99fdb_18 : Rule :=
  ⟨"从事技术经纪、专利代理和科技评估的人员，应当", "按照国家有关规定", .national, none, "取得相应执业资格后，方可从业"⟩
theorem rule_c66e1fa99fdb_18 (e : Evidence) :
    review check_c66e1fa99fdb_18 e = .conforms ↔ aligned check_c66e1fa99fdb_18 e :=
  aligned_iff check_c66e1fa99fdb_18 e
example : tests check_c66e1fa99fdb_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第九条（节选）　市、县（区）人民政府按照国家有关规定实行强制性用水定额管理制度。
单类引用要求核对
-/
def check_10aa276102e6_9 : Rule :=
  ⟨"市、县（区）人民政府", "按照国家有关规定", .national, none, "实行强制性用水定额管理制度"⟩
theorem rule_10aa276102e6_9 (e : Evidence) :
    review check_10aa276102e6_9 e = .conforms ↔ aligned check_10aa276102e6_9 e :=
  aligned_iff check_10aa276102e6_9 e
example : tests check_10aa276102e6_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第二十二条（节选）　市、县（区）人民政府鼓励地区间、行业间、取用水户间按照国家有关规定进行水权交易。
单类引用要求核对
-/
def check_10aa276102e6_22 : Rule :=
  ⟨"市、县（区）人民政府鼓励地区间、行业间、取用水户间", "按照国家有关规定", .national, none, "进行水权交易"⟩
theorem rule_10aa276102e6_22 (e : Evidence) :
    review check_10aa276102e6_22 e = .conforms ↔ aligned check_10aa276102e6_22 e :=
  aligned_iff check_10aa276102e6_22 e
example : tests check_10aa276102e6_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
