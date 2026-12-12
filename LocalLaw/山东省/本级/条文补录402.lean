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

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第二十三条（节选）　快件无法投递的，快递经营企业应当退回寄件人或者根据寄件人的要求进行处理。
条件义务
-/
def check_95a1acd2776b_23 : Clause := .duty "快件无法投递的" "快递经营企业" "退回寄件人或者根据寄件人的要求进行处理"
theorem rule_95a1acd2776b_23 (f : Key → Fact) :
    evaluate check_95a1acd2776b_23 f = .opposed ↔ Opposed check_95a1acd2776b_23 f :=
  opposed_iff _ _
example : probes check_95a1acd2776b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十八条（节选）　慈善组织具有《中华人民共和国慈善法》第十七条规定情形的，应当终止并依法进行清算和注销登记。
条件义务
-/
def check_5f75e283cdf8_18 : Clause := .duty "慈善组织具有《中华人民共和国慈善法》第十七条规定情形的" "" "终止并依法进行清算和注销登记"
theorem rule_5f75e283cdf8_18 (f : Key → Fact) :
    evaluate check_5f75e283cdf8_18 f = .opposed ↔ Opposed check_5f75e283cdf8_18 f :=
  opposed_iff _ _
example : probes check_5f75e283cdf8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十一条（节选）　捐赠人匿名或者放弃接受捐赠票据的，慈善组织应当做好相关记录。
条件义务
-/
def check_5f75e283cdf8_31 : Clause := .duty "捐赠人匿名或者放弃接受捐赠票据的" "慈善组织" "做好相关记录"
theorem rule_5f75e283cdf8_31 (f : Key → Fact) :
    evaluate check_5f75e283cdf8_31 f = .opposed ↔ Opposed check_5f75e283cdf8_31 f :=
  opposed_iff _ _
example : probes check_5f75e283cdf8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十九条（节选）　具有公开募捐资格的慈善组织应当委托社会审计机构对财务会计报告进行审计，并同时公开财务会计报告和审计报告。
并列义务
-/
def check_5f75e283cdf8_59 : Clause := .both "具有公开募捐资格的慈善组织" "委托社会审计机构对财务会计报告进行审计" "同时公开财务会计报告和审计报告"
theorem rule_5f75e283cdf8_59 (f : Key → Fact) :
    evaluate check_5f75e283cdf8_59 f = .opposed ↔ Opposed check_5f75e283cdf8_59 f :=
  opposed_iff _ _
example : probes check_5f75e283cdf8_59 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十九条（节选）　督学与被督导单位有利害关系或者其他关系可能影响教育督导工作的，应当回避。
条件义务
-/
def check_f565d27448f3_19 : Clause := .duty "督学与被督导单位有利害关系或者其他关系可能影响教育督导工作的" "" "回避"
theorem rule_f565d27448f3_19 (f : Key → Fact) :
    evaluate check_f565d27448f3_19 f = .opposed ↔ Opposed check_f565d27448f3_19 f :=
  opposed_iff _ _
example : probes check_f565d27448f3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十三条（节选）　不可移动文物因被盗、火灾或者其他原因造成损坏的，管理、使用单位和个人应当立即向文物所在地县（市、区）人民政府文物行政部门、公安机关和消防救援机构报告。
条件义务
-/
def check_bf4fbe9dcf81_23 : Clause := .duty "不可移动文物因被盗、火灾或者其他原因造成损坏的" "管理、使用单位和个人" "立即向文物所在地县（市、区）人民政府文物行政部门、公安机关和消防救援机构报告"
theorem rule_bf4fbe9dcf81_23 (f : Key → Fact) :
    evaluate check_bf4fbe9dcf81_23 f = .opposed ↔ Opposed check_bf4fbe9dcf81_23 f :=
  opposed_iff _ _
example : probes check_bf4fbe9dcf81_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十九条（节选）　非国有文物收藏单位和其他单位因举办展览需借用国有馆藏文物的，应当依法履行审批手续。
条件义务
-/
def check_bf4fbe9dcf81_39 : Clause := .duty "非国有文物收藏单位和其他单位因举办展览需借用国有馆藏文物的" "" "依法履行审批手续"
theorem rule_bf4fbe9dcf81_39 (f : Key → Fact) :
    evaluate check_bf4fbe9dcf81_39 f = .opposed ↔ Opposed check_bf4fbe9dcf81_39 f :=
  opposed_iff _ _
example : probes check_bf4fbe9dcf81_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十条（节选）　国有文物收藏单位申请调拨本省国有馆藏文物的，应当经省人民政府文物行政部门批准。
条件义务
-/
def check_bf4fbe9dcf81_40 : Clause := .duty "国有文物收藏单位申请调拨本省国有馆藏文物的" "" "经省人民政府文物行政部门批准"
theorem rule_bf4fbe9dcf81_40 (f : Key → Fact) :
    evaluate check_bf4fbe9dcf81_40 f = .opposed ↔ Opposed check_bf4fbe9dcf81_40 f :=
  opposed_iff _ _
example : probes check_bf4fbe9dcf81_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十三条（节选）　修复、复制、拓印、拍摄馆藏文物的，应当遵守文物保护相关法律、法规和技术规范。
条件义务
-/
def check_bf4fbe9dcf81_43 : Clause := .duty "修复、复制、拓印、拍摄馆藏文物的" "" "遵守文物保护相关法律、法规和技术规范"
theorem rule_bf4fbe9dcf81_43 (f : Key → Fact) :
    evaluate check_bf4fbe9dcf81_43 f = .opposed ↔ Opposed check_bf4fbe9dcf81_43 f :=
  opposed_iff _ _
example : probes check_bf4fbe9dcf81_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第五十三条（节选）　非国有文物保护单位向社会开放的，文物行政部门应当给予必要的指导和帮助。
条件义务
-/
def check_bf4fbe9dcf81_53 : Clause := .duty "非国有文物保护单位向社会开放的" "文物行政部门" "给予必要的指导和帮助"
theorem rule_bf4fbe9dcf81_53 (f : Key → Fact) :
    evaluate check_bf4fbe9dcf81_53 f = .opposed ↔ Opposed check_bf4fbe9dcf81_53 f :=
  opposed_iff _ _
example : probes check_bf4fbe9dcf81_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十七条（节选）　法律、法规未设定证明事项的，有关部门和单位不得要求企业或者个人提供相关证明材料。
条件禁止
-/
def check_1de61ddd5cf9_17 : Clause := .ban "法律、法规未设定证明事项的" "有关部门和单位" "要求企业或者个人提供相关证明材料"
theorem rule_1de61ddd5cf9_17 (f : Key → Fact) :
    evaluate check_1de61ddd5cf9_17 f = .opposed ↔ Opposed check_1de61ddd5cf9_17 f :=
  opposed_iff _ _
example : probes check_1de61ddd5cf9_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十一条（节选）　县级以上人民政府应当对本级旅游发展规划的实施情况进行评估，并向社会公布。
并列义务
-/
def check_09bd5585ebde_11 : Clause := .both "县级以上人民政府" "对本级旅游发展规划的实施情况进行评估" "向社会公布"
theorem rule_09bd5585ebde_11 (f : Key → Fact) :
    evaluate check_09bd5585ebde_11 f = .opposed ↔ Opposed check_09bd5585ebde_11 f :=
  opposed_iff _ _
example : probes check_09bd5585ebde_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十八条（节选）　未取得服务质量等级的，不得使用或者变相使用服务质量等级标志和称谓。
条件禁止
-/
def check_09bd5585ebde_48 : Clause := .ban "未取得服务质量等级的" "" "使用或者变相使用服务质量等级标志和称谓"
theorem rule_09bd5585ebde_48 (f : Key → Fact) :
    evaluate check_09bd5585ebde_48 f = .opposed ↔ Opposed check_09bd5585ebde_48 f :=
  opposed_iff _ _
example : probes check_09bd5585ebde_48 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十四条（节选）　经许可使用无线电频率的，应当按照国家有关规定缴纳无线电频率占用费。
条件义务
-/
def check_64bbfdf49564_14 : Clause := .duty "经许可使用无线电频率的" "" "按照国家有关规定缴纳无线电频率占用费"
theorem rule_64bbfdf49564_14 (f : Key → Fact) :
    evaluate check_64bbfdf49564_14 f = .opposed ↔ Opposed check_64bbfdf49564_14 f :=
  opposed_iff _ _
example : probes check_64bbfdf49564_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十五条（节选）　所在地无线电管理机构应当会同城乡规划主管部门和其他有关部门制定保护措施，并向社会公布。
并列义务
-/
def check_64bbfdf49564_35 : Clause := .both "所在地无线电管理机构" "会同城乡规划主管部门和其他有关部门制定保护措施" "向社会公布"
theorem rule_64bbfdf49564_35 (f : Key → Fact) :
    evaluate check_64bbfdf49564_35 f = .opposed ↔ Opposed check_64bbfdf49564_35 f :=
  opposed_iff _ _
example : probes check_64bbfdf49564_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十七条（节选）　受理投诉的无线电管理机构应当按照规定及时处理，并将处理情况和结果告知投诉人。
并列义务
-/
def check_64bbfdf49564_37 : Clause := .both "受理投诉的无线电管理机构" "按照规定及时处理" "将处理情况和结果告知投诉人"
theorem rule_64bbfdf49564_37 (f : Key → Fact) :
    evaluate check_64bbfdf49564_37 f = .opposed ↔ Opposed check_64bbfdf49564_37 f :=
  opposed_iff _ _
example : probes check_64bbfdf49564_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第四十四条（节选）　县级以上人民政府市场监管部门应当配合监督检查，并及时向无线电管理机构通报其在产品质量监督、市场监管执法过程中发现的违法生产、销售和维修无线电发射设备的行为。
并列义务
-/
def check_64bbfdf49564_44 : Clause := .both "县级以上人民政府市场监管部门" "配合监督检查" "及时向无线电管理机构通报其在产品质量监督、市场监管执法过程中发现的违法生产、销售和维修无线电发射设备的行为"
theorem rule_64bbfdf49564_44 (f : Key → Fact) :
    evaluate check_64bbfdf49564_44 f = .opposed ↔ Opposed check_64bbfdf49564_44 f :=
  opposed_iff _ _
