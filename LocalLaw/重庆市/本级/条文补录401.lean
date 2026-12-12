import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十六条（节选）　当事人依法向人民法院申请调解协议司法确认的，专利管理部门或者调解组织应当予以协助。
条件义务
-/
def check_c490ba76abd3_26 : Clause := .duty "当事人依法向人民法院申请调解协议司法确认的" "专利管理部门或者调解组织" "予以协助"
theorem rule_c490ba76abd3_26 (f : Key → Fact) :
    evaluate check_c490ba76abd3_26 f = .opposed ↔ Opposed check_c490ba76abd3_26 f :=
  opposed_iff _ _
example : probes check_c490ba76abd3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第三十条（节选）　利用财政性资金设立的项目可能产生专利的，项目承担单位应当在结题报告中全面、准确、真实地报告专利成果。
条件义务
-/
def check_c490ba76abd3_30 : Clause := .duty "利用财政性资金设立的项目可能产生专利的" "项目承担单位" "在结题报告中全面、准确、真实地报告专利成果"
theorem rule_c490ba76abd3_30 (f : Key → Fact) :
    evaluate check_c490ba76abd3_30 f = .opposed ↔ Opposed check_c490ba76abd3_30 f :=
  opposed_iff _ _
example : probes check_c490ba76abd3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第九条（节选）　确需合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的，应当征求上一级中医药主管部门意见。
条件义务
-/
def check_d630eb2dfddc_9 : Clause := .duty "确需合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的" "" "征求上一级中医药主管部门意见"
theorem rule_d630eb2dfddc_9 (f : Key → Fact) :
    evaluate check_d630eb2dfddc_9 f = .opposed ↔ Opposed check_d630eb2dfddc_9 f :=
  opposed_iff _ _
example : probes check_d630eb2dfddc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十八条（节选）　将野生动物及其制品作为药品经营和利用的，应当遵守有关药品管理的法律法规。
条件义务
-/
def check_d630eb2dfddc_28 : Clause := .duty "将野生动物及其制品作为药品经营和利用的" "" "遵守有关药品管理的法律法规"
theorem rule_d630eb2dfddc_28 (f : Key → Fact) :
    evaluate check_d630eb2dfddc_28 f = .opposed ↔ Opposed check_d630eb2dfddc_28 f :=
  opposed_iff _ _
example : probes check_d630eb2dfddc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十六条（节选）　市、区县（自治县）人民政府应当鼓励中医药专业技术人员到县级以下医疗机构执业，并加强基层中医药人员接受继续教育、业务培训、进修等保障。
并列义务
-/
def check_d630eb2dfddc_46 : Clause := .both "市、区县（自治县）人民政府" "鼓励中医药专业技术人员到县级以下医疗机构执业" "加强基层中医药人员接受继续教育、业务培训、进修等保障"
theorem rule_d630eb2dfddc_46 (f : Key → Fact) :
    evaluate check_d630eb2dfddc_46 f = .opposed ↔ Opposed check_d630eb2dfddc_46 f :=
  opposed_iff _ _
example : probes check_d630eb2dfddc_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十条（节选）　本市适龄儿童、少年在非户籍所在地入学的，其父母或者其他法定监护人应当告知户籍所在地乡镇人民政府、街道办事处。
条件义务
-/
def check_309203bf7c3a_10 : Clause := .duty "本市适龄儿童、少年在非户籍所在地入学的" "其父母或者其他法定监护人" "告知户籍所在地乡镇人民政府、街道办事处"
theorem rule_309203bf7c3a_10 (f : Key → Fact) :
    evaluate check_309203bf7c3a_10 f = .opposed ↔ Opposed check_309203bf7c3a_10 f :=
  opposed_iff _ _
example : probes check_309203bf7c3a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十三条（节选）　居民（村民）委员会发现未入学的适龄儿童、少年或者辍学学生的，应当及时向乡镇人民政府、街道办事处报告。
条件义务
-/
def check_309203bf7c3a_13 : Clause := .duty "居民（村民）委员会发现未入学的适龄儿童、少年或者辍学学生的" "" "及时向乡镇人民政府、街道办事处报告"
theorem rule_309203bf7c3a_13 (f : Key → Fact) :
    evaluate check_309203bf7c3a_13 f = .opposed ↔ Opposed check_309203bf7c3a_13 f :=
  opposed_iff _ _
example : probes check_309203bf7c3a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十六条（节选）　适龄儿童、少年达到九年义务教育文化程度的，学校应当颁发毕业证书。
条件义务
-/
def check_309203bf7c3a_16 : Clause := .duty "适龄儿童、少年达到九年义务教育文化程度的" "学校" "颁发毕业证书"
theorem rule_309203bf7c3a_16 (f : Key → Fact) :
    evaluate check_309203bf7c3a_16 f = .opposed ↔ Opposed check_309203bf7c3a_16 f :=
  opposed_iff _ _
example : probes check_309203bf7c3a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十四条（节选）　普通学校应当接收具有接受普通教育能力的残疾适龄儿童、少年随班就读，并为其学习、康复提供帮助。
并列义务
-/
def check_309203bf7c3a_24 : Clause := .both "普通学校" "接收具有接受普通教育能力的残疾适龄儿童、少年随班就读" "为其学习、康复提供帮助"
theorem rule_309203bf7c3a_24 (f : Key → Fact) :
    evaluate check_309203bf7c3a_24 f = .opposed ↔ Opposed check_309203bf7c3a_24 f :=
  opposed_iff _ _
example : probes check_309203bf7c3a_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三十八条（节选）　市质量技术监督部门、市工商行政管理部门应当编制重大产品质量安全事故处置预案，并组织协调事故的调查处理。
并列义务
-/
def check_0dd2d8b7571c_38 : Clause := .both "市质量技术监督部门、市工商行政管理部门" "编制重大产品质量安全事故处置预案" "组织协调事故的调查处理"
theorem rule_0dd2d8b7571c_38 (f : Key → Fact) :
    evaluate check_0dd2d8b7571c_38 f = .opposed ↔ Opposed check_0dd2d8b7571c_38 f :=
  opposed_iff _ _
example : probes check_0dd2d8b7571c_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三十九条（节选）　举报事项符合市人民政府规定的启动监督抽查程序条件的，质量技术监督部门、工商行政管理部门应当启动监督抽查程序。
条件义务
-/
def check_0dd2d8b7571c_39 : Clause := .duty "举报事项符合市人民政府规定的启动监督抽查程序条件的" "质量技术监督部门、工商行政管理部门" "启动监督抽查程序"
theorem rule_0dd2d8b7571c_39 (f : Key → Fact) :
    evaluate check_0dd2d8b7571c_39 f = .opposed ↔ Opposed check_0dd2d8b7571c_39 f :=
  opposed_iff _ _
example : probes check_0dd2d8b7571c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第二十八条（节选）　用人单位通过人力资源市场招用人员的，人力资源服务机构应当核实求职者所提供的个人身份的基本信息。
条件义务
-/
def check_36aa6ed1d30c_28 : Clause := .duty "用人单位通过人力资源市场招用人员的" "人力资源服务机构" "核实求职者所提供的个人身份的基本信息"
theorem rule_36aa6ed1d30c_28 (f : Key → Fact) :
    evaluate check_36aa6ed1d30c_28 f = .opposed ↔ Opposed check_36aa6ed1d30c_28 f :=
  opposed_iff _ _
example : probes check_36aa6ed1d30c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第九条（节选）　市、区县（自治县）人民政府应当结合本行政区域的经济、社会等实际情况依法编制人口发展规划，并将其纳入国民经济和社会发展计划。
并列义务
-/
def check_300e74380f35_9 : Clause := .both "市、区县（自治县）人民政府" "结合本行政区域的经济、社会等实际情况依法编制人口发展规划" "将其纳入国民经济和社会发展计划"
theorem rule_300e74380f35_9 (f : Key → Fact) :
    evaluate check_300e74380f35_9 f = .opposed ↔ Opposed check_300e74380f35_9 f :=
  opposed_iff _ _
example : probes check_300e74380f35_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十四条（节选）　村民委员会、居民委员会应当依法做好人口与计划生育工作，并将其纳入村民和居民自治规范。
并列义务
-/
def check_300e74380f35_14 : Clause := .both "村民委员会、居民委员会" "依法做好人口与计划生育工作" "将其纳入村民和居民自治规范"
theorem rule_300e74380f35_14 (f : Key → Fact) :
    evaluate check_300e74380f35_14 f = .opposed ↔ Opposed check_300e74380f35_14 f :=
  opposed_iff _ _
example : probes check_300e74380f35_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第二十四条（节选）　职工参加婚前、孕前、产前医学检查的，所在单位应当支持。
条件义务
-/
def check_300e74380f35_24 : Clause := .duty "职工参加婚前、孕前、产前医学检查的" "所在单位" "支持"
theorem rule_300e74380f35_24 (f : Key → Fact) :
    evaluate check_300e74380f35_24 f = .opposed ↔ Opposed check_300e74380f35_24 f :=
  opposed_iff _ _
example : probes check_300e74380f35_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第七条（节选）　在市人民代表大会会议期间提出的，应当在会前做好准备。
条件义务
-/
def check_4dde4c1cf394_7 : Clause := .duty "在市人民代表大会会议期间提出的" "" "在会前做好准备"
theorem rule_4dde4c1cf394_7 (f : Key → Fact) :
    evaluate check_4dde4c1cf394_7 f = .opposed ↔ Opposed check_4dde4c1cf394_7 f :=
  opposed_iff _ _
