import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二条（节选）　大走廊的范围包括紫金港科技城、未来科技城、青山湖科技城和西湖区、余杭区、临安区其他相关区域，具体范围按照省、市有关规定确定。
两类引用要求核对
-/
def check_22c08332ab1d_2 : Rule :=
  ⟨"大走廊的范围包括紫金港科技城、未来科技城、青山湖科技城和西湖区、余杭区、临安区其他相关区域，具体范围", "按照省、市有关规定", .provincial, (some .municipal), "确定"⟩
theorem rule_22c08332ab1d_2 (e : Evidence) :
    review check_22c08332ab1d_2 e = .conforms ↔ aligned check_22c08332ab1d_2 e :=
  aligned_iff check_22c08332ab1d_2 e
example : tests check_22c08332ab1d_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第四条（节选）　城乡规划和建设应当尊重城乡历史和城乡文化，保护历史文化遗产和传统风貌，按照有关法律、法规的规定实施历史文化名城、名镇、名村保护，做好受保护历史文化遗产的维护和使用工作。
两类引用要求核对
-/
def check_6e1d1f706004_4 : Rule :=
  ⟨"城乡规划和建设应当尊重城乡历史和城乡文化，保护历史文化遗产和传统风貌，", "按照有关法律、法规的规定", .laws, (some .regulations), "实施历史文化名城、名镇、名村保护，做好受保护历史文化遗产的维护和使用工作"⟩
theorem rule_6e1d1f706004_4 (e : Evidence) :
    review check_6e1d1f706004_4 e = .conforms ↔ aligned check_6e1d1f706004_4 e :=
  aligned_iff check_6e1d1f706004_4 e
example : tests check_6e1d1f706004_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三条（节选）　用水单位直接从江河、湖泊取水的，按照国家有关规定办理。
单类引用要求核对
-/
def check_0d59ff57251f_3 : Rule :=
  ⟨"用水单位直接从江河、湖泊取水的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_0d59ff57251f_3 (e : Evidence) :
    review check_0d59ff57251f_3 e = .conforms ↔ aligned check_0d59ff57251f_3 e :=
  aligned_iff check_0d59ff57251f_3 e
example : tests check_0d59ff57251f_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十一条（节选）　饮用水源保护区的划定，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_0d59ff57251f_11 : Rule :=
  ⟨"饮用水源保护区的划定，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_0d59ff57251f_11 (e : Evidence) :
    review check_0d59ff57251f_11 e = .conforms ↔ aligned check_0d59ff57251f_11 e :=
  aligned_iff check_0d59ff57251f_11 e
example : tests check_0d59ff57251f_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十条（节选）　大运河遗产区、缓冲区内的文物保护单位、文物保护点、历史建筑、历史文化街区内建筑的使用人或者所有权人应当依照有关法律法规的规定履行保护义务，做好文物或者建筑的日常维护、修缮工作。
两类引用要求核对
-/
def check_51c721a75d5f_20 : Rule :=
  ⟨"大运河遗产区、缓冲区内的文物保护单位、文物保护点、历史建筑、历史文化街区内建筑的使用人或者所有权人应当", "依照有关法律法规的规定", .laws, (some .regulations), "履行保护义务，做好文物或者建筑的日常维护、修缮工作"⟩
theorem rule_51c721a75d5f_20 (e : Evidence) :
    review check_51c721a75d5f_20 e = .conforms ↔ aligned check_51c721a75d5f_20 e :=
  aligned_iff check_51c721a75d5f_20 e
example : tests check_51c721a75d5f_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第二条（节选）　古城墙保护范围、建设控制地带和环境控制区内涉及历史文化名镇以及历史建筑、传统风貌建筑的保护和管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_310a62bb0129_2 : Rule :=
  ⟨"古城墙保护范围、建设控制地带和环境控制区内涉及历史文化名镇以及历史建筑、传统风貌建筑的保护和管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_310a62bb0129_2 (e : Evidence) :
    review check_310a62bb0129_2 e = .conforms ↔ aligned check_310a62bb0129_2 e :=
  aligned_iff check_310a62bb0129_2 e
example : tests check_310a62bb0129_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第三十七条（节选）　建筑垃圾处理按照省有关规定实行电子转移联单管理制度。
单类引用要求核对
-/
def check_e93747391600_37 : Rule :=
  ⟨"建筑垃圾处理", "按照省有关规定", .provincial, none, "实行电子转移联单管理制度"⟩
