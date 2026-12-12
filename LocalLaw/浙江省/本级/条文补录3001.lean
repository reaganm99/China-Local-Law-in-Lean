import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第九条（节选）　交通建设工程招标文件应当明确安全生产要求，
明确事项核对
-/
def check_a0174035763a_9 : Rule := ⟨"交通建设工程招标文件", .specify, none, "明确", "安全生产要求", []⟩
theorem rule_a0174035763a_9 (e : Evidence) :
    review check_a0174035763a_9 e = .unmet ↔ deficient check_a0174035763a_9 e :=
  gap_iff check_a0174035763a_9 e
example : tests check_a0174035763a_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十四条（节选）　交通建设工程采用两个以上从业单位组成的联合体方式共同承担工程勘察、设计、监理、施工的，联合体各方应当签订协议，
签署事项核对
-/
def check_a0174035763a_24 : Rule := ⟨"交通建设工程采用两个以上从业单位组成的联合体方式共同承担工程勘察、设计、监理、施工的，联合体各方", .sign, none, "签订", "协议", []⟩
theorem rule_a0174035763a_24 (e : Evidence) :
    review check_a0174035763a_24 e = .unmet ↔ deficient check_a0174035763a_24 e :=
  gap_iff check_a0174035763a_24 e
example : tests check_a0174035763a_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十四条（节选）　问题查清后，提请机关应当提出书面报告，
文书及材料核对
-/
def check_17a953c60732_14 : Rule := ⟨"问题查清后，提请机关", .submit, none, "提出", "书面报告", []⟩
theorem rule_17a953c60732_14 (e : Evidence) :
    review check_17a953c60732_14 e = .unmet ↔ deficient check_17a953c60732_14 e :=
  gap_iff check_17a953c60732_14 e
example : tests check_17a953c60732_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十九条（节选）　向常务委员会提出的议案，应当写明案由、案据和方案，
明示记载内容核对
-/
def check_47248d851c8c_19 : Rule := ⟨"向常务委员会提出的议案，", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_47248d851c8c_19 (e : Evidence) :
    review check_47248d851c8c_19 e = .unmet ↔ deficient check_47248d851c8c_19 e :=
  gap_iff check_47248d851c8c_19 e
example : tests check_47248d851c8c_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_47248d851c8c_34 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_47248d851c8c_34 (e : Evidence) :
    review check_47248d851c8c_34 e = .unmet ↔ deficient check_47248d851c8c_34 e :=
  gap_iff check_47248d851c8c_34 e
example : tests check_47248d851c8c_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十七条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_c378060d1ceb_47 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_c378060d1ceb_47 (e : Evidence) :
    review check_c378060d1ceb_47 e = .unmet ↔ deficient check_c378060d1ceb_47 e :=
  gap_iff check_c378060d1ceb_47 e
example : tests check_c378060d1ceb_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_c378060d1ceb_54 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_c378060d1ceb_54 (e : Evidence) :
    review check_c378060d1ceb_54 e = .unmet ↔ deficient check_c378060d1ceb_54 e :=
  gap_iff check_c378060d1ceb_54 e
example : tests check_c378060d1ceb_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第四条（节选）　清单应当明确事项名称、服务方式、责任部门等内容。
明确事项核对
-/
def check_37a56fd84efd_4 : Rule := ⟨"清单", .specify, none, "明确", "事项名称、服务方式、责任部门等内容", []⟩
theorem rule_37a56fd84efd_4 (e : Evidence) :
    review check_37a56fd84efd_4 e = .unmet ↔ deficient check_37a56fd84efd_4 e :=
  gap_iff check_37a56fd84efd_4 e
example : tests check_37a56fd84efd_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十五条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_9ec180083ac7_55 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_9ec180083ac7_55 (e : Evidence) :
    review check_9ec180083ac7_55 e = .unmet ↔ deficient check_9ec180083ac7_55 e :=
  gap_iff check_9ec180083ac7_55 e
example : tests check_9ec180083ac7_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十条（节选）　发展规划指标体系应当包括约束性指标和预期性指标。
明确事项核对
-/
def check_df5b44209454_10 : Rule := ⟨"发展规划指标体系", .specify, none, "包括", "约束性指标和预期性指标", []⟩
theorem rule_df5b44209454_10 (e : Evidence) :
    review check_df5b44209454_10 e = .unmet ↔ deficient check_df5b44209454_10 e :=
  gap_iff check_df5b44209454_10 e
