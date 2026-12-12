import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第四条（节选）　乡镇人民政府负责本乡镇财政工作的管理，具体工作由乡镇财政机构负责。
办理管理主体
-/
def check_a3165bd450e6_4 : Rule := ⟨"乡镇人民政府负责本乡镇财政工作的管理，具体工作", "乡镇财政机构", .administer, "负责", false, false⟩
theorem rule_a3165bd450e6_4 (e : Evidence) :
    review check_a3165bd450e6_4 e = .missing ↔ gap check_a3165bd450e6_4 e :=
  gap_iff check_a3165bd450e6_4 e
example : tests check_a3165bd450e6_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十二条（节选）　常务委员会决定代理检察长后，由常务委员会和省人民检察院分别报全国人民代表大会常务委员会和最高人民检察院备案。
办理管理主体
-/
def check_6b30b4b9e108_12 : Rule := ⟨"常务委员会决定代理检察长后，", "常务委员会和省人民检察院分别报全国人民代表大会常务委员会和最高人民检察院", .administer, "备案", false, false⟩
theorem rule_6b30b4b9e108_12 (e : Evidence) :
    review check_6b30b4b9e108_12 e = .missing ↔ gap check_6b30b4b9e108_12 e :=
  gap_iff check_6b30b4b9e108_12 e
example : tests check_6b30b4b9e108_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十一条（节选）　主任会议提出的人事任免案由常务委员会会议审议。
决定审批主体
-/
def check_6b30b4b9e108_21 : Rule := ⟨"主任会议提出的人事任免案", "常务委员会会议", .decide, "审议", false, false⟩
theorem rule_6b30b4b9e108_21 (e : Evidence) :
    review check_6b30b4b9e108_21 e = .missing ↔ gap check_6b30b4b9e108_21 e :=
  gap_iff check_6b30b4b9e108_21 e
example : tests check_6b30b4b9e108_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十六条（节选）　宣誓办法由省人民代表大会常务委员会另行制定。
制定编制主体
-/
def check_6b30b4b9e108_26 : Rule := ⟨"宣誓办法", "省人民代表大会常务委员会", .prepare, "制定", false, true⟩
theorem rule_6b30b4b9e108_26 (e : Evidence) :
    review check_6b30b4b9e108_26 e = .missing ↔ gap check_6b30b4b9e108_26 e :=
  gap_iff check_6b30b4b9e108_26 e
example : tests check_6b30b4b9e108_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十条（节选）　分组会议的召集人名单由常务委员会办事机构拟订，
制定编制主体
-/
def check_6c4c3da238b9_10 : Rule := ⟨"分组会议的召集人名单", "常务委员会办事机构", .prepare, "拟订", false, false⟩
theorem rule_6c4c3da238b9_10 (e : Evidence) :
    review check_6c4c3da238b9_10 e = .missing ↔ gap check_6c4c3da238b9_10 e :=
  gap_iff check_6c4c3da238b9_10 e
example : tests check_6c4c3da238b9_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十一条（节选）　临时召集的会议，列席会议人员由主任会议决定。
决定审批主体
-/
def check_6c4c3da238b9_11 : Rule := ⟨"临时召集的会议，列席会议人员", "主任会议", .decide, "决定", false, false⟩
theorem rule_6c4c3da238b9_11 (e : Evidence) :
    review check_6c4c3da238b9_11 e = .missing ↔ gap check_6c4c3da238b9_11 e :=
  gap_iff check_6c4c3da238b9_11 e
example : tests check_6c4c3da238b9_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四条（节选）　会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_af71b7de1f3a_4 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_af71b7de1f3a_4 (e : Evidence) :
    review check_af71b7de1f3a_4 e = .missing ↔ gap check_af71b7de1f3a_4 e :=
  gap_iff check_af71b7de1f3a_4 e
example : tests check_af71b7de1f3a_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十九条（节选）　省人民代表大会通过的地方性法规和决议、决定，由大会主席团发布公告，
公告发布主体
-/
def check_af71b7de1f3a_59 : Rule := ⟨"省人民代表大会通过的地方性法规和决议、决定，", "大会主席团", .publish, "发布公告", false, false⟩
theorem rule_af71b7de1f3a_59 (e : Evidence) :
    review check_af71b7de1f3a_59 e = .missing ↔ gap check_af71b7de1f3a_59 e :=
  gap_iff check_af71b7de1f3a_59 e
example : tests check_af71b7de1f3a_59 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第八条（节选）　传统村落保护技术指南由省人民政府住房和城乡建设主管部门另行制定。
制定编制主体
-/
def check_a313fc5eb6e1_8 : Rule := ⟨"传统村落保护技术指南", "省人民政府住房和城乡建设主管部门", .prepare, "制定", false, true⟩
theorem rule_a313fc5eb6e1_8 (e : Evidence) :
    review check_a313fc5eb6e1_8 e = .missing ↔ gap check_a313fc5eb6e1_8 e :=
  gap_iff check_a313fc5eb6e1_8 e