example : probes check_4dde4c1cf394_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二十四条（节选）　承办单位应当于每年第四季度向代表寄送本年度和上一年承诺事项的落实情况和回执，并向市人大常委会人代工委报送承诺事项台账。
并列义务
-/
def check_4dde4c1cf394_24 : Clause := .both "承办单位" "于每年第四季度向代表寄送本年度和上一年承诺事项的落实情况和回执" "向市人大常委会人代工委报送承诺事项台账"
theorem rule_4dde4c1cf394_24 (f : Key → Fact) :
    evaluate check_4dde4c1cf394_24 f = .opposed ↔ Opposed check_4dde4c1cf394_24 f :=
  opposed_iff _ _
example : probes check_4dde4c1cf394_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十一条（节选）　因病或其他特殊原因不能出席的，应当会前以书面形式通过常委会办公厅向会议召集人请假。
条件义务
-/
def check_e4757f3902c2_11 : Clause := .duty "因病或其他特殊原因不能出席的" "" "会前以书面形式通过常委会办公厅向会议召集人请假"
theorem rule_e4757f3902c2_11 (f : Key → Fact) :
    evaluate check_e4757f3902c2_11 f = .opposed ↔ Opposed check_e4757f3902c2_11 f :=
  opposed_iff _ _
example : probes check_e4757f3902c2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十九条（节选）　属于地方性法规案的，应当附有法规草案或者立法要旨及其说明。
条件义务
-/
def check_d51fe30272d4_29 : Clause := .duty "属于地方性法规案的" "" "附有法规草案或者立法要旨及其说明"
theorem rule_d51fe30272d4_29 (f : Key → Fact) :
    evaluate check_d51fe30272d4_29 f = .opposed ↔ Opposed check_d51fe30272d4_29 f :=
  opposed_iff _ _
example : probes check_d51fe30272d4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十三条（节选）　市人大常委会决定接受其辞职请求的，应当报市人民代表大会下次会议备案。
条件义务
-/
def check_d51fe30272d4_53 : Clause := .duty "市人大常委会决定接受其辞职请求的" "" "报市人民代表大会下次会议备案"
theorem rule_d51fe30272d4_53 (f : Key → Fact) :
    evaluate check_d51fe30272d4_53 f = .opposed ↔ Opposed check_d51fe30272d4_53 f :=
  opposed_iff _ _
example : probes check_d51fe30272d4_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十五条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_d51fe30272d4_65 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_d51fe30272d4_65 (f : Key → Fact) :
    evaluate check_d51fe30272d4_65 f = .opposed ↔ Opposed check_d51fe30272d4_65 f :=
  opposed_iff _ _
example : probes check_d51fe30272d4_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十五条（节选）　当事人要求调换人民调解员的，人民调解委员会应当予以调换。
条件义务
-/
def check_d7c2c61d3d90_25 : Clause := .duty "当事人要求调换人民调解员的" "人民调解委员会" "予以调换"
theorem rule_d7c2c61d3d90_25 (f : Key → Fact) :
    evaluate check_d7c2c61d3d90_25 f = .opposed ↔ Opposed check_d7c2c61d3d90_25 f :=
  opposed_iff _ _
example : probes check_d7c2c61d3d90_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第二十条（节选）　建设单位未取得建设项目防空地下室审核通知书的，规划行政管理部门不得签发建设工程规划许可证。
条件禁止
-/
def check_5bd3ef40f0e4_20 : Clause := .ban "建设单位未取得建设项目防空地下室审核通知书的" "规划行政管理部门" "签发建设工程规划许可证"
theorem rule_5bd3ef40f0e4_20 (f : Key → Fact) :
    evaluate check_5bd3ef40f0e4_20 f = .opposed ↔ Opposed check_5bd3ef40f0e4_20 f :=
  opposed_iff _ _
example : probes check_5bd3ef40f0e4_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十七条（节选）　市场主体因自然灾害、事故灾难或者公共卫生事件等突发事件造成生产经营困难的，市、区县（自治县）人民政府应当依法及时制定救助、安置以及推动经济社会稳定持续发展的相关措施并组织实施。
条件义务
-/
def check_f5a18c8da102_37 : Clause := .duty "市场主体因自然灾害、事故灾难或者公共卫生事件等突发事件造成生产经营困难的" "市、区县（自治县）人民政府" "依法及时制定救助、安置以及推动经济社会稳定持续发展的相关措施并组织实施"
theorem rule_f5a18c8da102_37 (f : Key → Fact) :
    evaluate check_f5a18c8da102_37 f = .opposed ↔ Opposed check_f5a18c8da102_37 f :=
  opposed_iff _ _
example : probes check_f5a18c8da102_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十八条（节选）　制定机关应当按照职责清理不符合优化营商环境要求的有关地方性法规、政府规章、规范性文件，并按照法定程序及时处理。
并列义务
-/
def check_f5a18c8da102_58 : Clause := .both "制定机关" "按照职责清理不符合优化营商环境要求的有关地方性法规、政府规章、规范性文件" "按照法定程序及时处理"
theorem rule_f5a18c8da102_58 (f : Key → Fact) :
    evaluate check_f5a18c8da102_58 f = .opposed ↔ Opposed check_f5a18c8da102_58 f :=
  opposed_iff _ _
example : probes check_f5a18c8da102_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十四条（节选）　电力建设需要征收土地的，应当依法补偿。
条件义务
-/
def check_9b38fdc929af_14 : Clause := .duty "电力建设需要征收土地的" "" "依法补偿"
theorem rule_9b38fdc929af_14 (f : Key → Fact) :
    evaluate check_9b38fdc929af_14 f = .opposed ↔ Opposed check_9b38fdc929af_14 f :=
  opposed_iff _ _
example : probes check_9b38fdc929af_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第三十四条（节选）　供电企业选择预存电费收费方式的，不得超过用户一个月预计用电量的电费。
条件禁止
-/
def check_9b38fdc929af_34 : Clause := .ban "供电企业选择预存电费收费方式的" "" "超过用户一个月预计用电量的电费"
theorem rule_9b38fdc929af_34 (f : Key → Fact) :
    evaluate check_9b38fdc929af_34 f = .opposed ↔ Opposed check_9b38fdc929af_34 f :=
  opposed_iff _ _
example : probes check_9b38fdc929af_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十五条（节选）　供电企业不能按照规定时限恢复供电的，应当向用电人说明原因。
条件义务
-/
def check_9b38fdc929af_45 : Clause := .duty "供电企业不能按照规定时限恢复供电的" "" "向用电人说明原因"
theorem rule_9b38fdc929af_45 (f : Key → Fact) :
    evaluate check_9b38fdc929af_45 f = .opposed ↔ Opposed check_9b38fdc929af_45 f :=
  opposed_iff _ _
example : probes check_9b38fdc929af_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十二条（节选）　征收、征用供销合作社资产的，应当依法给予补偿。
条件义务
-/
def check_b6d4c568f101_12 : Clause := .duty "征收、征用供销合作社资产的" "" "依法给予补偿"
theorem rule_b6d4c568f101_12 (f : Key → Fact) :
    evaluate check_b6d4c568f101_12 f = .opposed ↔ Opposed check_b6d4c568f101_12 f :=
  opposed_iff _ _
example : probes check_b6d4c568f101_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十九条（节选）　政府及其有关部门未兑现承诺的，应当依法承担责任。
条件义务
-/
def check_6021afe05ab6_29 : Clause := .duty "政府及其有关部门未兑现承诺的" "" "依法承担责任"
theorem rule_6021afe05ab6_29 (f : Key → Fact) :
    evaluate check_6021afe05ab6_29 f = .opposed ↔ Opposed check_6021afe05ab6_29 f :=
  opposed_iff _ _
example : probes check_6021afe05ab6_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十一条（节选）　未在规定期限内作出决定的，应当依法追究相关人员的责任。
条件义务
-/
def check_6021afe05ab6_31 : Clause := .duty "未在规定期限内作出决定的" "" "依法追究相关人员的责任"
theorem rule_6021afe05ab6_31 (f : Key → Fact) :
    evaluate check_6021afe05ab6_31 f = .opposed ↔ Opposed check_6021afe05ab6_31 f :=
  opposed_iff _ _
example : probes check_6021afe05ab6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十九条（节选）　市、区县（自治县）人民政府及其有关部门应当适时对开放具体政策的执行效果进行评估，并根据评估结果及时调整和完善。
并列义务
-/
def check_6021afe05ab6_39 : Clause := .both "市、区县（自治县）人民政府及其有关部门" "适时对开放具体政策的执行效果进行评估" "根据评估结果及时调整和完善"
theorem rule_6021afe05ab6_39 (f : Key → Fact) :
    evaluate check_6021afe05ab6_39 f = .opposed ↔ Opposed check_6021afe05ab6_39 f :=
  opposed_iff _ _
example : probes check_6021afe05ab6_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十六条（节选）　国家机关作出支持或者部分支持投诉请求意见的，应当督促有关机关或者组织执行。
条件义务
-/
def check_1c2cf33144fc_46 : Clause := .duty "国家机关作出支持或者部分支持投诉请求意见的" "" "督促有关机关或者组织执行"
theorem rule_1c2cf33144fc_46 (f : Key → Fact) :
    evaluate check_1c2cf33144fc_46 f = .opposed ↔ Opposed check_1c2cf33144fc_46 f :=
  opposed_iff _ _
example : probes check_1c2cf33144fc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第十条（节选）　对列入停车场专项规划的，应当在详细规划中作出合理安排。
条件义务
-/
def check_6771ebc2688f_10 : Clause := .duty "对列入停车场专项规划的" "" "在详细规划中作出合理安排"
theorem rule_6771ebc2688f_10 (f : Key → Fact) :
    evaluate check_6771ebc2688f_10 f = .opposed ↔ Opposed check_6771ebc2688f_10 f :=
  opposed_iff _ _
