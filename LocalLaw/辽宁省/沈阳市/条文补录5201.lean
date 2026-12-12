import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第八条（节选）　管理中心应当在管委会依照国家有关规定指定的银行（以下简称受委托银行）设立住房公积金专户。
单类引用要求核对
-/
def check_6ea5e7686920_8 : Rule :=
  ⟨"管理中心应当在管委会", "依照国家有关规定", .national, none, "指定的银行（以下简称受委托银行）设立住房公积金专户"⟩
theorem rule_6ea5e7686920_8 (e : Evidence) :
    review check_6ea5e7686920_8 e = .conforms ↔ aligned check_6ea5e7686920_8 e :=
  aligned_iff check_6ea5e7686920_8 e
example : tests check_6ea5e7686920_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十二条（节选）　二次供水设施移交、运行、维护和管理的具体办法由市人民政府按照国家有关规定制定。
单类引用要求核对
-/
def check_f2d8f4d6441a_22 : Rule :=
  ⟨"二次供水设施移交、运行、维护和管理的具体办法由市人民政府", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_f2d8f4d6441a_22 (e : Evidence) :
    review check_f2d8f4d6441a_22 e = .conforms ↔ aligned check_f2d8f4d6441a_22 e :=
  aligned_iff check_f2d8f4d6441a_22 e
example : tests check_f2d8f4d6441a_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第三十九条（节选）　具体办法由市人民政府按照国家有关规定制定。
单类引用要求核对
-/
def check_f2d8f4d6441a_39 : Rule :=
  ⟨"具体办法由市人民政府", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_f2d8f4d6441a_39 (e : Evidence) :
    review check_f2d8f4d6441a_39 e = .conforms ↔ aligned check_f2d8f4d6441a_39 e :=
  aligned_iff check_f2d8f4d6441a_39 e
example : tests check_f2d8f4d6441a_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第八条（节选）　建设单位在开工前，应当依法申请领取施工许可证或者申请批准开工报告，并按照国家有关规定办理工程质量监督手续，工程质量监督手续可以与施工许可证或者开工报告合并办理。
单类引用要求核对
-/
def check_62c7126ac2c4_8 : Rule :=
  ⟨"建设单位在开工前，应当依法申请领取施工许可证或者申请批准开工报告，并", "按照国家有关规定", .national, none, "办理工程质量监督手续，工程质量监督手续可以与施工许可证或者开工报告合并办理"⟩
theorem rule_62c7126ac2c4_8 (e : Evidence) :
    review check_62c7126ac2c4_8 e = .conforms ↔ aligned check_62c7126ac2c4_8 e :=
  aligned_iff check_62c7126ac2c4_8 e
example : tests check_62c7126ac2c4_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二十一条（节选）　市政工程实行质量保修制度，最低保修期限按照国家有关规定执行。
单类引用要求核对
-/
def check_62c7126ac2c4_21 : Rule :=
  ⟨"市政工程实行质量保修制度，最低保修期限", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_62c7126ac2c4_21 (e : Evidence) :
    review check_62c7126ac2c4_21 e = .conforms ↔ aligned check_62c7126ac2c4_21 e :=
  aligned_iff check_62c7126ac2c4_21 e
example : tests check_62c7126ac2c4_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二十七条（节选）　市政工程的维护、养护等质量管理工作依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_62c7126ac2c4_27 : Rule :=
  ⟨"市政工程的维护、养护等质量管理工作", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_62c7126ac2c4_27 (e : Evidence) :
    review check_62c7126ac2c4_27 e = .conforms ↔ aligned check_62c7126ac2c4_27 e :=
  aligned_iff check_62c7126ac2c4_27 e
example : tests check_62c7126ac2c4_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第十四条（节选）　建筑工程价款由发包单位和承包单位按照国家有关规定在合同中约定。
单类引用要求核对
-/
def check_8c80b917b285_14 : Rule :=
  ⟨"建筑工程价款由发包单位和承包单位", "按照国家有关规定", .national, none, "在合同中约定"⟩