example : tests check_a313fc5eb6e1_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十五条（节选）　体育运动学校无法保障文化教育的，由当地教育行政部门安排在体育运动学校所在地就近入学，
办理管理主体
-/
def check_0014102361e9_15 : Rule := ⟨"体育运动学校无法保障文化教育的，", "当地教育行政部门", .administer, "安排在体育运动学校所在地就近入学", false, false⟩
theorem rule_0014102361e9_15 (e : Evidence) :
    review check_0014102361e9_15 e = .missing ↔ gap check_0014102361e9_15 e :=
  gap_iff check_0014102361e9_15 e
example : tests check_0014102361e9_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十五条（节选）　排放污染物污染基本农田的，由县级以上人民政府环境保护行政主管部门依法处理。
办理管理主体
-/
def check_4dcc74973216_15 : Rule := ⟨"排放污染物污染基本农田的，", "县级以上人民政府环境保护行政主管部门", .administer, "处理", true, false⟩
theorem rule_4dcc74973216_15 (e : Evidence) :
    review check_4dcc74973216_15 e = .missing ↔ gap check_4dcc74973216_15 e :=
  gap_iff check_4dcc74973216_15 e
example : tests check_4dcc74973216_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十二条（节选）　实物指标调查由设计单位、项目法人与当地移民管理部门组织实施。
组织实施主体
-/
def check_154248f7cd84_12 : Rule := ⟨"实物指标调查", "设计单位、项目法人与当地移民管理部门", .organize, "组织实施", false, false⟩
theorem rule_154248f7cd84_12 (e : Evidence) :
    review check_154248f7cd84_12 e = .missing ↔ gap check_154248f7cd84_12 e :=
  gap_iff check_154248f7cd84_12 e
example : tests check_154248f7cd84_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十三条（节选）　超过实际房屋面积之外的差额部分的补偿费用，由人民政府协调解决。
组织实施主体
-/
def check_154248f7cd84_13 : Rule := ⟨"超过实际房屋面积之外的差额部分的补偿费用，", "人民政府", .organize, "协调解决", false, false⟩
theorem rule_154248f7cd84_13 (e : Evidence) :
    review check_154248f7cd84_13 e = .missing ↔ gap check_154248f7cd84_13 e :=
  gap_iff check_154248f7cd84_13 e
example : tests check_154248f7cd84_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十八条（节选）　按照移民安置规划以农业生产统一安置的农村移民居住地的道路、供水、供电等基础设施，由安置地县级人民政府统一组织建设。
组织实施主体
-/
def check_154248f7cd84_18 : Rule := ⟨"按照移民安置规划以农业生产统一安置的农村移民居住地的道路、供水、供电等基础设施，", "安置地县级人民政府", .organize, "统一组织建设", false, false⟩
theorem rule_154248f7cd84_18 (e : Evidence) :
    review check_154248f7cd84_18 e = .missing ↔ gap check_154248f7cd84_18 e :=
  gap_iff check_154248f7cd84_18 e
example : tests check_154248f7cd84_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第三十二条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_f247cf0f2efd_32 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_f247cf0f2efd_32 (e : Evidence) :
    review check_f247cf0f2efd_32 e = .missing ↔ gap check_f247cf0f2efd_32 e :=
  gap_iff check_f247cf0f2efd_32 e
example : tests check_f247cf0f2efd_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第三十六条（节选）　省人民政府对设区的市、自治州、县（市）人民政府大气环境质量改善目标、大气污染防治重点任务和重点大气污染物排放总量控制指标完成情况进行考核，并根据考核结果实行奖惩，具体办法由省人民政府制定。
制定编制主体
-/
def check_f247cf0f2efd_36 : Rule := ⟨"省人民政府对设区的市、自治州、县（市）人民政府大气环境质量改善目标、大气污染防治重点任务和重点大气污染物排放总量控制指标完成情况进行考核，并根据考核结果实行奖惩，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_f247cf0f2efd_36 (e : Evidence) :
    review check_f247cf0f2efd_36 e = .missing ↔ gap check_f247cf0f2efd_36 e :=
  gap_iff check_f247cf0f2efd_36 e
example : tests check_f247cf0f2efd_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二十条（节选）　经测试合格的，由省人民政府语言文字工作部门颁发等级证书。
办理管理主体
-/
def check_113011d98c25_20 : Rule := ⟨"经测试合格的，", "省人民政府语言文字工作部门", .administer, "颁发等级证书", false, false⟩
theorem rule_113011d98c25_20 (e : Evidence) :
    review check_113011d98c25_20 e = .missing ↔ gap check_113011d98c25_20 e :=
  gap_iff check_113011d98c25_20 e
example : tests check_113011d98c25_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第七条（节选）　其他设区的市、自治州国土空间总体规划经同级人民代表大会常务委员会审议后，由设区的市、自治州人民政府报省人民政府批准。
决定审批主体
-/
def check_291b9d3cfd4d_7 : Rule := ⟨"其他设区的市、自治州国土空间总体规划经同级人民代表大会常务委员会审议后，", "设区的市、自治州人民政府报省人民政府", .decide, "批准", false, false⟩
theorem rule_291b9d3cfd4d_7 (e : Evidence) :
    review check_291b9d3cfd4d_7 e = .missing ↔ gap check_291b9d3cfd4d_7 e :=
  gap_iff check_291b9d3cfd4d_7 e