example : tests check_df5b44209454_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十五条（节选）　纳入专项规划和区域规划的工程项目应当明确建设内容、建设期限、投资规模、资金保障和用地需求等事项。
明确事项核对
-/
def check_df5b44209454_15 : Rule := ⟨"纳入专项规划和区域规划的工程项目", .specify, none, "明确", "建设内容、建设期限、投资规模、资金保障和用地需求等事项", []⟩
theorem rule_df5b44209454_15 (e : Evidence) :
    review check_df5b44209454_15 e = .unmet ↔ deficient check_df5b44209454_15 e :=
  gap_iff check_df5b44209454_15 e
example : tests check_df5b44209454_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第八条（节选）　年度监督工作计划应当明确监督议题、方式方法、承办机构和审议时间等内容。
明确事项核对
-/
def check_7dd7269b174e_8 : Rule := ⟨"年度监督工作计划", .specify, none, "明确", "监督议题、方式方法、承办机构和审议时间等内容", []⟩
theorem rule_7dd7269b174e_8 (e : Evidence) :
    review check_7dd7269b174e_8 e = .unmet ↔ deficient check_7dd7269b174e_8 e :=
  gap_iff check_7dd7269b174e_8 e
example : tests check_7dd7269b174e_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十八条（节选）　研究处理情况报告应当说明研究处理的过程、内容和其他需要说明的问题。
说明与告知内容核对
-/
def check_7dd7269b174e_48 : Rule := ⟨"研究处理情况报告", .explain, none, "说明", "研究处理的过程、内容和其他需要说明的问题", []⟩
theorem rule_7dd7269b174e_48 (e : Evidence) :
    review check_7dd7269b174e_48 e = .unmet ↔ deficient check_7dd7269b174e_48 e :=
  gap_iff check_7dd7269b174e_48 e
example : tests check_7dd7269b174e_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十二条（节选）　国土空间专项规划涉及建设项目布局的，应当明确建设项目的规模、等级以及基本的建设范围、建设边界等相关要求，
明确事项核对
-/
def check_60cad60d0f0b_22 : Rule := ⟨"国土空间专项规划涉及建设项目布局的，", .specify, none, "明确", "建设项目的规模、等级以及基本的建设范围、建设边界等相关要求", []⟩
theorem rule_60cad60d0f0b_22 (e : Evidence) :
    review check_60cad60d0f0b_22 e = .unmet ↔ deficient check_60cad60d0f0b_22 e :=
  gap_iff check_60cad60d0f0b_22 e
example : tests check_60cad60d0f0b_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第九条（节选）　土地整治规划的内容应当包括土地整治的现状分析、目标与任务、重点区域、保障措施，
明确事项核对
-/
def check_0c33a0f57465_9 : Rule := ⟨"土地整治规划的内容", .specify, none, "包括", "土地整治的现状分析、目标与任务、重点区域、保障措施", []⟩
theorem rule_0c33a0f57465_9 (e : Evidence) :
    review check_0c33a0f57465_9 e = .unmet ↔ deficient check_0c33a0f57465_9 e :=
  gap_iff check_0c33a0f57465_9 e
example : tests check_0c33a0f57465_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十条（节选）　纳入城镇社区更新项目库的更新项目，应当明确项目类型、规模、资金筹措、建设标准、运营模式以及项目涉及的规划条件变更需求等内容。
明确事项核对
-/
def check_a369c3f6ba6e_10 : Rule := ⟨"纳入城镇社区更新项目库的更新项目，", .specify, none, "明确", "项目类型、规模、资金筹措、建设标准、运营模式以及项目涉及的规划条件变更需求等内容", []⟩
theorem rule_a369c3f6ba6e_10 (e : Evidence) :
    review check_a369c3f6ba6e_10 e = .unmet ↔ deficient check_a369c3f6ba6e_10 e :=
  gap_iff check_a369c3f6ba6e_10 e
example : tests check_a369c3f6ba6e_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第十二条（节选）　遗产区和缓冲区内的建设项目，依照《中华人民共和国文物保护法》有关规定履行报批程序时，建设单位应当同时提交该项目的遗产影响评价材料。
文书及材料核对
-/
def check_eba578d8fae2_12 : Rule := ⟨"遗产区和缓冲区内的建设项目，依照《中华人民共和国文物保护法》有关规定履行报批程序时，建设单位", .submit, some "同时", "提交", "该项目的遗产影响评价材料", []⟩
theorem rule_eba578d8fae2_12 (e : Evidence) :
    review check_eba578d8fae2_12 e = .unmet ↔ deficient check_eba578d8fae2_12 e :=
  gap_iff check_eba578d8fae2_12 e
