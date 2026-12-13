import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第三条（节选）　本条例所称科技成果转化，是指为提高生产力水平而对科学研究与技术开发所产生的具有实用价值和市场前景的科技成果进行的后续试验、开发、应用、推广直至形成新产品、新工艺、新材料，发展新产业等活动。
本法规术语与完整定义的双向比对
-/
def check_a891e7501187_3 : Rule :=
  ⟨"科技成果转化", "为提高生产力水平而对科学研究与技术开发所产生的具有实用价值和市场前景的科技成果进行的后续试验、开发、应用、推广直至形成新产品、新工艺、新材料，发展新产业等活动"⟩
theorem rule_a891e7501187_3 (e : Review) :
    assess check_a891e7501187_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a891e7501187_3.term = .yes ∧
      ((e.description check_a891e7501187_3.meaning = .yes ∧ e.usage check_a891e7501187_3.term = .no) ∨
       (e.description check_a891e7501187_3.meaning = .no ∧ e.usage check_a891e7501187_3.term = .yes)) :=
  conflict_iff check_a891e7501187_3 e
example : tests check_a891e7501187_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第四十四条（节选）　本条例所称配套设施，是指由开发建设单位按照规划许可和开发建设方案，在项目范围内为满足本项目购房人基本生活所需而配建的给排水、供电、供气、通信、宽带、有线电视、小区道路、垃圾收集和绿化、小区物业管理用房、社区管理用房等基本生活配套设施和开发建设单位为提高项目品质配建的其他配套设施。
本法规术语与完整定义的双向比对
-/
def check_3f74a22250d8_44 : Rule :=
  ⟨"配套设施", "由开发建设单位按照规划许可和开发建设方案，在项目范围内为满足本项目购房人基本生活所需而配建的给排水、供电、供气、通信、宽带、有线电视、小区道路、垃圾收集和绿化、小区物业管理用房、社区管理用房等基本生活配套设施和开发建设单位为提高项目品质配建的其他配套设施"⟩
theorem rule_3f74a22250d8_44 (e : Review) :
    assess check_3f74a22250d8_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f74a22250d8_44.term = .yes ∧
      ((e.description check_3f74a22250d8_44.meaning = .yes ∧ e.usage check_3f74a22250d8_44.term = .no) ∨
       (e.description check_3f74a22250d8_44.meaning = .no ∧ e.usage check_3f74a22250d8_44.term = .yes)) :=
  conflict_iff check_3f74a22250d8_44 e
example : tests check_3f74a22250d8_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第二条（节选）　本办法所称民族自治地方是指石柱土家族自治县、秀山土家族苗族自治县、酉阳土家族苗族自治县、彭水苗族土家族自治县。
本法规术语与完整定义的双向比对
-/
def check_637354c87c7d_2 : Rule :=
  ⟨"民族自治地方", "石柱土家族自治县、秀山土家族苗族自治县、酉阳土家族苗族自治县、彭水苗族土家族自治县"⟩
theorem rule_637354c87c7d_2 (e : Review) :
    assess check_637354c87c7d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_637354c87c7d_2.term = .yes ∧
      ((e.description check_637354c87c7d_2.meaning = .yes ∧ e.usage check_637354c87c7d_2.term = .no) ∨
       (e.description check_637354c87c7d_2.meaning = .no ∧ e.usage check_637354c87c7d_2.term = .yes)) :=
  conflict_iff check_637354c87c7d_2 e
example : tests check_637354c87c7d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三条（节选）　本条例所称家庭教育，是指父母或者其他监护人对未成年子女的教育和影响。
本法规术语与完整定义的双向比对
-/
def check_c88e19429304_3 : Rule :=
  ⟨"家庭教育", "父母或者其他监护人对未成年子女的教育和影响"⟩
theorem rule_c88e19429304_3 (e : Review) :
    assess check_c88e19429304_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c88e19429304_3.term = .yes ∧
      ((e.description check_c88e19429304_3.meaning = .yes ∧ e.usage check_c88e19429304_3.term = .no) ∨
       (e.description check_c88e19429304_3.meaning = .no ∧ e.usage check_c88e19429304_3.term = .yes)) :=
  conflict_iff check_c88e19429304_3 e
example : tests check_c88e19429304_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二条（节选）　本条例所称技术市场是指技术贸易当事人为促进技术商品流通所进行的技术开发、技术转让、技术咨询、技术服务、技术入股等活动。
本法规术语与完整定义的双向比对
-/
def check_a3e27370ee86_2 : Rule :=
  ⟨"技术市场", "技术贸易当事人为促进技术商品流通所进行的技术开发、技术转让、技术咨询、技术服务、技术入股等活动"⟩
theorem rule_a3e27370ee86_2 (e : Review) :
    assess check_a3e27370ee86_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a3e27370ee86_2.term = .yes ∧
      ((e.description check_a3e27370ee86_2.meaning = .yes ∧ e.usage check_a3e27370ee86_2.term = .no) ∨
       (e.description check_a3e27370ee86_2.meaning = .no ∧ e.usage check_a3e27370ee86_2.term = .yes)) :=
  conflict_iff check_a3e27370ee86_2 e