example : probes check_6771ebc2688f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第三十五条（节选）　专用停车场实行错时共享停车的，机动车驾驶人应当按照约定的时段停车。
条件义务
-/
def check_6771ebc2688f_35 : Clause := .duty "专用停车场实行错时共享停车的" "机动车驾驶人" "按照约定的时段停车"
theorem rule_6771ebc2688f_35 (f : Key → Fact) :
    evaluate check_6771ebc2688f_35 f = .opposed ↔ Opposed check_6771ebc2688f_35 f :=
  opposed_iff _ _
example : probes check_6771ebc2688f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第四十三条（节选）　限时段路内停车泊位影响交通运行和安全的，应当及时调整或者撤除。
条件义务
-/
def check_6771ebc2688f_43 : Clause := .duty "限时段路内停车泊位影响交通运行和安全的" "" "及时调整或者撤除"
theorem rule_6771ebc2688f_43 (f : Key → Fact) :
    evaluate check_6771ebc2688f_43 f = .opposed ↔ Opposed check_6771ebc2688f_43 f :=
  opposed_iff _ _
example : probes check_6771ebc2688f_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第十二条（节选）　基层文化体育组织、村（居）民委员会应当组织本组织成员、本地区村（居）民开展全民健身活动，并协助各级人民政府做好相关工作。
并列义务
-/
def check_324ff434fc20_12 : Clause := .both "基层文化体育组织、村（居）民委员会" "组织本组织成员、本地区村（居）民开展全民健身活动" "协助各级人民政府做好相关工作"
theorem rule_324ff434fc20_12 (f : Key → Fact) :
    evaluate check_324ff434fc20_12 f = .opposed ↔ Opposed check_324ff434fc20_12 f :=
  opposed_iff _ _
example : probes check_324ff434fc20_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第二十七条（节选）　未经审验或者审验不合格的，不得继续投入运营。
条件禁止
-/
def check_e8bbcef12b25_27 : Clause := .ban "未经审验或者审验不合格的" "" "继续投入运营"
theorem rule_e8bbcef12b25_27 (f : Key → Fact) :
    evaluate check_e8bbcef12b25_27 f = .opposed ↔ Opposed check_e8bbcef12b25_27 f :=
  opposed_iff _ _
example : probes check_e8bbcef12b25_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第四十八条（节选）　涉及企业商业秘密和个人隐私的，道路运输管理机构及其工作人员应当保守秘密。
条件义务
-/
def check_e8bbcef12b25_48 : Clause := .duty "涉及企业商业秘密和个人隐私的" "道路运输管理机构及其工作人员" "保守秘密"
theorem rule_e8bbcef12b25_48 (f : Key → Fact) :
    evaluate check_e8bbcef12b25_48 f = .opposed ↔ Opposed check_e8bbcef12b25_48 f :=
  opposed_iff _ _
example : probes check_e8bbcef12b25_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十六条（节选）　已建成的公园绿化用地面积比例、配套建筑比例等未达到国家有关技术标准和规范的，应当逐步调整达到。
条件义务
-/
def check_52d3e02b61e6_16 : Clause := .duty "已建成的公园绿化用地面积比例、配套建筑比例等未达到国家有关技术标准和规范的" "" "逐步调整达到"
theorem rule_52d3e02b61e6_16 (f : Key → Fact) :
    evaluate check_52d3e02b61e6_16 f = .opposed ↔ Opposed check_52d3e02b61e6_16 f :=
  opposed_iff _ _
example : probes check_52d3e02b61e6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十二条（节选）　因城市规划确需改变或调整公园绿地性质和范围的，应当按照法定程序进行。
条件义务
-/
def check_52d3e02b61e6_22 : Clause := .duty "因城市规划确需改变或调整公园绿地性质和范围的" "" "按照法定程序进行"
theorem rule_52d3e02b61e6_22 (f : Key → Fact) :
    evaluate check_52d3e02b61e6_22 f = .opposed ↔ Opposed check_52d3e02b61e6_22 f :=
  opposed_iff _ _
example : probes check_52d3e02b61e6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十五条（节选）　因公园建设需要搬迁或者撤销公园内服务、游乐等设施的，有关单位和个人应当服从。
条件义务
-/
def check_52d3e02b61e6_25 : Clause := .duty "因公园建设需要搬迁或者撤销公园内服务、游乐等设施的" "有关单位和个人" "服从"
theorem rule_52d3e02b61e6_25 (f : Key → Fact) :
    evaluate check_52d3e02b61e6_25 f = .opposed ↔ Opposed check_52d3e02b61e6_25 f :=
  opposed_iff _ _
example : probes check_52d3e02b61e6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第三十八条（节选）　受理投诉、举报、控告的机关应当及时查处，并依照有关规定将查处结果告知投诉人、举报人、控告人。
并列义务
-/
def check_bbf1aaed97cc_38 : Clause := .both "受理投诉、举报、控告的机关" "及时查处" "依照有关规定将查处结果告知投诉人、举报人、控告人"
theorem rule_bbf1aaed97cc_38 (f : Key → Fact) :
    evaluate check_bbf1aaed97cc_38 f = .opposed ↔ Opposed check_bbf1aaed97cc_38 f :=
  opposed_iff _ _
example : probes check_bbf1aaed97cc_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十一条（节选）　经固定公路超限检测站、流动检测点检测发现违法超限的，公路管理机构应当责令当事人在规定的时限内到指定的地点接受处理。
条件义务
-/
def check_bd6e978d743a_41 : Clause := .duty "经固定公路超限检测站、流动检测点检测发现违法超限的" "公路管理机构" "责令当事人在规定的时限内到指定的地点接受处理"
theorem rule_bd6e978d743a_41 (f : Key → Fact) :
    evaluate check_bd6e978d743a_41 f = .opposed ↔ Opposed check_bd6e978d743a_41 f :=
  opposed_iff _ _
example : probes check_bd6e978d743a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十八条（节选）　公路突发事件造成公路以及相关安全防护设施损毁的，应当及时维修、恢复。
条件义务
-/
def check_bd6e978d743a_48 : Clause := .duty "公路突发事件造成公路以及相关安全防护设施损毁的" "" "及时维修、恢复"
theorem rule_bd6e978d743a_48 (f : Key → Fact) :
    evaluate check_bd6e978d743a_48 f = .opposed ↔ Opposed check_bd6e978d743a_48 f :=
  opposed_iff _ _
example : probes check_bd6e978d743a_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五十四条（节选）　公路管理机构、高速公路经营企业应当加强公路服务设施建设，并保持服务设施的完好。
并列义务
-/
def check_bd6e978d743a_54 : Clause := .both "公路管理机构、高速公路经营企业" "加强公路服务设施建设" "保持服务设施的完好"
theorem rule_bd6e978d743a_54 (f : Key → Fact) :
    evaluate check_bd6e978d743a_54 f = .opposed ↔ Opposed check_bd6e978d743a_54 f :=
  opposed_iff _ _
example : probes check_bd6e978d743a_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三十条（节选）　出售、运输犬只或者举办犬只展览、演出、比赛等活动的，应当附有检疫证明。
条件义务
-/
def check_94ba3c592b64_30 : Clause := .duty "出售、运输犬只或者举办犬只展览、演出、比赛等活动的" "" "附有检疫证明"
theorem rule_94ba3c592b64_30 (f : Key → Fact) :
    evaluate check_94ba3c592b64_30 f = .opposed ↔ Opposed check_94ba3c592b64_30 f :=
  opposed_iff _ _
example : probes check_94ba3c592b64_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十一条（节选）　民政、卫生健康、医疗保障等部门应当实行老年人能力综合评估结果在全市范围内数据共享，并推动评估结果在全市范围内互认。
并列义务
-/
def check_d1e863f783fb_21 : Clause := .both "民政、卫生健康、医疗保障等部门" "实行老年人能力综合评估结果在全市范围内数据共享" "推动评估结果在全市范围内互认"
theorem rule_d1e863f783fb_21 (f : Key → Fact) :
    evaluate check_d1e863f783fb_21 f = .opposed ↔ Opposed check_d1e863f783fb_21 f :=
  opposed_iff _ _
example : probes check_d1e863f783fb_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十七条（节选）　区县（自治县）人民政府应当在本辖区内至少建设一所老年大学，并逐步实现乡镇（街道）、村（社区）老年教学点全覆盖。
并列义务
-/
def check_d1e863f783fb_37 : Clause := .both "区县（自治县）人民政府" "在本辖区内至少建设一所老年大学" "逐步实现乡镇（街道）、村（社区）老年教学点全覆盖"
theorem rule_d1e863f783fb_37 (f : Key → Fact) :
    evaluate check_d1e863f783fb_37 f = .opposed ↔ Opposed check_d1e863f783fb_37 f :=
  opposed_iff _ _
example : probes check_d1e863f783fb_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_ad3359e67892_18 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_ad3359e67892_18 (f : Key → Fact) :
    evaluate check_ad3359e67892_18 f = .opposed ↔ Opposed check_ad3359e67892_18 f :=
  opposed_iff _ _
example : probes check_ad3359e67892_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十二条（节选）　本农村集体经济组织成员主张优先权的，应当在农村集体经济组织确定的期间内提出书面申请。
条件义务
-/
def check_10fd189dace9_12 : Clause := .duty "本农村集体经济组织成员主张优先权的" "" "在农村集体经济组织确定的期间内提出书面申请"
theorem rule_10fd189dace9_12 (f : Key → Fact) :
    evaluate check_10fd189dace9_12 f = .opposed ↔ Opposed check_10fd189dace9_12 f :=
  opposed_iff _ _
