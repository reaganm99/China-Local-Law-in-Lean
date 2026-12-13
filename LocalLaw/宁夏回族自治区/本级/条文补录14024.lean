import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十一条（节选）　县级以上人民政府抗旱防汛指挥机构用于抗旱防汛指挥和抢险救灾的车辆，按照国家和自治区有关规定，免缴过路过桥费。
两类引用要求核对
-/
def check_d4cfe08f06ad_21 : Rule :=
  ⟨"县级以上人民政府抗旱防汛指挥机构用于抗旱防汛指挥和抢险救灾的车辆，", "按照国家和自治区有关规定", .national, (some .regional), "免缴过路过桥费"⟩
theorem rule_d4cfe08f06ad_21 (e : Evidence) :
    review check_d4cfe08f06ad_21 e = .conforms ↔ aligned check_d4cfe08f06ad_21 e :=
  aligned_iff check_d4cfe08f06ad_21 e
example : tests check_d4cfe08f06ad_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十三条（节选）　自治区按照国家规定逐步建立保障公平的数据要素收益分配机制，保障数据市场化各参与方获取合理收益。
单类引用要求核对
-/
def check_a517d136b85e_23 : Rule :=
  ⟨"自治区", "按照国家规定", .national, none, "逐步建立保障公平的数据要素收益分配机制，保障数据市场化各参与方获取合理收益"⟩
theorem rule_a517d136b85e_23 (e : Evidence) :
    review check_a517d136b85e_23 e = .conforms ↔ aligned check_a517d136b85e_23 e :=
  aligned_iff check_a517d136b85e_23 e
example : tests check_a517d136b85e_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十九条（节选）　鼓励金融机构结合自治区实际情况，按照国家有关规定优化和完善金融服务模式和金融产品，为自然人、法人和非法人组织提供知识产权质押融资、保险、风险投资、证券化、信托等服务。
单类引用要求核对
-/
def check_34823ee79c50_49 : Rule :=
  ⟨"鼓励金融机构结合自治区实际情况，", "按照国家有关规定", .national, none, "优化和完善金融服务模式和金融产品，为自然人、法人和非法人组织提供知识产权质押融资、保险、风险投资、证券化、信托等服务"⟩
theorem rule_34823ee79c50_49 (e : Evidence) :
    review check_34823ee79c50_49 e = .conforms ↔ aligned check_34823ee79c50_49 e :=
  aligned_iff check_34823ee79c50_49 e
example : tests check_34823ee79c50_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