example : probes check_64bbfdf49564_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十七条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_bb709dcc5de3_37 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_bb709dcc5de3_37 (f : Key → Fact) :
    evaluate check_bb709dcc5de3_37 f = .opposed ↔ Opposed check_bb709dcc5de3_37 f :=
  opposed_iff _ _
example : probes check_bb709dcc5de3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第五十五条（节选）　公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的，应当向该单位提出建议。
条件义务
-/
def check_bb709dcc5de3_55 : Clause := .duty "公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的" "" "向该单位提出建议"
theorem rule_bb709dcc5de3_55 (f : Key → Fact) :
    evaluate check_bb709dcc5de3_55 f = .opposed ↔ Opposed check_bb709dcc5de3_55 f :=
  opposed_iff _ _
example : probes check_bb709dcc5de3_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十六条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_8020718a9deb_16 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_8020718a9deb_16 (f : Key → Fact) :
    evaluate check_8020718a9deb_16 f = .opposed ↔ Opposed check_8020718a9deb_16 f :=
  opposed_iff _ _
example : probes check_8020718a9deb_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十五条（节选）　因公共利益需要迁移有特殊丧葬习俗的少数民族公民墓地的，有关少数民族公民应当予以支持、配合。
条件义务
-/
def check_a9a5c0a9a0a5_25 : Clause := .duty "因公共利益需要迁移有特殊丧葬习俗的少数民族公民墓地的" "有关少数民族公民" "予以支持、配合"
theorem rule_a9a5c0a9a0a5_25 (f : Key → Fact) :
    evaluate check_a9a5c0a9a0a5_25 f = .opposed ↔ Opposed check_a9a5c0a9a0a5_25 f :=
  opposed_iff _ _
example : probes check_a9a5c0a9a0a5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三十一条（节选）　民族村居民人均可支配收入低于所在县(市、区)农村居民人均可支配收入的，县(市、区)人民政府应当给予重点帮助和扶持。
条件义务
-/
def check_a9a5c0a9a0a5_31 : Clause := .duty "民族村居民人均可支配收入低于所在县(市、区)农村居民人均可支配收入的" "县(市、区)人民政府" "给予重点帮助和扶持"
theorem rule_a9a5c0a9a0a5_31 (f : Key → Fact) :
    evaluate check_a9a5c0a9a0a5_31 f = .opposed ↔ Opposed check_a9a5c0a9a0a5_31 f :=
  opposed_iff _ _
example : probes check_a9a5c0a9a0a5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十六条（节选）　设计方案不符合建筑节能强制性标准的，不得颁发建设工程规划许可证和乡村建设规划许可证。
条件禁止
-/
def check_0962f592862f_16 : Clause := .ban "设计方案不符合建筑节能强制性标准的" "" "颁发建设工程规划许可证和乡村建设规划许可证"
theorem rule_0962f592862f_16 (f : Key → Fact) :
    evaluate check_0962f592862f_16 f = .opposed ↔ Opposed check_0962f592862f_16 f :=
  opposed_iff _ _
example : probes check_0962f592862f_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十二条（节选）　办理案件需要异地执法的，应当遵守法定权限、条件和程序。
条件义务
-/
def check_84990a8038d7_32 : Clause := .duty "办理案件需要异地执法的" "" "遵守法定权限、条件和程序"
theorem rule_84990a8038d7_32 (f : Key → Fact) :
    evaluate check_84990a8038d7_32 f = .opposed ↔ Opposed check_84990a8038d7_32 f :=
  opposed_iff _ _
example : probes check_84990a8038d7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十三条（节选）　发现存在违法情形的，应当依法提出抗诉、纠正意见、检察建议。
条件义务
-/
def check_84990a8038d7_33 : Clause := .duty "发现存在违法情形的" "" "依法提出抗诉、纠正意见、检察建议"
theorem rule_84990a8038d7_33 (f : Key → Fact) :
    evaluate check_84990a8038d7_33 f = .opposed ↔ Opposed check_84990a8038d7_33 f :=
  opposed_iff _ _
example : probes check_84990a8038d7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十条（节选）　进行大、中型工程建设的，应当在可行性研究阶段进行气象灾害风险性评估。
条件义务
-/
def check_be091daf549b_10 : Clause := .duty "进行大、中型工程建设的" "" "在可行性研究阶段进行气象灾害风险性评估"
theorem rule_be091daf549b_10 (f : Key → Fact) :
    evaluate check_be091daf549b_10 f = .opposed ↔ Opposed check_be091daf549b_10 f :=
  opposed_iff _ _
example : probes check_be091daf549b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十三条（节选）　从事雷电灾害防护装置检测的，应当按照国家规定取得相应的资质。
条件义务
-/
def check_be091daf549b_23 : Clause := .duty "从事雷电灾害防护装置检测的" "" "按照国家规定取得相应的资质"
theorem rule_be091daf549b_23 (f : Key → Fact) :
    evaluate check_be091daf549b_23 f = .opposed ↔ Opposed check_be091daf549b_23 f :=
  opposed_iff _ _
example : probes check_be091daf549b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十九条（节选）　气象主管机构应当确定气象灾害的种类、程度及其发展趋势，并做好气象服务工作。
并列义务
-/
def check_be091daf549b_29 : Clause := .both "气象主管机构" "确定气象灾害的种类、程度及其发展趋势" "做好气象服务工作"
theorem rule_be091daf549b_29 (f : Key → Fact) :
    evaluate check_be091daf549b_29 f = .opposed ↔ Opposed check_be091daf549b_29 f :=
  opposed_iff _ _
example : probes check_be091daf549b_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第十三条（节选）　规划的组织编制机关应当在规划报请审批前征求本级人民政府水行政主管部门的意见，并在报送审批材料中附具意见采纳情况和理由。
并列义务
-/
def check_30cb59a90895_13 : Clause := .both "规划的组织编制机关" "在规划报请审批前征求本级人民政府水行政主管部门的意见" "在报送审批材料中附具意见采纳情况和理由"
theorem rule_30cb59a90895_13 (f : Key → Fact) :
    evaluate check_30cb59a90895_13 f = .opposed ↔ Opposed check_30cb59a90895_13 f :=
  opposed_iff _ _
example : probes check_30cb59a90895_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十四条（节选）　开办生产建设项目或者从事其他生产建设经营活动造成水土流失的，应当进行治理。
条件义务
-/
def check_30cb59a90895_34 : Clause := .duty "开办生产建设项目或者从事其他生产建设经营活动造成水土流失的" "" "进行治理"
theorem rule_30cb59a90895_34 (f : Key → Fact) :
    evaluate check_30cb59a90895_34 f = .opposed ↔ Opposed check_30cb59a90895_34 f :=
  opposed_iff _ _
example : probes check_30cb59a90895_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十五条（节选）　不具备监测条件和能力的，应当委托具备相应技术条件的机构进行监测。
条件义务
-/
def check_30cb59a90895_45 : Clause := .duty "不具备监测条件和能力的" "" "委托具备相应技术条件的机构进行监测"
theorem rule_30cb59a90895_45 (f : Key → Fact) :
    evaluate check_30cb59a90895_45 f = .opposed ↔ Opposed check_30cb59a90895_45 f :=
  opposed_iff _ _
example : probes check_30cb59a90895_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第九条（节选）　接到举报的人民政府和部门应当及时组织处理，并将处理结果向举报人反馈。
并列义务
-/
def check_8979e7549857_9 : Clause := .both "接到举报的人民政府和部门" "及时组织处理" "将处理结果向举报人反馈"
theorem rule_8979e7549857_9 (f : Key → Fact) :
    evaluate check_8979e7549857_9 f = .opposed ↔ Opposed check_8979e7549857_9 f :=
  opposed_iff _ _
example : probes check_8979e7549857_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二十三条（节选）　发现重点污染物排放超过控制指标或者水质未达到水环境功能区划要求的，有关部门应当及时查明原因并采取相应治理措施。
条件义务
-/
def check_8979e7549857_23 : Clause := .duty "发现重点污染物排放超过控制指标或者水质未达到水环境功能区划要求的" "有关部门" "及时查明原因并采取相应治理措施"
theorem rule_8979e7549857_23 (f : Key → Fact) :
    evaluate check_8979e7549857_23 f = .opposed ↔ Opposed check_8979e7549857_23 f :=
  opposed_iff _ _
example : probes check_8979e7549857_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十一条（节选）　向农田灌溉渠道排放城镇污水以及未经综合利用的畜禽养殖废水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准。
条件义务
-/
def check_8979e7549857_51 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未经综合利用的畜禽养殖废水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准"
theorem rule_8979e7549857_51 (f : Key → Fact) :
    evaluate check_8979e7549857_51 f = .opposed ↔ Opposed check_8979e7549857_51 f :=
  opposed_iff _ _
example : probes check_8979e7549857_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十二条（节选）　确需修改的，应当按照规划编制程序经原批准机关批准。
条件义务
-/
def check_c2914e3a6f34_12 : Clause := .duty "确需修改的" "" "按照规划编制程序经原批准机关批准"
theorem rule_c2914e3a6f34_12 (f : Key → Fact) :
    evaluate check_c2914e3a6f34_12 f = .opposed ↔ Opposed check_c2914e3a6f34_12 f :=
  opposed_iff _ _
