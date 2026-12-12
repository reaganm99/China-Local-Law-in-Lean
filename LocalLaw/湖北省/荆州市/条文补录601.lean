import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十一条（节选）　古城保护规划在报送审批之前，组织编制机关应当听取古城保护专家委员会意见，并向公众征求意见。
条件下的两项义务
-/
def check_be6abbd573cf_11 : Branch := ⟨.dd, "古城保护规划在报送审批之前", "组织编制机关", "听取古城保护专家委员会意见", "向公众征求意见"⟩
theorem rule_be6abbd573cf_11 (e) :
    evaluate check_be6abbd573cf_11 e = .opposed ↔ Violated check_be6abbd573cf_11 e :=
  conflict_iff _ _
example : tests check_be6abbd573cf_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二十五条（节选）　纳入古城人口疏散规划的机关、事业单位、国有企业应当先行外迁出城，不得在古城范围内新建、原地重建、扩建办公场所或者其他设施。
义务与禁止
-/
def check_be6abbd573cf_25 : Branch := ⟨.db, "", "纳入古城人口疏散规划的机关、事业单位、国有企业", "先行外迁出城", "在古城范围内新建、原地重建、扩建办公场所或者其他设施"⟩
theorem rule_be6abbd573cf_25 (e) :
    evaluate check_be6abbd573cf_25 e = .opposed ↔ Violated check_be6abbd573cf_25 e :=
  conflict_iff _ _
example : tests check_be6abbd573cf_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十七条（节选）　业主要求承租尚未处分的配建停车泊位的，建设单位不得以只售不租为由拒绝出租，不得拒绝按月、按年等租期形式出租。
条件下的两项禁止
-/
def check_e7e4a3396f0b_17 : Branch := ⟨.bb, "业主要求承租尚未处分的配建停车泊位的", "建设单位", "以只售不租为由拒绝出租", "拒绝按月、按年等租期形式出租"⟩
theorem rule_e7e4a3396f0b_17 (e) :
    evaluate check_e7e4a3396f0b_17 e = .opposed ↔ Violated check_e7e4a3396f0b_17 e :=
  conflict_iff _ _
example : tests check_e7e4a3396f0b_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二十条（节选）　利用地下空间建设停车设施的，应当依法办理规划、土地、消防等手续，不得影响原有建筑的使用功能和安全。
条件下的义务与禁止
-/
def check_e7e4a3396f0b_20 : Branch := ⟨.db, "利用地下空间建设停车设施的", "", "依法办理规划、土地、消防等手续", "影响原有建筑的使用功能和安全"⟩
theorem rule_e7e4a3396f0b_20 (e) :
    evaluate check_e7e4a3396f0b_20 e = .opposed ↔ Violated check_e7e4a3396f0b_20 e :=
  conflict_iff _ _
example : tests check_e7e4a3396f0b_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二十四条（节选）　实行政府定价的，发展和改革部门应当根据区域位置、停车资源供求状况、经营成本和社会承受能力等因素确定差异化的停车服务收费标准，制定具体收费办法。
分句条件义务
-/
def check_e7e4a3396f0b_24 : Branch := ⟨.d, "实行政府定价的", "发展和改革部门", "根据区域位置、停车资源供求状况、经营成本和社会承受能力等因素确定差异化的停车服务收费标准，制定具体收费办法", ""⟩
theorem rule_e7e4a3396f0b_24 (e) :
    evaluate check_e7e4a3396f0b_24 e = .opposed ↔ Violated check_e7e4a3396f0b_24 e :=
  conflict_iff _ _
example : tests check_e7e4a3396f0b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第三十条（节选）　需要采取交通管制措施的，应当在采取管制措施七日前向社会公告。
分句条件义务
-/
def check_e7e4a3396f0b_30 : Branch := ⟨.d, "需要采取交通管制措施的", "", "在采取管制措施七日前向社会公告", ""⟩
theorem rule_e7e4a3396f0b_30 (e) :
    evaluate check_e7e4a3396f0b_30 e = .opposed ↔ Violated check_e7e4a3396f0b_30 e :=
  conflict_iff _ _
example : tests check_e7e4a3396f0b_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_76a43f957cc2_30 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_76a43f957cc2_30 (e) :
    evaluate check_76a43f957cc2_30 e = .opposed ↔ Violated check_76a43f957cc2_30 e :=
  conflict_iff _ _
example : tests check_76a43f957cc2_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第十一条（节选）　对未落实的，应当要求施工单位立即改正，并及时报告建设单位及相关管理部门。
条件下的两项义务
-/
def check_7c25b2964ba1_11 : Branch := ⟨.dd, "对未落实的", "", "要求施工单位立即改正", "及时报告建设单位及相关管理部门"⟩
theorem rule_7c25b2964ba1_11 (e) :
    evaluate check_7c25b2964ba1_11 e = .opposed ↔ Violated check_7c25b2964ba1_11 e :=
  conflict_iff _ _
example : tests check_7c25b2964ba1_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十二条（节选）　市政管网未覆盖的，应当采取水污染防治措施，不得将未经处理或者处理后不达标的污水直接排入水体。
条件下的义务与禁止
-/
def check_eec162da5149_32 : Branch := ⟨.db, "市政管网未覆盖的", "", "采取水污染防治措施", "将未经处理或者处理后不达标的污水直接排入水体"⟩
theorem rule_eec162da5149_32 (e) :
    evaluate check_eec162da5149_32 e = .opposed ↔ Violated check_eec162da5149_32 e :=
  conflict_iff _ _
example : tests check_eec162da5149_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第四十四条（节选）　发生洪水、暴雨等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。
分句条件义务
-/
def check_eec162da5149_44 : Branch := ⟨.d, "发生洪水、暴雨等自然灾害和水污染事件等突发情况时", "", "协同采取应急预防和处置措施", ""⟩
theorem rule_eec162da5149_44 (e) :
    evaluate check_eec162da5149_44 e = .opposed ↔ Violated check_eec162da5149_44 e :=
  conflict_iff _ _
example : tests check_eec162da5149_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第十六条（节选）　过渡期满后，不得上道路行驶。
分句条件禁止
-/
def check_158a42322335_16 : Branch := ⟨.b, "过渡期满后", "", "上道路行驶", ""⟩
theorem rule_158a42322335_16 (e) :
    evaluate check_158a42322335_16 e = .opposed ↔ Violated check_158a42322335_16 e :=
  conflict_iff _ _
example : tests check_158a42322335_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第二十六条（节选）　劝阻、制止无效的，应当及时向消防救援机构、公安派出所报告。
分句条件义务
-/
def check_158a42322335_26 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向消防救援机构、公安派出所报告", ""⟩
theorem rule_158a42322335_26 (e) :
    evaluate check_158a42322335_26 e = .opposed ↔ Violated check_158a42322335_26 e :=
  conflict_iff _ _
example : tests check_158a42322335_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第十七条（节选）　相关部门接到投诉、举报后，应当及时核实、处理、反馈，并对投诉人、举报人的相关信息予以保密。
条件下的两项义务
-/
def check_de020c3de45f_17 : Branch := ⟨.dd, "相关部门接到投诉、举报后", "", "及时核实、处理、反馈", "对投诉人、举报人的相关信息予以保密"⟩
theorem rule_de020c3de45f_17 (e) :
    evaluate check_de020c3de45f_17 e = .opposed ↔ Violated check_de020c3de45f_17 e :=
  conflict_iff _ _
example : tests check_de020c3de45f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
