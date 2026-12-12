import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第六条（节选）　省和州、县人民政府应当加强青海湖流域生态环境保护的宣传，
加强工作
-/
def check_4ca40e61779d_6 : Rule := ⟨"省和州、县人民政府", .strengthen, "青海湖流域生态环境保护的宣传"⟩
theorem rule_4ca40e61779d_6 (e : Evidence) :
    review check_4ca40e61779d_6 e = .missing ↔ gap check_4ca40e61779d_6 e :=
  gap_iff check_4ca40e61779d_6 e
example : tests check_4ca40e61779d_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十五条（节选）　州、县人民政府应当加强草原基础设施建设和饲草生产基地建设。
加强工作
-/
def check_4ca40e61779d_15 : Rule := ⟨"州、县人民政府", .strengthen, "草原基础设施建设和饲草生产基地建设"⟩
theorem rule_4ca40e61779d_15 (e : Evidence) :
    review check_4ca40e61779d_15 e = .missing ↔ gap check_4ca40e61779d_15 e :=
  gap_iff check_4ca40e61779d_15 e
example : tests check_4ca40e61779d_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十七条（节选）　州、县人民政府应当加强青海湖流域水源涵养林和防风固沙林的保护和建设，
加强工作
-/
def check_4ca40e61779d_17 : Rule := ⟨"州、县人民政府", .strengthen, "青海湖流域水源涵养林和防风固沙林的保护和建设"⟩
theorem rule_4ca40e61779d_17 (e : Evidence) :
    review check_4ca40e61779d_17 e = .missing ↔ gap check_4ca40e61779d_17 e :=
  gap_iff check_4ca40e61779d_17 e
example : tests check_4ca40e61779d_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当加强中医医疗机构信息化建设，
加强工作
-/
def check_2856aecad94c_45 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "中医医疗机构信息化建设"⟩
theorem rule_2856aecad94c_45 (e : Evidence) :
    review check_2856aecad94c_45 e = .missing ↔ gap check_2856aecad94c_45 e :=
  gap_iff check_2856aecad94c_45 e
example : tests check_2856aecad94c_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第十二条（节选）　省人大常委会应当加强对决议、决定贯彻实施情况的监督检查。
加强工作
-/
def check_cd7700c51e5c_12 : Rule := ⟨"省人大常委会", .strengthen, "对决议、决定贯彻实施情况的监督检查"⟩
theorem rule_cd7700c51e5c_12 (e : Evidence) :
    review check_cd7700c51e5c_12 e = .missing ↔ gap check_cd7700c51e5c_12 e :=
  gap_iff check_cd7700c51e5c_12 e
example : tests check_cd7700c51e5c_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十四条（节选）　县级以上人民政府应当加强全民健身对外交流合作，
加强工作
-/
def check_525242599ec7_14 : Rule := ⟨"县级以上人民政府", .strengthen, "全民健身对外交流合作"⟩
theorem rule_525242599ec7_14 (e : Evidence) :
    review check_525242599ec7_14 e = .missing ↔ gap check_525242599ec7_14 e :=
  gap_iff check_525242599ec7_14 e
example : tests check_525242599ec7_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第四条（节选）　可可西里自然遗产地的州、县人民政府应当加强可可西里自然遗产地保护工作的领导。
加强工作
-/
def check_a5cdea476cfb_4 : Rule := ⟨"可可西里自然遗产地的州、县人民政府", .strengthen, "可可西里自然遗产地保护工作的领导"⟩
theorem rule_a5cdea476cfb_4 (e : Evidence) :
    review check_a5cdea476cfb_4 e = .missing ↔ gap check_a5cdea476cfb_4 e :=
  gap_iff check_a5cdea476cfb_4 e
example : tests check_a5cdea476cfb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第八条（节选）　市、县级人民政府应当组织相关部门、专家学者等对拟征收房屋项目是否属于公共利益的情形进行论证。
组织活动
-/
def check_4379b9a28128_8 : Rule := ⟨"市、县级人民政府", .organize, "相关部门、专家学者等对拟征收房屋项目是否属于公共利益的情形进行论证"⟩
theorem rule_4379b9a28128_8 (e : Evidence) :
    review check_4379b9a28128_8 e = .missing ↔ gap check_4379b9a28128_8 e :=
  gap_iff check_4379b9a28128_8 e