example : probes check_c2914e3a6f34_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十六条（节选）　区域用水总量达到或者超过用水控制指标的，有管辖权的水行政主管部门应当暂停或者停止审批该区域内新建、改建、扩建建设项目的取水许可申请。
条件义务
-/
def check_c2914e3a6f34_36 : Clause := .duty "区域用水总量达到或者超过用水控制指标的" "有管辖权的水行政主管部门" "暂停或者停止审批该区域内新建、改建、扩建建设项目的取水许可申请"
theorem rule_c2914e3a6f34_36 (f : Key → Fact) :
    evaluate check_c2914e3a6f34_36 f = .opposed ↔ Opposed check_c2914e3a6f34_36 f :=
  opposed_iff _ _
example : probes check_c2914e3a6f34_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十条（节选）　建设项目未进行航道通航条件影响评价或者经审核不符合规定要求的，建设单位不得建设。
条件禁止
-/
def check_be691cf34257_10 : Clause := .ban "建设项目未进行航道通航条件影响评价或者经审核不符合规定要求的" "建设单位" "建设"
theorem rule_be691cf34257_10 (f : Key → Fact) :
    evaluate check_be691cf34257_10 f = .opposed ↔ Opposed check_be691cf34257_10 f :=
  opposed_iff _ _
example : probes check_be691cf34257_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十二条（节选）　从事港口经营的，应当依法取得相应的经营许可。
条件义务
-/
def check_be691cf34257_22 : Clause := .duty "从事港口经营的" "" "依法取得相应的经营许可"
theorem rule_be691cf34257_22 (f : Key → Fact) :
    evaluate check_be691cf34257_22 f = .opposed ↔ Opposed check_be691cf34257_22 f :=
  opposed_iff _ _
example : probes check_be691cf34257_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十六条（节选）　船籍港在地方海事管辖范围内的，应当到设区的市交通运输主管部门办理登记手续。
条件义务
-/
def check_be691cf34257_36 : Clause := .duty "船籍港在地方海事管辖范围内的" "" "到设区的市交通运输主管部门办理登记手续"
theorem rule_be691cf34257_36 (f : Key → Fact) :
    evaluate check_be691cf34257_36 f = .opposed ↔ Opposed check_be691cf34257_36 f :=
  opposed_iff _ _
example : probes check_be691cf34257_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十六条（节选）　内河行洪、泄洪、疏浚等可能影响船舶、设施安全的，河道主管部门应当按照有关规定和要求事先告知交通运输主管部门和海事管理机构。
条件义务
-/
def check_be691cf34257_46 : Clause := .duty "内河行洪、泄洪、疏浚等可能影响船舶、设施安全的" "河道主管部门" "按照有关规定和要求事先告知交通运输主管部门和海事管理机构"
theorem rule_be691cf34257_46 (f : Key → Fact) :
    evaluate check_be691cf34257_46 f = .opposed ↔ Opposed check_be691cf34257_46 f :=
  opposed_iff _ _
example : probes check_be691cf34257_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第十四条（节选）　设区的市和县（市、区）人民政府应当确定、公布本行政区域货物装载、配载源头单位，并将其纳入安全生产监管范围。
并列义务
-/
def check_766ff4c17d8e_14 : Clause := .both "设区的市和县（市、区）人民政府" "确定、公布本行政区域货物装载、配载源头单位" "将其纳入安全生产监管范围"
theorem rule_766ff4c17d8e_14 (f : Key → Fact) :
    evaluate check_766ff4c17d8e_14 f = .opposed ↔ Opposed check_766ff4c17d8e_14 f :=
  opposed_iff _ _
example : probes check_766ff4c17d8e_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第十八条（节选）　载运不可解体物品确需超限行驶公路的，应当依照《公路安全保护条例》取得公路超限运输许可。
条件义务
-/
def check_766ff4c17d8e_18 : Clause := .duty "载运不可解体物品确需超限行驶公路的" "" "依照《公路安全保护条例》取得公路超限运输许可"
theorem rule_766ff4c17d8e_18 (f : Key → Fact) :
    evaluate check_766ff4c17d8e_18 f = .opposed ↔ Opposed check_766ff4c17d8e_18 f :=
  opposed_iff _ _
example : probes check_766ff4c17d8e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十条（节选）　交通运输主管部门应当将违法超限超载运输行为纳入道路运输经营者和从业人员信用评价，并将评价结果向社会公布。
并列义务
-/
def check_766ff4c17d8e_30 : Clause := .both "交通运输主管部门" "将违法超限超载运输行为纳入道路运输经营者和从业人员信用评价" "将评价结果向社会公布"
theorem rule_766ff4c17d8e_30 (f : Key → Fact) :
    evaluate check_766ff4c17d8e_30 f = .opposed ↔ Opposed check_766ff4c17d8e_30 f :=
  opposed_iff _ _
example : probes check_766ff4c17d8e_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十三条（节选）　律师、基层法律服务工作者在执业中发现当事人符合法律援助条件的，应当告知或者协助其申请法律援助。
条件义务
-/
def check_5df19917c446_13 : Clause := .duty "律师、基层法律服务工作者在执业中发现当事人符合法律援助条件的" "" "告知或者协助其申请法律援助"
theorem rule_5df19917c446_13 (f : Key → Fact) :
    evaluate check_5df19917c446_13 f = .opposed ↔ Opposed check_5df19917c446_13 f :=
  opposed_iff _ _
example : probes check_5df19917c446_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第九条（节选）　村民委员会、居民委员会应当确定人员具体负责法治宣传教育工作，并注重发挥村、社区法律顾问在法治宣传教育中的作用。
并列义务
-/
def check_4a81bc7ce7e2_9 : Clause := .both "村民委员会、居民委员会" "确定人员具体负责法治宣传教育工作" "注重发挥村、社区法律顾问在法治宣传教育中的作用"
theorem rule_4a81bc7ce7e2_9 (f : Key → Fact) :
    evaluate check_4a81bc7ce7e2_9 f = .opposed ↔ Opposed check_4a81bc7ce7e2_9 f :=
  opposed_iff _ _
example : probes check_4a81bc7ce7e2_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十六条（节选）　省自然资源主管部门应当编制测绘成果目录，并向社会公布。
并列义务
-/
def check_c01ec17fe3ce_26 : Clause := .both "省自然资源主管部门" "编制测绘成果目录" "向社会公布"
theorem rule_c01ec17fe3ce_26 (f : Key → Fact) :
    evaluate check_c01ec17fe3ce_26 f = .opposed ↔ Opposed check_c01ec17fe3ce_26 f :=
  opposed_iff _ _
example : probes check_c01ec17fe3ce_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第三十九条（节选）　使用无人驾驶航空器进行测绘航空摄影的，应当遵守国家和省航空飞行管制的有关规定。
条件义务
-/
def check_c01ec17fe3ce_39 : Clause := .duty "使用无人驾驶航空器进行测绘航空摄影的" "" "遵守国家和省航空飞行管制的有关规定"
theorem rule_c01ec17fe3ce_39 (f : Key → Fact) :
    evaluate check_c01ec17fe3ce_39 f = .opposed ↔ Opposed check_c01ec17fe3ce_39 f :=
  opposed_iff _ _
example : probes check_c01ec17fe3ce_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四十四条（节选）　编制行政区划地图标载地理要素的，不得收取标载费用。
条件禁止
-/
def check_c01ec17fe3ce_44 : Clause := .ban "编制行政区划地图标载地理要素的" "" "收取标载费用"
theorem rule_c01ec17fe3ce_44 (f : Key → Fact) :
    evaluate check_c01ec17fe3ce_44 f = .opposed ↔ Opposed check_c01ec17fe3ce_44 f :=
  opposed_iff _ _
example : probes check_c01ec17fe3ce_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四十五条（节选）　进口、出口地图的，应当向海关提供地图产品有关审核批准文件。
条件义务
-/
def check_c01ec17fe3ce_45 : Clause := .duty "进口、出口地图的" "" "向海关提供地图产品有关审核批准文件"
theorem rule_c01ec17fe3ce_45 (f : Key → Fact) :
    evaluate check_c01ec17fe3ce_45 f = .opposed ↔ Opposed check_c01ec17fe3ce_45 f :=
  opposed_iff _ _
example : probes check_c01ec17fe3ce_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十五条（节选）　海上搜救中心获悉本省籍船舶、设施、民用航空器以及人员在省外海域发生突发事件的，应当跟踪搜寻救助情况。
条件义务
-/
def check_b778c354ebb3_25 : Clause := .duty "海上搜救中心获悉本省籍船舶、设施、民用航空器以及人员在省外海域发生突发事件的" "" "跟踪搜寻救助情况"
theorem rule_b778c354ebb3_25 (f : Key → Fact) :
    evaluate check_b778c354ebb3_25 f = .opposed ↔ Opposed check_b778c354ebb3_25 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十条（节选）　海上搜救中心成员单位应当建立应对海上突发事件值班制度，并保持应急通讯渠道畅通。
并列义务
-/
def check_b778c354ebb3_40 : Clause := .both "海上搜救中心成员单位" "建立应对海上突发事件值班制度" "保持应急通讯渠道畅通"
theorem rule_b778c354ebb3_40 (f : Key → Fact) :
    evaluate check_b778c354ebb3_40 f = .opposed ↔ Opposed check_b778c354ebb3_40 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十一条（节选）　省和沿海设区的市、县（市、区）人民政府应当按照国家规定安排海上搜寻救助应急保障资金和海上搜寻救助奖励、补偿、演习、培训等资金，并纳入本级财政预算。
并列义务
-/
def check_b778c354ebb3_41 : Clause := .both "省和沿海设区的市、县（市、区）人民政府" "按照国家规定安排海上搜寻救助应急保障资金和海上搜寻救助奖励、补偿、演习、培训等资金" "纳入本级财政预算"
theorem rule_b778c354ebb3_41 (f : Key → Fact) :
    evaluate check_b778c354ebb3_41 f = .opposed ↔ Opposed check_b778c354ebb3_41 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十九条（节选）　被征用的设施、设备、场地、交通工具和其他物资毁损或者灭失的，应当依法给予补偿。