theorem rule_8c80b917b285_14 (e : Evidence) :
    review check_8c80b917b285_14 e = .conforms ↔ aligned check_8c80b917b285_14 e :=
  aligned_iff check_8c80b917b285_14 e
example : tests check_8c80b917b285_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十四条（节选）　市供热管理机构根据国家有关规定对本市供热工程中使用的产品和技术，定期制定推广、限制、淘汰目录并予以公布。
单类引用要求核对
-/
def check_8bc4ec1029c8_14 : Rule :=
  ⟨"市供热管理机构", "根据国家有关规定", .national, none, "对本市供热工程中使用的产品和技术，定期制定推广、限制、淘汰目录并予以公布"⟩
theorem rule_8bc4ec1029c8_14 (e : Evidence) :
    review check_8bc4ec1029c8_14 e = .conforms ↔ aligned check_8bc4ec1029c8_14 e :=
  aligned_iff check_8bc4ec1029c8_14 e
example : tests check_8bc4ec1029c8_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十条（节选）　具备条件的民用建筑工程应当按照国家有关规定采用适合的太阳能、地热能等可再生能源技术。
单类引用要求核对
-/
def check_55810b30d087_20 : Rule :=
  ⟨"具备条件的民用建筑工程应当", "按照国家有关规定", .national, none, "采用适合的太阳能、地热能等可再生能源技术"⟩
theorem rule_55810b30d087_20 (e : Evidence) :
    review check_55810b30d087_20 e = .conforms ↔ aligned check_55810b30d087_20 e :=
  aligned_iff check_55810b30d087_20 e
example : tests check_55810b30d087_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第八条（节选）　对在气象灾害防御工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_2fdd046dfc54_8 : Rule :=
  ⟨"对在气象灾害防御工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_2fdd046dfc54_8 (e : Evidence) :
    review check_2fdd046dfc54_8 e = .conforms ↔ aligned check_2fdd046dfc54_8 e :=
  aligned_iff check_2fdd046dfc54_8 e
example : tests check_2fdd046dfc54_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十四条（节选）　向污水集中处理设施排放工业废水的，应当按照国家有关规定进行预处理，达到集中处理设施处理工艺要求后方可排放。
单类引用要求核对
-/
def check_f52b376657da_44 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", "按照国家有关规定", .national, none, "进行预处理，达到集中处理设施处理工艺要求后方可排放"⟩
theorem rule_f52b376657da_44 (e : Evidence) :
    review check_f52b376657da_44 e = .conforms ↔ aligned check_f52b376657da_44 e :=
  aligned_iff check_f52b376657da_44 e
example : tests check_f52b376657da_44 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十五条（节选）　住宅专项维修资金的补交、续交以及管理使用办法由市人民政府按照国家有关规定制定。
单类引用要求核对
-/
def check_81d0ef21968e_45 : Rule :=
  ⟨"住宅专项维修资金的补交、续交以及管理使用办法由市人民政府", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_81d0ef21968e_45 (e : Evidence) :
    review check_81d0ef21968e_45 e = .conforms ↔ aligned check_81d0ef21968e_45 e :=
  aligned_iff check_81d0ef21968e_45 e
example : tests check_81d0ef21968e_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第二十八条（节选）　邮政企业、快递企业的信息管理系统、安全监督管理系统应当按照国家有关规定与邮政管理部门的监督管理系统联网。
单类引用要求核对
-/
def check_b4208d65eeef_28 : Rule :=
  ⟨"邮政企业、快递企业的信息管理系统、安全监督管理系统应当", "按照国家有关规定", .national, none, "与邮政管理部门的监督管理系统联网"⟩
theorem rule_b4208d65eeef_28 (e : Evidence) :
    review check_b4208d65eeef_28 e = .conforms ↔ aligned check_b4208d65eeef_28 e :=
  aligned_iff check_b4208d65eeef_28 e
example : tests check_b4208d65eeef_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