example : tests check_a3e27370ee86_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十八条（节选）　本条例所称的技术贸易组织，是指以促进技术成果商品化为目的而依法设立的技术开发、技术转让、技术咨询、技术服务机构等法人组织。
本法规术语与完整定义的双向比对
-/
def check_a3e27370ee86_18 : Rule :=
  ⟨"技术贸易组织", "以促进技术成果商品化为目的而依法设立的技术开发、技术转让、技术咨询、技术服务机构等法人组织"⟩
theorem rule_a3e27370ee86_18 (e : Review) :
    assess check_a3e27370ee86_18 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a3e27370ee86_18.term = .yes ∧
      ((e.description check_a3e27370ee86_18.meaning = .yes ∧ e.usage check_a3e27370ee86_18.term = .no) ∨
       (e.description check_a3e27370ee86_18.meaning = .no ∧ e.usage check_a3e27370ee86_18.term = .yes)) :=
  conflict_iff check_a3e27370ee86_18 e
example : tests check_a3e27370ee86_18 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第四十四条（节选）　本条例所称水工程，是指在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程，包括水库、拦河闸坝、引（调、提）水工程、堤防、水电站（含航运水电枢纽工程）、导流坝、水下隧洞等。
本法规术语与完整定义的双向比对
-/
def check_53a67d8c3adb_44 : Rule :=
  ⟨"水工程", "在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程，包括水库、拦河闸坝、引（调、提）水工程、堤防、水电站（含航运水电枢纽工程）、导流坝、水下隧洞等"⟩
theorem rule_53a67d8c3adb_44 (e : Review) :
    assess check_53a67d8c3adb_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_53a67d8c3adb_44.term = .yes ∧
      ((e.description check_53a67d8c3adb_44.meaning = .yes ∧ e.usage check_53a67d8c3adb_44.term = .no) ∨
       (e.description check_53a67d8c3adb_44.meaning = .no ∧ e.usage check_53a67d8c3adb_44.term = .yes)) :=
  conflict_iff check_53a67d8c3adb_44 e
example : tests check_53a67d8c3adb_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第四十一条（节选）　本条例所称工程设施建设严重影响防洪，是指工程设施建设违反有关法律、法规，未经水行政主管部门批准占用河道行洪断面或者抬高河道水位，无法采取补救措施。
本法规术语与完整定义的双向比对
-/
def check_d67616795869_41 : Rule :=
  ⟨"工程设施建设严重影响防洪", "工程设施建设违反有关法律、法规，未经水行政主管部门批准占用河道行洪断面或者抬高河道水位，无法采取补救措施"⟩
theorem rule_d67616795869_41 (e : Review) :
    assess check_d67616795869_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d67616795869_41.term = .yes ∧
      ((e.description check_d67616795869_41.meaning = .yes ∧ e.usage check_d67616795869_41.term = .no) ∨
       (e.description check_d67616795869_41.meaning = .no ∧ e.usage check_d67616795869_41.term = .yes)) :=
  conflict_iff check_d67616795869_41 e
example : tests check_d67616795869_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二条（节选）　本条例所称消费者，是指为生活消费购买、使用商品或者接受服务的个人和单位，其权益受法律、法规和本条例的保护。
本法规术语与完整定义的双向比对
-/
def check_04601ef9c3f2_2 : Rule :=
  ⟨"消费者", "为生活消费购买、使用商品或者接受服务的个人和单位，其权益受法律、法规和本条例的保护"⟩
theorem rule_04601ef9c3f2_2 (e : Review) :
    assess check_04601ef9c3f2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_04601ef9c3f2_2.term = .yes ∧
      ((e.description check_04601ef9c3f2_2.meaning = .yes ∧ e.usage check_04601ef9c3f2_2.term = .no) ∨
       (e.description check_04601ef9c3f2_2.meaning = .no ∧ e.usage check_04601ef9c3f2_2.term = .yes)) :=
  conflict_iff check_04601ef9c3f2_2 e
example : tests check_04601ef9c3f2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第五十七条（节选）　本条例所称铁路安全监管部门，是指国务院铁路行业监督管理部门设立的铁路监督管理机构和市、铁路沿线区县（自治县）交通主管部门。
本法规术语与完整定义的双向比对
-/
def check_a86ce9b2de09_57 : Rule :=
  ⟨"铁路安全监管部门", "国务院铁路行业监督管理部门设立的铁路监督管理机构和市、铁路沿线区县（自治县）交通主管部门"⟩
theorem rule_a86ce9b2de09_57 (e : Review) :
    assess check_a86ce9b2de09_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a86ce9b2de09_57.term = .yes ∧
      ((e.description check_a86ce9b2de09_57.meaning = .yes ∧ e.usage check_a86ce9b2de09_57.term = .no) ∨
       (e.description check_a86ce9b2de09_57.meaning = .no ∧ e.usage check_a86ce9b2de09_57.term = .yes)) :=
  conflict_iff check_a86ce9b2de09_57 e
example : tests check_a86ce9b2de09_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