条件义务
-/
def check_b778c354ebb3_49 : Clause := .duty "被征用的设施、设备、场地、交通工具和其他物资毁损或者灭失的" "" "依法给予补偿"
theorem rule_b778c354ebb3_49 (f : Key → Fact) :
    evaluate check_b778c354ebb3_49 f = .opposed ↔ Opposed check_b778c354ebb3_49 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第七条（节选）　海上牧场经营者从事水产养殖的，应当依法办理养殖证。
条件义务
-/
def check_76ff1c197754_7 : Clause := .duty "海上牧场经营者从事水产养殖的" "" "依法办理养殖证"
theorem rule_76ff1c197754_7 (f : Key → Fact) :
    evaluate check_76ff1c197754_7 f = .opposed ↔ Opposed check_76ff1c197754_7 f :=
  opposed_iff _ _
example : probes check_76ff1c197754_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十二条（节选）　海上牧场的建设活动影响海上交通安全的，应当依法配备防止船舶碰撞的设施、设备并设置专用航标。
条件义务
-/
def check_76ff1c197754_12 : Clause := .duty "海上牧场的建设活动影响海上交通安全的" "" "依法配备防止船舶碰撞的设施、设备并设置专用航标"
theorem rule_76ff1c197754_12 (f : Key → Fact) :
    evaluate check_76ff1c197754_12 f = .opposed ↔ Opposed check_76ff1c197754_12 f :=
  opposed_iff _ _
example : probes check_76ff1c197754_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十六条（节选）　海上牧场经营者在建设和生产经营中造成海洋环境污染、海洋生态损害或者严重破坏海洋景观的，应当予以恢复和整治。
条件义务
-/
def check_76ff1c197754_16 : Clause := .duty "海上牧场经营者在建设和生产经营中造成海洋环境污染、海洋生态损害或者严重破坏海洋景观的" "" "予以恢复和整治"
theorem rule_76ff1c197754_16 (f : Key → Fact) :
    evaluate check_76ff1c197754_16 f = .opposed ↔ Opposed check_76ff1c197754_16 f :=
  opposed_iff _ _
example : probes check_76ff1c197754_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十条（节选）　增殖、养殖、盐业、交通、旅游等行业规划涉及海域使用的，应当符合海洋功能区划。
条件义务
-/
def check_26f07fd0c6c7_10 : Clause := .duty "增殖、养殖、盐业、交通、旅游等行业规划涉及海域使用的" "" "符合海洋功能区划"
theorem rule_26f07fd0c6c7_10 (f : Key → Fact) :
    evaluate check_26f07fd0c6c7_10 f = .opposed ↔ Opposed check_26f07fd0c6c7_10 f :=
  opposed_iff _ _
example : probes check_26f07fd0c6c7_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十三条（节选）　单位和个人需要使用海域的，应当依法向毗邻该海域的县级人民政府海洋行政主管部门提出用海申请。
条件义务
-/
def check_26f07fd0c6c7_13 : Clause := .duty "单位和个人需要使用海域的" "" "依法向毗邻该海域的县级人民政府海洋行政主管部门提出用海申请"
theorem rule_26f07fd0c6c7_13 (f : Key → Fact) :
    evaluate check_26f07fd0c6c7_13 f = .opposed ↔ Opposed check_26f07fd0c6c7_13 f :=
  opposed_iff _ _
example : probes check_26f07fd0c6c7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十九条（节选）　转让、抵押海域使用权的，应当依法办理登记手续。
条件义务
-/
def check_26f07fd0c6c7_29 : Clause := .duty "转让、抵押海域使用权的" "" "依法办理登记手续"
theorem rule_26f07fd0c6c7_29 (f : Key → Fact) :
    evaluate check_26f07fd0c6c7_29 f = .opposed ↔ Opposed check_26f07fd0c6c7_29 f :=
  opposed_iff _ _
example : probes check_26f07fd0c6c7_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第四十八条（节选）　经营者提供的服务不符合约定要求的，应当按照约定的保价额赔偿消费者损失。
条件义务
-/
def check_4ff885f9e29d_48 : Clause := .duty "经营者提供的服务不符合约定要求的" "" "按照约定的保价额赔偿消费者损失"
theorem rule_4ff885f9e29d_48 (f : Key → Fact) :
    evaluate check_4ff885f9e29d_48 f = .opposed ↔ Opposed check_4ff885f9e29d_48 f :=
  opposed_iff _ _
example : probes check_4ff885f9e29d_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十二条（节选）　检查、维护设备影响消费者正常使用的，应当至少提前七日告知消费者。
条件义务
-/
def check_4ff885f9e29d_52 : Clause := .duty "检查、维护设备影响消费者正常使用的" "" "至少提前七日告知消费者"
theorem rule_4ff885f9e29d_52 (f : Key → Fact) :
    evaluate check_4ff885f9e29d_52 f = .opposed ↔ Opposed check_4ff885f9e29d_52 f :=
  opposed_iff _ _
example : probes check_4ff885f9e29d_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十四条（节选）　通信服务业经营者提供通话、短信、上网等服务套餐的，应当以显著方式明示通信资费收费标准、计费方式和使用期限。
条件义务
-/
def check_4ff885f9e29d_54 : Clause := .duty "通信服务业经营者提供通话、短信、上网等服务套餐的" "" "以显著方式明示通信资费收费标准、计费方式和使用期限"
theorem rule_4ff885f9e29d_54 (f : Key → Fact) :
    evaluate check_4ff885f9e29d_54 f = .opposed ↔ Opposed check_4ff885f9e29d_54 f :=
  opposed_iff _ _
example : probes check_4ff885f9e29d_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十六条（节选）　县级以上人民政府应当支持消费者协会依法开展工作，并将其工作所需经费纳入本级财政预算。
并列义务
-/
def check_4ff885f9e29d_66 : Clause := .both "县级以上人民政府" "支持消费者协会依法开展工作" "将其工作所需经费纳入本级财政预算"
theorem rule_4ff885f9e29d_66 (f : Key → Fact) :
    evaluate check_4ff885f9e29d_66 f = .opposed ↔ Opposed check_4ff885f9e29d_66 f :=
  opposed_iff _ _
example : probes check_4ff885f9e29d_66 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十八条（节选）　省消费者协会为提起消费民事公益诉讼收集证据材料的，有关部门和单位应当予以协助和支持。
条件义务
-/
def check_4ff885f9e29d_68 : Clause := .duty "省消费者协会为提起消费民事公益诉讼收集证据材料的" "有关部门和单位" "予以协助和支持"
theorem rule_4ff885f9e29d_68 (f : Key → Fact) :
    evaluate check_4ff885f9e29d_68 f = .opposed ↔ Opposed check_4ff885f9e29d_68 f :=
  opposed_iff _ _
example : probes check_4ff885f9e29d_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十八条（节选）　修建道路以及停电、停水、切断通信线路等可能影响灭火救援的，有关单位必须及时通知当地消防救援机构。
条件义务
-/
def check_ca9dd422bfcd_18 : Clause := .duty "修建道路以及停电、停水、切断通信线路等可能影响灭火救援的" "有关单位" "及时通知当地消防救援机构"
theorem rule_ca9dd422bfcd_18 (f : Key → Fact) :
    evaluate check_ca9dd422bfcd_18 f = .opposed ↔ Opposed check_ca9dd422bfcd_18 f :=
  opposed_iff _ _
example : probes check_ca9dd422bfcd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十二条（节选）　生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的，应当符合国家工程建设消防技术标准。
条件义务
-/
def check_ca9dd422bfcd_22 : Clause := .duty "生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的" "" "符合国家工程建设消防技术标准"
theorem rule_ca9dd422bfcd_22 (f : Key → Fact) :
    evaluate check_ca9dd422bfcd_22 f = .opposed ↔ Opposed check_ca9dd422bfcd_22 f :=
  opposed_iff _ _
example : probes check_ca9dd422bfcd_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第七条（节选）　需要变更燃气专项规划的，应当按照原审批程序重新报批。
条件义务
-/
def check_ed4cfe40233d_7 : Clause := .duty "需要变更燃气专项规划的" "" "按照原审批程序重新报批"
theorem rule_ed4cfe40233d_7 (f : Key → Fact) :
    evaluate check_ed4cfe40233d_7 f = .opposed ↔ Opposed check_ed4cfe40233d_7 f :=
  opposed_iff _ _
example : probes check_ed4cfe40233d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十七条（节选）　未经检验或者经检验不合格的，不得继续从事燃气经营活动。
条件禁止
-/
def check_ed4cfe40233d_17 : Clause := .ban "未经检验或者经检验不合格的" "" "继续从事燃气经营活动"
theorem rule_ed4cfe40233d_17 (f : Key → Fact) :
    evaluate check_ed4cfe40233d_17 f = .opposed ↔ Opposed check_ed4cfe40233d_17 f :=
  opposed_iff _ _
example : probes check_ed4cfe40233d_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第二十六条（节选）　管道燃气用户需扩大用气范围、改变燃气用途或者安装、改装、拆除固定的燃气设施和燃气燃烧器具的，应当到燃气经营企业办理相关手续。
条件义务
-/
def check_ed4cfe40233d_26 : Clause := .duty "管道燃气用户需扩大用气范围、改变燃气用途或者安装、改装、拆除固定的燃气设施和燃气燃烧器具的" "" "到燃气经营企业办理相关手续"
theorem rule_ed4cfe40233d_26 (f : Key → Fact) :
    evaluate check_ed4cfe40233d_26 f = .opposed ↔ Opposed check_ed4cfe40233d_26 f :=
  opposed_iff _ _
example : probes check_ed4cfe40233d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第三十八条（节选）　业主出租房屋的，应当告知业主委员会和物业服务人。
条件义务
-/
def check_4a45af942e52_38 : Clause := .duty "业主出租房屋的" "" "告知业主委员会和物业服务人"
theorem rule_4a45af942e52_38 (f : Key → Fact) :
    evaluate check_4a45af942e52_38 f = .opposed ↔ Opposed check_4a45af942e52_38 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十四条（节选）　利用地下空间建设、经营车库的，县级以上人民政府应当在容积率的认定等方面给予优惠。