example : tests check_4379b9a28128_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第二十条（节选）　省人民政府住房和城乡建设主管部门应当加强房屋征收工作的信息化建设，
加强工作
-/
def check_4379b9a28128_20 : Rule := ⟨"省人民政府住房和城乡建设主管部门", .strengthen, "房屋征收工作的信息化建设"⟩
theorem rule_4379b9a28128_20 (e : Evidence) :
    review check_4379b9a28128_20 e = .missing ↔ gap check_4379b9a28128_20 e :=
  gap_iff check_4379b9a28128_20 e
example : tests check_4379b9a28128_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第二十七条（节选）　县级以上人民政府应当组织编制、实施城镇集中供热规划，
组织活动
-/
def check_938f4dc14bcd_27 : Rule := ⟨"县级以上人民政府", .organize, "编制、实施城镇集中供热规划"⟩
theorem rule_938f4dc14bcd_27 (e : Evidence) :
    review check_938f4dc14bcd_27 e = .missing ↔ gap check_938f4dc14bcd_27 e :=
  gap_iff check_938f4dc14bcd_27 e
example : tests check_938f4dc14bcd_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第十六条（节选）　新闻、广播、电视、网络等媒体单位应当开展安全生产的公益宣传。
开展活动
-/
def check_4a0c77326696_16 : Rule := ⟨"新闻、广播、电视、网络等媒体单位", .conduct, "安全生产的公益宣传"⟩
theorem rule_4a0c77326696_16 (e : Evidence) :
    review check_4a0c77326696_16 e = .missing ↔ gap check_4a0c77326696_16 e :=
  gap_iff check_4a0c77326696_16 e
example : tests check_4a0c77326696_16 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十三条（节选）　财政、审计、教育行政部门应当加强对义务教育经费的检查、审计和监督。
加强工作
-/
def check_824ff4829c3a_53 : Rule := ⟨"财政、审计、教育行政部门", .strengthen, "对义务教育经费的检查、审计和监督"⟩
theorem rule_824ff4829c3a_53 (e : Evidence) :
    review check_824ff4829c3a_53 e = .missing ↔ gap check_824ff4829c3a_53 e :=
  gap_iff check_824ff4829c3a_53 e
example : tests check_824ff4829c3a_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十七条（节选）　各级人民政府及其有关部门、社会团体和企业事业单位应当开展妇女职业教育和实用技术培训，
开展活动
-/
def check_dfad5a081c20_17 : Rule := ⟨"各级人民政府及其有关部门、社会团体和企业事业单位", .conduct, "妇女职业教育和实用技术培训"⟩
theorem rule_dfad5a081c20_17 (e : Evidence) :
    review check_dfad5a081c20_17 e = .missing ↔ gap check_dfad5a081c20_17 e :=
  gap_iff check_dfad5a081c20_17 e
example : tests check_dfad5a081c20_17 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十四条（节选）　妇女组织和有关部门应当加强预防和制止性骚扰的宣传教育。
加强工作
-/
def check_dfad5a081c20_34 : Rule := ⟨"妇女组织和有关部门", .strengthen, "预防和制止性骚扰的宣传教育"⟩
theorem rule_dfad5a081c20_34 (e : Evidence) :
    review check_dfad5a081c20_34 e = .missing ↔ gap check_dfad5a081c20_34 e :=
  gap_iff check_dfad5a081c20_34 e
example : tests check_dfad5a081c20_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第四十四条（节选）　县级以上人民政府水行政管理部门应当加强对水工程建设、取排水、节约用水、水量分配方案和调度计划执行等情况的监督检查，
加强工作
-/
def check_df3cae04d503_44 : Rule := ⟨"县级以上人民政府水行政管理部门", .strengthen, "对水工程建设、取排水、节约用水、水量分配方案和调度计划执行等情况的监督检查"⟩
theorem rule_df3cae04d503_44 (e : Evidence) :
    review check_df3cae04d503_44 e = .missing ↔ gap check_df3cae04d503_44 e :=
  gap_iff check_df3cae04d503_44 e
example : tests check_df3cae04d503_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第十二条（节选）　市场监管部门应当加强对机动车安全技术检验机构的监督管理工作，
加强工作
-/
def check_066e86fbdc3a_12 : Rule := ⟨"市场监管部门", .strengthen, "对机动车安全技术检验机构的监督管理工作"⟩
theorem rule_066e86fbdc3a_12 (e : Evidence) :
    review check_066e86fbdc3a_12 e = .missing ↔ gap check_066e86fbdc3a_12 e :=
  gap_iff check_066e86fbdc3a_12 e
