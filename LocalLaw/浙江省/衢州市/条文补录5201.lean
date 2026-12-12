import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第九条（节选）　对在南孔文化保护、研究、宣传、转化等工作中做出突出贡献的单位和个人，按照国家和省有关规定给予褒扬激励。
两类引用要求核对
-/
def check_a7216d840af1_9 : Rule :=
  ⟨"对在南孔文化保护、研究、宣传、转化等工作中做出突出贡献的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予褒扬激励"⟩
theorem rule_a7216d840af1_9 (e : Evidence) :
    review check_a7216d840af1_9 e = .conforms ↔ aligned check_a7216d840af1_9 e :=
  aligned_iff check_a7216d840af1_9 e
example : tests check_a7216d840af1_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二十九条（节选）　市辖区内普通住宅前期物业服务费按照省有关规定实行政府指导价。
单类引用要求核对
-/
def check_40bd46e35bce_29 : Rule :=
  ⟨"市辖区内普通住宅前期物业服务费", "按照省有关规定", .provincial, none, "实行政府指导价"⟩
theorem rule_40bd46e35bce_29 (e : Evidence) :
    review check_40bd46e35bce_29 e = .conforms ↔ aligned check_40bd46e35bce_29 e :=
  aligned_iff check_40bd46e35bce_29 e
example : tests check_40bd46e35bce_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十二条（节选）　各级人民政府及有关部门、基层组织、企业事业单位、社会团体应当按照国家和省有关规定依法落实重大决策社会风险评估制度，在决策前进行社会风险评估，根据评估结果制定社会风险防范措施和处置预案。
两类引用要求核对
-/
def check_f84fb5fab109_12 : Rule :=
  ⟨"各级人民政府及有关部门、基层组织、企业事业单位、社会团体应当", "按照国家和省有关规定", .national, (some .provincial), "依法落实重大决策社会风险评估制度，在决策前进行社会风险评估，根据评估结果制定社会风险防范措施和处置预案"⟩
theorem rule_f84fb5fab109_12 (e : Evidence) :
    review check_f84fb5fab109_12 e = .conforms ↔ aligned check_f84fb5fab109_12 e :=
  aligned_iff check_f84fb5fab109_12 e
example : tests check_f84fb5fab109_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