条件义务
-/
def check_4a45af942e52_44 : Clause := .duty "利用地下空间建设、经营车库的" "县级以上人民政府" "在容积率的认定等方面给予优惠"
theorem rule_4a45af942e52_44 (f : Key → Fact) :
    evaluate check_4a45af942e52_44 f = .opposed ↔ Opposed check_4a45af942e52_44 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十五条（节选）　业主对汽车有看管要求的，应当与物业服务人另行约定。
条件义务
-/
def check_4a45af942e52_45 : Clause := .duty "业主对汽车有看管要求的" "" "与物业服务人另行约定"
theorem rule_4a45af942e52_45 (f : Key → Fact) :
    evaluate check_4a45af942e52_45 f = .opposed ↔ Opposed check_4a45af942e52_45 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十七条（节选）　生活垃圾主管部门应当按照简便易行、方便群众、合理布局的原则制定生活垃圾分类收集容器设置规范，并向社会公布。
并列义务
-/
def check_199caf521fb5_17 : Clause := .both "生活垃圾主管部门" "按照简便易行、方便群众、合理布局的原则制定生活垃圾分类收集容器设置规范" "向社会公布"
theorem rule_199caf521fb5_17 (f : Key → Fact) :
    evaluate check_199caf521fb5_17 f = .opposed ↔ Opposed check_199caf521fb5_17 f :=
  opposed_iff _ _
example : probes check_199caf521fb5_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十六条（节选）　确需中断供电的，供电企业应当按照规定事先通知用户。
条件义务
-/
def check_eb386d22c9e8_36 : Clause := .duty "确需中断供电的" "供电企业" "按照规定事先通知用户"
theorem rule_eb386d22c9e8_36 (f : Key → Fact) :
    evaluate check_eb386d22c9e8_36 f = .opposed ↔ Opposed check_eb386d22c9e8_36 f :=
  opposed_iff _ _
example : probes check_eb386d22c9e8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十九条（节选）　被中断供电的用户停止窃电行为并承担了相应民事责任或者依法提供了担保的，供电企业应当在二十四小时内恢复供电。
条件义务
-/
def check_eb386d22c9e8_39 : Clause := .duty "被中断供电的用户停止窃电行为并承担了相应民事责任或者依法提供了担保的" "供电企业" "在二十四小时内恢复供电"
theorem rule_eb386d22c9e8_39 (f : Key → Fact) :
    evaluate check_eb386d22c9e8_39 f = .opposed ↔ Opposed check_eb386d22c9e8_39 f :=
  opposed_iff _ _
example : probes check_eb386d22c9e8_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第四十四条（节选）　电力行政执法人员与当事人有直接利害关系或者有其他关系可能影响公正执法的，应当回避。
条件义务
-/
def check_eb386d22c9e8_44 : Clause := .duty "电力行政执法人员与当事人有直接利害关系或者有其他关系可能影响公正执法的" "" "回避"
theorem rule_eb386d22c9e8_44 (f : Key → Fact) :
    evaluate check_eb386d22c9e8_44 f = .opposed ↔ Opposed check_eb386d22c9e8_44 f :=
  opposed_iff _ _
example : probes check_eb386d22c9e8_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第四十一条（节选）　受理单位应当按照国家有关规定进行处理，并将处理结果及时告知申请人。
并列义务
-/
def check_f9a29fdd18d4_41 : Clause := .both "受理单位" "按照国家有关规定进行处理" "将处理结果及时告知申请人"
theorem rule_f9a29fdd18d4_41 (f : Key → Fact) :
    evaluate check_f9a29fdd18d4_41 f = .opposed ↔ Opposed check_f9a29fdd18d4_41 f :=
  opposed_iff _ _
example : probes check_f9a29fdd18d4_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第五十一条（节选）　从事和参与社区矫正工作的人员依法履行职责的，有关机关不得仅因社区矫正对象再犯罪而追究其法律责任。
条件禁止
-/
def check_510e976a94a3_51 : Clause := .ban "从事和参与社区矫正工作的人员依法履行职责的" "有关机关" "仅因社区矫正对象再犯罪而追究其法律责任"
theorem rule_510e976a94a3_51 (f : Key → Fact) :
    evaluate check_510e976a94a3_51 f = .opposed ↔ Opposed check_510e976a94a3_51 f :=
  opposed_iff _ _
example : probes check_510e976a94a3_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十四条（节选）　因环境变化、自然灾害等情况致使种质资源受到威胁的，县级以上人民政府农业农村、林业主管部门应当及时组织抢救性收集、保护。
条件义务
-/
def check_d9e5e12fe0d8_14 : Clause := .duty "因环境变化、自然灾害等情况致使种质资源受到威胁的" "县级以上人民政府农业农村、林业主管部门" "及时组织抢救性收集、保护"
theorem rule_d9e5e12fe0d8_14 (f : Key → Fact) :
    evaluate check_d9e5e12fe0d8_14 f = .opposed ↔ Opposed check_d9e5e12fe0d8_14 f :=
  opposed_iff _ _
example : probes check_d9e5e12fe0d8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十二条（节选）　种子生产经营许可证期满后继续从事种子生产经营的，生产经营者应当在期满前按照国家规定重新提出申请。
条件义务
-/
def check_d9e5e12fe0d8_32 : Clause := .duty "种子生产经营许可证期满后继续从事种子生产经营的" "生产经营者" "在期满前按照国家规定重新提出申请"
theorem rule_d9e5e12fe0d8_32 (f : Key → Fact) :
    evaluate check_d9e5e12fe0d8_32 f = .opposed ↔ Opposed check_d9e5e12fe0d8_32 f :=
  opposed_iff _ _
example : probes check_d9e5e12fe0d8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十六条（节选）　销售种子的，应当向购买者开具销售凭证。
条件义务
-/
def check_d9e5e12fe0d8_36 : Clause := .duty "销售种子的" "" "向购买者开具销售凭证"
theorem rule_d9e5e12fe0d8_36 (f : Key → Fact) :
    evaluate check_d9e5e12fe0d8_36 f = .opposed ↔ Opposed check_d9e5e12fe0d8_36 f :=
  opposed_iff _ _
example : probes check_d9e5e12fe0d8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十条（节选）　科学技术协会应当依法使用财政拨款、资助捐赠、会员会费等经费，并提高经费使用效率。
并列义务
-/
def check_cdb8732df41e_20 : Clause := .both "科学技术协会" "依法使用财政拨款、资助捐赠、会员会费等经费" "提高经费使用效率"
theorem rule_cdb8732df41e_20 (f : Key → Fact) :
    evaluate check_cdb8732df41e_20 f = .opposed ↔ Opposed check_cdb8732df41e_20 f :=
  opposed_iff _ _
example : probes check_cdb8732df41e_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十三条（节选）　县级以上人民政府投资建设的科普场馆、科普设施依法交由科学技术协会管理的，应当按照国家有关规定向公众免费开放。
条件义务
-/
def check_cdb8732df41e_23 : Clause := .duty "县级以上人民政府投资建设的科普场馆、科普设施依法交由科学技术协会管理的" "" "按照国家有关规定向公众免费开放"
theorem rule_cdb8732df41e_23 (f : Key → Fact) :
    evaluate check_cdb8732df41e_23 f = .opposed ↔ Opposed check_cdb8732df41e_23 f :=
  opposed_iff _ _
example : probes check_cdb8732df41e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十四条（节选）　科学技术协会基层组织所在的企业、事业等单位应当确定人员负责相关工作，并为其提供必要的工作条件。
并列义务
-/
def check_cdb8732df41e_24 : Clause := .both "科学技术协会基层组织所在的企业、事业等单位" "确定人员负责相关工作" "为其提供必要的工作条件"
theorem rule_cdb8732df41e_24 (f : Key → Fact) :
    evaluate check_cdb8732df41e_24 f = .opposed ↔ Opposed check_cdb8732df41e_24 f :=
  opposed_iff _ _
example : probes check_cdb8732df41e_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当在发展规划、用地等方面为创新创业平台提供支持，并按照国家有关规定落实税收等优惠。
并列义务
-/
def check_4b91f803c4ce_48 : Clause := .both "县级以上人民政府及其有关部门" "在发展规划、用地等方面为创新创业平台提供支持" "按照国家有关规定落实税收等优惠"
theorem rule_4b91f803c4ce_48 (f : Key → Fact) :
    evaluate check_4b91f803c4ce_48 f = .opposed ↔ Opposed check_4b91f803c4ce_48 f :=
  opposed_iff _ _
example : probes check_4b91f803c4ce_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第十七条（节选）　有关部门和单位发现纳税人不再符合享受税收优惠条件的，应当通知税务机关。
条件义务
-/
def check_9dc624140249_17 : Clause := .duty "有关部门和单位发现纳税人不再符合享受税收优惠条件的" "" "通知税务机关"
theorem rule_9dc624140249_17 (f : Key → Fact) :
    evaluate check_9dc624140249_17 f = .opposed ↔ Opposed check_9dc624140249_17 f :=
  opposed_iff _ _
example : probes check_9dc624140249_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十六条（节选）　财产被征用或者征用后毁损、灭失的，应当给予补偿。
条件义务
-/
def check_b3e14f148fa0_86 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予补偿"
theorem rule_b3e14f148fa0_86 (f : Key → Fact) :
    evaluate check_b3e14f148fa0_86 f = .opposed ↔ Opposed check_b3e14f148fa0_86 f :=
  opposed_iff _ _
example : probes check_b3e14f148fa0_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第二十七条（节选）　县级以上人民政府应当优化政府粮食储备区域布局和品种结构，并按照不低于上级人民政府核定的总量计划确定实际粮食储备规模。
并列义务
-/
def check_3d89f5a2f877_27 : Clause := .both "县级以上人民政府" "优化政府粮食储备区域布局和品种结构" "按照不低于上级人民政府核定的总量计划确定实际粮食储备规模"
theorem rule_3d89f5a2f877_27 (f : Key → Fact) :
    evaluate check_3d89f5a2f877_27 f = .opposed ↔ Opposed check_3d89f5a2f877_27 f :=
  opposed_iff _ _