theorem rule_e93747391600_37 (e : Evidence) :
    review check_e93747391600_37 e = .conforms ↔ aligned check_e93747391600_37 e :=
  aligned_iff check_e93747391600_37 e
example : tests check_e93747391600_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第七条（节选）　从事机动车驾驶员培训业务的条件和备案程序按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_fd259e612740_7 : Rule :=
  ⟨"从事机动车驾驶员培训业务的条件和备案程序", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_fd259e612740_7 (e : Evidence) :
    review check_fd259e612740_7 e = .conforms ↔ aligned check_fd259e612740_7 e :=
  aligned_iff check_fd259e612740_7 e
example : tests check_fd259e612740_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当根据国家有关规定探索河湖生态价值转换机制，推动河湖生态优势与发展优势相互转化，实现河湖保护治理与合理利用良性循环。
单类引用要求核对
-/
def check_71edcb100373_33 : Rule :=
  ⟨"市和区、县（市）人民政府应当", "根据国家有关规定", .national, none, "探索河湖生态价值转换机制，推动河湖生态优势与发展优势相互转化，实现河湖保护治理与合理利用良性循环"⟩
theorem rule_71edcb100373_33 (e : Evidence) :
    review check_71edcb100373_33 e = .conforms ↔ aligned check_71edcb100373_33 e :=
  aligned_iff check_71edcb100373_33 e
example : tests check_71edcb100373_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第二十七条（节选）　外国人、无国籍人和香港、澳门特别行政区居民、台湾地区居民等人员的居住登记，按照国家有关规定执行。
单类引用要求核对
-/
def check_d2bfdacd0b66_27 : Rule :=
  ⟨"外国人、无国籍人和香港、澳门特别行政区居民、台湾地区居民等人员的居住登记，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_d2bfdacd0b66_27 (e : Evidence) :
    review check_d2bfdacd0b66_27 e = .conforms ↔ aligned check_d2bfdacd0b66_27 e :=
  aligned_iff check_d2bfdacd0b66_27 e
example : tests check_d2bfdacd0b66_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十条（节选）　饮用水水源保护区的划定、调整和饮用水水源的保护，按照国家有关规定执行。
单类引用要求核对
-/
def check_12a0eb08ee46_10 : Rule :=
  ⟨"饮用水水源保护区的划定、调整和饮用水水源的保护，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_12a0eb08ee46_10 (e : Evidence) :
    review check_12a0eb08ee46_10 e = .conforms ↔ aligned check_12a0eb08ee46_10 e :=
  aligned_iff check_12a0eb08ee46_10 e
example : tests check_12a0eb08ee46_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第二十七条（节选）　知识产权主管部门和其他有关部门、司法机关按照省有关规定落实技术调查官制度，聘任、管理本单位的知识产权技术调查官，并建立保障机制。
单类引用要求核对
-/
def check_4b9eec68d12d_27 : Rule :=
  ⟨"知识产权主管部门和其他有关部门、司法机关", "按照省有关规定", .provincial, none, "落实技术调查官制度，聘任、管理本单位的知识产权技术调查官，并建立保障机制"⟩
theorem rule_4b9eec68d12d_27 (e : Evidence) :
    review check_4b9eec68d12d_27 e = .conforms ↔ aligned check_4b9eec68d12d_27 e :=
  aligned_iff check_4b9eec68d12d_27 e
example : tests check_4b9eec68d12d_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十四条（节选）　法律、法规规定由其他部门处罚的，按照法律、法规的规定执行。
两类引用要求核对
-/
def check_c7039608f55f_64 : Rule :=
  ⟨"法律、法规规定由其他部门处罚的，", "按照法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c7039608f55f_64 (e : Evidence) :
    review check_c7039608f55f_64 e = .conforms ↔ aligned check_c7039608f55f_64 e :=
  aligned_iff check_c7039608f55f_64 e
example : tests check_c7039608f55f_64 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第八条（节选）　钱塘新区内的经济功能区按照国家和省有关规定，依法享有相关政策。
两类引用要求核对
-/
def check_00a0a3d1088b_8 : Rule :=
  ⟨"钱塘新区内的经济功能区", "按照国家和省有关规定", .national, (some .provincial), "依法享有相关政策"⟩
theorem rule_00a0a3d1088b_8 (e : Evidence) :
    review check_00a0a3d1088b_8 e = .conforms ↔ aligned check_00a0a3d1088b_8 e :=
  aligned_iff check_00a0a3d1088b_8 e
example : tests check_00a0a3d1088b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