example : tests check_291b9d3cfd4d_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第九条（节选）　其他涉及空间利用的专项规划，由相关主管部门组织编制，
组织实施主体
-/
def check_291b9d3cfd4d_9 : Rule := ⟨"其他涉及空间利用的专项规划，", "相关主管部门", .organize, "组织编制", false, false⟩
theorem rule_291b9d3cfd4d_9 (e : Evidence) :
    review check_291b9d3cfd4d_9 e = .missing ↔ gap check_291b9d3cfd4d_9 e :=
  gap_iff check_291b9d3cfd4d_9 e
example : tests check_291b9d3cfd4d_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十五条（节选）　非农建设依法申请临时使用土地的，由土地所在地设区的市（自治州）、县（市）人民政府自然资源主管部门批准并实施全过程监管；
决定审批主体
-/
def check_291b9d3cfd4d_45 : Rule := ⟨"非农建设依法申请临时使用土地的，", "土地所在地设区的市（自治州）、县（市）人民政府自然资源主管部门", .decide, "批准并实施全过程监管", false, false⟩
theorem rule_291b9d3cfd4d_45 (e : Evidence) :
    review check_291b9d3cfd4d_45 e = .missing ↔ gap check_291b9d3cfd4d_45 e :=
  gap_iff check_291b9d3cfd4d_45 e
example : tests check_291b9d3cfd4d_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第七条（节选）　省域城镇体系规划，由省人民政府组织编制，
组织实施主体
-/
def check_b1c5fb2e22f5_7 : Rule := ⟨"省域城镇体系规划，", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_b1c5fb2e22f5_7 (e : Evidence) :
    review check_b1c5fb2e22f5_7 e = .missing ↔ gap check_b1c5fb2e22f5_7 e :=
  gap_iff check_b1c5fb2e22f5_7 e
example : tests check_b1c5fb2e22f5_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第八条（节选）　设区的市的总体规划，由城市人民政府组织编制，
组织实施主体
-/
def check_b1c5fb2e22f5_8 : Rule := ⟨"设区的市的总体规划，", "城市人民政府", .organize, "组织编制", false, false⟩
theorem rule_b1c5fb2e22f5_8 (e : Evidence) :
    review check_b1c5fb2e22f5_8 e = .missing ↔ gap check_b1c5fb2e22f5_8 e :=
  gap_iff check_b1c5fb2e22f5_8 e
example : tests check_b1c5fb2e22f5_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十四条（节选）　居民委员会的工作用房，由当地人民政府统筹解决。
组织实施主体
-/
def check_6751b24836d2_24 : Rule := ⟨"居民委员会的工作用房，", "当地人民政府", .organize, "统筹解决", false, false⟩
theorem rule_6751b24836d2_24 (e : Evidence) :
    review check_6751b24836d2_24 e = .missing ↔ gap check_6751b24836d2_24 e :=
  gap_iff check_6751b24836d2_24 e
example : tests check_6751b24836d2_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三十三条（节选）　对低收入家庭未能继续升学且有就业要求的初高中毕业生，由人力资源和社会保障行政部门组织免费预备制培训。
组织实施主体
-/
def check_af64e3cfc67c_33 : Rule := ⟨"对低收入家庭未能继续升学且有就业要求的初高中毕业生，", "人力资源和社会保障行政部门", .organize, "组织免费预备制培训", false, false⟩
theorem rule_af64e3cfc67c_33 (e : Evidence) :
    review check_af64e3cfc67c_33 e = .missing ↔ gap check_af64e3cfc67c_33 e :=
  gap_iff check_af64e3cfc67c_33 e
example : tests check_af64e3cfc67c_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十条（节选）　具体办法由设区的市、自治州人民政府制定。
制定编制主体
-/
def check_b1fc0502039e_10 : Rule := ⟨"具体办法", "设区的市、自治州人民政府", .prepare, "制定", false, false⟩
theorem rule_b1fc0502039e_10 (e : Evidence) :
    review check_b1fc0502039e_10 e = .missing ↔ gap check_b1fc0502039e_10 e :=
  gap_iff check_b1fc0502039e_10 e
example : tests check_b1fc0502039e_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十一条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_b1fc0502039e_11 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b1fc0502039e_11 (e : Evidence) :
    review check_b1fc0502039e_11 e = .missing ↔ gap check_b1fc0502039e_11 e :=
  gap_iff check_b1fc0502039e_11 e
example : tests check_b1fc0502039e_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十四条（节选）　国家举办的中小学的教师的工资、津贴、补贴，由县级人民政府教育行政部门统一管理。
办理管理主体
-/
def check_971b2ff5f8e6_14 : Rule := ⟨"国家举办的中小学的教师的工资、津贴、补贴，", "县级人民政府教育行政部门", .administer, "统一管理", false, false⟩
theorem rule_971b2ff5f8e6_14 (e : Evidence) :
    review check_971b2ff5f8e6_14 e = .missing ↔ gap check_971b2ff5f8e6_14 e :=
  gap_iff check_971b2ff5f8e6_14 e