example : probes check_3d89f5a2f877_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十条（节选）　因执行粮食应急处置措施给他人造成损失的，县级以上人民政府应当按照规定予以公平、合理补偿。
条件义务
-/
def check_3d89f5a2f877_50 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "县级以上人民政府" "按照规定予以公平、合理补偿"
theorem rule_3d89f5a2f877_50 (f : Key → Fact) :
    evaluate check_3d89f5a2f877_50 f = .opposed ↔ Opposed check_3d89f5a2f877_50 f :=
  opposed_iff _ _
example : probes check_3d89f5a2f877_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十六条（节选）　严重精神障碍患者有危害公共安全或者严重危害公民人身安全的行为的，公安机关应当按照规定登记相关信息。
条件义务
-/
def check_2ea357cf28ea_36 : Clause := .duty "严重精神障碍患者有危害公共安全或者严重危害公民人身安全的行为的" "公安机关" "按照规定登记相关信息"
theorem rule_2ea357cf28ea_36 (f : Key → Fact) :
    evaluate check_2ea357cf28ea_36 f = .opposed ↔ Opposed check_2ea357cf28ea_36 f :=
  opposed_iff _ _
example : probes check_2ea357cf28ea_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四十三条（节选）　严重精神障碍患者的监护人发现患者有危害公共安全或者严重危害公民人身安全的行为的，应当立即向所在地村民委员会、居民委员会和公安机关报告。
条件义务
-/
def check_2ea357cf28ea_43 : Clause := .duty "严重精神障碍患者的监护人发现患者有危害公共安全或者严重危害公民人身安全的行为的" "" "立即向所在地村民委员会、居民委员会和公安机关报告"
theorem rule_2ea357cf28ea_43 (f : Key → Fact) :
    evaluate check_2ea357cf28ea_43 f = .opposed ↔ Opposed check_2ea357cf28ea_43 f :=
  opposed_iff _ _
example : probes check_2ea357cf28ea_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第二十五条（节选）　捐赠人捐赠本企业产品的，应当依法承担产品质量责任和相应义务。
条件义务
-/
def check_4a2b9f1a077d_25 : Clause := .duty "捐赠人捐赠本企业产品的" "" "依法承担产品质量责任和相应义务"
theorem rule_4a2b9f1a077d_25 (f : Key → Fact) :
    evaluate check_4a2b9f1a077d_25 f = .opposed ↔ Opposed check_4a2b9f1a077d_25 f :=
  opposed_iff _ _
example : probes check_4a2b9f1a077d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第四条（节选）　县级以上人民政府应当将红色文化保护传承纳入国民经济和社会发展规划、国土空间规划，并将红色文化保护传承所需经费纳入本级财政预算。
并列义务
-/
def check_da4d6a09815e_4 : Clause := .both "县级以上人民政府" "将红色文化保护传承纳入国民经济和社会发展规划、国土空间规划" "将红色文化保护传承所需经费纳入本级财政预算"
theorem rule_da4d6a09815e_4 (f : Key → Fact) :
    evaluate check_da4d6a09815e_4 f = .opposed ↔ Opposed check_da4d6a09815e_4 f :=
  opposed_iff _ _
example : probes check_da4d6a09815e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第十二条（节选）　用人单位必须为劳动者提供必要的符合国家标准的个人防护用品，并指导和监督其正确使用。
并列义务
-/
def check_35c975c35eb8_12 : Clause := .both "用人单位" "为劳动者提供必要的符合国家标准的个人防护用品" "指导和监督其正确使用"
theorem rule_35c975c35eb8_12 (f : Key → Fact) :
    evaluate check_35c975c35eb8_12 f = .opposed ↔ Opposed check_35c975c35eb8_12 f :=
  opposed_iff _ _
example : probes check_35c975c35eb8_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第二十六条（节选）　急性职业中毒和其他急性职业病诊治终结疑有后遗症或者慢性职业病的，应当由省卫生行政部门授权的职业病诊断机构予以确认。
条件义务
-/
def check_35c975c35eb8_26 : Clause := .duty "急性职业中毒和其他急性职业病诊治终结疑有后遗症或者慢性职业病的" "" "由省卫生行政部门授权的职业病诊断机构予以确认"
theorem rule_35c975c35eb8_26 (f : Key → Fact) :
    evaluate check_35c975c35eb8_26 f = .opposed ↔ Opposed check_35c975c35eb8_26 f :=
  opposed_iff _ _
example : probes check_35c975c35eb8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十一条（节选）　因工程建设需要占用胶东调水工程设施的，建设单位应当依法予以补偿。
条件义务
-/
def check_9575b7730ced_11 : Clause := .duty "因工程建设需要占用胶东调水工程设施的" "建设单位" "依法予以补偿"
theorem rule_9575b7730ced_11 (f : Key → Fact) :
    evaluate check_9575b7730ced_11 f = .opposed ↔ Opposed check_9575b7730ced_11 f :=
  opposed_iff _ _
example : probes check_9575b7730ced_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十条（节选）　对取用多种水源的，应当分别核定并下达用水计划。
条件义务
-/
def check_227739402b9a_10 : Clause := .duty "对取用多种水源的" "" "分别核定并下达用水计划"
theorem rule_227739402b9a_10 (f : Key → Fact) :
    evaluate check_227739402b9a_10 f = .opposed ↔ Opposed check_227739402b9a_10 f :=
  opposed_iff _ _
example : probes check_227739402b9a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十三条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_62624f09fc8b_13 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_62624f09fc8b_13 (f : Key → Fact) :
    evaluate check_62624f09fc8b_13 f = .opposed ↔ Opposed check_62624f09fc8b_13 f :=
  opposed_iff _ _
example : probes check_62624f09fc8b_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十六条（节选）　出版者、表演者、录音录像制作者、广播电台、电视台等依法取得他人的著作权使用权的，不得侵犯作者的署名权、修改权、保护作品完整权和获得报酬的权利。
条件禁止
-/
def check_db26ec271489_16 : Clause := .ban "出版者、表演者、录音录像制作者、广播电台、电视台等依法取得他人的著作权使用权的" "" "侵犯作者的署名权、修改权、保护作品完整权和获得报酬的权利"
theorem rule_db26ec271489_16 (f : Key → Fact) :
    evaluate check_db26ec271489_16 f = .opposed ↔ Opposed check_db26ec271489_16 f :=
  opposed_iff _ _
example : probes check_db26ec271489_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十条（节选）　调解达成协议的，著作权行政管理部门应当制作调解书并送达当事人。
条件义务
-/
def check_db26ec271489_30 : Clause := .duty "调解达成协议的" "著作权行政管理部门" "制作调解书并送达当事人"
theorem rule_db26ec271489_30 (f : Key → Fact) :
    evaluate check_db26ec271489_30 f = .opposed ↔ Opposed check_db26ec271489_30 f :=
  opposed_iff _ _
example : probes check_db26ec271489_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第九条（节选）　县级以上人民政府应当依法审核确认本级政府监督范围内行政执法机关的行政执法主体资格，并向社会公告。
并列义务
-/
def check_127d0f78f220_9 : Clause := .both "县级以上人民政府" "依法审核确认本级政府监督范围内行政执法机关的行政执法主体资格" "向社会公告"
theorem rule_127d0f78f220_9 (f : Key → Fact) :
    evaluate check_127d0f78f220_9 f = .opposed ↔ Opposed check_127d0f78f220_9 f :=
  opposed_iff _ _
example : probes check_127d0f78f220_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十三条（节选）　行政执法机关作出重大行政许可、行政处罚、行政强制、行政征收等行政执法决定的，应当按照规定进行法制审核。
条件义务
-/
def check_127d0f78f220_13 : Clause := .duty "行政执法机关作出重大行政许可、行政处罚、行政强制、行政征收等行政执法决定的" "" "按照规定进行法制审核"
theorem rule_127d0f78f220_13 (f : Key → Fact) :
    evaluate check_127d0f78f220_13 f = .opposed ↔ Opposed check_127d0f78f220_13 f :=
  opposed_iff _ _
example : probes check_127d0f78f220_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二十五条（节选）　行政执法监督事项具有重大社会影响或者涉及公民、法人和其他组织重大利益的，行政执法监督机关应当组织人员进行专门调查。
条件义务
-/
def check_127d0f78f220_25 : Clause := .duty "行政执法监督事项具有重大社会影响或者涉及公民、法人和其他组织重大利益的" "行政执法监督机关" "组织人员进行专门调查"
theorem rule_127d0f78f220_25 (f : Key → Fact) :
    evaluate check_127d0f78f220_25 f = .opposed ↔ Opposed check_127d0f78f220_25 f :=
  opposed_iff _ _
example : probes check_127d0f78f220_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十七条（节选）　见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失请求法律援助的，法律援助机构应当依法提供法律援助。
条件义务
-/
def check_0e08a8f891a9_27 : Clause := .duty "见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失请求法律援助的" "法律援助机构" "依法提供法律援助"
theorem rule_0e08a8f891a9_27 (f : Key → Fact) :
    evaluate check_0e08a8f891a9_27 f = .opposed ↔ Opposed check_0e08a8f891a9_27 f :=
  opposed_iff _ _
example : probes check_0e08a8f891a9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四十一条（节选）　用人单位违法解除见义勇为人员劳动合同的，用人单位应当依法向其支付赔偿金。
条件义务
-/
def check_0e08a8f891a9_41 : Clause := .duty "用人单位违法解除见义勇为人员劳动合同的" "用人单位" "依法向其支付赔偿金"
theorem rule_0e08a8f891a9_41 (f : Key → Fact) :
    evaluate check_0e08a8f891a9_41 f = .opposed ↔ Opposed check_0e08a8f891a9_41 f :=
  opposed_iff _ _