example : probes check_10fd189dace9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十三条（节选）　需要评估的，农村集体经济组织应当依法委托具有相应资质的评估机构进行评估。
条件义务
-/
def check_10fd189dace9_13 : Clause := .duty "需要评估的" "农村集体经济组织" "依法委托具有相应资质的评估机构进行评估"
theorem rule_10fd189dace9_13 (f : Key → Fact) :
    evaluate check_10fd189dace9_13 f = .opposed ↔ Opposed check_10fd189dace9_13 f :=
  opposed_iff _ _
example : probes check_10fd189dace9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第十三条（节选）　不具备检测条件的，应当委托符合法律、行政法规和国家有关规定的机构进行检测。
条件义务
-/
def check_366746c519ba_13 : Clause := .duty "不具备检测条件的" "" "委托符合法律、行政法规和国家有关规定的机构进行检测"
theorem rule_366746c519ba_13 (f : Key → Fact) :
    evaluate check_366746c519ba_13 f = .opposed ↔ Opposed check_366746c519ba_13 f :=
  opposed_iff _ _
example : probes check_366746c519ba_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第十八条（节选）　需要市人民政府采取措施的，市人民政府农业农村主管部门应当向市人民政府报告。
条件义务
-/
def check_366746c519ba_18 : Clause := .duty "需要市人民政府采取措施的" "市人民政府农业农村主管部门" "向市人民政府报告"
theorem rule_366746c519ba_18 (f : Key → Fact) :
    evaluate check_366746c519ba_18 f = .opposed ↔ Opposed check_366746c519ba_18 f :=
  opposed_iff _ _
example : probes check_366746c519ba_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第十九条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_366746c519ba_19 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_366746c519ba_19 (f : Key → Fact) :
    evaluate check_366746c519ba_19 f = .opposed ↔ Opposed check_366746c519ba_19 f :=
  opposed_iff _ _
example : probes check_366746c519ba_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十九条（节选）　区县（自治县）人力资源社会保障主管部门发现受理案件属于其他人力资源社会保障主管部门管辖的，应当在三个工作日内移送有管辖权的人力资源社会保障主管部门。
条件义务
-/
def check_4a656ddb1a62_19 : Clause := .duty "区县（自治县）人力资源社会保障主管部门发现受理案件属于其他人力资源社会保障主管部门管辖的" "" "在三个工作日内移送有管辖权的人力资源社会保障主管部门"
theorem rule_4a656ddb1a62_19 (f : Key → Fact) :
    evaluate check_4a656ddb1a62_19 f = .opposed ↔ Opposed check_4a656ddb1a62_19 f :=
  opposed_iff _ _
example : probes check_4a656ddb1a62_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第二十一条（节选）　实名举报人有明确有效的联系方式的，人力资源社会保障主管部门应当将处理结果书面告知举报人。
条件义务
-/
def check_4a656ddb1a62_21 : Clause := .duty "实名举报人有明确有效的联系方式的" "人力资源社会保障主管部门" "将处理结果书面告知举报人"
theorem rule_4a656ddb1a62_21 (f : Key → Fact) :
    evaluate check_4a656ddb1a62_21 f = .opposed ↔ Opposed check_4a656ddb1a62_21 f :=
  opposed_iff _ _
example : probes check_4a656ddb1a62_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第二十四条（节选）　被投诉单位在指定期限内不提供的，应当承担不利后果。
条件义务
-/
def check_4a656ddb1a62_24 : Clause := .duty "被投诉单位在指定期限内不提供的" "" "承担不利后果"
theorem rule_4a656ddb1a62_24 (f : Key → Fact) :
    evaluate check_4a656ddb1a62_24 f = .opposed ↔ Opposed check_4a656ddb1a62_24 f :=
  opposed_iff _ _
example : probes check_4a656ddb1a62_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第二十条（节选）　医疗机构需要设置分支医疗机构或者分部、延伸点的，应当按照新设置医疗机构的规定申请办理设置审批手续。
条件义务
-/
def check_7f757487f8e1_20 : Clause := .duty "医疗机构需要设置分支医疗机构或者分部、延伸点的" "" "按照新设置医疗机构的规定申请办理设置审批手续"
theorem rule_7f757487f8e1_20 (f : Key → Fact) :
    evaluate check_7f757487f8e1_20 f = .opposed ↔ Opposed check_7f757487f8e1_20 f :=
  opposed_iff _ _
example : probes check_7f757487f8e1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第二十五条（节选）　医疗机构设置由其统一管理的分部或者延伸点的，市、区县（自治县）卫生健康主管部门应当在原《医疗机构执业许可证》上标注新增执业地址。
条件义务
-/
def check_7f757487f8e1_25 : Clause := .duty "医疗机构设置由其统一管理的分部或者延伸点的" "市、区县（自治县）卫生健康主管部门" "在原《医疗机构执业许可证》上标注新增执业地址"
theorem rule_7f757487f8e1_25 (f : Key → Fact) :
    evaluate check_7f757487f8e1_25 f = .opposed ↔ Opposed check_7f757487f8e1_25 f :=
  opposed_iff _ _
example : probes check_7f757487f8e1_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第二十五条（节选）　确需对控制性详细规划、镇规划、乡规划或者村规划进行修改的，应当同步修改。
条件义务
-/
def check_ddf2fb5a196c_25 : Clause := .duty "确需对控制性详细规划、镇规划、乡规划或者村规划进行修改的" "" "同步修改"
theorem rule_ddf2fb5a196c_25 (f : Key → Fact) :
    evaluate check_ddf2fb5a196c_25 f = .opposed ↔ Opposed check_ddf2fb5a196c_25 f :=
  opposed_iff _ _
example : probes check_ddf2fb5a196c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十八条（节选）　调查未完成的，不得拆除征收范围内的建（构）筑物。
条件禁止
-/
def check_ddf2fb5a196c_38 : Clause := .ban "调查未完成的" "" "拆除征收范围内的建（构）筑物"
theorem rule_ddf2fb5a196c_38 (f : Key → Fact) :
    evaluate check_ddf2fb5a196c_38 f = .opposed ↔ Opposed check_ddf2fb5a196c_38 f :=
  opposed_iff _ _
example : probes check_ddf2fb5a196c_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第二十一条（节选）　对实名举报并提供相关事实和证据的，监督检查部门应当将处理结果告知举报人。
条件义务
-/
def check_1e0c451093a7_21 : Clause := .duty "对实名举报并提供相关事实和证据的" "监督检查部门" "将处理结果告知举报人"
theorem rule_1e0c451093a7_21 (f : Key → Fact) :
    evaluate check_1e0c451093a7_21 f = .opposed ↔ Opposed check_1e0c451093a7_21 f :=
  opposed_iff _ _
example : probes check_1e0c451093a7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第十四条（节选）　有关主管部门审查后发现涉嫌间谍行为的，应当及时通报国家安全机关。
条件义务
-/
def check_60242b3cbdaf_14 : Clause := .duty "有关主管部门审查后发现涉嫌间谍行为的" "" "及时通报国家安全机关"
theorem rule_60242b3cbdaf_14 (f : Key → Fact) :
    evaluate check_60242b3cbdaf_14 f = .opposed ↔ Opposed check_60242b3cbdaf_14 f :=
  opposed_iff _ _
example : probes check_60242b3cbdaf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第十七条（节选）　国家安全机关对涉及国家安全事项的建设项目提出采取国家安全防范措施的，建设单位应当将国家安全防范设施与建设项目统一设计、施工。
条件义务
-/
def check_60242b3cbdaf_17 : Clause := .duty "国家安全机关对涉及国家安全事项的建设项目提出采取国家安全防范措施的" "建设单位" "将国家安全防范设施与建设项目统一设计、施工"
theorem rule_60242b3cbdaf_17 (f : Key → Fact) :
    evaluate check_60242b3cbdaf_17 f = .opposed ↔ Opposed check_60242b3cbdaf_17 f :=
  opposed_iff _ _
example : probes check_60242b3cbdaf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第二十条（节选）　查验中发现存在危害国家安全情形的，国家安全机关应当责令其采取措施立即整改。
条件义务
-/
def check_60242b3cbdaf_20 : Clause := .duty "查验中发现存在危害国家安全情形的" "国家安全机关" "责令其采取措施立即整改"
theorem rule_60242b3cbdaf_20 (f : Key → Fact) :
    evaluate check_60242b3cbdaf_20 f = .opposed ↔ Opposed check_60242b3cbdaf_20 f :=
  opposed_iff _ _
example : probes check_60242b3cbdaf_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四十五条（节选）　区县（自治县）司法行政部门接到投诉的，应当按照国家和本市的有关规定处理。
条件义务
-/
def check_7ec003e486ca_45 : Clause := .duty "区县（自治县）司法行政部门接到投诉的" "" "按照国家和本市的有关规定处理"
theorem rule_7ec003e486ca_45 (f : Key → Fact) :
    evaluate check_7ec003e486ca_45 f = .opposed ↔ Opposed check_7ec003e486ca_45 f :=
  opposed_iff _ _
example : probes check_7ec003e486ca_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十五条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结论反馈制定机关和移送机关。
条件义务
-/
def check_db50c4654fe3_45 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结论反馈制定机关和移送机关"
theorem rule_db50c4654fe3_45 (f : Key → Fact) :
    evaluate check_db50c4654fe3_45 f = .opposed ↔ Opposed check_db50c4654fe3_45 f :=
  opposed_iff _ _
example : probes check_db50c4654fe3_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十二条（节选）　参加入闱的命题人员、命题管理人员应当遵守国家相关保密管理规定，并与市教育考试机构签订保密责任书。
并列义务
-/
def check_dcc49163d979_32 : Clause := .both "参加入闱的命题人员、命题管理人员" "遵守国家相关保密管理规定" "与市教育考试机构签订保密责任书"
theorem rule_dcc49163d979_32 (f : Key → Fact) :
    evaluate check_dcc49163d979_32 f = .opposed ↔ Opposed check_dcc49163d979_32 f :=
  opposed_iff _ _