example : tests check_971b2ff5f8e6_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第四条（节选）　制定和修改村民自治章程、村规民约，由村民委员会拟定草案，
制定编制主体
-/
def check_6e5d76538edc_4 : Rule := ⟨"制定和修改村民自治章程、村规民约，", "村民委员会", .prepare, "拟定草案", false, false⟩
theorem rule_6e5d76538edc_4 (e : Evidence) :
    review check_6e5d76538edc_4 e = .missing ↔ gap check_6e5d76538edc_4 e :=
  gap_iff check_6e5d76538edc_4 e
example : tests check_6e5d76538edc_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第七条（节选）　治涝、山洪灾害防治、灌溉、航运、供水、水力发电、竹木流放、渔业、水资源保护、节约用水等专业规划，由县级以上人民政府有关部门编制，
制定编制主体
-/
def check_85db4955626b_7 : Rule := ⟨"治涝、山洪灾害防治、灌溉、航运、供水、水力发电、竹木流放、渔业、水资源保护、节约用水等专业规划，", "县级以上人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_85db4955626b_7 (e : Evidence) :
    review check_85db4955626b_7 e = .missing ↔ gap check_85db4955626b_7 e :=
  gap_iff check_85db4955626b_7 e
example : tests check_85db4955626b_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第六条（节选）　全省港口布局规划，由省人民政府根据全国港口布局规划组织编制，
制定编制主体
-/
def check_45418695b22d_6 : Rule := ⟨"全省港口布局规划，", "省人民政府根据全国港口布局规划组织", .prepare, "编制", false, false⟩
theorem rule_45418695b22d_6 (e : Evidence) :
    review check_45418695b22d_6 e = .missing ↔ gap check_45418695b22d_6 e :=
  gap_iff check_45418695b22d_6 e
example : tests check_45418695b22d_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第四条（节选）　乡村集体矿山企业、私营矿山企业和个体采矿的安全工作，由矿山企业主管部门管理，
办理管理主体
-/
def check_fd41d37ee818_4 : Rule := ⟨"乡村集体矿山企业、私营矿山企业和个体采矿的安全工作，", "矿山企业主管部门", .administer, "管理", false, false⟩
theorem rule_fd41d37ee818_4 (e : Evidence) :
    review check_fd41d37ee818_4 e = .missing ↔ gap check_fd41d37ee818_4 e :=
  gap_iff check_fd41d37ee818_4 e
example : tests check_fd41d37ee818_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第五条（节选）　监督员由省矿山安全生产监督管理部门考核发给证书。
办理管理主体
-/
def check_fd41d37ee818_5 : Rule := ⟨"监督员", "省矿山安全生产监督管理部门", .administer, "考核发给证书", false, false⟩
theorem rule_fd41d37ee818_5 (e : Evidence) :
    review check_fd41d37ee818_5 e = .missing ↔ gap check_fd41d37ee818_5 e :=
  gap_iff check_fd41d37ee818_5 e
example : tests check_fd41d37ee818_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第五条（节选）　洞庭湖和湘江、资江、沅江、澧水干流的河道，由省人民政府水行政主管部门实施管理；
组织实施主体
-/
def check_ec2268f15ef2_5 : Rule := ⟨"洞庭湖和湘江、资江、沅江、澧水干流的河道，", "省人民政府水行政主管部门", .organize, "实施管理", false, false⟩
theorem rule_ec2268f15ef2_5 (e : Evidence) :
    review check_ec2268f15ef2_5 e = .missing ↔ gap check_ec2268f15ef2_5 e :=
  gap_iff check_ec2268f15ef2_5 e
example : tests check_ec2268f15ef2_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第六条（节选）　河道、湖泊的具体管理范围，由管理该河道、湖泊的水行政主管部门依法提出方案，
制定编制主体
-/
def check_ec2268f15ef2_6 : Rule := ⟨"河道、湖泊的具体管理范围，", "管理该河道、湖泊的水行政主管部门", .prepare, "提出方案", true, false⟩
theorem rule_ec2268f15ef2_6 (e : Evidence) :
    review check_ec2268f15ef2_6 e = .missing ↔ gap check_ec2268f15ef2_6 e :=
  gap_iff check_ec2268f15ef2_6 e
example : tests check_ec2268f15ef2_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十七条（节选）　重点中型水库汛期调度运用计划，由有关设区的市、自治州防汛指挥机构组织拟定，
组织实施主体
-/
def check_ec2268f15ef2_17 : Rule := ⟨"重点中型水库汛期调度运用计划，", "有关设区的市、自治州防汛指挥机构", .organize, "组织拟定", false, false⟩
theorem rule_ec2268f15ef2_17 (e : Evidence) :
    review check_ec2268f15ef2_17 e = .missing ↔ gap check_ec2268f15ef2_17 e :=
  gap_iff check_ec2268f15ef2_17 e