example : probes check_0e08a8f891a9_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十五条（节选）　规划的生态环境影响评价涉及相邻区域或者规划实施可能产生跨区域生态环境影响的，规划编制机关应当与受影响区域的县级以上人民政府及其有关部门开展规划的生态环境影响评价会商。
条件义务
-/
def check_93c4d81f64b3_15 : Clause := .duty "规划的生态环境影响评价涉及相邻区域或者规划实施可能产生跨区域生态环境影响的" "规划编制机关" "与受影响区域的县级以上人民政府及其有关部门开展规划的生态环境影响评价会商"
theorem rule_93c4d81f64b3_15 (f : Key → Fact) :
    evaluate check_93c4d81f64b3_15 f = .opposed ↔ Opposed check_93c4d81f64b3_15 f :=
  opposed_iff _ _
example : probes check_93c4d81f64b3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十六条（节选）　未编写生态环境影响篇章或者说明的，规划审批机关不得审批。
条件禁止
-/
def check_93c4d81f64b3_16 : Clause := .ban "未编写生态环境影响篇章或者说明的" "规划审批机关" "审批"
theorem rule_93c4d81f64b3_16 (f : Key → Fact) :
    evaluate check_93c4d81f64b3_16 f = .opposed ↔ Opposed check_93c4d81f64b3_16 f :=
  opposed_iff _ _
example : probes check_93c4d81f64b3_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第十七条（节选）　未附送生态环境影响报告书的，规划审批机关不得审批。
条件禁止
-/
def check_93c4d81f64b3_17 : Clause := .ban "未附送生态环境影响报告书的" "规划审批机关" "审批"
theorem rule_93c4d81f64b3_17 (f : Key → Fact) :
    evaluate check_93c4d81f64b3_17 f = .opposed ↔ Opposed check_93c4d81f64b3_17 f :=
  opposed_iff _ _
example : probes check_93c4d81f64b3_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十条（节选）　制造计量器具新产品的，应当按照国家规定取得计量器具型式批准证书。
条件义务
-/
def check_aa7b921a7565_10 : Clause := .duty "制造计量器具新产品的" "" "按照国家规定取得计量器具型式批准证书"
theorem rule_aa7b921a7565_10 (f : Key → Fact) :
    evaluate check_aa7b921a7565_10 f = .opposed ↔ Opposed check_aa7b921a7565_10 f :=
  opposed_iff _ _
example : probes check_aa7b921a7565_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十七条（节选）　建设单位安装住宅用水表、电能表、燃气表、热能表等计量器具的，应当向法定计量检定机构申请首次强制检定。
条件义务
-/
def check_aa7b921a7565_17 : Clause := .duty "建设单位安装住宅用水表、电能表、燃气表、热能表等计量器具的" "" "向法定计量检定机构申请首次强制检定"
theorem rule_aa7b921a7565_17 (f : Key → Fact) :
    evaluate check_aa7b921a7565_17 f = .opposed ↔ Opposed check_aa7b921a7565_17 f :=
  opposed_iff _ _
example : probes check_aa7b921a7565_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十八条（节选）　实行强制检定的计量器具经修理后需要再次投入使用的，应当申请重新检定。
条件义务
-/
def check_aa7b921a7565_18 : Clause := .duty "实行强制检定的计量器具经修理后需要再次投入使用的" "" "申请重新检定"
theorem rule_aa7b921a7565_18 (f : Key → Fact) :
    evaluate check_aa7b921a7565_18 f = .opposed ↔ Opposed check_aa7b921a7565_18 f :=
  opposed_iff _ _
example : probes check_aa7b921a7565_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十三条（节选）　生产定量包装商品的，应当在包装物的显著位置用中文、数字和法定计量单位清晰地标注商品的净含量。
条件义务
-/
def check_aa7b921a7565_23 : Clause := .duty "生产定量包装商品的" "" "在包装物的显著位置用中文、数字和法定计量单位清晰地标注商品的净含量"
theorem rule_aa7b921a7565_23 (f : Key → Fact) :
    evaluate check_aa7b921a7565_23 f = .opposed ↔ Opposed check_aa7b921a7565_23 f :=
  opposed_iff _ _
example : probes check_aa7b921a7565_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十四条（节选）　从事农副产品收购和农业生产资料销售活动的，不得利用计量器具压低等级或者伪造数据。
条件禁止
-/
def check_aa7b921a7565_24 : Clause := .ban "从事农副产品收购和农业生产资料销售活动的" "" "利用计量器具压低等级或者伪造数据"
theorem rule_aa7b921a7565_24 (f : Key → Fact) :
    evaluate check_aa7b921a7565_24 f = .opposed ↔ Opposed check_aa7b921a7565_24 f :=
  opposed_iff _ _
example : probes check_aa7b921a7565_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第六条（节选）　县级以上人民政府应当向本级人民代表大会及其常务委员会报告预算、决算和财政监督情况，并接受其监督。
并列义务
-/
def check_cd437c1825a7_6 : Clause := .both "县级以上人民政府" "向本级人民代表大会及其常务委员会报告预算、决算和财政监督情况" "接受其监督"
theorem rule_cd437c1825a7_6 (f : Key → Fact) :
    evaluate check_cd437c1825a7_6 f = .opposed ↔ Opposed check_cd437c1825a7_6 f :=
  opposed_iff _ _
example : probes check_cd437c1825a7_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第二十一条（节选）　不能进行综合利用的，应当支持其他单位利用。
条件义务
-/
def check_6f95209abc2d_21 : Clause := .duty "不能进行综合利用的" "" "支持其他单位利用"
theorem rule_6f95209abc2d_21 (f : Key → Fact) :
    evaluate check_6f95209abc2d_21 f = .opposed ↔ Opposed check_6f95209abc2d_21 f :=
  opposed_iff _ _
example : probes check_6f95209abc2d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十三条（节选）　建筑工程使用资源综合利用建材产品并且达到规定比例的，建设和财政行政主管部门应当返还墙体建筑材料节能费。
条件义务
-/
def check_6f95209abc2d_33 : Clause := .duty "建筑工程使用资源综合利用建材产品并且达到规定比例的" "建设和财政行政主管部门" "返还墙体建筑材料节能费"
theorem rule_6f95209abc2d_33 (f : Key → Fact) :
    evaluate check_6f95209abc2d_33 f = .opposed ↔ Opposed check_6f95209abc2d_33 f :=
  opposed_iff _ _
example : probes check_6f95209abc2d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十七条（节选）　机关、群团组织、事业单位接收安置转业军官、安排工作的退役军士和义务兵的，应当按照国家有关规定给予编制保障。
条件义务
-/
def check_264d51e8f2ad_17 : Clause := .duty "机关、群团组织、事业单位接收安置转业军官、安排工作的退役军士和义务兵的" "" "按照国家有关规定给予编制保障"
theorem rule_264d51e8f2ad_17 (f : Key → Fact) :
    evaluate check_264d51e8f2ad_17 f = .opposed ↔ Opposed check_264d51e8f2ad_17 f :=
  opposed_iff _ _
example : probes check_264d51e8f2ad_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十九条（节选）　退役军人随迁子女需要入学、转学的，安置地人民政府教育行政部门应当依法及时办理。
条件义务
-/
def check_264d51e8f2ad_19 : Clause := .duty "退役军人随迁子女需要入学、转学的" "安置地人民政府教育行政部门" "依法及时办理"
theorem rule_264d51e8f2ad_19 (f : Key → Fact) :
    evaluate check_264d51e8f2ad_19 f = .opposed ↔ Opposed check_264d51e8f2ad_19 f :=
  opposed_iff _ _
example : probes check_264d51e8f2ad_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第四十三条（节选）　县（市、区）人民政府退役军人工作主管部门应当建立生活困难退役军人信息档案，并对困难事项实行台账式、清单化管理。
并列义务
-/
def check_264d51e8f2ad_43 : Clause := .both "县（市、区）人民政府退役军人工作主管部门" "建立生活困难退役军人信息档案" "对困难事项实行台账式、清单化管理"
theorem rule_264d51e8f2ad_43 (f : Key → Fact) :
    evaluate check_264d51e8f2ad_43 f = .opposed ↔ Opposed check_264d51e8f2ad_43 f :=
  opposed_iff _ _
example : probes check_264d51e8f2ad_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十五条（节选）　站（场）迁址、站内运营、设施设备等条件发生重大变化的，应当重新核定站级。
条件义务
-/
def check_9086c9792e3b_35 : Clause := .duty "站（场）迁址、站内运营、设施设备等条件发生重大变化的" "" "重新核定站级"
theorem rule_9086c9792e3b_35 (f : Key → Fact) :
    evaluate check_9086c9792e3b_35 f = .opposed ↔ Opposed check_9086c9792e3b_35 f :=
  opposed_iff _ _
example : probes check_9086c9792e3b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第四十七条（节选）　未经安全检查或者检查不合格的，不得载客运营。
条件禁止
-/
def check_9086c9792e3b_47 : Clause := .ban "未经安全检查或者检查不合格的" "" "载客运营"
theorem rule_9086c9792e3b_47 (f : Key → Fact) :
    evaluate check_9086c9792e3b_47 f = .opposed ↔ Opposed check_9086c9792e3b_47 f :=
  opposed_iff _ _
example : probes check_9086c9792e3b_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第八条（节选）　限制民事行为能力人捐献遗体的，应当征得其监护人的书面同意。
条件义务
-/
def check_f5adfa62d31a_8 : Clause := .duty "限制民事行为能力人捐献遗体的" "" "征得其监护人的书面同意"
theorem rule_f5adfa62d31a_8 (f : Key → Fact) :
    evaluate check_f5adfa62d31a_8 f = .opposed ↔ Opposed check_f5adfa62d31a_8 f :=
  opposed_iff _ _
