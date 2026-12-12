import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十一条（节选）　对符合条件的重点优抚对象、享受城市居民最低生活保障待遇和其他特困家庭等热用户按照本市有关规定给予热费补助。
单类引用要求核对
-/
def check_9320edbd03ef_41 : Rule :=
  ⟨"对符合条件的重点优抚对象、享受城市居民最低生活保障待遇和其他特困家庭等热用户", "按照本市有关规定", .municipal, none, "给予热费补助"⟩
theorem rule_9320edbd03ef_41 (e : Evidence) :
    review check_9320edbd03ef_41 e = .conforms ↔ aligned check_9320edbd03ef_41 e :=
  aligned_iff check_9320edbd03ef_41 e
example : tests check_9320edbd03ef_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第十九条（节选）　新建的居民住宅小区根据国家和本省有关规定配套建设的社区卫生服务设施应当与建设项目同步规划、同步建设、同步验收、同步交付。
两类引用要求核对
-/
def check_8dcbb980fafe_19 : Rule :=
  ⟨"新建的居民住宅小区", "根据国家和本省有关规定", .national, (some .provincial), "配套建设的社区卫生服务设施应当与建设项目同步规划、同步建设、同步验收、同步交付"⟩
theorem rule_8dcbb980fafe_19 (e : Evidence) :
    review check_8dcbb980fafe_19 e = .conforms ↔ aligned check_8dcbb980fafe_19 e :=
  aligned_iff check_8dcbb980fafe_19 e
example : tests check_8dcbb980fafe_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十二条（节选）　特定区域规划按照法律、法规的规定组织编制和报批。
两类引用要求核对
-/
def check_c9f8eb2faa87_12 : Rule :=
  ⟨"特定区域规划", "按照法律、法规的规定", .laws, (some .regulations), "组织编制和报批"⟩
theorem rule_c9f8eb2faa87_12 (e : Evidence) :
    review check_c9f8eb2faa87_12 e = .conforms ↔ aligned check_c9f8eb2faa87_12 e :=
  aligned_iff check_c9f8eb2faa87_12 e
example : tests check_c9f8eb2faa87_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二十七条（节选）　城市排水设施覆盖范围内的排水单位和个人，应当按照国家有关规定将污水排入城市排水设施。
单类引用要求核对
-/
def check_58a254635a00_27 : Rule :=
  ⟨"城市排水设施覆盖范围内的排水单位和个人，应当", "按照国家有关规定", .national, none, "将污水排入城市排水设施"⟩
theorem rule_58a254635a00_27 (e : Evidence) :
    review check_58a254635a00_27 e = .conforms ↔ aligned check_58a254635a00_27 e :=
  aligned_iff check_58a254635a00_27 e
example : tests check_58a254635a00_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十九条（节选）　本办法第二十七条、第二十八条规定以外的其他企业、事业单位的工会委员会，依照法律规定组织职工采取与企业、事业单位相适应的形式，参与企业、事业单位民主管理。
单类引用要求核对
-/
def check_43637c5b48e4_29 : Rule :=
  ⟨"本办法第二十七条、第二十八条规定以外的其他企业、事业单位的工会委员会，", "依照法律规定", .laws, none, "组织职工采取与企业、事业单位相适应的形式，参与企业、事业单位民主管理"⟩
theorem rule_43637c5b48e4_29 (e : Evidence) :
    review check_43637c5b48e4_29 e = .conforms ↔ aligned check_43637c5b48e4_29 e :=
  aligned_iff check_43637c5b48e4_29 e
example : tests check_43637c5b48e4_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第十七条（节选）　公办学校、幼儿园的用地按照国家规定实行划拨。
单类引用要求核对
-/
def check_cf6832bcf45d_17 : Rule :=
  ⟨"公办学校、幼儿园的用地", "按照国家规定", .national, none, "实行划拨"⟩
theorem rule_cf6832bcf45d_17 (e : Evidence) :
    review check_cf6832bcf45d_17 e = .conforms ↔ aligned check_cf6832bcf45d_17 e :=
  aligned_iff check_cf6832bcf45d_17 e
example : tests check_cf6832bcf45d_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十七条（节选）　各级总河长、河长的设立依照国家和本省有关规定执行。
两类引用要求核对
-/
def check_9f9076951686_37 : Rule :=
  ⟨"各级总河长、河长的设立", "依照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9f9076951686_37 (e : Evidence) :
    review check_9f9076951686_37 e = .conforms ↔ aligned check_9f9076951686_37 e :=
  aligned_iff check_9f9076951686_37 e
example : tests check_9f9076951686_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十八条（节选）　生态环境、城市管理综合执法等行政主管部门应当按照有关法律、法规规定,落实垃圾治理、污水治理和饮用水安全的监管职责。
两类引用要求核对
-/
def check_b79d3df4ead1_28 : Rule :=
  ⟨"生态环境、城市管理综合执法等行政主管部门应当", "按照有关法律、法规规定", .laws, (some .regulations), ",落实垃圾治理、污水治理和饮用水安全的监管职责"⟩
theorem rule_b79d3df4ead1_28 (e : Evidence) :
    review check_b79d3df4ead1_28 e = .conforms ↔ aligned check_b79d3df4ead1_28 e :=
  aligned_iff check_b79d3df4ead1_28 e
example : tests check_b79d3df4ead1_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