example : tests check_ec2268f15ef2_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第二十三条（节选）　严重破坏性地震的震后救灾与重建方案，由省人民政府制定，
制定编制主体
-/
def check_119536dbe657_23 : Rule := ⟨"严重破坏性地震的震后救灾与重建方案，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_119536dbe657_23 (e : Evidence) :
    review check_119536dbe657_23 e = .missing ↔ gap check_119536dbe657_23 e :=
  gap_iff check_119536dbe657_23 e
example : tests check_119536dbe657_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二十八条（节选）　高等学校的办学水平、教学质量经评估不合格的，由省人民政府教育行政部门责令限期整改；
责令改正主体
-/
def check_d743c0f69e36_28 : Rule := ⟨"高等学校的办学水平、教学质量经评估不合格的，", "省人民政府教育行政部门", .orderCorrection, "责令限期整改", false, false⟩
theorem rule_d743c0f69e36_28 (e : Evidence) :
    review check_d743c0f69e36_28 e = .missing ↔ gap check_d743c0f69e36_28 e :=
  gap_iff check_d743c0f69e36_28 e
example : tests check_d743c0f69e36_28 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第十六条（节选）　跨村的小型农田水利设施，由乡镇水利管理机构负责组织维护管理；
办理管理主体
-/
def check_1dfa1eef3b32_16 : Rule := ⟨"跨村的小型农田水利设施，", "乡镇水利管理机构", .administer, "负责组织维护管理", false, false⟩
theorem rule_1dfa1eef3b32_16 (e : Evidence) :
    review check_1dfa1eef3b32_16 e = .missing ↔ gap check_1dfa1eef3b32_16 e :=
  gap_iff check_1dfa1eef3b32_16 e
example : tests check_1dfa1eef3b32_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十四条（节选）　文物保护单位的修缮、迁移、重建，由取得文物保护工程资质证书的单位承担。
办理管理主体
-/
def check_62f449e0197c_14 : Rule := ⟨"文物保护单位的修缮、迁移、重建，", "取得文物保护工程资质证书的单位", .administer, "承担", false, false⟩
theorem rule_62f449e0197c_14 (e : Evidence) :
    review check_62f449e0197c_14 e = .missing ↔ gap check_62f449e0197c_14 e :=
  gap_iff check_62f449e0197c_14 e
example : tests check_62f449e0197c_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十九条（节选）　配合建设工程进行的考古调查、勘探、发掘，由省文物行政部门组织实施；
组织实施主体
-/
def check_62f449e0197c_19 : Rule := ⟨"配合建设工程进行的考古调查、勘探、发掘，", "省文物行政部门", .organize, "组织实施", false, false⟩
theorem rule_62f449e0197c_19 (e : Evidence) :
    review check_62f449e0197c_19 e = .missing ↔ gap check_62f449e0197c_19 e :=
  gap_iff check_62f449e0197c_19 e
example : tests check_62f449e0197c_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第二十二条（节选）　遇有重要发现的，由省文物行政部门及时报国务院文物行政部门处理。
办理管理主体
-/
def check_62f449e0197c_22 : Rule := ⟨"遇有重要发现的，", "省文物行政部门及时报国务院文物行政部门", .administer, "处理", false, false⟩
theorem rule_62f449e0197c_22 (e : Evidence) :
    review check_62f449e0197c_22 e = .missing ↔ gap check_62f449e0197c_22 e :=
  gap_iff check_62f449e0197c_22 e
example : tests check_62f449e0197c_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第二十五条（节选）　配合建设工程进行的考古调查、勘探、发掘所需费用，列入建设单位工程预算，由建设单位支付。
办理管理主体
-/
def check_62f449e0197c_25 : Rule := ⟨"配合建设工程进行的考古调查、勘探、发掘所需费用，列入建设单位工程预算，", "建设单位", .administer, "支付", false, false⟩
theorem rule_62f449e0197c_25 (e : Evidence) :
    review check_62f449e0197c_25 e = .missing ↔ gap check_62f449e0197c_25 e :=
  gap_iff check_62f449e0197c_25 e
example : tests check_62f449e0197c_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第六条（节选）　定价目录由省人民政府价格主管部门向社会公布。
公告发布主体
-/
def check_5b96e9738f0e_6 : Rule := ⟨"定价目录", "省人民政府价格主管部门", .publish, "向社会公布", false, false⟩
theorem rule_5b96e9738f0e_6 (e : Evidence) :
    review check_5b96e9738f0e_6 e = .missing ↔ gap check_5b96e9738f0e_6 e :=
  gap_iff check_5b96e9738f0e_6 e
example : tests check_5b96e9738f0e_6 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十条（节选）　听证会由价格主管部门组织进行。
组织实施主体
-/
def check_5b96e9738f0e_10 : Rule := ⟨"听证会", "价格主管部门", .organize, "组织进行", false, false⟩
theorem rule_5b96e9738f0e_10 (e : Evidence) :
    review check_5b96e9738f0e_10 e = .missing ↔ gap check_5b96e9738f0e_10 e :=
  gap_iff check_5b96e9738f0e_10 e