example : tests check_066e86fbdc3a_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第四条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府应当加强对枸杞产业发展工作的领导，
加强工作
-/
def check_bc22e5c01edd_4 : Rule := ⟨"省人民政府和涉及枸杞产业的市、县级人民政府", .strengthen, "对枸杞产业发展工作的领导"⟩
theorem rule_bc22e5c01edd_4 (e : Evidence) :
    review check_bc22e5c01edd_4 e = .missing ↔ gap check_bc22e5c01edd_4 e :=
  gap_iff check_bc22e5c01edd_4 e
example : tests check_bc22e5c01edd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十八条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府应当加强枸杞产业专业人才队伍建设，
加强工作
-/
def check_bc22e5c01edd_38 : Rule := ⟨"省人民政府和涉及枸杞产业的市、县级人民政府", .strengthen, "枸杞产业专业人才队伍建设"⟩
theorem rule_bc22e5c01edd_38 (e : Evidence) :
    review check_bc22e5c01edd_38 e = .missing ↔ gap check_bc22e5c01edd_38 e :=
  gap_iff check_bc22e5c01edd_38 e
example : tests check_bc22e5c01edd_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十条（节选）　档案主管部门、档案馆和机关、团体、企业事业单位以及其他组织应当加强档案工作人员教育培训，
加强工作
-/
def check_fe9300b3a859_10 : Rule := ⟨"档案主管部门、档案馆和机关、团体、企业事业单位以及其他组织", .strengthen, "档案工作人员教育培训"⟩
theorem rule_fe9300b3a859_10 (e : Evidence) :
    review check_fe9300b3a859_10 e = .missing ↔ gap check_fe9300b3a859_10 e :=
  gap_iff check_fe9300b3a859_10 e
example : tests check_fe9300b3a859_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十七条（节选）　档案馆和机关、团体、企业事业单位和其他组织应当加强电子档案备份工作，
加强工作
-/
def check_fe9300b3a859_27 : Rule := ⟨"档案馆和机关、团体、企业事业单位和其他组织", .strengthen, "电子档案备份工作"⟩
theorem rule_fe9300b3a859_27 (e : Evidence) :
    review check_fe9300b3a859_27 e = .missing ↔ gap check_fe9300b3a859_27 e :=
  gap_iff check_fe9300b3a859_27 e
example : tests check_fe9300b3a859_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第二十条（节选）　各级人民政府以及农业农村、民政等有关部门和单位应当加强暖棚等设施建设，
加强工作
-/
def check_6da46b3c6fbf_20 : Rule := ⟨"各级人民政府以及农业农村、民政等有关部门和单位", .strengthen, "暖棚等设施建设"⟩
theorem rule_6da46b3c6fbf_20 (e : Evidence) :
    review check_6da46b3c6fbf_20 e = .missing ↔ gap check_6da46b3c6fbf_20 e :=
  gap_iff check_6da46b3c6fbf_20 e
example : tests check_6da46b3c6fbf_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十三条（节选）　各级人民政府、有关部门和单位应当加强农牧区气象灾害预警信息接收终端建设，
加强工作
-/
def check_6da46b3c6fbf_33 : Rule := ⟨"各级人民政府、有关部门和单位", .strengthen, "农牧区气象灾害预警信息接收终端建设"⟩
theorem rule_6da46b3c6fbf_33 (e : Evidence) :
    review check_6da46b3c6fbf_33 e = .missing ↔ gap check_6da46b3c6fbf_33 e :=
  gap_iff check_6da46b3c6fbf_33 e
example : tests check_6da46b3c6fbf_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第十二条（节选）　公安、民政、人力资源和社会保障等行政部门应当开展对流动人口、失业人员和进城务工人员的法制宣传教育。
开展活动
-/
def check_f407cb3cd8e6_12 : Rule := ⟨"公安、民政、人力资源和社会保障等行政部门", .conduct, "对流动人口、失业人员和进城务工人员的法制宣传教育"⟩
theorem rule_f407cb3cd8e6_12 (e : Evidence) :
    review check_f407cb3cd8e6_12 e = .missing ↔ gap check_f407cb3cd8e6_12 e :=
  gap_iff check_f407cb3cd8e6_12 e
example : tests check_f407cb3cd8e6_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第十六条（节选）　文化新闻出版、广播电视等行政部门应当开展多种形式的法制宣传教育。
开展活动
-/
def check_f407cb3cd8e6_16 : Rule := ⟨"文化新闻出版、广播电视等行政部门", .conduct, "多种形式的法制宣传教育"⟩
theorem rule_f407cb3cd8e6_16 (e : Evidence) :
    review check_f407cb3cd8e6_16 e = .missing ↔ gap check_f407cb3cd8e6_16 e :=
  gap_iff check_f407cb3cd8e6_16 e
