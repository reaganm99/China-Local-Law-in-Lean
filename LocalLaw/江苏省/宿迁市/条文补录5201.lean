import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第六条（节选）　户外广告设施和店招标牌管理部门，可以根据国家和省有关规定，对户外广告设施设置者进行信用管理，依法将其作出的信用承诺和履行承诺情况纳入信用记录。
两类引用要求核对
-/
def check_7efeecd3398a_6 : Rule :=
  ⟨"户外广告设施和店招标牌管理部门，可以", "根据国家和省有关规定", .national, (some .provincial), "对户外广告设施设置者进行信用管理，依法将其作出的信用承诺和履行承诺情况纳入信用记录"⟩
theorem rule_7efeecd3398a_6 (e : Evidence) :
    review check_7efeecd3398a_6 e = .conforms ↔ aligned check_7efeecd3398a_6 e :=
  aligned_iff check_7efeecd3398a_6 e
example : tests check_7efeecd3398a_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第七条（节选）　市、县（区）人民政府按照国家和省相关规定对为旅游业发展做出显著贡献的旅游经营者、旅游从业人员以及有关单位和个人给予表彰奖励。
两类引用要求核对
-/
def check_7bd1d74e24e6_7 : Rule :=
  ⟨"市、县（区）人民政府", "按照国家和省相关规定", .national, (some .provincial), "对为旅游业发展做出显著贡献的旅游经营者、旅游从业人员以及有关单位和个人给予表彰奖励"⟩
theorem rule_7bd1d74e24e6_7 (e : Evidence) :
    review check_7bd1d74e24e6_7 e = .conforms ↔ aligned check_7bd1d74e24e6_7 e :=
  aligned_iff check_7bd1d74e24e6_7 e
example : tests check_7bd1d74e24e6_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十九条（节选）　市、县（区）人民政府根据国家和省相关规定推行水权交易制度，引导酒产区地下水取水单位之间依法转让通过节水措施形成的地下水用水指标，并加强监督管理。
两类引用要求核对
-/
def check_ec398fad8ef5_19 : Rule :=
  ⟨"市、县（区）人民政府", "根据国家和省相关规定", .national, (some .provincial), "推行水权交易制度，引导酒产区地下水取水单位之间依法转让通过节水措施形成的地下水用水指标，并加强监督管理"⟩
theorem rule_ec398fad8ef5_19 (e : Evidence) :
    review check_ec398fad8ef5_19 e = .conforms ↔ aligned check_ec398fad8ef5_19 e :=
  aligned_iff check_ec398fad8ef5_19 e
example : tests check_ec398fad8ef5_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二十一条（节选）　相关主管部门根据国家规定，在酒产区地下水保护区设置地下水监测点，对地下水的水位、水量、水质等进行动态监测，并建立统一的地下水监测信息共享机制。
单类引用要求核对
-/
def check_ec398fad8ef5_21 : Rule :=
  ⟨"相关主管部门", "根据国家规定", .national, none, "在酒产区地下水保护区设置地下水监测点，对地下水的水位、水量、水质等进行动态监测，并建立统一的地下水监测信息共享机制"⟩
theorem rule_ec398fad8ef5_21 (e : Evidence) :
    review check_ec398fad8ef5_21 e = .conforms ↔ aligned check_ec398fad8ef5_21 e :=
  aligned_iff check_ec398fad8ef5_21 e
example : tests check_ec398fad8ef5_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