example : probes check_dcc49163d979_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第十六条（节选）　被征收人对调查登记结果有异议的，区县（自治县）房屋征收部门应当依法核实处理。
条件义务
-/
def check_5ece454ddfa6_16 : Clause := .duty "被征收人对调查登记结果有异议的" "区县（自治县）房屋征收部门" "依法核实处理"
theorem rule_5ece454ddfa6_16 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_16 f = .opposed ↔ Opposed check_5ece454ddfa6_16 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十条（节选）　区县（自治县）房屋征收部门因房屋征收评估、复核评估、鉴定工作需要查询被征收房屋和用于产权调换房屋权属以及相关房地产交易信息的，不动产登记等相关部门和机构应当依法予以协助。
条件义务
-/
def check_5ece454ddfa6_30 : Clause := .duty "区县（自治县）房屋征收部门因房屋征收评估、复核评估、鉴定工作需要查询被征收房屋和用于产权调换房屋权属以及相关房地产交易信息的" "不动产登记等相关部门和机构" "依法予以协助"
theorem rule_5ece454ddfa6_30 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_30 f = .opposed ↔ Opposed check_5ece454ddfa6_30 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十二条（节选）　区县（自治县）房屋征收部门应当向被征收人送达分户评估报告，并告知被征收人有申请复核评估的权利。
并列义务
-/
def check_5ece454ddfa6_32 : Clause := .both "区县（自治县）房屋征收部门" "向被征收人送达分户评估报告" "告知被征收人有申请复核评估的权利"
theorem rule_5ece454ddfa6_32 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_32 f = .opposed ↔ Opposed check_5ece454ddfa6_32 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十条（节选）　征收非住宅房屋的，应当对房屋征收造成的停产停业损失给予补偿。
条件义务
-/
def check_5ece454ddfa6_40 : Clause := .duty "征收非住宅房屋的" "" "对房屋征收造成的停产停业损失给予补偿"
theorem rule_5ece454ddfa6_40 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_40 f = .opposed ↔ Opposed check_5ece454ddfa6_40 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第三十一条（节选）　预编到现役部队和编入预备役部队的预备役人员、预订征召的其他预备役人员离开预备役登记地一个月以上的，应当向其预备役登记地的乡（镇）、街道兵役机构报告去向、联系方式。
条件义务
-/
def check_b2f111a027c4_31 : Clause := .duty "预编到现役部队和编入预备役部队的预备役人员、预订征召的其他预备役人员离开预备役登记地一个月以上的" "" "向其预备役登记地的乡（镇）、街道兵役机构报告去向、联系方式"
theorem rule_b2f111a027c4_31 (f : Key → Fact) :
    evaluate check_b2f111a027c4_31 f = .opposed ↔ Opposed check_b2f111a027c4_31 f :=
  opposed_iff _ _
example : probes check_b2f111a027c4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九条（节选）　已办理权属登记的房屋需要改变原基本单元申请登记的，申请人应当将变更方案报规划自然资源、住房城乡建设等部门审查批准。
条件义务
-/
def check_093e81c0475a_9 : Clause := .duty "已办理权属登记的房屋需要改变原基本单元申请登记的" "申请人" "将变更方案报规划自然资源、住房城乡建设等部门审查批准"
theorem rule_093e81c0475a_9 (f : Key → Fact) :
    evaluate check_093e81c0475a_9 f = .opposed ↔ Opposed check_093e81c0475a_9 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十一条（节选）　采用电子介质的，应当定期异地备份。
条件义务
-/
def check_093e81c0475a_11 : Clause := .duty "采用电子介质的" "" "定期异地备份"
theorem rule_093e81c0475a_11 (f : Key → Fact) :
    evaluate check_093e81c0475a_11 f = .opposed ↔ Opposed check_093e81c0475a_11 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十五条（节选）　监护人代为申请登记的，应当提交证明监护人身份的材料。
条件义务
-/
def check_093e81c0475a_15 : Clause := .duty "监护人代为申请登记的" "" "提交证明监护人身份的材料"
theorem rule_093e81c0475a_15 (f : Key → Fact) :
    evaluate check_093e81c0475a_15 f = .opposed ↔ Opposed check_093e81c0475a_15 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十九条（节选）　申请材料不齐全或者不符合法定形式的，登记机构应当当场一次性书面告知需要补正的内容。
条件义务
-/
def check_093e81c0475a_19 : Clause := .duty "申请材料不齐全或者不符合法定形式的" "登记机构" "当场一次性书面告知需要补正的内容"
theorem rule_093e81c0475a_19 (f : Key → Fact) :
    evaluate check_093e81c0475a_19 f = .opposed ↔ Opposed check_093e81c0475a_19 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十条（节选）　申请登记的土地房屋不在本登记机构管辖区域的，登记机构应当告知申请人向有管辖权的登记机构申请。
条件义务
-/
def check_093e81c0475a_20 : Clause := .duty "申请登记的土地房屋不在本登记机构管辖区域的" "登记机构" "告知申请人向有管辖权的登记机构申请"
theorem rule_093e81c0475a_20 (f : Key → Fact) :
    evaluate check_093e81c0475a_20 f = .opposed ↔ Opposed check_093e81c0475a_20 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十九条（节选）　不能提交原土地使用权证书的，应当提交县级以上人民政府土地使用权批准文件。
条件义务
-/
def check_093e81c0475a_39 : Clause := .duty "不能提交原土地使用权证书的" "" "提交县级以上人民政府土地使用权批准文件"
theorem rule_093e81c0475a_39 (f : Key → Fact) :
    evaluate check_093e81c0475a_39 f = .opposed ↔ Opposed check_093e81c0475a_39 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十八条（节选）　申请房屋用途变更登记的，应当提交原不动产权属证书和规划自然资源、住房城乡建设部门同意用途变更的批准文件。
条件义务
-/
def check_093e81c0475a_58 : Clause := .duty "申请房屋用途变更登记的" "" "提交原不动产权属证书和规划自然资源、住房城乡建设部门同意用途变更的批准文件"
theorem rule_093e81c0475a_58 (f : Key → Fact) :
    evaluate check_093e81c0475a_58 f = .opposed ↔ Opposed check_093e81c0475a_58 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十四条（节选）　申请房屋抵押权预告登记的，应当提交主债权合同、抵押合同或者经预告登记的房屋买卖合同和当事人关于预告登记的约定。
条件义务
-/
def check_093e81c0475a_64 : Clause := .duty "申请房屋抵押权预告登记的" "" "提交主债权合同、抵押合同或者经预告登记的房屋买卖合同和当事人关于预告登记的约定"
theorem rule_093e81c0475a_64 (f : Key → Fact) :
    evaluate check_093e81c0475a_64 f = .opposed ↔ Opposed check_093e81c0475a_64 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十五条（节选）　申请土地使用权转让、抵押预告登记的，应当提交土地使用权转让、抵押合同和当事人关于预告登记的约定。
条件义务
-/
def check_093e81c0475a_65 : Clause := .duty "申请土地使用权转让、抵押预告登记的" "" "提交土地使用权转让、抵押合同和当事人关于预告登记的约定"
theorem rule_093e81c0475a_65 (f : Key → Fact) :
    evaluate check_093e81c0475a_65 f = .opposed ↔ Opposed check_093e81c0475a_65 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十条（节选）　不动产登记簿记载确有错误的，登记机构应当予以更正。
条件义务
-/
def check_093e81c0475a_80 : Clause := .duty "不动产登记簿记载确有错误的" "登记机构" "予以更正"
theorem rule_093e81c0475a_80 (f : Key → Fact) :
    evaluate check_093e81c0475a_80 f = .opposed ↔ Opposed check_093e81c0475a_80 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十六条（节选）　权利人因放弃权利而申请注销登记的，应当提交不动产权属证书、放弃权利声明以及登记机构认为必要的其他材料。
条件义务
-/
def check_093e81c0475a_86 : Clause := .duty "权利人因放弃权利而申请注销登记的" "" "提交不动产权属证书、放弃权利声明以及登记机构认为必要的其他材料"
theorem rule_093e81c0475a_86 (f : Key → Fact) :
    evaluate check_093e81c0475a_86 f = .opposed ↔ Opposed check_093e81c0475a_86 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十七条（节选）　申请抵押权注销登记的，应当提交抵押权消灭的证明材料以及登记机构认为必要的其他材料。
条件义务
-/
def check_093e81c0475a_87 : Clause := .duty "申请抵押权注销登记的" "" "提交抵押权消灭的证明材料以及登记机构认为必要的其他材料"
theorem rule_093e81c0475a_87 (f : Key → Fact) :
    evaluate check_093e81c0475a_87 f = .opposed ↔ Opposed check_093e81c0475a_87 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十八条（节选）　申请地役权注销登记的，应当提交地役权消灭的证明材料以及登记机构认为必要的其他材料。
条件义务
-/
def check_093e81c0475a_88 : Clause := .duty "申请地役权注销登记的" "" "提交地役权消灭的证明材料以及登记机构认为必要的其他材料"
theorem rule_093e81c0475a_88 (f : Key → Fact) :
    evaluate check_093e81c0475a_88 f = .opposed ↔ Opposed check_093e81c0475a_88 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十九条（节选）　申请注销预告登记的，应当提交房地产证明、土地房屋预告登记权利依法终止或者预告登记失效的证明文件以及登记机构认为必要的其他材料。
