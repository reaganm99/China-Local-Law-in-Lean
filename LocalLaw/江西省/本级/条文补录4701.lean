import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第九条（节选）　县级以上人民政府应当建立优化营商环境社会监督员制度，聘请人大代表、政协委员，民主党派、工商联、无党派人士代表，行业协会商会代表，市场主体代表以及有关社会人士等作为监督员对营商环境进行监督，发现营商环境问题，及时提出意见和建议。
层级履行核对
-/
def check_abfeea60a4d5_9 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "建立优化营商环境社会监督员制度，聘请人大代表、政协委员，民主党派、工商联、无党派人士代表，行业协会商会代表，市场主体代表以及有关社会人士等作为监督员对营商环境进行监督，发现营商环境问题，及时提出意见和建议"⟩
theorem rule_abfeea60a4d5_9 (e : Evidence) :
    review check_abfeea60a4d5_9 e = .differentLevel ↔
    (e check_abfeea60a4d5_9).area = .yes ∧ ∃ k, (e check_abfeea60a4d5_9).category = some k ∧
      k ∉ check_abfeea60a4d5_9.named := other_level_iff check_abfeea60a4d5_9 e
example : tests check_abfeea60a4d5_9 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十二条（节选）　县级以上人民政府负责传统村落保护工作的监督检查，定期组织有关部门和专家对本行政区域内传统村落的保护情况进行检查与评估。
层级职责核对
-/
def check_ec49ceb88006_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "传统村落保护工作的监督检查，定期组织有关部门和专家对本行政区域内传统村落的保护情况进行检查与评估"⟩
theorem rule_ec49ceb88006_42 (e : Evidence) :
    review check_ec49ceb88006_42 e = .differentLevel ↔
    (e check_ec49ceb88006_42).area = .yes ∧ ∃ k, (e check_ec49ceb88006_42).category = some k ∧
      k ∉ check_ec49ceb88006_42.named := other_level_iff check_ec49ceb88006_42 e
example : tests check_ec49ceb88006_42 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第二十六条（节选）　省人民政府林业主管部门应当会同省文化和旅游等部门，挖掘白鹤民间文化，开展白鹤主题自然教育，提高公众对白鹤保护的意识。
层级履行核对
-/
def check_8654a3aeaf9c_26 : Rule :=
  ⟨"省人民政府", [.province], (some "林业主管部门"), false, .duty, "会同省文化和旅游等部门，挖掘白鹤民间文化，开展白鹤主题自然教育，提高公众对白鹤保护的意识"⟩
theorem rule_8654a3aeaf9c_26 (e : Evidence) :
    review check_8654a3aeaf9c_26 e = .differentLevel ↔
    (e check_8654a3aeaf9c_26).area = .yes ∧ ∃ k, (e check_8654a3aeaf9c_26).category = some k ∧
      k ∉ check_8654a3aeaf9c_26.named := other_level_iff check_8654a3aeaf9c_26 e
example : tests check_8654a3aeaf9c_26 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十五条（节选）　县（市、区）人民政府负责本行政区域内农村公路事业发展，组织协调交通运输、农业农村、自然资源、林业等部门做好农村公路的规划、建设、养护和管理工作。
层级职责核对
-/
def check_831da815302e_55 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .assignment, "本行政区域内农村公路事业发展，组织协调交通运输、农业农村、自然资源、林业等部门做好农村公路的规划、建设、养护和管理工作"⟩
theorem rule_831da815302e_55 (e : Evidence) :
    review check_831da815302e_55 e = .differentLevel ↔
    (e check_831da815302e_55).area = .yes ∧ ∃ k, (e check_831da815302e_55).category = some k ∧
      k ∉ check_831da815302e_55.named := other_level_iff check_831da815302e_55 e
example : tests check_831da815302e_55 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第二十一条（节选）　县级以上人民政府水行政主管部门应当按照江河流域水量分配方案或者取用水总量控制指标，严格控制本行政区域的农田灌溉用水总量；
层级履行核对
-/
def check_be3134af0827_21 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "按照江河流域水量分配方案或者取用水总量控制指标，严格控制本行政区域的农田灌溉用水总量"⟩
theorem rule_be3134af0827_21 (e : Evidence) :
    review check_be3134af0827_21 e = .differentLevel ↔
    (e check_be3134af0827_21).area = .yes ∧ ∃ k, (e check_be3134af0827_21).category = some k ∧
      k ∉ check_be3134af0827_21.named := other_level_iff check_be3134af0827_21 e