example : tests check_5b96e9738f0e_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十一条（节选）　森林公园批准设立后，由审批机关向社会公布，
公告发布主体
-/
def check_38973eedc423_11 : Rule := ⟨"森林公园批准设立后，", "审批机关", .publish, "向社会公布", false, false⟩
theorem rule_38973eedc423_11 (e : Evidence) :
    review check_38973eedc423_11 e = .missing ↔ gap check_38973eedc423_11 e :=
  gap_iff check_38973eedc423_11 e
example : tests check_38973eedc423_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三条（节选）　外围保护地带的具体界限，由张家界市人民政府依法确定，
决定审批主体
-/
def check_74947b0dd3d5_3 : Rule := ⟨"外围保护地带的具体界限，", "张家界市人民政府", .decide, "确定", true, false⟩
theorem rule_74947b0dd3d5_3 (e : Evidence) :
    review check_74947b0dd3d5_3 e = .missing ↔ gap check_74947b0dd3d5_3 e :=
  gap_iff check_74947b0dd3d5_3 e
example : tests check_74947b0dd3d5_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第八条（节选）　保护范围在同一县级行政区域内的水利工程，由县（市、区）人民政府水行政主管部门监督管理。
办理管理主体
-/
def check_d4af416641b6_8 : Rule := ⟨"保护范围在同一县级行政区域内的水利工程，", "县（市、区）人民政府水行政主管部门", .administer, "监督管理", false, false⟩
theorem rule_d4af416641b6_8 (e : Evidence) :
    review check_d4af416641b6_8 e = .missing ↔ gap check_d4af416641b6_8 e :=
  gap_iff check_d4af416641b6_8 e
example : tests check_d4af416641b6_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十八条（节选）　洞庭湖水域的港口、码头作业范围内的漂浮物和影响水环境的水生植物，由港口、码头的经营管理单位负责打捞。
办理管理主体
-/
def check_d5d34d1941fb_38 : Rule := ⟨"洞庭湖水域的港口、码头作业范围内的漂浮物和影响水环境的水生植物，", "港口、码头的经营管理单位", .administer, "负责打捞", false, false⟩
theorem rule_d5d34d1941fb_38 (e : Evidence) :
    review check_d5d34d1941fb_38 e = .missing ↔ gap check_d5d34d1941fb_38 e :=
  gap_iff check_d5d34d1941fb_38 e
example : tests check_d5d34d1941fb_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第五条（节选）　渔政检查员由省人民政府考核发证。
办理管理主体
-/
def check_120c656d809b_5 : Rule := ⟨"渔政检查员", "省人民政府", .administer, "考核发证", false, false⟩
theorem rule_120c656d809b_5 (e : Evidence) :
    review check_120c656d809b_5 e = .missing ↔ gap check_120c656d809b_5 e :=
  gap_iff check_120c656d809b_5 e
example : tests check_120c656d809b_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十一条（节选）　在全民所有的水面从事水产养殖的单位和个人，由县级以上人民政府渔业渔政主管部门审核，
决定审批主体
-/
def check_120c656d809b_11 : Rule := ⟨"在全民所有的水面从事水产养殖的单位和个人，", "县级以上人民政府渔业渔政主管部门", .decide, "审核", false, false⟩
theorem rule_120c656d809b_11 (e : Evidence) :
    review check_120c656d809b_11 e = .missing ↔ gap check_120c656d809b_11 e :=
  gap_iff check_120c656d809b_11 e
example : tests check_120c656d809b_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十八条（节选）　跨行政区域的，由上一级人民政府规定禁渔区、禁渔期。
制定编制主体
-/
def check_120c656d809b_28 : Rule := ⟨"跨行政区域的，", "上一级人民政府", .prepare, "规定禁渔区、禁渔期", false, false⟩
theorem rule_120c656d809b_28 (e : Evidence) :
    review check_120c656d809b_28 e = .missing ↔ gap check_120c656d809b_28 e :=
  gap_iff check_120c656d809b_28 e
example : tests check_120c656d809b_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十六条（节选）　湘江干流和主要支流以及东江、双牌、涔天河、欧阳海、水府庙水库等大型水工程，由省人民政府水行政主管部门实施水量调度；
组织实施主体
-/
def check_e44140fc931c_16 : Rule := ⟨"湘江干流和主要支流以及东江、双牌、涔天河、欧阳海、水府庙水库等大型水工程，", "省人民政府水行政主管部门", .organize, "实施水量调度", false, false⟩
theorem rule_e44140fc931c_16 (e : Evidence) :
    review check_e44140fc931c_16 e = .missing ↔ gap check_e44140fc931c_16 e :=
  gap_iff check_e44140fc931c_16 e
example : tests check_e44140fc931c_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十四条（节选）　具体办法由城市人民政府另行规定。
制定编制主体
-/
def check_e37cac71110d_14 : Rule := ⟨"具体办法", "城市人民政府", .prepare, "规定", false, true⟩
theorem rule_e37cac71110d_14 (e : Evidence) :
    review check_e37cac71110d_14 e = .missing ↔ gap check_e37cac71110d_14 e :=
  gap_iff check_e37cac71110d_14 e