example : probes check_f5adfa62d31a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十三条（节选）　邮政管理部门和乡镇人民政府应当积极扶持邮政代办点的设置，并对其进行业务指导和监督。
并列义务
-/
def check_e6384622f691_13 : Clause := .both "邮政管理部门和乡镇人民政府" "积极扶持邮政代办点的设置" "对其进行业务指导和监督"
theorem rule_e6384622f691_13 (f : Key → Fact) :
    evaluate check_e6384622f691_13 f = .opposed ↔ Opposed check_e6384622f691_13 f :=
  opposed_iff _ _
example : probes check_e6384622f691_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十四条（节选）　铁路沿线县级以上人民政府对属于职责范围内的，应当依法组织有关部门进行处置。
条件义务
-/
def check_643007594580_14 : Clause := .duty "铁路沿线县级以上人民政府对属于职责范围内的" "" "依法组织有关部门进行处置"
theorem rule_643007594580_14 (f : Key → Fact) :
    evaluate check_643007594580_14 f = .opposed ↔ Opposed check_643007594580_14 f :=
  opposed_iff _ _
example : probes check_643007594580_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十条（节选）　确需中止或者终止运行的，应当按照有关规定报告批准。
条件义务
-/
def check_b9015641e74c_20 : Clause := .duty "确需中止或者终止运行的" "" "按照有关规定报告批准"
theorem rule_b9015641e74c_20 (f : Key → Fact) :
    evaluate check_b9015641e74c_20 f = .opposed ↔ Opposed check_b9015641e74c_20 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十一条（节选）　收到报告的人民政府地震工作主管部门应当立即派出人员进行勘察和调查，并在二十四小时内鉴别落实。
并列义务
-/
def check_b9015641e74c_21 : Clause := .both "收到报告的人民政府地震工作主管部门" "立即派出人员进行勘察和调查" "在二十四小时内鉴别落实"
theorem rule_b9015641e74c_21 (f : Key → Fact) :
    evaluate check_b9015641e74c_21 f = .opposed ↔ Opposed check_b9015641e74c_21 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十四条（节选）　预报期内未发生地震的，原发布机关应当及时做出撤销或者延期决定并向社会公布。
条件义务
-/
def check_b9015641e74c_24 : Clause := .duty "预报期内未发生地震的" "原发布机关" "及时做出撤销或者延期决定并向社会公布"
theorem rule_b9015641e74c_24 (f : Key → Fact) :
    evaluate check_b9015641e74c_24 f = .opposed ↔ Opposed check_b9015641e74c_24 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十八条（节选）　地震安全性评价单位应当按照国家有关标准进行地震安全性评价，并对地震安全性评价工作和报告质量负责。
并列义务
-/
def check_b9015641e74c_28 : Clause := .both "地震安全性评价单位" "按照国家有关标准进行地震安全性评价" "对地震安全性评价工作和报告质量负责"
theorem rule_b9015641e74c_28 (f : Key → Fact) :
    evaluate check_b9015641e74c_28 f = .opposed ↔ Opposed check_b9015641e74c_28 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第三十四条（节选）　地震重点监视防御地区的设区的市和县(市、区)人民政府应当加强对已经建成的生命线工程、可能发生严重次生灾害的建设工程以及人员密集场所的建设工程的震害预测，并建立震害评估系统和震害预测数据库。
并列义务
-/
def check_b9015641e74c_34 : Clause := .both "地震重点监视防御地区的设区的市和县(市、区)人民政府" "加强对已经建成的生命线工程、可能发生严重次生灾害的建设工程以及人员密集场所的建设工程的震害预测" "建立震害评估系统和震害预测数据库"
theorem rule_b9015641e74c_34 (f : Key → Fact) :
    evaluate check_b9015641e74c_34 f = .opposed ↔ Opposed check_b9015641e74c_34 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十五条（节选）　患者或者其监护人、近亲属因自身原因拒绝接受已经派出的救护车提供急救服务的，应当支付已经发生的救护车使用费以及其他相关费用。
条件义务
-/
def check_3e6fad004101_15 : Clause := .duty "患者或者其监护人、近亲属因自身原因拒绝接受已经派出的救护车提供急救服务的" "" "支付已经发生的救护车使用费以及其他相关费用"
theorem rule_3e6fad004101_15 (f : Key → Fact) :
    evaluate check_3e6fad004101_15 f = .opposed ↔ Opposed check_3e6fad004101_15 f :=
  opposed_iff _ _
example : probes check_3e6fad004101_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十八条（节选）　区内企业转让、转移货物的，双方企业应当及时向驻区的海关报送转让或者转移货物的品名、数量、金额等电子数据信息。
条件义务
-/
def check_39e54b726faf_18 : Clause := .duty "区内企业转让、转移货物的" "双方企业" "及时向驻区的海关报送转让或者转移货物的品名、数量、金额等电子数据信息"
theorem rule_39e54b726faf_18 (f : Key → Fact) :
    evaluate check_39e54b726faf_18 f = .opposed ↔ Opposed check_39e54b726faf_18 f :=
  opposed_iff _ _
example : probes check_39e54b726faf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十六条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_0384efc776c0_26 : Clause := .duty "对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_0384efc776c0_26 (f : Key → Fact) :
    evaluate check_0384efc776c0_26 f = .opposed ↔ Opposed check_0384efc776c0_26 f :=
  opposed_iff _ _
example : probes check_0384efc776c0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十二条（节选）　无正当理由的，学校和未成年学生的父母或者其他监护人应当督促其返校学习。
条件义务
-/
def check_0384efc776c0_32 : Clause := .duty "无正当理由的" "学校和未成年学生的父母或者其他监护人" "督促其返校学习"
theorem rule_0384efc776c0_32 (f : Key → Fact) :
    evaluate check_0384efc776c0_32 f = .opposed ↔ Opposed check_0384efc776c0_32 f :=
  opposed_iff _ _
example : probes check_0384efc776c0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十五条（节选）　发现未成年人进入不适宜未成年人活动场所的，应当及时劝离。
条件义务
-/
def check_0384efc776c0_35 : Clause := .duty "发现未成年人进入不适宜未成年人活动场所的" "" "及时劝离"
theorem rule_0384efc776c0_35 (f : Key → Fact) :
    evaluate check_0384efc776c0_35 f = .opposed ↔ Opposed check_0384efc776c0_35 f :=
  opposed_iff _ _
example : probes check_0384efc776c0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十八条（节选）　任何组织或者个人发现未成年人有严重不良行为的，应当及时向公安机关报告、举报。
条件义务
-/
def check_0384efc776c0_38 : Clause := .duty "任何组织或者个人发现未成年人有严重不良行为的" "" "及时向公安机关报告、举报"
theorem rule_0384efc776c0_38 (f : Key → Fact) :
    evaluate check_0384efc776c0_38 f = .opposed ↔ Opposed check_0384efc776c0_38 f :=
  opposed_iff _ _
example : probes check_0384efc776c0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十一条（节选）　法定代理人以外的成年亲属、教师、辅导员以及居民委员会、村民委员会、社会工作服务机构等参与有利于感化挽救未成年人的，公安机关、人民检察院、人民法院应当邀请其参加相关活动。
条件义务
-/
def check_0384efc776c0_51 : Clause := .duty "法定代理人以外的成年亲属、教师、辅导员以及居民委员会、村民委员会、社会工作服务机构等参与有利于感化挽救未成年人的" "公安机关、人民检察院、人民法院" "邀请其参加相关活动"
theorem rule_0384efc776c0_51 (f : Key → Fact) :
    evaluate check_0384efc776c0_51 f = .opposed ↔ Opposed check_0384efc776c0_51 f :=
  opposed_iff _ _
example : probes check_0384efc776c0_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第三十五条（节选）　风景名胜区内涉及文物保护、自然保护区管理以及其他自然资源保护、利用、管理的，应当同时执行国家和省有关法律、法规的规定。
条件义务
-/
def check_9e65b85b63f3_35 : Clause := .duty "风景名胜区内涉及文物保护、自然保护区管理以及其他自然资源保护、利用、管理的" "" "同时执行国家和省有关法律、法规的规定"
theorem rule_9e65b85b63f3_35 (f : Key → Fact) :
    evaluate check_9e65b85b63f3_35 f = .opposed ↔ Opposed check_9e65b85b63f3_35 f :=
  opposed_iff _ _
example : probes check_9e65b85b63f3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十四条（节选）　经考核不具备食品安全管理能力的，不得上岗。
条件禁止
-/
def check_715ec9a2c2e1_14 : Clause := .ban "经考核不具备食品安全管理能力的" "" "上岗"
theorem rule_715ec9a2c2e1_14 (f : Key → Fact) :
    evaluate check_715ec9a2c2e1_14 f = .opposed ↔ Opposed check_715ec9a2c2e1_14 f :=
  opposed_iff _ _
example : probes check_715ec9a2c2e1_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十四条（节选）　销售散装食品的，应当在散装食品的容器、外包装上标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容。
条件义务
-/
def check_715ec9a2c2e1_24 : Clause := .duty "销售散装食品的" "" "在散装食品的容器、外包装上标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容"
theorem rule_715ec9a2c2e1_24 (f : Key → Fact) :
    evaluate check_715ec9a2c2e1_24 f = .opposed ↔ Opposed check_715ec9a2c2e1_24 f :=
  opposed_iff _ _
example : probes check_715ec9a2c2e1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十五条（节选）　食品经营企业对临近保质期的食品采取换货或者退回处理的，应当如实记录相关信息。
条件义务
-/
def check_715ec9a2c2e1_25 : Clause := .duty "食品经营企业对临近保质期的食品采取换货或者退回处理的" "" "如实记录相关信息"
theorem rule_715ec9a2c2e1_25 (f : Key → Fact) :
    evaluate check_715ec9a2c2e1_25 f = .opposed ↔ Opposed check_715ec9a2c2e1_25 f :=
  opposed_iff _ _
example : probes check_715ec9a2c2e1_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