example : tests check_be3134af0827_21 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十六条（节选）　省人民政府负责本省行政区域内的耕地总量动态平衡，确保耕地总量不减少、质量不降低。
层级职责核对
-/
def check_a99591739121_16 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "本省行政区域内的耕地总量动态平衡，确保耕地总量不减少、质量不降低"⟩
theorem rule_a99591739121_16 (e : Evidence) :
    review check_a99591739121_16 e = .differentLevel ↔
    (e check_a99591739121_16).area = .yes ∧ ∃ k, (e check_a99591739121_16).category = some k ∧
      k ∉ check_a99591739121_16.named := other_level_iff check_a99591739121_16 e
example : tests check_a99591739121_16 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第三十条（节选）　县级以上人民政府负责组织实施本办法，并定期向本级人民代表大会常务委员会报告执行情况。
层级职责核对
-/
def check_cd1eb8dfc463_30 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "组织实施本办法，并定期向本级人民代表大会常务委员会报告执行情况"⟩
theorem rule_cd1eb8dfc463_30 (e : Evidence) :
    review check_cd1eb8dfc463_30 e = .differentLevel ↔
    (e check_cd1eb8dfc463_30).area = .yes ∧ ∃ k, (e check_cd1eb8dfc463_30).category = some k ∧
      k ∉ check_cd1eb8dfc463_30.named := other_level_iff check_cd1eb8dfc463_30 e
example : tests check_cd1eb8dfc463_30 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十二条（节选）　县级以上人民政府民政部门应当建立健全与其他部门之间的慈善信息沟通共享机制、信用信息披露机制；
层级履行核对
-/
def check_b7594f51f245_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "民政部门"), false, .duty, "建立健全与其他部门之间的慈善信息沟通共享机制、信用信息披露机制"⟩
theorem rule_b7594f51f245_42 (e : Evidence) :
    review check_b7594f51f245_42 e = .differentLevel ↔
    (e check_b7594f51f245_42).area = .yes ∧ ∃ k, (e check_b7594f51f245_42).category = some k ∧
      k ∉ check_b7594f51f245_42.named := other_level_iff check_b7594f51f245_42 e
example : tests check_b7594f51f245_42 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第四条（节选）　县级以上人民政府负责广播电视行政管理工作的部门或者机构（以下统称广播电视行政部门）负责本行政区域内的广播电视管理工作，并接受上级广播电视行政部门的业务领导。
层级职责核对
-/
def check_3c7c0a43d31e_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "广播电视行政管理工作的部门或者机构（以下统称广播电视行政部门）负责本行政区域内的广播电视管理工作，并接受上级广播电视行政部门的业务领导"⟩
theorem rule_3c7c0a43d31e_4 (e : Evidence) :
    review check_3c7c0a43d31e_4 e = .differentLevel ↔
    (e check_3c7c0a43d31e_4).area = .yes ∧ ∃ k, (e check_3c7c0a43d31e_4).category = some k ∧
      k ∉ check_3c7c0a43d31e_4.named := other_level_iff check_3c7c0a43d31e_4 e
example : tests check_3c7c0a43d31e_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十八条（节选）　县级以上人民政府住房和城乡建设主管部门负责建筑安全生产管理，并依法接受同级人民政府应急管理部门对建筑安全生产的指导和监督。
层级职责核对
-/
def check_8d837087e819_28 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .assignment, "建筑安全生产管理，并依法接受同级人民政府应急管理部门对建筑安全生产的指导和监督"⟩
theorem rule_8d837087e819_28 (e : Evidence) :
    review check_8d837087e819_28 e = .differentLevel ↔
    (e check_8d837087e819_28).area = .yes ∧ ∃ k, (e check_8d837087e819_28).category = some k ∧
      k ∉ check_8d837087e819_28.named := other_level_iff check_8d837087e819_28 e
