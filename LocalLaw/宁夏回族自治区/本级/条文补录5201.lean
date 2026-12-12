import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七十一条（节选）　自治区人民政府建立健全生态保护补偿制度，按照国家规定明确补偿范围，合理确定补偿标准。
单类引用要求核对
-/
def check_14ccc0c73646_71 : Rule :=
  ⟨"自治区人民政府建立健全生态保护补偿制度，", "按照国家规定", .national, none, "明确补偿范围，合理确定补偿标准"⟩
theorem rule_14ccc0c73646_71 (e : Evidence) :
    review check_14ccc0c73646_71 e = .conforms ↔ aligned check_14ccc0c73646_71 e :=
  aligned_iff check_14ccc0c73646_71 e
example : tests check_14ccc0c73646_71 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十七条（节选）　具备劳动能力的最低生活保障对象就业后，家庭人均收入超过当地最低生活保障标准的，按照国家和自治区有关规定给予一定期限的渐退期。
两类引用要求核对
-/
def check_719fa6e5c2d3_17 : Rule :=
  ⟨"具备劳动能力的最低生活保障对象就业后，家庭人均收入超过当地最低生活保障标准的，", "按照国家和自治区有关规定", .national, (some .regional), "给予一定期限的渐退期"⟩
theorem rule_719fa6e5c2d3_17 (e : Evidence) :
    review check_719fa6e5c2d3_17 e = .conforms ↔ aligned check_719fa6e5c2d3_17 e :=
  aligned_iff check_719fa6e5c2d3_17 e
example : tests check_719fa6e5c2d3_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十一条（节选）　对最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象以及其他经济困难家庭中符合教育救助条件的在园幼儿、在校学生，按照国家和自治区有关规定给予相应教育救助。
两类引用要求核对
-/
def check_719fa6e5c2d3_31 : Rule :=
  ⟨"对最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象以及其他经济困难家庭中符合教育救助条件的在园幼儿、在校学生，", "按照国家和自治区有关规定", .national, (some .regional), "给予相应教育救助"⟩
theorem rule_719fa6e5c2d3_31 (e : Evidence) :
    review check_719fa6e5c2d3_31 e = .conforms ↔ aligned check_719fa6e5c2d3_31 e :=
  aligned_iff check_719fa6e5c2d3_31 e
example : tests check_719fa6e5c2d3_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十二条（节选）　普通高等教育期间的教育救助申请，由学校按照国家和自治区有关规定审核、确认。
两类引用要求核对
-/
def check_719fa6e5c2d3_32 : Rule :=
  ⟨"普通高等教育期间的教育救助申请，由学校", "按照国家和自治区有关规定", .national, (some .regional), "审核、确认"⟩
theorem rule_719fa6e5c2d3_32 (e : Evidence) :
    review check_719fa6e5c2d3_32 e = .conforms ↔ aligned check_719fa6e5c2d3_32 e :=
  aligned_iff check_719fa6e5c2d3_32 e
example : tests check_719fa6e5c2d3_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十二条（节选）　吸纳就业救助对象的用人单位，按照国家有关规定享受社会保险补贴、税收优惠、创业担保贷款等就业扶持政策。
单类引用要求核对
-/
def check_719fa6e5c2d3_42 : Rule :=
  ⟨"吸纳就业救助对象的用人单位，", "按照国家有关规定", .national, none, "享受社会保险补贴、税收优惠、创业担保贷款等就业扶持政策"⟩
theorem rule_719fa6e5c2d3_42 (e : Evidence) :
    review check_719fa6e5c2d3_42 e = .conforms ↔ aligned check_719fa6e5c2d3_42 e :=
  aligned_iff check_719fa6e5c2d3_42 e
example : tests check_719fa6e5c2d3_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