条件义务
-/
def check_093e81c0475a_89 : Clause := .duty "申请注销预告登记的" "" "提交房地产证明、土地房屋预告登记权利依法终止或者预告登记失效的证明文件以及登记机构认为必要的其他材料"
theorem rule_093e81c0475a_89 (f : Key → Fact) :
    evaluate check_093e81c0475a_89 f = .opposed ↔ Opposed check_093e81c0475a_89 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_89 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第八条（节选）　规划自然资源、农业农村等负有查处职责的部门应当依法受理，并组织核查处理。
并列义务
-/
def check_22e4e7aa1373_8 : Clause := .both "规划自然资源、农业农村等负有查处职责的部门" "依法受理" "组织核查处理"
theorem rule_22e4e7aa1373_8 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_8 f = .opposed ↔ Opposed check_22e4e7aa1373_8 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第九条（节选）　详细规划和相关专项规划需要动态更新的，应当符合国家有关规定。
条件义务
-/
def check_22e4e7aa1373_9 : Clause := .duty "详细规划和相关专项规划需要动态更新的" "" "符合国家有关规定"
theorem rule_22e4e7aa1373_9 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_9 f = .opposed ↔ Opposed check_22e4e7aa1373_9 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第十八条（节选）　村民委员会、农村集体经济组织发现有违反耕地种植用途管控要求行为的，应当及时向乡（镇）人民政府、街道办事处或者区县（自治县）农业农村主管部门报告。
条件义务
-/
def check_22e4e7aa1373_18 : Clause := .duty "村民委员会、农村集体经济组织发现有违反耕地种植用途管控要求行为的" "" "及时向乡（镇）人民政府、街道办事处或者区县（自治县）农业农村主管部门报告"
theorem rule_22e4e7aa1373_18 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_18 f = .opposed ↔ Opposed check_22e4e7aa1373_18 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第三十八条（节选）　个别确实难以达成征地补偿安置协议的，区县（自治县）人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_22e4e7aa1373_38 : Clause := .duty "个别确实难以达成征地补偿安置协议的" "区县（自治县）人民政府" "在申请征收土地时如实说明"
theorem rule_22e4e7aa1373_38 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_38 f = .opposed ↔ Opposed check_22e4e7aa1373_38 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十二条（节选）　村民小组没有公示栏或者固定办公场所的，应当在该村民小组征地范围内的适当位置张贴。
条件义务
-/
def check_22e4e7aa1373_42 : Clause := .duty "村民小组没有公示栏或者固定办公场所的" "" "在该村民小组征地范围内的适当位置张贴"
theorem rule_22e4e7aa1373_42 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_42 f = .opposed ↔ Opposed check_22e4e7aa1373_42 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十三条（节选）　符合国土空间规划的建（构）筑物确需保留再利用的，应当依法办理相关手续。
条件义务
-/
def check_22e4e7aa1373_53 : Clause := .duty "符合国土空间规划的建（构）筑物确需保留再利用的" "" "依法办理相关手续"
theorem rule_22e4e7aa1373_53 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_53 f = .opposed ↔ Opposed check_22e4e7aa1373_53 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十七条（节选）　需要对耕地破坏程度进行鉴定的，应当按照有关规定组织鉴定。
条件义务
-/
def check_22e4e7aa1373_67 : Clause := .duty "需要对耕地破坏程度进行鉴定的" "" "按照有关规定组织鉴定"
theorem rule_22e4e7aa1373_67 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_67 f = .opposed ↔ Opposed check_22e4e7aa1373_67 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第十条（节选）　因行政区划变更、城乡建设、自然变化或者村民委员会、居民委员会调整等原因导致地名名实不符的，应当及时更名。
条件义务
-/
def check_57ba35863e8a_10 : Clause := .duty "因行政区划变更、城乡建设、自然变化或者村民委员会、居民委员会调整等原因导致地名名实不符的" "" "及时更名"
theorem rule_57ba35863e8a_10 (f : Key → Fact) :
    evaluate check_57ba35863e8a_10 f = .opposed ↔ Opposed check_57ba35863e8a_10 f :=
  opposed_iff _ _
example : probes check_57ba35863e8a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十六条（节选）　不列入市人民代表大会常务委员会会议议程的，应当向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_6e1533977beb_36 : Clause := .duty "不列入市人民代表大会常务委员会会议议程的" "" "向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_6e1533977beb_36 (f : Key → Fact) :
    evaluate check_6e1533977beb_36 f = .opposed ↔ Opposed check_6e1533977beb_36 f :=
  opposed_iff _ _
example : probes check_6e1533977beb_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十一条（节选）　对市人民代表大会常务委员会组成人员、市人民代表大会有关专门委员会提出的重要的不同意见、比较集中的意见没有采纳的，应当在修改情况的汇报或者审议结果的报告中予以说明。
条件义务
-/
def check_6e1533977beb_41 : Clause := .duty "对市人民代表大会常务委员会组成人员、市人民代表大会有关专门委员会提出的重要的不同意见、比较集中的意见没有采纳的" "" "在修改情况的汇报或者审议结果的报告中予以说明"
theorem rule_6e1533977beb_41 (f : Key → Fact) :
    evaluate check_6e1533977beb_41 f = .opposed ↔ Opposed check_6e1533977beb_41 f :=
  opposed_iff _ _
example : probes check_6e1533977beb_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十三条（节选）　有关国家机关未在规定期限内作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_6e1533977beb_73 : Clause := .duty "有关国家机关未在规定期限内作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_6e1533977beb_73 (f : Key → Fact) :
    evaluate check_6e1533977beb_73 f = .opposed ↔ Opposed check_6e1533977beb_73 f :=
  opposed_iff _ _
example : probes check_6e1533977beb_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十六条（节选）　法规、自治条例和单行条例部分条文被修改的，应当公布新的法规、自治条例和单行条例文本。
条件义务
-/
def check_6e1533977beb_76 : Clause := .duty "法规、自治条例和单行条例部分条文被修改的" "" "公布新的法规、自治条例和单行条例文本"
theorem rule_6e1533977beb_76 (f : Key → Fact) :
    evaluate check_6e1533977beb_76 f = .opposed ↔ Opposed check_6e1533977beb_76 f :=
  opposed_iff _ _
example : probes check_6e1533977beb_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第十七条（节选）　地方金融组织解散、被依法宣告破产以及出现重大风险无法恢复正常经营的，市地方金融管理部门应当依法注销有关金融业务经营许可证件。
条件义务
-/
def check_c676c9272f7e_17 : Clause := .duty "地方金融组织解散、被依法宣告破产以及出现重大风险无法恢复正常经营的" "市地方金融管理部门" "依法注销有关金融业务经营许可证件"
theorem rule_c676c9272f7e_17 (f : Key → Fact) :
    evaluate check_c676c9272f7e_17 f = .opposed ↔ Opposed check_c676c9272f7e_17 f :=
  opposed_iff _ _
example : probes check_c676c9272f7e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十二条（节选）　地方金融组织采取措施消除重大金融风险隐患或者重大金融风险并且恢复正常经营能力的，应当向地方金融管理部门报告。
条件义务
-/
def check_c676c9272f7e_32 : Clause := .duty "地方金融组织采取措施消除重大金融风险隐患或者重大金融风险并且恢复正常经营能力的" "" "向地方金融管理部门报告"
theorem rule_c676c9272f7e_32 (f : Key → Fact) :
    evaluate check_c676c9272f7e_32 f = .opposed ↔ Opposed check_c676c9272f7e_32 f :=
  opposed_iff _ _
example : probes check_c676c9272f7e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十四条（节选）　其他部门或者村（居）民委员会接到报告的，应当立即转报当地人民政府。
条件义务
-/
def check_f7dc296989df_34 : Clause := .duty "其他部门或者村（居）民委员会接到报告的" "" "立即转报当地人民政府"
theorem rule_f7dc296989df_34 (f : Key → Fact) :
    evaluate check_f7dc296989df_34 f = .opposed ↔ Opposed check_f7dc296989df_34 f :=
  opposed_iff _ _
example : probes check_f7dc296989df_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十四条（节选）　经批准的初步设计有重大变更的，应当按照规定程序报原审批部门批准。
条件义务
-/
def check_f7dc296989df_44 : Clause := .duty "经批准的初步设计有重大变更的" "" "按照规定程序报原审批部门批准"
theorem rule_f7dc296989df_44 (f : Key → Fact) :
    evaluate check_f7dc296989df_44 f = .opposed ↔ Opposed check_f7dc296989df_44 f :=
  opposed_iff _ _
example : probes check_f7dc296989df_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十四条（节选）　村民委员会、居民委员会发现其申请确有困难的，应当主动提供帮助。
条件义务
-/
def check_5d91112b9b8a_14 : Clause := .duty "村民委员会、居民委员会发现其申请确有困难的" "" "主动提供帮助"
theorem rule_5d91112b9b8a_14 (f : Key → Fact) :
    evaluate check_5d91112b9b8a_14 f = .opposed ↔ Opposed check_5d91112b9b8a_14 f :=
  opposed_iff _ _
example : probes check_5d91112b9b8a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十八条（节选）　最低生活保障家庭的人口、收入、财产、消费支出状况发生变化的，区县（自治县）民政部门应当及时决定增发、减发或者停发最低生活保障金。
条件义务
-/
def check_5d91112b9b8a_28 : Clause := .duty "最低生活保障家庭的人口、收入、财产、消费支出状况发生变化的" "区县（自治县）民政部门" "及时决定增发、减发或者停发最低生活保障金"
theorem rule_5d91112b9b8a_28 (f : Key → Fact) :
    evaluate check_5d91112b9b8a_28 f = .opposed ↔ Opposed check_5d91112b9b8a_28 f :=
  opposed_iff _ _