example : tests check_e37cac71110d_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十二条（节选）　无法达到国家规定安全距离的，由电力建设单位依法实施拆迁并给予补偿。
组织实施主体
-/
def check_bde946273f03_12 : Rule := ⟨"无法达到国家规定安全距离的，", "电力建设单位", .organize, "实施拆迁并给予补偿", true, false⟩
theorem rule_bde946273f03_12 (e : Evidence) :
    review check_bde946273f03_12 e = .missing ↔ gap check_bde946273f03_12 e :=
  gap_iff check_bde946273f03_12 e
example : tests check_bde946273f03_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第三十二条（节选）　具体办法由省国有资产监督管理机构负责制定。
办理管理主体
-/
def check_5972eb4140d5_32 : Rule := ⟨"具体办法", "省国有资产监督管理机构", .administer, "负责制定", false, false⟩
theorem rule_5972eb4140d5_32 (e : Evidence) :
    review check_5972eb4140d5_32 e = .missing ↔ gap check_5972eb4140d5_32 e :=
  gap_iff check_5972eb4140d5_32 e
example : tests check_5972eb4140d5_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十六条（节选）　协商不成的，由发证机关裁决；
决定审批主体
-/
def check_f909db27834b_46 : Rule := ⟨"协商不成的，", "发证机关", .decide, "裁决", false, false⟩
theorem rule_f909db27834b_46 (e : Evidence) :
    review check_f909db27834b_46 e = .missing ↔ gap check_f909db27834b_46 e :=
  gap_iff check_f909db27834b_46 e
example : tests check_f909db27834b_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十七条（节选）　拒不退回的，由社会保险行政部门、社会保险经办机构依法处理。
办理管理主体
-/
def check_6201debd981a_27 : Rule := ⟨"拒不退回的，", "社会保险行政部门、社会保险经办机构", .administer, "处理", true, false⟩
theorem rule_6201debd981a_27 (e : Evidence) :
    review check_6201debd981a_27 e = .missing ↔ gap check_6201debd981a_27 e :=
  gap_iff check_6201debd981a_27 e
example : tests check_6201debd981a_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第十五条（节选）　对已列入名录的红色资源，因灭失、损毁等原因致使价值丧失、降低的，由红色资源保护和利用联席会议提出调整方案，
制定编制主体
-/
def check_01b09441d620_15 : Rule := ⟨"对已列入名录的红色资源，因灭失、损毁等原因致使价值丧失、降低的，", "红色资源保护和利用联席会议", .prepare, "提出调整方案", false, false⟩
theorem rule_01b09441d620_15 (e : Evidence) :
    review check_01b09441d620_15 e = .missing ↔ gap check_01b09441d620_15 e :=
  gap_iff check_01b09441d620_15 e
example : tests check_01b09441d620_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第二十七条（节选）　职工代表大会所需活动经费，由本单位承担。
办理管理主体
-/
def check_ea90f1dccf19_27 : Rule := ⟨"职工代表大会所需活动经费，", "本单位", .administer, "承担", false, false⟩
theorem rule_ea90f1dccf19_27 (e : Evidence) :
    review check_ea90f1dccf19_27 e = .missing ↔ gap check_ea90f1dccf19_27 e :=
  gap_iff check_ea90f1dccf19_27 e
example : tests check_ea90f1dccf19_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十四条（节选）　血吸虫病纳入医疗、工伤保险范围的具体办法，由省人民政府另行制定。
制定编制主体
-/
def check_1d70a33be870_24 : Rule := ⟨"血吸虫病纳入医疗、工伤保险范围的具体办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_1d70a33be870_24 (e : Evidence) :
    review check_1d70a33be870_24 e = .missing ↔ gap check_1d70a33be870_24 e :=
  gap_iff check_1d70a33be870_24 e
example : tests check_1d70a33be870_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十条（节选）　发展和改革、财政行政管理部门的行政事业性收费项目和标准，由省发展和改革、省财政行政管理部门共同报省人民政府批准。
决定审批主体
-/
def check_0e36a742b807_10 : Rule := ⟨"发展和改革、财政行政管理部门的行政事业性收费项目和标准，", "省发展和改革、省财政行政管理部门共同报省人民政府", .decide, "批准", false, false⟩
theorem rule_0e36a742b807_10 (e : Evidence) :
    review check_0e36a742b807_10 e = .missing ↔ gap check_0e36a742b807_10 e :=
  gap_iff check_0e36a742b807_10 e
example : tests check_0e36a742b807_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第十四条（节选）　行政执法机关之间发生管辖、行政执法协助、行政执法事项等争议，发生争议的行政执法机关属于同一系统的，由共同的上一级政府部门决定；
决定审批主体
-/
def check_2212b37bff8f_14 : Rule := ⟨"行政执法机关之间发生管辖、行政执法协助、行政执法事项等争议，发生争议的行政执法机关属于同一系统的，", "共同的上一级政府部门", .decide, "决定", false, false⟩
theorem rule_2212b37bff8f_14 (e : Evidence) :
    review check_2212b37bff8f_14 e = .missing ↔ gap check_2212b37bff8f_14 e :=
  gap_iff check_2212b37bff8f_14 e
