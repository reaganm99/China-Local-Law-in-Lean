import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十六条（节选）　企业在实施符合国家产业政策的技术改造项目中，其项目所需国产设备的部分投资，可以按照国家有关规定从新增企业所得税中部分抵免。
单类引用要求核对
-/
def check_e5b6c16f48c5_16 : Rule :=
  ⟨"企业在实施符合国家产业政策的技术改造项目中，其项目所需国产设备的部分投资，可以", "按照国家有关规定", .national, none, "从新增企业所得税中部分抵免"⟩
theorem rule_e5b6c16f48c5_16 (e : Evidence) :
    review check_e5b6c16f48c5_16 e = .conforms ↔ aligned check_e5b6c16f48c5_16 e :=
  aligned_iff check_e5b6c16f48c5_16 e
example : tests check_e5b6c16f48c5_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十八条（节选）　企业承担国家财政资金设立的科技项目而取得的收入（包括科研经费），属于技术开发而取得的收入，可以按照国家有关规定减免征收营业税。
单类引用要求核对
-/
def check_e5b6c16f48c5_18 : Rule :=
  ⟨"企业承担国家财政资金设立的科技项目而取得的收入（包括科研经费），属于技术开发而取得的收入，可以", "按照国家有关规定", .national, none, "减免征收营业税"⟩
theorem rule_e5b6c16f48c5_18 (e : Evidence) :
    review check_e5b6c16f48c5_18 e = .conforms ↔ aligned check_e5b6c16f48c5_18 e :=
  aligned_iff check_e5b6c16f48c5_18 e
example : tests check_e5b6c16f48c5_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第四十条（节选）　省人民政府城乡规划主管部门核发选址意见书的建设项目，依照法律、法规有关规定执行。
两类引用要求核对
-/
def check_67ab0d795a1d_40 : Rule :=
  ⟨"省人民政府城乡规划主管部门核发选址意见书的建设项目，", "依照法律、法规有关规定", .laws, (some .regulations), "执行"⟩
theorem rule_67ab0d795a1d_40 (e : Evidence) :
    review check_67ab0d795a1d_40 e = .conforms ↔ aligned check_67ab0d795a1d_40 e :=
  aligned_iff check_67ab0d795a1d_40 e
example : tests check_67ab0d795a1d_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第九条（节选）　对截瘫疗养院的修缮、改造等，应当坚持保持原有风貌的原则，并经市自然资源和规划部门会同市文物主管部门批准，依照有关法律法规的规定办理相关手续后，方可实施。
两类引用要求核对
-/
def check_b49eaeb42fd1_9 : Rule :=
  ⟨"对截瘫疗养院的修缮、改造等，应当坚持保持原有风貌的原则，并经市自然资源和规划部门会同市文物主管部门批准，", "依照有关法律法规的规定", .laws, (some .regulations), "办理相关手续后，方可实施"⟩
theorem rule_b49eaeb42fd1_9 (e : Evidence) :
    review check_b49eaeb42fd1_9 e = .conforms ↔ aligned check_b49eaeb42fd1_9 e :=
  aligned_iff check_b49eaeb42fd1_9 e
example : tests check_b49eaeb42fd1_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二十八条（节选）　司法机关预查封房地产，按照国家相关规定办理。
单类引用要求核对
-/
def check_988c0010ec3c_28 : Rule :=
  ⟨"司法机关预查封房地产，", "按照国家相关规定", .national, none, "办理"⟩
theorem rule_988c0010ec3c_28 (e : Evidence) :
    review check_988c0010ec3c_28 e = .conforms ↔ aligned check_988c0010ec3c_28 e :=
  aligned_iff check_988c0010ec3c_28 e
example : tests check_988c0010ec3c_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二十九条（节选）　抵押商品房在建工程的，按照国家相关规定办理。
单类引用要求核对
-/
def check_988c0010ec3c_29 : Rule :=
  ⟨"抵押商品房在建工程的，", "按照国家相关规定", .national, none, "办理"⟩
theorem rule_988c0010ec3c_29 (e : Evidence) :
    review check_988c0010ec3c_29 e = .conforms ↔ aligned check_988c0010ec3c_29 e :=
  aligned_iff check_988c0010ec3c_29 e
example : tests check_988c0010ec3c_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十三条（节选）　需要进行地震安全性评价的建设工程，按照国家和本省有关规定进行地震安全性评价，并按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防。
两类引用要求核对
-/
def check_514c960d3cd1_23 : Rule :=
  ⟨"需要进行地震安全性评价的建设工程，", "按照国家和本省有关规定", .national, (some .provincial), "进行地震安全性评价，并按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防"⟩
theorem rule_514c960d3cd1_23 (e : Evidence) :
    review check_514c960d3cd1_23 e = .conforms ↔ aligned check_514c960d3cd1_23 e :=
  aligned_iff check_514c960d3cd1_23 e
example : tests check_514c960d3cd1_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