example : probes check_5d91112b9b8a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十七条（节选）　因修改修建性详细规划给利害关系人合法权益造成损失的，申请变更的建设单位应当依法给予补偿。
条件义务
-/
def check_be7bfb6ca5d0_27 : Clause := .duty "因修改修建性详细规划给利害关系人合法权益造成损失的" "申请变更的建设单位" "依法给予补偿"
theorem rule_be7bfb6ca5d0_27 (f : Key → Fact) :
    evaluate check_be7bfb6ca5d0_27 f = .opposed ↔ Opposed check_be7bfb6ca5d0_27 f :=
  opposed_iff _ _
example : probes check_be7bfb6ca5d0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第七十七条（节选）　因撤销行政许可给被许可人合法权益造成损害的，作出该行政许可的机关应当依法给予赔偿。
条件义务
-/
def check_be7bfb6ca5d0_77 : Clause := .duty "因撤销行政许可给被许可人合法权益造成损害的" "作出该行政许可的机关" "依法给予赔偿"
theorem rule_be7bfb6ca5d0_77 (f : Key → Fact) :
    evaluate check_be7bfb6ca5d0_77 f = .opposed ↔ Opposed check_be7bfb6ca5d0_77 f :=
  opposed_iff _ _
example : probes check_be7bfb6ca5d0_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第九十三条（节选）　当事人要求听证的，城乡规划主管部门应当组织听证。
条件义务
-/
def check_be7bfb6ca5d0_93 : Clause := .duty "当事人要求听证的" "城乡规划主管部门" "组织听证"
theorem rule_be7bfb6ca5d0_93 (f : Key → Fact) :
    evaluate check_be7bfb6ca5d0_93 f = .opposed ↔ Opposed check_be7bfb6ca5d0_93 f :=
  opposed_iff _ _
example : probes check_be7bfb6ca5d0_93 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第十一条（节选）　采用特许经营的，市、区县（自治县）城市供水节水主管部门应当将特许经营项目实施方案、特许经营者、特许经营协议、项目建设运营、公共服务标准等有关信息按规定向社会公开。
条件义务
-/
def check_53c41b5a7915_11 : Clause := .duty "采用特许经营的" "市、区县（自治县）城市供水节水主管部门" "将特许经营项目实施方案、特许经营者、特许经营协议、项目建设运营、公共服务标准等有关信息按规定向社会公开"
theorem rule_53c41b5a7915_11 (f : Key → Fact) :
    evaluate check_53c41b5a7915_11 f = .opposed ↔ Opposed check_53c41b5a7915_11 f :=
  opposed_iff _ _
example : probes check_53c41b5a7915_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第二十二条（节选）　居民小区现有二次供水设施不符合建设标准和卫生标准的，区县（自治县）人民政府应当及时组织相关部门、业主、物业服务企业、城市供水企业制定并实施更新改造计划。
条件义务
-/
def check_53c41b5a7915_22 : Clause := .duty "居民小区现有二次供水设施不符合建设标准和卫生标准的" "区县（自治县）人民政府" "及时组织相关部门、业主、物业服务企业、城市供水企业制定并实施更新改造计划"
theorem rule_53c41b5a7915_22 (f : Key → Fact) :
    evaluate check_53c41b5a7915_22 f = .opposed ↔ Opposed check_53c41b5a7915_22 f :=
  opposed_iff _ _
example : probes check_53c41b5a7915_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第三十二条（节选）　用水人发现结算水表损坏的，应当及时告知城市供水企业。
条件义务
-/
def check_53c41b5a7915_32 : Clause := .duty "用水人发现结算水表损坏的" "" "及时告知城市供水企业"
theorem rule_53c41b5a7915_32 (f : Key → Fact) :
    evaluate check_53c41b5a7915_32 f = .opposed ↔ Opposed check_53c41b5a7915_32 f :=
  opposed_iff _ _
example : probes check_53c41b5a7915_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十五条（节选）　单位或者个人发现供水水质受污染或者不符合国家生活饮用水卫生标准的，应当及时向城市供水节水、卫生健康、生态环境部门或者城市供水企业报告。
条件义务
-/
def check_53c41b5a7915_45 : Clause := .duty "单位或者个人发现供水水质受污染或者不符合国家生活饮用水卫生标准的" "" "及时向城市供水节水、卫生健康、生态环境部门或者城市供水企业报告"
theorem rule_53c41b5a7915_45 (f : Key → Fact) :
    evaluate check_53c41b5a7915_45 f = .opposed ↔ Opposed check_53c41b5a7915_45 f :=
  opposed_iff _ _
example : probes check_53c41b5a7915_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第十八条（节选）　新建、改建、扩建公共建筑的，应当对平屋顶实施绿化。
条件义务
-/
def check_11d468cecb90_18 : Clause := .duty "新建、改建、扩建公共建筑的" "" "对平屋顶实施绿化"
theorem rule_11d468cecb90_18 (f : Key → Fact) :
    evaluate check_11d468cecb90_18 f = .opposed ↔ Opposed check_11d468cecb90_18 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十条（节选）　因实施市政交通等基础设施确需在古树名木保护范围以及已建成公园绿地、防护绿地、广场用地和道路附属绿地的地下空间进行开发利用的，应当经城市园林绿化主管部门专题论证。
条件义务
-/
def check_11d468cecb90_20 : Clause := .duty "因实施市政交通等基础设施确需在古树名木保护范围以及已建成公园绿地、防护绿地、广场用地和道路附属绿地的地下空间进行开发利用的" "" "经城市园林绿化主管部门专题论证"
theorem rule_11d468cecb90_20 (f : Key → Fact) :
    evaluate check_11d468cecb90_20 f = .opposed ↔ Opposed check_11d468cecb90_20 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十二条（节选）　当地人民政府组织实施简易绿化的，土地使用权人或者建设单位、土地储备机构应当予以配合。
条件义务
-/
def check_11d468cecb90_22 : Clause := .duty "当地人民政府组织实施简易绿化的" "土地使用权人或者建设单位、土地储备机构" "予以配合"
theorem rule_11d468cecb90_22 (f : Key → Fact) :
    evaluate check_11d468cecb90_22 f = .opposed ↔ Opposed check_11d468cecb90_22 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三十三条（节选）　移植城市园林树木的，应当由养护管理责任单位按照相关技术规范进行。
条件义务
-/
def check_11d468cecb90_33 : Clause := .duty "移植城市园林树木的" "" "由养护管理责任单位按照相关技术规范进行"
theorem rule_11d468cecb90_33 (f : Key → Fact) :
    evaluate check_11d468cecb90_33 f = .opposed ↔ Opposed check_11d468cecb90_33 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十一条（节选）　在防护绿地、广场用地和道路附属绿地内设置户外广告的，应当符合户外广告设置规划。
条件义务
-/
def check_11d468cecb90_41 : Clause := .duty "在防护绿地、广场用地和道路附属绿地内设置户外广告的" "" "符合户外广告设置规划"
theorem rule_11d468cecb90_41 (f : Key → Fact) :
    evaluate check_11d468cecb90_41 f = .opposed ↔ Opposed check_11d468cecb90_41 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十六条（节选）　法律、法规有资质要求的，应当由具有相应资质的单位承担。
条件义务
-/
def check_11d468cecb90_46 : Clause := .duty "法律、法规有资质要求的" "" "由具有相应资质的单位承担"
theorem rule_11d468cecb90_46 (f : Key → Fact) :
    evaluate check_11d468cecb90_46 f = .opposed ↔ Opposed check_11d468cecb90_46 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第二十一条（节选）　分户验收不合格的，房地产开发企业不得组织住宅项目竣工验收。
条件禁止
-/
def check_3f74a22250d8_21 : Clause := .ban "分户验收不合格的" "房地产开发企业" "组织住宅项目竣工验收"
theorem rule_3f74a22250d8_21 (f : Key → Fact) :
    evaluate check_3f74a22250d8_21 f = .opposed ↔ Opposed check_3f74a22250d8_21 f :=
  opposed_iff _ _
example : probes check_3f74a22250d8_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第十三条（节选）　管线综合设计过程中发生争议的，城市管线综合管理部门应当会同规划自然资源主管部门、管线行业主管部门等按照职责分工进行协调。
条件义务
-/
def check_7b5d1b11c9b6_13 : Clause := .duty "管线综合设计过程中发生争议的" "城市管线综合管理部门" "会同规划自然资源主管部门、管线行业主管部门等按照职责分工进行协调"
theorem rule_7b5d1b11c9b6_13 (f : Key → Fact) :
    evaluate check_7b5d1b11c9b6_13 f = .opposed ↔ Opposed check_7b5d1b11c9b6_13 f :=
  opposed_iff _ _
example : probes check_7b5d1b11c9b6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十一条（节选）　工程建设中发现未建档管线或者与管线现状资料不符的，建设单位应当及时报告管线行业主管部门。
条件义务
-/
def check_7b5d1b11c9b6_21 : Clause := .duty "工程建设中发现未建档管线或者与管线现状资料不符的" "建设单位" "及时报告管线行业主管部门"
theorem rule_7b5d1b11c9b6_21 (f : Key → Fact) :
    evaluate check_7b5d1b11c9b6_21 f = .opposed ↔ Opposed check_7b5d1b11c9b6_21 f :=
  opposed_iff _ _
example : probes check_7b5d1b11c9b6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十二条（节选）　管线迁改过程中发生争议的，城市管线综合管理部门应当会同规划自然资源主管部门、交通运输主管部门、管线行业主管部门等按照职责分工进行协调。
条件义务
-/
def check_7b5d1b11c9b6_22 : Clause := .duty "管线迁改过程中发生争议的" "城市管线综合管理部门" "会同规划自然资源主管部门、交通运输主管部门、管线行业主管部门等按照职责分工进行协调"
theorem rule_7b5d1b11c9b6_22 (f : Key → Fact) :
    evaluate check_7b5d1b11c9b6_22 f = .opposed ↔ Opposed check_7b5d1b11c9b6_22 f :=
  opposed_iff _ _