example : tests check_2212b37bff8f_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第五条（节选）　省重点保护野生动物名录，由省人民政府组织科学论证评估，
组织实施主体
-/
def check_34c58cabc6c3_5 : Rule := ⟨"省重点保护野生动物名录，", "省人民政府", .organize, "组织科学论证评估", false, false⟩
theorem rule_34c58cabc6c3_5 (e : Evidence) :
    review check_34c58cabc6c3_5 e = .missing ↔ gap check_34c58cabc6c3_5 e :=
  gap_iff check_34c58cabc6c3_5 e
example : tests check_34c58cabc6c3_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十三条（节选）　对进入商品交易市场、网络交易平台的野生动物及其制品，由市场监督管理部门监督管理，
办理管理主体
-/
def check_34c58cabc6c3_23 : Rule := ⟨"对进入商品交易市场、网络交易平台的野生动物及其制品，", "市场监督管理部门", .administer, "监督管理", false, false⟩
theorem rule_34c58cabc6c3_23 (e : Evidence) :
    review check_34c58cabc6c3_23 e = .missing ↔ gap check_34c58cabc6c3_23 e :=
  gap_iff check_34c58cabc6c3_23 e
example : tests check_34c58cabc6c3_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二十一条（节选）　铁路沿线的地质灾害风险隐患，属于铁路地界内的，由铁路运输企业负责整治；
办理管理主体
-/
def check_ae299a7a036a_21 : Rule := ⟨"铁路沿线的地质灾害风险隐患，属于铁路地界内的，", "铁路运输企业", .administer, "负责整治", false, false⟩
theorem rule_ae299a7a036a_21 (e : Evidence) :
    review check_ae299a7a036a_21 e = .missing ↔ gap check_ae299a7a036a_21 e :=
  gap_iff check_ae299a7a036a_21 e
example : tests check_ae299a7a036a_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二十六条（节选）　道路建设在后的，安全防护设施和警示标志由道路经营管理单位负责设置、管理和维护；
办理管理主体
-/
def check_ae299a7a036a_26 : Rule := ⟨"道路建设在后的，安全防护设施和警示标志", "道路经营管理单位", .administer, "负责设置、管理和维护", false, false⟩
theorem rule_ae299a7a036a_26 (e : Evidence) :
    review check_ae299a7a036a_26 e = .missing ↔ gap check_ae299a7a036a_26 e :=
  gap_iff check_ae299a7a036a_26 e
example : tests check_ae299a7a036a_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二条（节选）　自创区各个园区的具体范围由省人民政府公布。
公告发布主体
-/
def check_92f6502760a3_2 : Rule := ⟨"自创区各个园区的具体范围", "省人民政府", .publish, "公布", false, false⟩
theorem rule_92f6502760a3_2 (e : Evidence) :
    review check_92f6502760a3_2 e = .missing ↔ gap check_92f6502760a3_2 e :=
  gap_iff check_92f6502760a3_2 e
example : tests check_92f6502760a3_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第四十五条（节选）　风景名胜区管理混乱、违法建设严重等导致其丧失风景名胜资源价值的，由省人民政府林业主管部门责令限期改正；
责令改正主体
-/
def check_5c502569772d_45 : Rule := ⟨"风景名胜区管理混乱、违法建设严重等导致其丧失风景名胜资源价值的，", "省人民政府林业主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_5c502569772d_45 (e : Evidence) :
    review check_5c502569772d_45 e = .missing ↔ gap check_5c502569772d_45 e :=
  gap_iff check_5c502569772d_45 e
example : tests check_5c502569772d_45 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十一条（节选）　县级以上城市饮用水水源地和应急备用水源地、第二水源地名录由省人民政府公布。
公告发布主体
-/
def check_f37370784f9c_11 : Rule := ⟨"县级以上城市饮用水水源地和应急备用水源地、第二水源地名录", "省人民政府", .publish, "公布", false, false⟩
theorem rule_f37370784f9c_11 (e : Evidence) :
    review check_f37370784f9c_11 e = .missing ↔ gap check_f37370784f9c_11 e :=
  gap_iff check_f37370784f9c_11 e
example : tests check_f37370784f9c_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十五条（节选）　饮用水水源保护区的划定和调整，由设区的市、自治州、县（市、区）人民政府提出方案，
制定编制主体
-/
def check_f37370784f9c_15 : Rule := ⟨"饮用水水源保护区的划定和调整，", "设区的市、自治州、县（市、区）人民政府", .prepare, "提出方案", false, false⟩
theorem rule_f37370784f9c_15 (e : Evidence) :
    review check_f37370784f9c_15 e = .missing ↔ gap check_f37370784f9c_15 e :=
  gap_iff check_f37370784f9c_15 e
example : tests check_f37370784f9c_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