example : tests check_8d837087e819_28 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内抗旱的指导、监督、管理工作，承担本级人民政府防汛抗旱指挥机构的具体工作。
层级职责核对
-/
def check_71cb889bf1d7_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内抗旱的指导、监督、管理工作，承担本级人民政府防汛抗旱指挥机构的具体工作"⟩
theorem rule_71cb889bf1d7_5 (e : Evidence) :
    review check_71cb889bf1d7_5 e = .differentLevel ↔
    (e check_71cb889bf1d7_5).area = .yes ∧ ∃ k, (e check_71cb889bf1d7_5).category = some k ∧
      k ∉ check_71cb889bf1d7_5.named := other_level_iff check_71cb889bf1d7_5 e
example : tests check_71cb889bf1d7_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十一条（节选）　省、设区的市人民政府标准化主管部门应当向社会免费公开地方标准文本。
层级履行核对
-/
def check_21da0d8f9015_11 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "标准化主管部门"), false, .duty, "向社会免费公开地方标准文本"⟩
theorem rule_21da0d8f9015_11 (e : Evidence) :
    review check_21da0d8f9015_11 e = .differentLevel ↔
    (e check_21da0d8f9015_11).area = .yes ∧ ∃ k, (e check_21da0d8f9015_11).category = some k ∧
      k ∉ check_21da0d8f9015_11.named := other_level_iff check_21da0d8f9015_11 e
example : tests check_21da0d8f9015_11 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第五条（节选）　乡镇人民政府应当指定专职或者兼职人员负责林业工作。
层级履行核对
-/
def check_793c1186639c_5 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "指定专职或者兼职人员负责林业工作"⟩
theorem rule_793c1186639c_5 (e : Evidence) :
    review check_793c1186639c_5 e = .differentLevel ↔
    (e check_793c1186639c_5).area = .yes ∧ ∃ k, (e check_793c1186639c_5).category = some k ∧
      k ∉ check_793c1186639c_5.named := other_level_iff check_793c1186639c_5 e
example : tests check_793c1186639c_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十六条（节选）　省人民政府自然资源主管部门负责统一采购全省使用财政资金的航空航天遥感影像资料，定期公布成果目录，并按照省有关规定提供分发服务。
层级职责核对
-/
def check_7233263cad29_16 : Rule :=
  ⟨"省人民政府", [.province], (some "自然资源主管部门"), false, .assignment, "统一采购全省使用财政资金的航空航天遥感影像资料，定期公布成果目录，并按照省有关规定提供分发服务"⟩
theorem rule_7233263cad29_16 (e : Evidence) :
    review check_7233263cad29_16 e = .differentLevel ↔
    (e check_7233263cad29_16).area = .yes ∧ ∃ k, (e check_7233263cad29_16).category = some k ∧
      k ∉ check_7233263cad29_16.named := other_level_iff check_7233263cad29_16 e
example : tests check_7233263cad29_16 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第二十五条（节选）　县级以上人民政府应当引导、支持长期从事捕捞业的渔民从事水产养殖、休闲渔业或者其他职业；
层级履行核对
-/
def check_1aa3b7c3a431_25 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "引导、支持长期从事捕捞业的渔民从事水产养殖、休闲渔业或者其他职业"⟩
theorem rule_1aa3b7c3a431_25 (e : Evidence) :
    review check_1aa3b7c3a431_25 e = .differentLevel ↔
    (e check_1aa3b7c3a431_25).area = .yes ∧ ∃ k, (e check_1aa3b7c3a431_25).category = some k ∧
      k ∉ check_1aa3b7c3a431_25.named := other_level_iff check_1aa3b7c3a431_25 e
example : tests check_1aa3b7c3a431_25 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三条（节选）　设区的市人民政府应当结合本地实际明确具体分类目录或者细化分类类别。
层级履行核对
-/
def check_65e1f07e5d9b_3 : Rule :=
  ⟨"设区的市人民政府", [.dividedCity], none, false, .duty, "结合本地实际明确具体分类目录或者细化分类类别"⟩
theorem rule_65e1f07e5d9b_3 (e : Evidence) :
    review check_65e1f07e5d9b_3 e = .differentLevel ↔
    (e check_65e1f07e5d9b_3).area = .yes ∧ ∃ k, (e check_65e1f07e5d9b_3).category = some k ∧
      k ∉ check_65e1f07e5d9b_3.named := other_level_iff check_65e1f07e5d9b_3 e
