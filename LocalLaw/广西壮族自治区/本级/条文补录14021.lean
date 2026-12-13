import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十二条（节选）　对作出突出贡献的教师和教育工作者，按照国家和自治区的有关规定授予荣誉称号。
两类引用要求核对
-/
def check_dc5ccb12a94a_32 : Rule :=
  ⟨"对作出突出贡献的教师和教育工作者，", "按照国家和自治区的有关规定", .national, (some .regional), "授予荣誉称号"⟩
theorem rule_dc5ccb12a94a_32 (e : Evidence) :
    review check_dc5ccb12a94a_32 e = .conforms ↔ aligned check_dc5ccb12a94a_32 e :=
  aligned_iff check_dc5ccb12a94a_32 e
example : tests check_dc5ccb12a94a_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十二条（节选）　扶贫对象是指按照国家和自治区有关规定识别认定的贫困人口、贫困户、贫困村、贫困县。
两类引用要求核对
-/
def check_cc06983fe49c_12 : Rule :=
  ⟨"扶贫对象是指", "按照国家和自治区有关规定", .national, (some .regional), "识别认定的贫困人口、贫困户、贫困村、贫困县"⟩
theorem rule_cc06983fe49c_12 (e : Evidence) :
    review check_cc06983fe49c_12 e = .conforms ↔ aligned check_cc06983fe49c_12 e :=
  aligned_iff check_cc06983fe49c_12 e
example : tests check_cc06983fe49c_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十三条（节选）　计量检定人员必须按照国家有关规定经考核合格取得计量检定证件后，方可从事计量检定工作。
单类引用要求核对
-/
def check_0e9ac936dafa_13 : Rule :=
  ⟨"计量检定人员必须", "按照国家有关规定", .national, none, "经考核合格取得计量检定证件后，方可从事计量检定工作"⟩
theorem rule_0e9ac936dafa_13 (e : Evidence) :
    review check_0e9ac936dafa_13 e = .conforms ↔ aligned check_0e9ac936dafa_13 e :=
  aligned_iff check_0e9ac936dafa_13 e
example : tests check_0e9ac936dafa_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