example : probes check_7b5d1b11c9b6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第十六条（节选）　商品房预售人需要调整商品房预售许可证规定内容的，应当办理商品房预售许可证变更。
条件义务
-/
def check_5ac1555f3637_16 : Clause := .duty "商品房预售人需要调整商品房预售许可证规定内容的" "" "办理商品房预售许可证变更"
theorem rule_5ac1555f3637_16 (f : Key → Fact) :
    evaluate check_5ac1555f3637_16 f = .opposed ↔ Opposed check_5ac1555f3637_16 f :=
  opposed_iff _ _
example : probes check_5ac1555f3637_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二十三条（节选）　项目受让人再行预售商品房的，应当重新申领商品房预售许可证。
条件义务
-/
def check_5ac1555f3637_23 : Clause := .duty "项目受让人再行预售商品房的" "" "重新申领商品房预售许可证"
theorem rule_5ac1555f3637_23 (f : Key → Fact) :
    evaluate check_5ac1555f3637_23 f = .opposed ↔ Opposed check_5ac1555f3637_23 f :=
  opposed_iff _ _
example : probes check_5ac1555f3637_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十九条（节选）　房屋租赁双方当事人解除或者终止房屋租赁合同的，应当到住房城乡建设主管部门办理注销登记备案。
条件义务
-/
def check_5ac1555f3637_39 : Clause := .duty "房屋租赁双方当事人解除或者终止房屋租赁合同的" "" "到住房城乡建设主管部门办理注销登记备案"
theorem rule_5ac1555f3637_39 (f : Key → Fact) :
    evaluate check_5ac1555f3637_39 f = .opposed ↔ Opposed check_5ac1555f3637_39 f :=
  opposed_iff _ _
example : probes check_5ac1555f3637_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十六条（节选）　房地产经纪、房地产咨询人员应当加入一个相应的中介服务机构，并按规定办理执业注册。
并列义务
-/
def check_5ac1555f3637_46 : Clause := .both "房地产经纪、房地产咨询人员" "加入一个相应的中介服务机构" "按规定办理执业注册"
theorem rule_5ac1555f3637_46 (f : Key → Fact) :
    evaluate check_5ac1555f3637_46 f = .opposed ↔ Opposed check_5ac1555f3637_46 f :=
  opposed_iff _ _
example : probes check_5ac1555f3637_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十二条（节选）　基层法律服务工作者变更执业机构的，应当申请换发法律服务工作者执业证。
条件义务
-/
def check_6ddbca4bca15_12 : Clause := .duty "基层法律服务工作者变更执业机构的" "" "申请换发法律服务工作者执业证"
theorem rule_6ddbca4bca15_12 (f : Key → Fact) :
    evaluate check_6ddbca4bca15_12 f = .opposed ↔ Opposed check_6ddbca4bca15_12 f :=
  opposed_iff _ _
example : probes check_6ddbca4bca15_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十三条（节选）　可能发生重污染天气的，应当及时向本级人民政府报告。
条件义务
-/
def check_01c5111672d9_23 : Clause := .duty "可能发生重污染天气的" "" "及时向本级人民政府报告"
theorem rule_01c5111672d9_23 (f : Key → Fact) :
    evaluate check_01c5111672d9_23 f = .opposed ↔ Opposed check_01c5111672d9_23 f :=
  opposed_iff _ _
example : probes check_01c5111672d9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十九条（节选）　建设单位应当将防治扬尘污染的费用列入工程造价，并在工程承发包合同中明确施工单位控制扬尘污染的责任。
并列义务
-/
def check_01c5111672d9_49 : Clause := .both "建设单位" "将防治扬尘污染的费用列入工程造价" "在工程承发包合同中明确施工单位控制扬尘污染的责任"
theorem rule_01c5111672d9_49 (f : Key → Fact) :
    evaluate check_01c5111672d9_49 f = .opposed ↔ Opposed check_01c5111672d9_49 f :=
  opposed_iff _ _
example : probes check_01c5111672d9_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第二十一条（节选）　工作中发现违法行为线索的，应当由行政执法人员依法调查处理。
条件义务
-/
def check_e4b13ef22c8d_21 : Clause := .duty "工作中发现违法行为线索的" "" "由行政执法人员依法调查处理"
theorem rule_e4b13ef22c8d_21 (f : Key → Fact) :
    evaluate check_e4b13ef22c8d_21 f = .opposed ↔ Opposed check_e4b13ef22c8d_21 f :=
  opposed_iff _ _
example : probes check_e4b13ef22c8d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十三条（节选）　制作出版物、音像制品、电影、电视剧（节目）需要拍摄大足石刻文物的，应当保证文物安全。
条件义务
-/
def check_b84bd87824c1_23 : Clause := .duty "制作出版物、音像制品、电影、电视剧（节目）需要拍摄大足石刻文物的" "" "保证文物安全"
theorem rule_b84bd87824c1_23 (f : Key → Fact) :
    evaluate check_b84bd87824c1_23 f = .opposed ↔ Opposed check_b84bd87824c1_23 f :=
  opposed_iff _ _
example : probes check_b84bd87824c1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对天然气工作的领导，并将天然气工作纳入国民经济和社会发展规划。
并列义务
-/
def check_bb459f0b56b4_4 : Clause := .both "市、区县（自治县）人民政府" "加强对天然气工作的领导" "将天然气工作纳入国民经济和社会发展规划"
theorem rule_bb459f0b56b4_4 (f : Key → Fact) :
    evaluate check_bb459f0b56b4_4 f = .opposed ↔ Opposed check_bb459f0b56b4_4 f :=
  opposed_iff _ _
example : probes check_bb459f0b56b4_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十三条（节选）　新建天然气管道需要与现有天然气管道连接的，现有天然气管道权属单位应当予以支持。
条件义务
-/
def check_bb459f0b56b4_13 : Clause := .duty "新建天然气管道需要与现有天然气管道连接的" "现有天然气管道权属单位" "予以支持"
theorem rule_bb459f0b56b4_13 (f : Key → Fact) :
    evaluate check_bb459f0b56b4_13 f = .opposed ↔ Opposed check_bb459f0b56b4_13 f :=
  opposed_iff _ _
example : probes check_bb459f0b56b4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十七条（节选）　开展可行性评估的，应当委托第三方机构进行。
条件义务
-/
def check_bb459f0b56b4_17 : Clause := .duty "开展可行性评估的" "" "委托第三方机构进行"
theorem rule_bb459f0b56b4_17 (f : Key → Fact) :
    evaluate check_bb459f0b56b4_17 f = .opposed ↔ Opposed check_bb459f0b56b4_17 f :=
  opposed_iff _ _
example : probes check_bb459f0b56b4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四十三条（节选）　天然气用户安装、改装、拆除责任范围内天然气设施的，应当委托具有相应资质的单位按照国家有关工程建设标准和规范实施。
条件义务
-/
def check_bb459f0b56b4_43 : Clause := .duty "天然气用户安装、改装、拆除责任范围内天然气设施的" "" "委托具有相应资质的单位按照国家有关工程建设标准和规范实施"
theorem rule_bb459f0b56b4_43 (f : Key → Fact) :
    evaluate check_bb459f0b56b4_43 f = .opposed ↔ Opposed check_bb459f0b56b4_43 f :=
  opposed_iff _ _
example : probes check_bb459f0b56b4_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十二条（节选）　当事人申请复查的，失业保险经办机构应当于收到复查申请三十日内作出复查决定。
条件义务
-/
def check_e06597f54209_42 : Clause := .duty "当事人申请复查的" "失业保险经办机构" "于收到复查申请三十日内作出复查决定"
theorem rule_e06597f54209_42 (f : Key → Fact) :
    evaluate check_e06597f54209_42 f = .opposed ↔ Opposed check_e06597f54209_42 f :=
  opposed_iff _ _
example : probes check_e06597f54209_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四条（节选）　市、区县（自治县）人民政府应当根据本地经济社会状况制定和实施本行政区域的妇女事业发展规划，并将其纳入国民经济和社会发展年度计划。
并列义务
-/
def check_9d665c54bbbc_4 : Clause := .both "市、区县（自治县）人民政府" "根据本地经济社会状况制定和实施本行政区域的妇女事业发展规划" "将其纳入国民经济和社会发展年度计划"
theorem rule_9d665c54bbbc_4 (f : Key → Fact) :
    evaluate check_9d665c54bbbc_4 f = .opposed ↔ Opposed check_9d665c54bbbc_4 f :=
  opposed_iff _ _
example : probes check_9d665c54bbbc_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第二十七条（节选）　女职工在怀孕、生育、哺乳期劳动合同期满的，应当续延至怀孕、生育、哺乳期期满。
条件义务
-/
def check_9d665c54bbbc_27 : Clause := .duty "女职工在怀孕、生育、哺乳期劳动合同期满的" "" "续延至怀孕、生育、哺乳期期满"
theorem rule_9d665c54bbbc_27 (f : Key → Fact) :
    evaluate check_9d665c54bbbc_27 f = .opposed ↔ Opposed check_9d665c54bbbc_27 f :=
  opposed_iff _ _
example : probes check_9d665c54bbbc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十五条（节选）　特殊情况确需作业的，应当采取专门措施保障安全。
条件义务
-/
def check_a76a38920ba6_35 : Clause := .duty "特殊情况确需作业的" "" "采取专门措施保障安全"
theorem rule_a76a38920ba6_35 (f : Key → Fact) :
    evaluate check_a76a38920ba6_35 f = .opposed ↔ Opposed check_a76a38920ba6_35 f :=
  opposed_iff _ _
example : probes check_a76a38920ba6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