example : tests check_65e1f07e5d9b_3 =
    [.differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第三十七条（节选）　省人民政府科学技术主管部门应当对科技创新项目完成后形成的成果及时进行受理、登记，定期编制科技创新成果公报，向社会发布科技创新成果有关信息。
层级履行核对
-/
def check_c0971a342a03_37 : Rule :=
  ⟨"省人民政府", [.province], (some "科学技术主管部门"), false, .duty, "对科技创新项目完成后形成的成果及时进行受理、登记，定期编制科技创新成果公报，向社会发布科技创新成果有关信息"⟩
theorem rule_c0971a342a03_37 (e : Evidence) :
    review check_c0971a342a03_37 e = .differentLevel ↔
    (e check_c0971a342a03_37).area = .yes ∧ ∃ k, (e check_c0971a342a03_37).category = some k ∧
      k ∉ check_c0971a342a03_37.named := other_level_iff check_c0971a342a03_37 e
example : tests check_c0971a342a03_37 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第六条（节选）　省人民政府负责管理地震工作的部门（以下简称省地震工作主管部门）在防震减灾工作中，主要负责地震行业管理，工程建设场地地震安全性评价、建设工程抗震设防要求的监督管理，并具体组织编制和实施省地震监测预报方案。
层级职责核对
-/
def check_ee0c0e3e8790_6 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "管理地震工作的部门（以下简称省地震工作主管部门）在防震减灾工作中，主要负责地震行业管理，工程建设场地地震安全性评价、建设工程抗震设防要求的监督管理，并具体组织编制和实施省地震监测预报方案"⟩
theorem rule_ee0c0e3e8790_6 (e : Evidence) :
    review check_ee0c0e3e8790_6 e = .differentLevel ↔
    (e check_ee0c0e3e8790_6).area = .yes ∧ ∃ k, (e check_ee0c0e3e8790_6).category = some k ∧
      k ∉ check_ee0c0e3e8790_6.named := other_level_iff check_ee0c0e3e8790_6 e
example : tests check_ee0c0e3e8790_6 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第三十九条（节选）　省、设区的市人民政府应当合理规划布局，加强引导扶持，建设非物质文化遗产生产性保护示范基地。
层级履行核对
-/
def check_116bace29055_39 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "合理规划布局，加强引导扶持，建设非物质文化遗产生产性保护示范基地"⟩
theorem rule_116bace29055_39 (e : Evidence) :
    review check_116bace29055_39 e = .differentLevel ↔
    (e check_116bace29055_39).area = .yes ∧ ∃ k, (e check_116bace29055_39).category = some k ∧
      k ∉ check_116bace29055_39.named := other_level_iff check_116bace29055_39 e
example : tests check_116bace29055_39 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十二条（节选）　县级以上人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案初步方案及上一年度预算执行情况提交本级人民代表大会财政经济委员会、常务委员会预算工作委员会。
层级履行核对
-/
def check_3bed69c150c6_12 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .duty, "在本级人民代表大会会议举行的三十日前，将本级预算草案初步方案及上一年度预算执行情况提交本级人民代表大会财政经济委员会、常务委员会预算工作委员会"⟩
theorem rule_3bed69c150c6_12 (e : Evidence) :
    review check_3bed69c150c6_12 e = .differentLevel ↔
    (e check_3bed69c150c6_12).area = .yes ∧ ∃ k, (e check_3bed69c150c6_12).category = some k ∧
      k ∉ check_3bed69c150c6_12.named := other_level_iff check_3bed69c150c6_12 e
example : tests check_3bed69c150c6_12 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四十四条（节选）　县级以上人民政府财政部门应当每半年向本级人民代表大会财政经济委员会、常务委员会预算工作委员会书面报告地方政府债务管理情况；
层级履行核对
-/
def check_3bed69c150c6_44 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .duty, "每半年向本级人民代表大会财政经济委员会、常务委员会预算工作委员会书面报告地方政府债务管理情况"⟩
theorem rule_3bed69c150c6_44 (e : Evidence) :
    review check_3bed69c150c6_44 e = .differentLevel ↔
    (e check_3bed69c150c6_44).area = .yes ∧ ∃ k, (e check_3bed69c150c6_44).category = some k ∧
      k ∉ check_3bed69c150c6_44.named := other_level_iff check_3bed69c150c6_44 e
example : tests check_3bed69c150c6_44 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