example : tests check_f407cb3cd8e6_16 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第二十五条（节选）　湟水流域县级以上人民政府生态环境主管部门应当加强对本行政区域内污染物排放情况，
加强工作
-/
def check_886bc59cec07_25 : Rule := ⟨"湟水流域县级以上人民政府生态环境主管部门", .strengthen, "对本行政区域内污染物排放情况"⟩
theorem rule_886bc59cec07_25 (e : Evidence) :
    review check_886bc59cec07_25 e = .missing ↔ gap check_886bc59cec07_25 e :=
  gap_iff check_886bc59cec07_25 e
example : tests check_886bc59cec07_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十一条（节选）　湟水流域各级人民政府、有关部门、企业事业单位应当加强生态环境保护，
加强工作
-/
def check_886bc59cec07_31 : Rule := ⟨"湟水流域各级人民政府、有关部门、企业事业单位", .strengthen, "生态环境保护"⟩
theorem rule_886bc59cec07_31 (e : Evidence) :
    review check_886bc59cec07_31 e = .missing ↔ gap check_886bc59cec07_31 e :=
  gap_iff check_886bc59cec07_31 e
example : tests check_886bc59cec07_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第二十五条（节选）　县级以上人民政府应当加强湿地与其周边地区的整体协调，
加强工作
-/
def check_5b2da4494e73_25 : Rule := ⟨"县级以上人民政府", .strengthen, "湿地与其周边地区的整体协调"⟩
theorem rule_5b2da4494e73_25 (e : Evidence) :
    review check_5b2da4494e73_25 e = .missing ↔ gap check_5b2da4494e73_25 e :=
  gap_iff check_5b2da4494e73_25 e
example : tests check_5b2da4494e73_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第三十二条（节选）　县级以上人民政府应当加强盐湖产业用地保障，
加强工作
-/
def check_39a728ffefc6_32 : Rule := ⟨"县级以上人民政府", .strengthen, "盐湖产业用地保障"⟩
theorem rule_39a728ffefc6_32 (e : Evidence) :
    review check_39a728ffefc6_32 e = .missing ↔ gap check_39a728ffefc6_32 e :=
  gap_iff check_39a728ffefc6_32 e
example : tests check_39a728ffefc6_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十六条（节选）　出版发行单位应当加强科普书籍和科普音像制品的出版和发行；
加强工作
-/
def check_1c0ae4883950_16 : Rule := ⟨"出版发行单位", .strengthen, "科普书籍和科普音像制品的出版和发行"⟩
theorem rule_1c0ae4883950_16 (e : Evidence) :
    review check_1c0ae4883950_16 e = .missing ↔ gap check_1c0ae4883950_16 e :=
  gap_iff check_1c0ae4883950_16 e
example : tests check_1c0ae4883950_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第十七条（节选）　政府统计机构应当加强对采取政府购买服务方式委托开展的统计活动的监督管理。
加强工作
-/
def check_2cfdc4feda78_17 : Rule := ⟨"政府统计机构", .strengthen, "对采取政府购买服务方式委托开展的统计活动的监督管理"⟩
theorem rule_2cfdc4feda78_17 (e : Evidence) :
    review check_2cfdc4feda78_17 e = .missing ↔ gap check_2cfdc4feda78_17 e :=
  gap_iff check_2cfdc4feda78_17 e
example : tests check_2cfdc4feda78_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第六条（节选）　邮政企业、快递企业应当加强服务质量管理，
加强工作
-/
def check_66dc5d6ff3a0_6 : Rule := ⟨"邮政企业、快递企业", .strengthen, "服务质量管理"⟩
theorem rule_66dc5d6ff3a0_6 (e : Evidence) :
    review check_66dc5d6ff3a0_6 e = .missing ↔ gap check_66dc5d6ff3a0_6 e :=
  gap_iff check_66dc5d6ff3a0_6 e
example : tests check_66dc5d6ff3a0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第二十二条（节选）　监察、审计机关和财政、价格等部门应当加强对非税收入征收管理工作的监督检查，
加强工作
-/
def check_a90a90ede142_22 : Rule := ⟨"监察、审计机关和财政、价格等部门", .strengthen, "对非税收入征收管理工作的监督检查"⟩
theorem rule_a90a90ede142_22 (e : Evidence) :
    review check_a90a90ede142_22 e = .missing ↔ gap check_a90a90ede142_22 e :=
  gap_iff check_a90a90ede142_22 e
example : tests check_a90a90ede142_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