example : tests check_eba578d8fae2_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十一条（节选）　幼儿园教育的内容应当包括健康、语言、社会、科学、艺术等方面，
明确事项核对
-/
def check_0c1cdcfae74b_31 : Rule := ⟨"幼儿园教育的内容", .specify, none, "包括", "健康、语言、社会、科学、艺术等方面", []⟩
theorem rule_0c1cdcfae74b_31 (e : Evidence) :
    review check_0c1cdcfae74b_31 e = .unmet ↔ deficient check_0c1cdcfae74b_31 e :=
  gap_iff check_0c1cdcfae74b_31 e
example : tests check_0c1cdcfae74b_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十一条（节选）　承包方自愿放弃承包土地的，应当以书面形式告知发包方，
说明与告知内容核对
-/
def check_368ae3638870_11 : Rule := ⟨"承包方自愿放弃承包土地的，", .explain, some "以书面形式", "告知", "发包方", []⟩
theorem rule_368ae3638870_11 (e : Evidence) :
    review check_368ae3638870_11 e = .unmet ↔ deficient check_368ae3638870_11 e :=
  gap_iff check_368ae3638870_11 e
example : tests check_368ae3638870_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第二十五条（节选）　三包凭证应当明确消费者的权利和义务。
明确事项核对
-/
def check_6e24f15f4f76_25 : Rule := ⟨"三包凭证", .specify, none, "明确", "消费者的权利和义务", []⟩
theorem rule_6e24f15f4f76_25 (e : Evidence) :
    review check_6e24f15f4f76_25 e = .unmet ↔ deficient check_6e24f15f4f76_25 e :=
  gap_iff check_6e24f15f4f76_25 e
example : tests check_6e24f15f4f76_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第十五条（节选）　工伤认定申请表应当包括事故发生的时间、地点、原因、职工伤害程度等基本情况以及申请人能够提供的相关证明材料。
明确事项核对
-/
def check_01e6c2befb13_15 : Rule := ⟨"工伤认定申请表", .specify, none, "包括", "事故发生的时间、地点、原因、职工伤害程度等基本情况以及申请人能够提供的相关证明材料", []⟩
theorem rule_01e6c2befb13_15 (e : Evidence) :
    review check_01e6c2befb13_15 e = .unmet ↔ deficient check_01e6c2befb13_15 e :=
  gap_iff check_01e6c2befb13_15 e
example : tests check_01e6c2befb13_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第十四条（节选）　曹娥江流域内可能对水环境造成重大影响的建设项目，其工程监理应当包含环境监理内容，
明确事项核对
-/
def check_cd402b52b1fa_14 : Rule := ⟨"曹娥江流域内可能对水环境造成重大影响的建设项目，其工程监理", .specify, none, "包含", "环境监理内容", []⟩
theorem rule_cd402b52b1fa_14 (e : Evidence) :
    review check_cd402b52b1fa_14 e = .unmet ↔ deficient check_cd402b52b1fa_14 e :=
  gap_iff check_cd402b52b1fa_14 e
example : tests check_cd402b52b1fa_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十条（节选）　机关、群团组织、国有企业、事业单位应当明确本单位档案利用的条件、范围、方式和程序，
明确事项核对
-/
def check_d499ecdbddb1_30 : Rule := ⟨"机关、群团组织、国有企业、事业单位", .specify, none, "明确", "本单位档案利用的条件、范围、方式和程序", []⟩
theorem rule_d499ecdbddb1_30 (e : Evidence) :
    review check_d499ecdbddb1_30 e = .unmet ↔ deficient check_d499ecdbddb1_30 e :=
  gap_iff check_d499ecdbddb1_30 e
example : tests check_d499ecdbddb1_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二十五条（节选）　生产建设项目施工合同应当包含水土保持设施建设内容，
明确事项核对
-/
def check_db26658be02c_25 : Rule := ⟨"生产建设项目施工合同", .specify, none, "包含", "水土保持设施建设内容", []⟩
theorem rule_db26658be02c_25 (e : Evidence) :
    review check_db26658be02c_25 e = .unmet ↔ deficient check_db26658be02c_25 e :=
  gap_iff check_db26658be02c_25 e
example : tests check_db26658be02c_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第十三条（节选）　河湖名录应当明确名称、范围（起止点）、等级、水域面积、容积、主要功能等内容。
明确事项核对
-/
def check_0f4c5c2f849f_13 : Rule := ⟨"河湖名录", .specify, none, "明确", "名称、范围（起止点）、等级、水域面积、容积、主要功能等内容", []⟩
theorem rule_0f4c5c2f849f_13 (e : Evidence) :
    review check_0f4c5c2f849f_13 e = .unmet ↔ deficient check_0f4c5c2f849f_13 e :=
  gap_iff check_0f4c5c2f849f_13 e
example : tests check_0f4c5c2f849f_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十二条（节选）　建设单位与物业买受人签订的物业买卖合同应当包含前期物业服务合同的主要内容。
明确事项核对
-/
def check_5c9164b4ade8_22 : Rule := ⟨"建设单位与物业买受人签订的物业买卖合同", .specify, none, "包含", "前期物业服务合同的主要内容", []⟩
theorem rule_5c9164b4ade8_22 (e : Evidence) :
    review check_5c9164b4ade8_22 e = .unmet ↔ deficient check_5c9164b4ade8_22 e :=
  gap_iff check_5c9164b4ade8_22 e
example : tests check_5c9164b4ade8_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十三条（节选）　警示牌应当标明管道名称、管理单位、举报和报修电话、安全警示语等内容。
明示记载内容核对
-/
def check_2076f8be197a_13 : Rule := ⟨"警示牌", .record, none, "标明", "管道名称、管理单位、举报和报修电话、安全警示语等内容", []⟩
theorem rule_2076f8be197a_13 (e : Evidence) :
    review check_2076f8be197a_13 e = .unmet ↔ deficient check_2076f8be197a_13 e :=
  gap_iff check_2076f8be197a_13 e
example : tests check_2076f8be197a_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十四条（节选）　户外广告设施和公共交通工具、出租汽车、楼宇内广告设施等按照规定发布的公益广告，应当包含科普内容。
明确事项核对
-/
def check_3d9c7892e2ec_34 : Rule := ⟨"户外广告设施和公共交通工具、出租汽车、楼宇内广告设施等按照规定发布的公益广告，", .specify, none, "包含", "科普内容", []⟩
theorem rule_3d9c7892e2ec_34 (e : Evidence) :
    review check_3d9c7892e2ec_34 e = .unmet ↔ deficient check_3d9c7892e2ec_34 e :=
  gap_iff check_3d9c7892e2ec_34 e
example : tests check_3d9c7892e2ec_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十二条（节选）　新建民用建筑项目节能评估和审查的内容应当包括相应等级绿色建筑的技术要求。
明确事项核对
-/
def check_1084ab218d70_12 : Rule := ⟨"新建民用建筑项目节能评估和审查的内容", .specify, none, "包括", "相应等级绿色建筑的技术要求", []⟩
theorem rule_1084ab218d70_12 (e : Evidence) :
    review check_1084ab218d70_12 e = .unmet ↔ deficient check_1084ab218d70_12 e :=
  gap_iff check_1084ab218d70_12 e
example : tests check_1084ab218d70_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第七条（节选）　航道规划应当包括规划范围、期限、目标、技术等级、布局原则、总体布局方案、主要建设工程、实施原则和措施等内容。
明确事项核对
-/
def check_ca370df2a79b_7 : Rule := ⟨"航道规划", .specify, none, "包括", "规划范围、期限、目标、技术等级、布局原则、总体布局方案、主要建设工程、实施原则和措施等内容", []⟩
theorem rule_ca370df2a79b_7 (e : Evidence) :
    review check_ca370df2a79b_7 e = .unmet ↔ deficient check_ca370df2a79b_7 e :=
  gap_iff check_ca370df2a79b_7 e
example : tests check_ca370df2a79b_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第三十六条（节选）　监督中发现的问题应当以书面形式提交集体协商双方首席代表，
文书及材料核对
-/
def check_b368bf21137f_36 : Rule := ⟨"监督中发现的问题", .submit, some "以书面形式", "提交", "集体协商双方首席代表", []⟩
theorem rule_b368bf21137f_36 (e : Evidence) :
    review check_b368bf21137f_36 e = .unmet ↔ deficient check_b368bf21137f_36 e :=
  gap_iff check_b368bf21137f_36 e
example : tests check_b368bf21137f_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二十八条（节选）　预算调整方案应当说明调整预算的理由、项目、数额及措施。
说明与告知内容核对
-/
def check_010f64d20836_28 : Rule := ⟨"预算调整方案", .explain, none, "说明", "调整预算的理由、项目、数额及措施", []⟩
theorem rule_010f64d20836_28 (e : Evidence) :
    review check_010f64d20836_28 e = .unmet ↔ deficient check_010f64d20836_28 e :=
  gap_iff check_010f64d20836_28 e
example : tests check_010f64d20836_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第十一条（节选）　标签应当标明食品名称、配料表、净含量和规格，
明示记载内容核对
-/
def check_e8f2963ffbec_11 : Rule := ⟨"标签", .record, none, "标明", "食品名称", ["配料表", "净含量和规格"]⟩
theorem rule_e8f2963ffbec_11 (e : Evidence) :
    review check_e8f2963ffbec_11 e = .unmet ↔ deficient check_e8f2963ffbec_11 e :=
  gap_iff check_e8f2963ffbec_11 e
example : tests check_e8f2963ffbec_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
