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

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十四条（节选）　通过协议定价的，应当在本单位公示专利名称和拟交易价格。
条件义务
-/
def check_22d3c53fcb99_14 : Clause := .duty "通过协议定价的" "" "在本单位公示专利名称和拟交易价格"
theorem rule_22d3c53fcb99_14 (f : Key → Fact) :
    evaluate check_22d3c53fcb99_14 f = .opposed ↔ Opposed check_22d3c53fcb99_14 f :=
  opposed_iff _ _
example : probes check_22d3c53fcb99_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十九条（节选）　普通学校应当招收能适应其学习生活的残疾适龄儿童、少年随班就读，并为其学习、康复提供帮助。
并列义务
-/
def check_741d521c1464_19 : Clause := .both "普通学校" "招收能适应其学习生活的残疾适龄儿童、少年随班就读" "为其学习、康复提供帮助"
theorem rule_741d521c1464_19 (f : Key → Fact) :
    evaluate check_741d521c1464_19 f = .opposed ↔ Opposed check_741d521c1464_19 f :=
  opposed_iff _ _
example : probes check_741d521c1464_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十一条（节选）　施工单位就工程内容与其他单位实施劳务合作的，应当选择依法设立的劳务派遣单位。
条件义务
-/
def check_a0174035763a_11 : Clause := .duty "施工单位就工程内容与其他单位实施劳务合作的" "" "选择依法设立的劳务派遣单位"
theorem rule_a0174035763a_11 (f : Key → Fact) :
    evaluate check_a0174035763a_11 f = .opposed ↔ Opposed check_a0174035763a_11 f :=
  opposed_iff _ _
example : probes check_a0174035763a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十七条（节选）　因非工程质量原因无法组织竣工验收的，建设单位应当在试运行期满后一年内组织工程质量专项验收。
条件义务
-/
def check_a0174035763a_17 : Clause := .duty "因非工程质量原因无法组织竣工验收的" "建设单位" "在试运行期满后一年内组织工程质量专项验收"
theorem rule_a0174035763a_17 (f : Key → Fact) :
    evaluate check_a0174035763a_17 f = .opposed ↔ Opposed check_a0174035763a_17 f :=
  opposed_iff _ _
example : probes check_a0174035763a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十三条（节选）　委托人不能提供证明文件的，不得承印。
条件禁止
-/
def check_1987789056d3_13 : Clause := .ban "委托人不能提供证明文件的" "" "承印"
theorem rule_1987789056d3_13 (f : Key → Fact) :
    evaluate check_1987789056d3_13 f = .opposed ↔ Opposed check_1987789056d3_13 f :=
  opposed_iff _ _
example : probes check_1987789056d3_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十四条（节选）　被查封、扣押物品的当事人经通知不认领的，采取查封、扣押措施的机关应当发布财物认领公告。
条件义务
-/
def check_1987789056d3_24 : Clause := .duty "被查封、扣押物品的当事人经通知不认领的" "采取查封、扣押措施的机关" "发布财物认领公告"
theorem rule_1987789056d3_24 (f : Key → Fact) :
    evaluate check_1987789056d3_24 f = .opposed ↔ Opposed check_1987789056d3_24 f :=
  opposed_iff _ _
example : probes check_1987789056d3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三十条（节选）　农村居民、失业人员持有《独生子女父母光荣证》的，应当给予奖励和照顾。
条件义务
-/
def check_d62b7261030a_30 : Clause := .duty "农村居民、失业人员持有《独生子女父母光荣证》的" "" "给予奖励和照顾"
theorem rule_d62b7261030a_30 (f : Key → Fact) :
    evaluate check_d62b7261030a_30 f = .opposed ↔ Opposed check_d62b7261030a_30 f :=
  opposed_iff _ _
example : probes check_d62b7261030a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十七条（节选）　省人大常委会任命的人员离职或者退休的，应当提请免除其职务。
条件义务
-/
def check_17a953c60732_17 : Clause := .duty "省人大常委会任命的人员离职或者退休的" "" "提请免除其职务"
theorem rule_17a953c60732_17 (f : Key → Fact) :
    evaluate check_17a953c60732_17 f = .opposed ↔ Opposed check_17a953c60732_17 f :=
  opposed_iff _ _
example : probes check_17a953c60732_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十九条（节选）　省人大常委会任命的人员受处分的，作出处分决定的机关应当将处分决定及时报送省人大常委会。
条件义务
-/
def check_17a953c60732_29 : Clause := .duty "省人大常委会任命的人员受处分的" "作出处分决定的机关" "将处分决定及时报送省人大常委会"
theorem rule_17a953c60732_29 (f : Key → Fact) :
    evaluate check_17a953c60732_29 f = .opposed ↔ Opposed check_17a953c60732_29 f :=
  opposed_iff _ _
example : probes check_17a953c60732_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十六条（节选）　受质询的机关以书面答复质询的，应当由本机关主要负责人签署。
条件义务
-/
def check_c378060d1ceb_56 : Clause := .duty "受质询的机关以书面答复质询的" "" "由本机关主要负责人签署"
theorem rule_c378060d1ceb_56 (f : Key → Fact) :
    evaluate check_c378060d1ceb_56 f = .opposed ↔ Opposed check_c378060d1ceb_56 f :=
  opposed_iff _ _
example : probes check_c378060d1ceb_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_c378060d1ceb_60 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_c378060d1ceb_60 (f : Key → Fact) :
    evaluate check_c378060d1ceb_60 f = .opposed ↔ Opposed check_c378060d1ceb_60 f :=
  opposed_iff _ _
example : probes check_c378060d1ceb_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十七条（节选）　法律、法规、规章未规定申请行政审批时需提交专业服务机构出具的报告的，行政机关不得要求行政审批申请人提交该报告。
条件禁止
-/
def check_f86e7cb33047_17 : Clause := .ban "法律、法规、规章未规定申请行政审批时需提交专业服务机构出具的报告的" "行政机关" "要求行政审批申请人提交该报告"
theorem rule_f86e7cb33047_17 (f : Key → Fact) :
    evaluate check_f86e7cb33047_17 f = .opposed ↔ Opposed check_f86e7cb33047_17 f :=
  opposed_iff _ _
example : probes check_f86e7cb33047_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第二十二条（节选）　价格主管部门应当将定价成本监审结论及其依据等材料提前送达听证参加人，并向社会公开听证方案、听证参加人名单和听证参加人主要意见采纳情况及理由。
并列义务
-/
def check_f86e7cb33047_22 : Clause := .both "价格主管部门" "将定价成本监审结论及其依据等材料提前送达听证参加人" "向社会公开听证方案、听证参加人名单和听证参加人主要意见采纳情况及理由"
theorem rule_f86e7cb33047_22 (f : Key → Fact) :
    evaluate check_f86e7cb33047_22 f = .opposed ↔ Opposed check_f86e7cb33047_22 f :=
  opposed_iff _ _
example : probes check_f86e7cb33047_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十九条（节选）　省人民政府及有关部门应当将国家机关、事业单位履约情况纳入营商环境评价内容，并建立政务失信责任追究制度。
并列义务
-/
def check_fd3f4ddfd8a6_19 : Clause := .both "省人民政府及有关部门" "将国家机关、事业单位履约情况纳入营商环境评价内容" "建立政务失信责任追究制度"
theorem rule_fd3f4ddfd8a6_19 (f : Key → Fact) :
    evaluate check_fd3f4ddfd8a6_19 f = .opposed ↔ Opposed check_fd3f4ddfd8a6_19 f :=
  opposed_iff _ _
example : probes check_fd3f4ddfd8a6_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十三条（节选）　建设单位提交的电子文件符合档案标准的，城建档案管理机构不得要求建设单位另行提交纸质归档材料。
条件禁止
-/
def check_fd3f4ddfd8a6_33 : Clause := .ban "建设单位提交的电子文件符合档案标准的" "城建档案管理机构" "要求建设单位另行提交纸质归档材料"
theorem rule_fd3f4ddfd8a6_33 (f : Key → Fact) :
    evaluate check_fd3f4ddfd8a6_33 f = .opposed ↔ Opposed check_fd3f4ddfd8a6_33 f :=
  opposed_iff _ _
example : probes check_fd3f4ddfd8a6_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十四条（节选）　建设工程需使用普通干混砂浆的，应当使用散装普通干混砂浆。
条件义务
-/
def check_dfafabc849dc_14 : Clause := .duty "建设工程需使用普通干混砂浆的" "" "使用散装普通干混砂浆"
theorem rule_dfafabc849dc_14 (f : Key → Fact) :
    evaluate check_dfafabc849dc_14 f = .opposed ↔ Opposed check_dfafabc849dc_14 f :=
  opposed_iff _ _
example : probes check_dfafabc849dc_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第六条（节选）　接受线上方式的，应当在浙江政务服务网提供申请入口。
条件义务
-/
def check_75335300d542_6 : Clause := .duty "接受线上方式的" "" "在浙江政务服务网提供申请入口"
theorem rule_75335300d542_6 (f : Key → Fact) :
    evaluate check_75335300d542_6 f = .opposed ↔ Opposed check_75335300d542_6 f :=
  opposed_iff _ _
example : probes check_75335300d542_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十一条（节选）　申请材料不齐全或者不符合法定形式的，行政机关、综合行政服务机构应当当场一次性告知需要补正或者更正的内容以及补正或者更正的期限。
条件义务
-/
def check_75335300d542_11 : Clause := .duty "申请材料不齐全或者不符合法定形式的" "行政机关、综合行政服务机构" "当场一次性告知需要补正或者更正的内容以及补正或者更正的期限"
theorem rule_75335300d542_11 (f : Key → Fact) :
    evaluate check_75335300d542_11 f = .opposed ↔ Opposed check_75335300d542_11 f :=
  opposed_iff _ _
example : probes check_75335300d542_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十二条（节选）　无法定办事期限的，行政机关、综合行政服务机构应当合理确定办事期限并向社会公布。
条件义务
-/
def check_75335300d542_12 : Clause := .duty "无法定办事期限的" "行政机关、综合行政服务机构" "合理确定办事期限并向社会公布"
theorem rule_75335300d542_12 (f : Key → Fact) :
    evaluate check_75335300d542_12 f = .opposed ↔ Opposed check_75335300d542_12 f :=
  opposed_iff _ _
example : probes check_75335300d542_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十八条（节选）　法律、法规规定需要多个部门进行现场核查的，设区的市、县（市、区）人民政府确定的部门应当会同其他部门联合进行。
条件义务
-/
def check_75335300d542_18 : Clause := .duty "法律、法规规定需要多个部门进行现场核查的" "设区的市、县（市、区）人民政府确定的部门" "会同其他部门联合进行"
theorem rule_75335300d542_18 (f : Key → Fact) :
    evaluate check_75335300d542_18 f = .opposed ↔ Opposed check_75335300d542_18 f :=
  opposed_iff _ _
example : probes check_75335300d542_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十九条（节选）　企业自愿申请办理分支机构登记的，商事登记主管部门应当予以办理。
条件义务
-/
def check_75335300d542_19 : Clause := .duty "企业自愿申请办理分支机构登记的" "商事登记主管部门" "予以办理"
theorem rule_75335300d542_19 (f : Key → Fact) :
    evaluate check_75335300d542_19 f = .opposed ↔ Opposed check_75335300d542_19 f :=
  opposed_iff _ _
example : probes check_75335300d542_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十七条（节选）　中介机构为企业投资项目提供中介服务的，有关行政机关应当将中介服务事项以及相关节点信息录入在线平台。
条件义务
-/
def check_75335300d542_27 : Clause := .duty "中介机构为企业投资项目提供中介服务的" "有关行政机关" "将中介服务事项以及相关节点信息录入在线平台"
theorem rule_75335300d542_27 (f : Key → Fact) :
    evaluate check_75335300d542_27 f = .opposed ↔ Opposed check_75335300d542_27 f :=
  opposed_iff _ _
example : probes check_75335300d542_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三十三条（节选）　行政许可实施机关发现被许可人存在违法行为的，应当及时告知负责事中事后监管的行政机关处理。
条件义务
-/
def check_75335300d542_33 : Clause := .duty "行政许可实施机关发现被许可人存在违法行为的" "" "及时告知负责事中事后监管的行政机关处理"
theorem rule_75335300d542_33 (f : Key → Fact) :
    evaluate check_75335300d542_33 f = .opposed ↔ Opposed check_75335300d542_33 f :=
  opposed_iff _ _
example : probes check_75335300d542_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十五条（节选）　因城乡建设确需拆除公共体育设施或者改变其功能、用途的，应当按照国务院《公共文化体育设施条例》和其他有关法律、法规的规定择地迁建。
条件义务
-/
def check_b7d210d21da6_25 : Clause := .duty "因城乡建设确需拆除公共体育设施或者改变其功能、用途的" "" "按照国务院《公共文化体育设施条例》和其他有关法律、法规的规定择地迁建"
theorem rule_b7d210d21da6_25 (f : Key → Fact) :
    evaluate check_b7d210d21da6_25 f = .opposed ↔ Opposed check_b7d210d21da6_25 f :=
  opposed_iff _ _
example : probes check_b7d210d21da6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第四十条（节选）　接到投诉、举报的部门应当根据各自职责进行调查、核实，并依法予以处理。
并列义务
-/
def check_b7d210d21da6_40 : Clause := .both "接到投诉、举报的部门" "根据各自职责进行调查、核实" "依法予以处理"
theorem rule_b7d210d21da6_40 (f : Key → Fact) :
    evaluate check_b7d210d21da6_40 f = .opposed ↔ Opposed check_b7d210d21da6_40 f :=
  opposed_iff _ _
example : probes check_b7d210d21da6_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十二条（节选）　法律、法规规定记入信用档案的，应当纳入省公共信用信息目录。
条件义务
-/
def check_9254a041d75b_12 : Clause := .duty "法律、法规规定记入信用档案的" "" "纳入省公共信用信息目录"
theorem rule_9254a041d75b_12 (f : Key → Fact) :
    evaluate check_9254a041d75b_12 f = .opposed ↔ Opposed check_9254a041d75b_12 f :=
  opposed_iff _ _
example : probes check_9254a041d75b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十九条（节选）　查询自然人公共信用信息的，应当提供查询人有效身份证明和被查询人的授权证明。
条件义务
-/
def check_9254a041d75b_19 : Clause := .duty "查询自然人公共信用信息的" "" "提供查询人有效身份证明和被查询人的授权证明"
theorem rule_9254a041d75b_19 (f : Key → Fact) :
    evaluate check_9254a041d75b_19 f = .opposed ↔ Opposed check_9254a041d75b_19 f :=
  opposed_iff _ _
example : probes check_9254a041d75b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十条（节选）　省公共信用工作机构应当如实记录公共信用信息查询情况，并自该记录生成之日起保存十年。
并列义务
-/
def check_9254a041d75b_20 : Clause := .both "省公共信用工作机构" "如实记录公共信用信息查询情况" "自该记录生成之日起保存十年"
theorem rule_9254a041d75b_20 (f : Key → Fact) :
    evaluate check_9254a041d75b_20 f = .opposed ↔ Opposed check_9254a041d75b_20 f :=
  opposed_iff _ _
example : probes check_9254a041d75b_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十七条（节选）　法人、非法人组织因严重失信行为被列入严重失信名单的，应当在严重失信名单中标明对该行为负有责任的法定代表人、主要负责人和实际控制人的信息。
条件义务
-/
def check_9254a041d75b_27 : Clause := .duty "法人、非法人组织因严重失信行为被列入严重失信名单的" "" "在严重失信名单中标明对该行为负有责任的法定代表人、主要负责人和实际控制人的信息"
theorem rule_9254a041d75b_27 (f : Key → Fact) :
    evaluate check_9254a041d75b_27 f = .opposed ↔ Opposed check_9254a041d75b_27 f :=
  opposed_iff _ _
example : probes check_9254a041d75b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第十六条（节选）　公共管理和服务机构按照法定权限、范围、程序和标准规范收集单位、个人数据的，有关单位、个人应当予以配合。
条件义务
-/
def check_45e0a4ea979f_16 : Clause := .duty "公共管理和服务机构按照法定权限、范围、程序和标准规范收集单位、个人数据的" "有关单位、个人" "予以配合"
theorem rule_45e0a4ea979f_16 (f : Key → Fact) :
    evaluate check_45e0a4ea979f_16 f = .opposed ↔ Opposed check_45e0a4ea979f_16 f :=
  opposed_iff _ _
example : probes check_45e0a4ea979f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第十七条（节选）　已经通过有效身份证件验明身份的，不得强制通过收集指纹、虹膜、人脸等生物识别信息重复验证。
条件禁止
-/
def check_45e0a4ea979f_17 : Clause := .ban "已经通过有效身份证件验明身份的" "" "强制通过收集指纹、虹膜、人脸等生物识别信息重复验证"
theorem rule_45e0a4ea979f_17 (f : Key → Fact) :
    evaluate check_45e0a4ea979f_17 f = .opposed ↔ Opposed check_45e0a4ea979f_17 f :=
  opposed_iff _ _
example : probes check_45e0a4ea979f_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第三十三条（节选）　自然人、法人或者非法人组织需要获取受限开放的公共数据的，应当通过统一的公共数据开放通道向公共数据主管部门提出申请。
条件义务
-/
def check_45e0a4ea979f_33 : Clause := .duty "自然人、法人或者非法人组织需要获取受限开放的公共数据的" "" "通过统一的公共数据开放通道向公共数据主管部门提出申请"
theorem rule_45e0a4ea979f_33 (f : Key → Fact) :
    evaluate check_45e0a4ea979f_33 f = .opposed ↔ Opposed check_45e0a4ea979f_33 f :=
  opposed_iff _ _
example : probes check_45e0a4ea979f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第十一条（节选）　因特殊情况需要调整公共文化设施建设用地的，应当重新确定公共文化设施建设用地再进行调整。
条件义务
-/
def check_32640ccc1c9a_11 : Clause := .duty "因特殊情况需要调整公共文化设施建设用地的" "" "重新确定公共文化设施建设用地再进行调整"
theorem rule_32640ccc1c9a_11 (f : Key → Fact) :
    evaluate check_32640ccc1c9a_11 f = .opposed ↔ Opposed check_32640ccc1c9a_11 f :=
  opposed_iff _ _
example : probes check_32640ccc1c9a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第二十七条（节选）　公安机关应当每年组织辅警参加健康体检，并建立健康档案。
并列义务
-/
def check_27ae4f0e088d_27 : Clause := .both "公安机关" "每年组织辅警参加健康体检" "建立健康档案"
theorem rule_27ae4f0e088d_27 (f : Key → Fact) :
    evaluate check_27ae4f0e088d_27 f = .opposed ↔ Opposed check_27ae4f0e088d_27 f :=
  opposed_iff _ _
example : probes check_27ae4f0e088d_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第九条（节选）　县（市、区）林业行政主管部门应当对公益林进行建档、公布，并设立公益林标示牌。
并列义务
-/
def check_2aee70f4b30d_9 : Clause := .both "县（市、区）林业行政主管部门" "对公益林进行建档、公布" "设立公益林标示牌"
theorem rule_2aee70f4b30d_9 (f : Key → Fact) :
    evaluate check_2aee70f4b30d_9 f = .opposed ↔ Opposed check_2aee70f4b30d_9 f :=
  opposed_iff _ _
example : probes check_2aee70f4b30d_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第十三条（节选）　确需占用公益林和森林公园林地的，应当符合法律、法规和国家有关规定。
条件义务
-/
def check_2aee70f4b30d_13 : Clause := .duty "确需占用公益林和森林公园林地的" "" "符合法律、法规和国家有关规定"
theorem rule_2aee70f4b30d_13 (f : Key → Fact) :
    evaluate check_2aee70f4b30d_13 f = .opposed ↔ Opposed check_2aee70f4b30d_13 f :=
  opposed_iff _ _
example : probes check_2aee70f4b30d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十六条（节选）　改建、扩建公路需要拆除、迁移市政基础设施管线的，管线业主单位应当按照要求予以拆除、迁移。
条件义务
-/
def check_d18ec3078464_16 : Clause := .duty "改建、扩建公路需要拆除、迁移市政基础设施管线的" "管线业主单位" "按照要求予以拆除、迁移"
theorem rule_d18ec3078464_16 (f : Key → Fact) :
    evaluate check_d18ec3078464_16 f = .opposed ↔ Opposed check_d18ec3078464_16 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十九条（节选）　实施公路养护工程、高速公路日常养护的，应当在实施养护作业前告知公安机关交通管理部门。
条件义务
-/
def check_d18ec3078464_19 : Clause := .duty "实施公路养护工程、高速公路日常养护的" "" "在实施养护作业前告知公安机关交通管理部门"
theorem rule_d18ec3078464_19 (f : Key → Fact) :
    evaluate check_d18ec3078464_19 f = .opposed ↔ Opposed check_d18ec3078464_19 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十条（节选）　新建、改建、扩建公路以及公路检测、养护等需要利用公路桥梁桥下空间的，桥下空间使用人应当按照要求腾退和撤出。
条件义务
-/
def check_d18ec3078464_30 : Clause := .duty "新建、改建、扩建公路以及公路检测、养护等需要利用公路桥梁桥下空间的" "桥下空间使用人" "按照要求腾退和撤出"
theorem rule_d18ec3078464_30 (f : Key → Fact) :
    evaluate check_d18ec3078464_30 f = .opposed ↔ Opposed check_d18ec3078464_30 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十一条（节选）　在其他公路上进行机动车驾驶培训的，应当遵守公安机关交通管理部门对于行驶时间和路段的规定。
条件义务
-/
def check_d18ec3078464_31 : Clause := .duty "在其他公路上进行机动车驾驶培训的" "" "遵守公安机关交通管理部门对于行驶时间和路段的规定"
theorem rule_d18ec3078464_31 (f : Key → Fact) :
    evaluate check_d18ec3078464_31 f = .opposed ↔ Opposed check_d18ec3078464_31 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十八条（节选）　高速公路经营管理者应当在高速公路入口处安装车辆超限运输检测技术监控设备，并确保正常使用。
并列义务
-/
def check_d18ec3078464_38 : Clause := .both "高速公路经营管理者" "在高速公路入口处安装车辆超限运输检测技术监控设备" "确保正常使用"
theorem rule_d18ec3078464_38 (f : Key → Fact) :
    evaluate check_d18ec3078464_38 f = .opposed ↔ Opposed check_d18ec3078464_38 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十五条（节选）　收费公路需要新增采用经营性收费模式的车道的，应当通过招标投标方式选择新增车道的业主单位。
条件义务
-/
def check_d18ec3078464_45 : Clause := .duty "收费公路需要新增采用经营性收费模式的车道的" "" "通过招标投标方式选择新增车道的业主单位"
theorem rule_d18ec3078464_45 (f : Key → Fact) :
    evaluate check_d18ec3078464_45 f = .opposed ↔ Opposed check_d18ec3078464_45 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十六条（节选）　新增车道业主单位和现有车道业主单位为不同主体的，省人民政府授权的管理机构应当组织双方业主单位就新增车道建设施工配合、通行费收入分成、养护责任以及管理要求等事项在施工前达成协议。
条件义务
-/
def check_d18ec3078464_46 : Clause := .duty "新增车道业主单位和现有车道业主单位为不同主体的" "省人民政府授权的管理机构" "组织双方业主单位就新增车道建设施工配合、通行费收入分成、养护责任以及管理要求等事项在施工前达成协议"
theorem rule_d18ec3078464_46 (f : Key → Fact) :
    evaluate check_d18ec3078464_46 f = .opposed ↔ Opposed check_d18ec3078464_46 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第六十条（节选）　违法超限运输、违法涉路施工活动、交通事故等造成公路路产损坏或者他人人身、财产损害的，应当依法承担赔偿责任。
条件义务
-/
def check_d18ec3078464_60 : Clause := .duty "违法超限运输、违法涉路施工活动、交通事故等造成公路路产损坏或者他人人身、财产损害的" "" "依法承担赔偿责任"
theorem rule_d18ec3078464_60 (f : Key → Fact) :
    evaluate check_d18ec3078464_60 f = .opposed ↔ Opposed check_d18ec3078464_60 f :=
  opposed_iff _ _
example : probes check_d18ec3078464_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第六条（节选）　现役军人牺牲后被评定为烈士的，其入伍前或者入学前户籍所在地人民政府应当采取适当方式予以悼念褒扬。
条件义务
-/
def check_bf0e4d708f81_6 : Clause := .duty "现役军人牺牲后被评定为烈士的" "其入伍前或者入学前户籍所在地人民政府" "采取适当方式予以悼念褒扬"
theorem rule_bf0e4d708f81_6 (f : Key → Fact) :
    evaluate check_bf0e4d708f81_6 f = .opposed ↔ Opposed check_bf0e4d708f81_6 f :=
  opposed_iff _ _
example : probes check_bf0e4d708f81_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十条（节选）　用人单位招收录用或者聘用自主就业退役士兵符合规定条件的，应当按照有关规定享受税费优惠。
条件义务
-/
def check_bf0e4d708f81_20 : Clause := .duty "用人单位招收录用或者聘用自主就业退役士兵符合规定条件的" "" "按照有关规定享受税费优惠"
theorem rule_bf0e4d708f81_20 (f : Key → Fact) :
    evaluate check_bf0e4d708f81_20 f = .opposed ↔ Opposed check_bf0e4d708f81_20 f :=
  opposed_iff _ _
example : probes check_bf0e4d708f81_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第二十九条（节选）　从事农业机械维修经营的，应当符合《农业机械安全监督管理条例》规定的条件。
条件义务
-/
def check_a49a5e793ab8_29 : Clause := .duty "从事农业机械维修经营的" "" "符合《农业机械安全监督管理条例》规定的条件"
theorem rule_a49a5e793ab8_29 (f : Key → Fact) :
    evaluate check_a49a5e793ab8_29 f = .opposed ↔ Opposed check_a49a5e793ab8_29 f :=
  opposed_iff _ _
example : probes check_a49a5e793ab8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十三条（节选）　购买者未出示个人身份证明或者其他有效证件的，农药经营单位不得向其销售高毒农药。
条件禁止
-/
def check_4523d33a27a3_13 : Clause := .ban "购买者未出示个人身份证明或者其他有效证件的" "农药经营单位" "向其销售高毒农药"
theorem rule_4523d33a27a3_13 (f : Key → Fact) :
    evaluate check_4523d33a27a3_13 f = .opposed ↔ Opposed check_4523d33a27a3_13 f :=
  opposed_iff _ _
example : probes check_4523d33a27a3_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十九条（节选）　法律、行政法规对畜禽产品的质量安全合格证明有特别规定的，应当遵守其规定。
条件义务
-/
def check_4523d33a27a3_19 : Clause := .duty "法律、行政法规对畜禽产品的质量安全合格证明有特别规定的" "" "遵守其规定"
theorem rule_4523d33a27a3_19 (f : Key → Fact) :
    evaluate check_4523d33a27a3_19 f = .opposed ↔ Opposed check_4523d33a27a3_19 f :=
  opposed_iff _ _
example : probes check_4523d33a27a3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第十六条（节选）　有四分之一以上社员、三分之一以上社员代表、监事会（监事）提议或者理事会认为有必要的，应当召开临时社员（代表）大会。
条件义务
-/
def check_8f538e7242cf_16 : Clause := .duty "有四分之一以上社员、三分之一以上社员代表、监事会（监事）提议或者理事会认为有必要的" "" "召开临时社员（代表）大会"
theorem rule_8f538e7242cf_16 (f : Key → Fact) :
    evaluate check_8f538e7242cf_16 f = .opposed ↔ Opposed check_8f538e7242cf_16 f :=
  opposed_iff _ _
example : probes check_8f538e7242cf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第二十三条（节选）　合作社合并、分立和终止的，应当向工商行政管理部门办理变更、开业或者注销登记。
条件义务
-/
def check_8f538e7242cf_23 : Clause := .duty "合作社合并、分立和终止的" "" "向工商行政管理部门办理变更、开业或者注销登记"
theorem rule_8f538e7242cf_23 (f : Key → Fact) :
    evaluate check_8f538e7242cf_23 f = .opposed ↔ Opposed check_8f538e7242cf_23 f :=
  opposed_iff _ _
example : probes check_8f538e7242cf_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十一条（节选）　生产加工、批发、零售、餐饮等经营环节的食用动物产品经营者应当按照规定查验、记录、保存食用动物产品检验检疫信息，并录入省食品安全追溯系统。
并列义务
-/
def check_9948e00ffb02_21 : Clause := .both "生产加工、批发、零售、餐饮等经营环节的食用动物产品经营者" "按照规定查验、记录、保存食用动物产品检验检疫信息" "录入省食品安全追溯系统"
theorem rule_9948e00ffb02_21 (f : Key → Fact) :
    evaluate check_9948e00ffb02_21 f = .opposed ↔ Opposed check_9948e00ffb02_21 f :=
  opposed_iff _ _
example : probes check_9948e00ffb02_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十条（节选）　当事人申请劳动人事争议仲裁的，应当符合法定条件。
条件义务
-/
def check_ab03911eb670_20 : Clause := .duty "当事人申请劳动人事争议仲裁的" "" "符合法定条件"
theorem rule_ab03911eb670_20 (f : Key → Fact) :
    evaluate check_ab03911eb670_20 f = .opposed ↔ Opposed check_ab03911eb670_20 f :=
  opposed_iff _ _
example : probes check_ab03911eb670_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第三十三条（节选）　申请人申请财产保全的，劳动人事争议仲裁委员会应当将申请提交被申请人所在地或者财产所在地的基层人民法院。
条件义务
-/
def check_ab03911eb670_33 : Clause := .duty "申请人申请财产保全的" "劳动人事争议仲裁委员会" "将申请提交被申请人所在地或者财产所在地的基层人民法院"
theorem rule_ab03911eb670_33 (f : Key → Fact) :
    evaluate check_ab03911eb670_33 f = .opposed ↔ Opposed check_ab03911eb670_33 f :=
  opposed_iff _ _
example : probes check_ab03911eb670_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第三十五条（节选）　公告送达的，应当在案卷中记明原因和经过。
条件义务
-/
def check_ab03911eb670_35 : Clause := .duty "公告送达的" "" "在案卷中记明原因和经过"
theorem rule_ab03911eb670_35 (f : Key → Fact) :
    evaluate check_ab03911eb670_35 f = .opposed ↔ Opposed check_ab03911eb670_35 f :=
  opposed_iff _ _
example : probes check_ab03911eb670_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十三条（节选）　人力资源社会保障主管部门之间对管辖有争议的，应当报请共同的上一级人力资源社会保障主管部门指定管辖。
条件义务
-/
def check_6dd90267e2bc_13 : Clause := .duty "人力资源社会保障主管部门之间对管辖有争议的" "" "报请共同的上一级人力资源社会保障主管部门指定管辖"
theorem rule_6dd90267e2bc_13 (f : Key → Fact) :
    evaluate check_6dd90267e2bc_13 f = .opposed ↔ Opposed check_6dd90267e2bc_13 f :=
  opposed_iff _ _
example : probes check_6dd90267e2bc_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十九条（节选）　灵活就业人员参加职工基本医疗保险的，应当按照统筹地区人民政府规定缴纳职工基本医疗保险费。
条件义务
-/
def check_52971fd3a364_19 : Clause := .duty "灵活就业人员参加职工基本医疗保险的" "" "按照统筹地区人民政府规定缴纳职工基本医疗保险费"
theorem rule_52971fd3a364_19 (f : Key → Fact) :
    evaluate check_52971fd3a364_19 f = .opposed ↔ Opposed check_52971fd3a364_19 f :=
  opposed_iff _ _
example : probes check_52971fd3a364_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第四十二条（节选）　供应企业低于平台挂网价格供应药品、医用耗材的，应当及时向平台申报下调挂网价格。
条件义务
-/
def check_52971fd3a364_42 : Clause := .duty "供应企业低于平台挂网价格供应药品、医用耗材的" "" "及时向平台申报下调挂网价格"
theorem rule_52971fd3a364_42 (f : Key → Fact) :
    evaluate check_52971fd3a364_42 f = .opposed ↔ Opposed check_52971fd3a364_42 f :=
  opposed_iff _ _
example : probes check_52971fd3a364_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十四条（节选）　确需转让或者改变用途的，应当事先征得捐赠人同意。
条件义务
-/
def check_2e8ccd247d08_14 : Clause := .duty "确需转让或者改变用途的" "" "事先征得捐赠人同意"
theorem rule_2e8ccd247d08_14 (f : Key → Fact) :
    evaluate check_2e8ccd247d08_14 f = .opposed ↔ Opposed check_2e8ccd247d08_14 f :=
  opposed_iff _ _
example : probes check_2e8ccd247d08_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第三条（节选）　省人民政府和保护区所在地的市、县人民政府应当加强对保护区工作的领导，并将保护区事业列入国民经济和社会发展计划。
并列义务
-/
def check_c28bcea0a3d9_3 : Clause := .both "省人民政府和保护区所在地的市、县人民政府" "加强对保护区工作的领导" "将保护区事业列入国民经济和社会发展计划"
theorem rule_c28bcea0a3d9_3 (f : Key → Fact) :
    evaluate check_c28bcea0a3d9_3 f = .opposed ↔ Opposed check_c28bcea0a3d9_3 f :=
  opposed_iff _ _
example : probes check_c28bcea0a3d9_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第八条（节选）　其范围需要调整或者改变的，应当经原批准机关批准。
条件义务
-/
def check_c28bcea0a3d9_8 : Clause := .duty "其范围需要调整或者改变的" "" "经原批准机关批准"
theorem rule_c28bcea0a3d9_8 (f : Key → Fact) :
    evaluate check_c28bcea0a3d9_8 f = .opposed ↔ Opposed check_c28bcea0a3d9_8 f :=
  opposed_iff _ _
example : probes check_c28bcea0a3d9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十条（节选）　在历史文化街区、名镇、名村保护范围内新建、扩建基础设施以及进行绿化配置的，应当符合国家和省有关标准、规范。
条件义务
-/
def check_40b7dda35bc5_30 : Clause := .duty "在历史文化街区、名镇、名村保护范围内新建、扩建基础设施以及进行绿化配置的" "" "符合国家和省有关标准、规范"
theorem rule_40b7dda35bc5_30 (f : Key → Fact) :
    evaluate check_40b7dda35bc5_30 f = .opposed ↔ Opposed check_40b7dda35bc5_30 f :=
  opposed_iff _ _
example : probes check_40b7dda35bc5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十一条（节选）　在历史文化名城、街区、名镇、名村保护范围内涉及文物和非物质文化遗产保护的，应当执行文物和非物质文化遗产保护相关法律、法规的规定。
条件义务
-/
def check_40b7dda35bc5_41 : Clause := .duty "在历史文化名城、街区、名镇、名村保护范围内涉及文物和非物质文化遗产保护的" "" "执行文物和非物质文化遗产保护相关法律、法规的规定"
theorem rule_40b7dda35bc5_41 (f : Key → Fact) :
    evaluate check_40b7dda35bc5_41 f = .opposed ↔ Opposed check_40b7dda35bc5_41 f :=
  opposed_iff _ _
example : probes check_40b7dda35bc5_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十二条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_9ec180083ac7_12 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_9ec180083ac7_12 (f : Key → Fact) :
    evaluate check_9ec180083ac7_12 f = .opposed ↔ Opposed check_9ec180083ac7_12 f :=
  opposed_iff _ _
example : probes check_9ec180083ac7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十四条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_9ec180083ac7_34 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_9ec180083ac7_34 (f : Key → Fact) :
    evaluate check_9ec180083ac7_34 f = .opposed ↔ Opposed check_9ec180083ac7_34 f :=
  opposed_iff _ _
example : probes check_9ec180083ac7_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十一条（节选）　选区因特殊情况需要提前或者推迟选举日的，应当报请本级选举委员会同意。
条件义务
-/
def check_9ec180083ac7_51 : Clause := .duty "选区因特殊情况需要提前或者推迟选举日的" "" "报请本级选举委员会同意"
theorem rule_9ec180083ac7_51 (f : Key → Fact) :
    evaluate check_9ec180083ac7_51 f = .opposed ↔ Opposed check_9ec180083ac7_51 f :=
  opposed_iff _ _
example : probes check_9ec180083ac7_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十七条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_9ec180083ac7_57 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_9ec180083ac7_57 (f : Key → Fact) :
    evaluate check_9ec180083ac7_57 f = .opposed ↔ Opposed check_9ec180083ac7_57 f :=
  opposed_iff _ _
example : probes check_9ec180083ac7_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十四条（节选）　对实名举报并提供相关事实和证据的，监督检查部门应当将处理结果告知举报人。
条件义务
-/
def check_72fef06329bb_24 : Clause := .duty "对实名举报并提供相关事实和证据的" "监督检查部门" "将处理结果告知举报人"
theorem rule_72fef06329bb_24 (f : Key → Fact) :
    evaluate check_72fef06329bb_24 f = .opposed ↔ Opposed check_72fef06329bb_24 f :=
  opposed_iff _ _
example : probes check_72fef06329bb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第十四条（节选）　公告期满无当事人接受调查的，行政执法部门应当对涉嫌无合法来源证明的进口货物以及涉案运输工具、设备予以收缴。
条件义务
-/
def check_c5e39e511937_14 : Clause := .duty "公告期满无当事人接受调查的" "行政执法部门" "对涉嫌无合法来源证明的进口货物以及涉案运输工具、设备予以收缴"
theorem rule_c5e39e511937_14 (f : Key → Fact) :
    evaluate check_c5e39e511937_14 f = .opposed ↔ Opposed check_c5e39e511937_14 f :=
  opposed_iff _ _
example : probes check_c5e39e511937_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十四条（节选）　小型水电设施设备更新改造提高水能利用效率达到一定比例的，应当对改造后的全部发电量按照规定提高水电综合上网电价。
条件义务
-/
def check_b1a3141355f3_34 : Clause := .duty "小型水电设施设备更新改造提高水能利用效率达到一定比例的" "" "对改造后的全部发电量按照规定提高水电综合上网电价"
theorem rule_b1a3141355f3_34 (f : Key → Fact) :
    evaluate check_b1a3141355f3_34 f = .opposed ↔ Opposed check_b1a3141355f3_34 f :=
  opposed_iff _ _
example : probes check_b1a3141355f3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十三条（节选）　司法鉴定机构变更原登记事项的，应当向司法行政部门申请变更登记。
条件义务
-/
def check_e4ea9ff0f7c0_13 : Clause := .duty "司法鉴定机构变更原登记事项的" "" "向司法行政部门申请变更登记"
theorem rule_e4ea9ff0f7c0_13 (f : Key → Fact) :
    evaluate check_e4ea9ff0f7c0_13 f = .opposed ↔ Opposed check_e4ea9ff0f7c0_13 f :=
  opposed_iff _ _
example : probes check_e4ea9ff0f7c0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第三十二条（节选）　鉴定过程中可能损耗送鉴材料的，应当在委托协议中说明。
条件义务
-/
def check_e4ea9ff0f7c0_32 : Clause := .duty "鉴定过程中可能损耗送鉴材料的" "" "在委托协议中说明"
theorem rule_e4ea9ff0f7c0_32 (f : Key → Fact) :
    evaluate check_e4ea9ff0f7c0_32 f = .opposed ↔ Opposed check_e4ea9ff0f7c0_32 f :=
  opposed_iff _ _
example : probes check_e4ea9ff0f7c0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十四条（节选）　规划纲要在执行过程中需要调整的，人民政府应当将调整方案提请常务委员会审查和批准。
条件义务
-/
def check_7dd7269b174e_24 : Clause := .duty "规划纲要在执行过程中需要调整的" "人民政府" "将调整方案提请常务委员会审查和批准"
theorem rule_7dd7269b174e_24 (f : Key → Fact) :
    evaluate check_7dd7269b174e_24 f = .opposed ↔ Opposed check_7dd7269b174e_24 f :=
  opposed_iff _ _
example : probes check_7dd7269b174e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第十条（节选）　市场监督管理部门发现格式条款不合理地免除或者减轻经营者责任、加重消费者责任、限制消费者主要权利或者有其他违反法律、法规规定的情形的，应当书面通知经营者予以修改。
条件义务
-/
def check_268cbc456468_10 : Clause := .duty "市场监督管理部门发现格式条款不合理地免除或者减轻经营者责任、加重消费者责任、限制消费者主要权利或者有其他违反法律、法规规定的情形的" "" "书面通知经营者予以修改"
theorem rule_268cbc456468_10 (f : Key → Fact) :
    evaluate check_268cbc456468_10 f = .opposed ↔ Opposed check_268cbc456468_10 f :=
  opposed_iff _ _
example : probes check_268cbc456468_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第十五条（节选）　国家行业主管部门或者行业组织提供的格式条款违反本规定的，市场监督管理部门应当提请有关行业主管部门或者行业组织处理。
条件义务
-/
def check_268cbc456468_15 : Clause := .duty "国家行业主管部门或者行业组织提供的格式条款违反本规定的" "市场监督管理部门" "提请有关行业主管部门或者行业组织处理"
theorem rule_268cbc456468_15 (f : Key → Fact) :
    evaluate check_268cbc456468_15 f = .opposed ↔ Opposed check_268cbc456468_15 f :=
  opposed_iff _ _
example : probes check_268cbc456468_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二十一条（节选）　固体废物移出方未依法取得移出地省级人民政府生态环境主管部门批准或者未依法提前向移出地和接受地省级人民政府生态环境主管部门报送有关信息的，省内任何单位和个人不得接受跨省转入本省贮存、处置或者利用的固体废物。
条件禁止
-/
def check_309bb9be6370_21 : Clause := .ban "固体废物移出方未依法取得移出地省级人民政府生态环境主管部门批准或者未依法提前向移出地和接受地省级人民政府生态环境主管部门报送有关信息的" "省内任何单位和个人" "接受跨省转入本省贮存、处置或者利用的固体废物"
theorem rule_309bb9be6370_21 (f : Key → Fact) :
    evaluate check_309bb9be6370_21 f = .opposed ↔ Opposed check_309bb9be6370_21 f :=
  opposed_iff _ _
example : probes check_309bb9be6370_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十一条（节选）　修改国土空间详细规划涉及国土空间总体规划确定的强制性内容、约束性指标调整的，应当按照程序先修改国土空间总体规划。
条件义务
-/
def check_60cad60d0f0b_21 : Clause := .duty "修改国土空间详细规划涉及国土空间总体规划确定的强制性内容、约束性指标调整的" "" "按照程序先修改国土空间总体规划"
theorem rule_60cad60d0f0b_21 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_21 f = .opposed ↔ Opposed check_60cad60d0f0b_21 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十五条（节选）　国土空间专项规划由相关主管部门组织编制的，应当经自然资源主管部门规划一致性审查。
条件义务
-/
def check_60cad60d0f0b_25 : Clause := .duty "国土空间专项规划由相关主管部门组织编制的" "" "经自然资源主管部门规划一致性审查"
theorem rule_60cad60d0f0b_25 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_25 f = .opposed ↔ Opposed check_60cad60d0f0b_25 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十九条（节选）　经依法批准转用的，应当按照国家规定落实耕地占补平衡要求。
条件义务
-/
def check_60cad60d0f0b_29 : Clause := .duty "经依法批准转用的" "" "按照国家规定落实耕地占补平衡要求"
theorem rule_60cad60d0f0b_29 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_29 f = .opposed ↔ Opposed check_60cad60d0f0b_29 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十七条（节选）　老旧小区增设公共服务设施、共用设施设备的，应当符合国家有关房屋结构安全、消防、通风、采光、日照、隔声等强制性标准。
条件义务
-/
def check_60cad60d0f0b_37 : Clause := .duty "老旧小区增设公共服务设施、共用设施设备的" "" "符合国家有关房屋结构安全、消防、通风、采光、日照、隔声等强制性标准"
theorem rule_60cad60d0f0b_37 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_37 f = .opposed ↔ Opposed check_60cad60d0f0b_37 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五十二条（节选）　设区的市、县（市）自然资源主管部门应当公布实行告知承诺制的审批事项清单和具体要求，并对履行承诺情况进行监督检查。
并列义务
-/
def check_60cad60d0f0b_52 : Clause := .both "设区的市、县（市）自然资源主管部门" "公布实行告知承诺制的审批事项清单和具体要求" "对履行承诺情况进行监督检查"
theorem rule_60cad60d0f0b_52 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_52 f = .opposed ↔ Opposed check_60cad60d0f0b_52 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五十五条（节选）　在村庄建设用地范围内使用国有建设用地进行工程建设的，自然资源主管部门应当按照城镇建设用地范围内的工程建设项目作出规划许可。
条件义务
-/
def check_60cad60d0f0b_55 : Clause := .duty "在村庄建设用地范围内使用国有建设用地进行工程建设的" "自然资源主管部门" "按照城镇建设用地范围内的工程建设项目作出规划许可"
theorem rule_60cad60d0f0b_55 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_55 f = .opposed ↔ Opposed check_60cad60d0f0b_55 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五十八条（节选）　确需变更许可内容的，应当经原许可机关批准。
条件义务
-/
def check_60cad60d0f0b_58 : Clause := .duty "确需变更许可内容的" "" "经原许可机关批准"
theorem rule_60cad60d0f0b_58 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_58 f = .opposed ↔ Opposed check_60cad60d0f0b_58 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第六十二条（节选）　未取得建设工程规划核实确认书的，建设单位或者个人不得组织竣工验收。
条件禁止
-/
def check_60cad60d0f0b_62 : Clause := .ban "未取得建设工程规划核实确认书的" "建设单位或者个人" "组织竣工验收"
theorem rule_60cad60d0f0b_62 (f : Key → Fact) :
    evaluate check_60cad60d0f0b_62 f = .opposed ↔ Opposed check_60cad60d0f0b_62 f :=
  opposed_iff _ _
example : probes check_60cad60d0f0b_62 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十四条（节选）　房屋征收部门超过过渡期限未交付用于产权调换房屋的，应当自逾期之月起按照设区的市、县（市）人民政府公布的最新标准的二倍支付临时安置费。
条件义务
-/
def check_384a6841e707_24 : Clause := .duty "房屋征收部门超过过渡期限未交付用于产权调换房屋的" "" "自逾期之月起按照设区的市、县（市）人民政府公布的最新标准的二倍支付临时安置费"
theorem rule_384a6841e707_24 (f : Key → Fact) :
    evaluate check_384a6841e707_24 f = .opposed ↔ Opposed check_384a6841e707_24 f :=
  opposed_iff _ _
example : probes check_384a6841e707_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十八条（节选）　征收非住宅房屋的，房屋征收部门应当一次性支付搬迁费、临时安置费。
条件义务
-/
def check_384a6841e707_28 : Clause := .duty "征收非住宅房屋的" "房屋征收部门" "一次性支付搬迁费、临时安置费"
theorem rule_384a6841e707_28 (f : Key → Fact) :
    evaluate check_384a6841e707_28 f = .opposed ↔ Opposed check_384a6841e707_28 f :=
  opposed_iff _ _
example : probes check_384a6841e707_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第三十条（节选）　以国防教育名义开展活动的，应当接受当地国防教育委员会办公室及有关部门的指导和监督。
条件义务
-/
def check_f85d4123949c_30 : Clause := .duty "以国防教育名义开展活动的" "" "接受当地国防教育委员会办公室及有关部门的指导和监督"
theorem rule_f85d4123949c_30 (f : Key → Fact) :
    evaluate check_f85d4123949c_30 f = .opposed ↔ Opposed check_f85d4123949c_30 f :=
  opposed_iff _ _
example : probes check_f85d4123949c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十一条（节选）　未经耕地质量等级评定或者经评定耕地质量等级未达到规划设计预设的质量等级的，不得进行土地整治项目验收。
条件禁止
-/
def check_0c33a0f57465_21 : Clause := .ban "未经耕地质量等级评定或者经评定耕地质量等级未达到规划设计预设的质量等级的" "" "进行土地整治项目验收"
theorem rule_0c33a0f57465_21 (f : Key → Fact) :
    evaluate check_0c33a0f57465_21 f = .opposed ↔ Opposed check_0c33a0f57465_21 f :=
  opposed_iff _ _
example : probes check_0c33a0f57465_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第三十五条（节选）　以标准地方式出让建设用地使用权的，县级以上人民政府应当建立相应管理机制。
条件义务
-/
def check_e17812b3f9ad_35 : Clause := .duty "以标准地方式出让建设用地使用权的" "县级以上人民政府" "建立相应管理机制"
theorem rule_e17812b3f9ad_35 (f : Key → Fact) :
    evaluate check_e17812b3f9ad_35 f = .opposed ↔ Opposed check_e17812b3f9ad_35 f :=
  opposed_iff _ _
example : probes check_e17812b3f9ad_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第三十八条（节选）　申请临时使用农用地的，应当先行编制土地复垦方案。
条件义务
-/
def check_e17812b3f9ad_38 : Clause := .duty "申请临时使用农用地的" "" "先行编制土地复垦方案"
theorem rule_e17812b3f9ad_38 (f : Key → Fact) :
    evaluate check_e17812b3f9ad_38 f = .opposed ↔ Opposed check_e17812b3f9ad_38 f :=
  opposed_iff _ _
example : probes check_e17812b3f9ad_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十二条（节选）　过半数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，设区的市、县（市、区）人民政府应当组织听证。
条件义务
-/
def check_e17812b3f9ad_42 : Clause := .duty "过半数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的" "设区的市、县（市、区）人民政府" "组织听证"
theorem rule_e17812b3f9ad_42 (f : Key → Fact) :
    evaluate check_e17812b3f9ad_42 f = .opposed ↔ Opposed check_e17812b3f9ad_42 f :=
  opposed_iff _ _
example : probes check_e17812b3f9ad_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十四条（节选）　对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_e17812b3f9ad_44 : Clause := .duty "对个别未达成征地补偿安置协议的" "设区的市、县（市、区）人民政府" "在申请征收土地时如实说明"
theorem rule_e17812b3f9ad_44 (f : Key → Fact) :
    evaluate check_e17812b3f9ad_44 f = .opposed ↔ Opposed check_e17812b3f9ad_44 f :=
  opposed_iff _ _
example : probes check_e17812b3f9ad_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第五十三条（节选）　设区的市、县（市、区）人民政府组织实施的成片开发建设需要征收农民集体所有土地的，应当按照国家和省有关规定编制土地征收成片开发方案。
条件义务
-/
def check_e17812b3f9ad_53 : Clause := .duty "设区的市、县（市、区）人民政府组织实施的成片开发建设需要征收农民集体所有土地的" "" "按照国家和省有关规定编制土地征收成片开发方案"
theorem rule_e17812b3f9ad_53 (f : Key → Fact) :
    evaluate check_e17812b3f9ad_53 f = .opposed ↔ Opposed check_e17812b3f9ad_53 f :=
  opposed_iff _ _
example : probes check_e17812b3f9ad_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的，设区的市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_c36d7bfedabb_10 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的" "设区的市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_c36d7bfedabb_10 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_10 f = .opposed ↔ Opposed check_c36d7bfedabb_10 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十二条（节选）　省有关部门和单位申报列入省人民代表大会常务委员会立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_c36d7bfedabb_12 : Clause := .duty "省有关部门和单位申报列入省人民代表大会常务委员会立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_c36d7bfedabb_12 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_12 f = .opposed ↔ Opposed check_c36d7bfedabb_12 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十六条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_c36d7bfedabb_16 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_c36d7bfedabb_16 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_16 f = .opposed ↔ Opposed check_c36d7bfedabb_16 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十二条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c36d7bfedabb_32 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c36d7bfedabb_32 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_32 f = .opposed ↔ Opposed check_c36d7bfedabb_32 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十三条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_c36d7bfedabb_43 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_c36d7bfedabb_43 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_43 f = .opposed ↔ Opposed check_c36d7bfedabb_43 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_c36d7bfedabb_59 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_c36d7bfedabb_59 (f : Key → Fact) :
    evaluate check_c36d7bfedabb_59 f = .opposed ↔ Opposed check_c36d7bfedabb_59 f :=
  opposed_iff _ _
example : probes check_c36d7bfedabb_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十四条（节选）　省外注册设立的地方金融组织在本省行政区域内依法开展经营范围内业务的，应当定期向省地方金融监督管理部门报告业务开展情况。
条件义务
-/
def check_2aa226d2ee0f_14 : Clause := .duty "省外注册设立的地方金融组织在本省行政区域内依法开展经营范围内业务的" "" "定期向省地方金融监督管理部门报告业务开展情况"
theorem rule_2aa226d2ee0f_14 (f : Key → Fact) :
    evaluate check_2aa226d2ee0f_14 f = .opposed ↔ Opposed check_2aa226d2ee0f_14 f :=
  opposed_iff _ _
example : probes check_2aa226d2ee0f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十一条（节选）　地方金融组织解散或者宣告破产的，应当依法对相关业务承接和债务清偿作出明确安排。
条件义务
-/
def check_2aa226d2ee0f_21 : Clause := .duty "地方金融组织解散或者宣告破产的" "" "依法对相关业务承接和债务清偿作出明确安排"
theorem rule_2aa226d2ee0f_21 (f : Key → Fact) :
    evaluate check_2aa226d2ee0f_21 f = .opposed ↔ Opposed check_2aa226d2ee0f_21 f :=
  opposed_iff _ _
example : probes check_2aa226d2ee0f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第二十七条（节选）　其他部门或者村（居）民委员会接到报告的，应当立即转报当地人民政府。
条件义务
-/
def check_ae19cd47572f_27 : Clause := .duty "其他部门或者村（居）民委员会接到报告的" "" "立即转报当地人民政府"
theorem rule_ae19cd47572f_27 (f : Key → Fact) :
    evaluate check_ae19cd47572f_27 f = .opposed ↔ Opposed check_ae19cd47572f_27 f :=
  opposed_iff _ _
example : probes check_ae19cd47572f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十四条（节选）　政府投资的地质灾害治理工程的勘查、设计、施工和监理达到国家和省规定的规模标准的，应当依照招标投标法律、法规的规定实行招标投标。
条件义务
-/
def check_ae19cd47572f_34 : Clause := .duty "政府投资的地质灾害治理工程的勘查、设计、施工和监理达到国家和省规定的规模标准的" "" "依照招标投标法律、法规的规定实行招标投标"
theorem rule_ae19cd47572f_34 (f : Key → Fact) :
    evaluate check_ae19cd47572f_34 f = .opposed ↔ Opposed check_ae19cd47572f_34 f :=
  opposed_iff _ _
example : probes check_ae19cd47572f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十五条（节选）　地质灾害治理工程的勘查、设计、施工和监理单位应当符合国务院《地质灾害防治条例》规定的条件，并取得相应资质。
并列义务
-/
def check_ae19cd47572f_35 : Clause := .both "地质灾害治理工程的勘查、设计、施工和监理单位" "符合国务院《地质灾害防治条例》规定的条件" "取得相应资质"
theorem rule_ae19cd47572f_35 (f : Key → Fact) :
    evaluate check_ae19cd47572f_35 f = .opposed ↔ Opposed check_ae19cd47572f_35 f :=
  opposed_iff _ _
example : probes check_ae19cd47572f_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十一条（节选）　政府组织避让搬迁和村（居）民自行避让搬迁的，省、市、县人民政府应当在搬迁安置费用等方面予以支持。
条件义务
-/
def check_ae19cd47572f_41 : Clause := .duty "政府组织避让搬迁和村（居）民自行避让搬迁的" "省、市、县人民政府" "在搬迁安置费用等方面予以支持"
theorem rule_ae19cd47572f_41 (f : Key → Fact) :
    evaluate check_ae19cd47572f_41 f = .opposed ↔ Opposed check_ae19cd47572f_41 f :=
  opposed_iff _ _
example : probes check_ae19cd47572f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十六条（节选）　现有架空管线不符合城市容貌标准的，应当逐步予以改造或者采取隐蔽措施。
条件义务
-/
def check_13650b78b3d6_16 : Clause := .duty "现有架空管线不符合城市容貌标准的" "" "逐步予以改造或者采取隐蔽措施"
theorem rule_13650b78b3d6_16 (f : Key → Fact) :
    evaluate check_13650b78b3d6_16 f = .opposed ↔ Opposed check_13650b78b3d6_16 f :=
  opposed_iff _ _
example : probes check_13650b78b3d6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十七条（节选）　既有建筑容貌不符合城市景观风貌控制和引导要求的，城市、县人民政府应当结合旧城区改建组织改造、整治。
条件义务
-/
def check_13650b78b3d6_17 : Clause := .duty "既有建筑容貌不符合城市景观风貌控制和引导要求的" "城市、县人民政府" "结合旧城区改建组织改造、整治"
theorem rule_13650b78b3d6_17 (f : Key → Fact) :
    evaluate check_13650b78b3d6_17 f = .opposed ↔ Opposed check_13650b78b3d6_17 f :=
  opposed_iff _ _
example : probes check_13650b78b3d6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十八条（节选）　城镇老旧小区增设公共服务设施、共用设施设备的，应当符合国家有关房屋结构安全、消防、采光、日照、隔声等强制性标准。
条件义务
-/
def check_a369c3f6ba6e_28 : Clause := .duty "城镇老旧小区增设公共服务设施、共用设施设备的" "" "符合国家有关房屋结构安全、消防、采光、日照、隔声等强制性标准"
theorem rule_a369c3f6ba6e_28 (f : Key → Fact) :
    evaluate check_a369c3f6ba6e_28 f = .opposed ↔ Opposed check_a369c3f6ba6e_28 f :=
  opposed_iff _ _
example : probes check_a369c3f6ba6e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第九条（节选）　属于蔬菜生产基地的，应当单独设立保护标志。
条件义务
-/
def check_f3076c6bc4a3_9 : Clause := .duty "属于蔬菜生产基地的" "" "单独设立保护标志"
theorem rule_f3076c6bc4a3_9 (f : Key → Fact) :
    evaluate check_f3076c6bc4a3_9 f = .opposed ↔ Opposed check_f3076c6bc4a3_9 f :=
  opposed_iff _ _
example : probes check_f3076c6bc4a3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第十二条（节选）　经批准占用基本农田用于非农业建设的，用地单位应当按照国家和省人民政府的规定缴纳耕地占用税、耕地开垦费等有关税费。
条件义务
-/
def check_f3076c6bc4a3_12 : Clause := .duty "经批准占用基本农田用于非农业建设的" "用地单位" "按照国家和省人民政府的规定缴纳耕地占用税、耕地开垦费等有关税费"
theorem rule_f3076c6bc4a3_12 (f : Key → Fact) :
    evaluate check_f3076c6bc4a3_12 f = .opposed ↔ Opposed check_f3076c6bc4a3_12 f :=
  opposed_iff _ _
example : probes check_f3076c6bc4a3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第十四条（节选）　利用基本农田调整农业产业结构的，应当保护耕地种植条件。
条件义务
-/
def check_f3076c6bc4a3_14 : Clause := .duty "利用基本农田调整农业产业结构的" "" "保护耕地种植条件"
theorem rule_f3076c6bc4a3_14 (f : Key → Fact) :
    evaluate check_f3076c6bc4a3_14 f = .opposed ↔ Opposed check_f3076c6bc4a3_14 f :=
  opposed_iff _ _
example : probes check_f3076c6bc4a3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第十二条（节选）　省生态环境主管部门应当督促被约谈地区的人民政府及有关部门采取措施落实约谈要求，并对整改情况进行监督检查。
并列义务
-/
def check_54f0da2e9810_12 : Clause := .both "省生态环境主管部门" "督促被约谈地区的人民政府及有关部门采取措施落实约谈要求" "对整改情况进行监督检查"
theorem rule_54f0da2e9810_12 (f : Key → Fact) :
    evaluate check_54f0da2e9810_12 f = .opposed ↔ Opposed check_54f0da2e9810_12 f :=
  opposed_iff _ _
example : probes check_54f0da2e9810_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第十九条（节选）　用人单位依法破产、解散或者被撤销的，清算组织或者主管机关应当通知用人单位所在地经办机构和税务机关。
条件义务
-/
def check_42b2993ab379_19 : Clause := .duty "用人单位依法破产、解散或者被撤销的" "清算组织或者主管机关" "通知用人单位所在地经办机构和税务机关"
theorem rule_42b2993ab379_19 (f : Key → Fact) :
    evaluate check_42b2993ab379_19 f = .opposed ↔ Opposed check_42b2993ab379_19 f :=
  opposed_iff _ _
example : probes check_42b2993ab379_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十二条（节选）　幼儿园变更审批、登记事项或者终止的，应当在规定期限内向原审批、登记管理机关申请办理变更或者注销手续。
条件义务
-/
def check_0c1cdcfae74b_22 : Clause := .duty "幼儿园变更审批、登记事项或者终止的" "" "在规定期限内向原审批、登记管理机关申请办理变更或者注销手续"
theorem rule_0c1cdcfae74b_22 (f : Key → Fact) :
    evaluate check_0c1cdcfae74b_22 f = .opposed ↔ Opposed check_0c1cdcfae74b_22 f :=
  opposed_iff _ _
example : probes check_0c1cdcfae74b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十七条（节选）　使用车辆集中接送学龄前儿童的，应当遵守国家和省有关校车安全管理的规定。
条件义务
-/
def check_0c1cdcfae74b_37 : Clause := .duty "使用车辆集中接送学龄前儿童的" "" "遵守国家和省有关校车安全管理的规定"
theorem rule_0c1cdcfae74b_37 (f : Key → Fact) :
    evaluate check_0c1cdcfae74b_37 f = .opposed ↔ Opposed check_0c1cdcfae74b_37 f :=
  opposed_iff _ _
example : probes check_0c1cdcfae74b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第四十九条（节选）　公安机关应当加强对幼儿园治安保卫、消防安全的指导和监督检查，并将幼儿园周边地区作为重点治安巡逻区域。
并列义务
-/
def check_0c1cdcfae74b_49 : Clause := .both "公安机关" "加强对幼儿园治安保卫、消防安全的指导和监督检查" "将幼儿园周边地区作为重点治安巡逻区域"
theorem rule_0c1cdcfae74b_49 (f : Key → Fact) :
    evaluate check_0c1cdcfae74b_49 f = .opposed ↔ Opposed check_0c1cdcfae74b_49 f :=
  opposed_iff _ _
example : probes check_0c1cdcfae74b_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第八条（节选）　县级以上人民政府应当将安全生产工作纳入对本级人民政府负有安全生产监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，并将考核结果作为对其考核评价的重要依据。
并列义务
-/
def check_b5167ffa0dff_8 : Clause := .both "县级以上人民政府" "将安全生产工作纳入对本级人民政府负有安全生产监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容" "将考核结果作为对其考核评价的重要依据"
theorem rule_b5167ffa0dff_8 (f : Key → Fact) :
    evaluate check_b5167ffa0dff_8 f = .opposed ↔ Opposed check_b5167ffa0dff_8 f :=
  opposed_iff _ _
example : probes check_b5167ffa0dff_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第十六条（节选）　负有安全生产监督管理职责的部门组织生产经营单位主要负责人和安全生产管理人员进行培训的，不得收费。
条件禁止
-/
def check_b5167ffa0dff_16 : Clause := .ban "负有安全生产监督管理职责的部门组织生产经营单位主要负责人和安全生产管理人员进行培训的" "" "收费"
theorem rule_b5167ffa0dff_16 (f : Key → Fact) :
    evaluate check_b5167ffa0dff_16 f = .opposed ↔ Opposed check_b5167ffa0dff_16 f :=
  opposed_iff _ _
example : probes check_b5167ffa0dff_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第十九条（节选）　备案的重大危险源经安全评价或者安全评估不再构成重大危险源的，生产经营单位应当报原备案部门核销。
条件义务
-/
def check_b5167ffa0dff_19 : Clause := .duty "备案的重大危险源经安全评价或者安全评估不再构成重大危险源的" "生产经营单位" "报原备案部门核销"
theorem rule_b5167ffa0dff_19 (f : Key → Fact) :
    evaluate check_b5167ffa0dff_19 f = .opposed ↔ Opposed check_b5167ffa0dff_19 f :=
  opposed_iff _ _
example : probes check_b5167ffa0dff_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第四十二条（节选）　负有安全生产监督管理职责的部门应当完善受理、核查、处理、移送、答复等工作流程，并对报告人、举报人信息予以保密。
并列义务
-/
def check_b5167ffa0dff_42 : Clause := .both "负有安全生产监督管理职责的部门" "完善受理、核查、处理、移送、答复等工作流程" "对报告人、举报人信息予以保密"
theorem rule_b5167ffa0dff_42 (f : Key → Fact) :
    evaluate check_b5167ffa0dff_42 f = .opposed ↔ Opposed check_b5167ffa0dff_42 f :=
  opposed_iff _ _
example : probes check_b5167ffa0dff_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第五十一条（节选）　事故现场有关人员无法联络本单位负责人的，应当直接向负有安全生产监督管理职责的部门报告。
条件义务
-/
def check_b5167ffa0dff_51 : Clause := .duty "事故现场有关人员无法联络本单位负责人的" "" "直接向负有安全生产监督管理职责的部门报告"
theorem rule_b5167ffa0dff_51 (f : Key → Fact) :
    evaluate check_b5167ffa0dff_51 f = .opposed ↔ Opposed check_b5167ffa0dff_51 f :=
  opposed_iff _ _
example : probes check_b5167ffa0dff_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十二条（节选）　宗教事务、公安、自然资源、住房和城乡建设、生态环境、文化和旅游、卫生健康、应急管理、财政、税务等有关部门到风景名胜区内的宗教活动场所依法执行公务的，风景名胜区管理组织应当给予配合。
条件义务
-/
def check_438661073c0e_12 : Clause := .duty "宗教事务、公安、自然资源、住房和城乡建设、生态环境、文化和旅游、卫生健康、应急管理、财政、税务等有关部门到风景名胜区内的宗教活动场所依法执行公务的" "风景名胜区管理组织" "给予配合"
theorem rule_438661073c0e_12 (f : Key → Fact) :
    evaluate check_438661073c0e_12 f = .opposed ↔ Opposed check_438661073c0e_12 f :=
  opposed_iff _ _
example : probes check_438661073c0e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十五条（节选）　违反本办法第十二条、第十三条、第十四条规定的，有关部门不得发给建设工程规划许可证、施工许可证。
条件禁止
-/
def check_c32c259efb03_15 : Clause := .ban "违反本办法第十二条、第十三条、第十四条规定的" "有关部门" "发给建设工程规划许可证、施工许可证"
theorem rule_c32c259efb03_15 (f : Key → Fact) :
    evaluate check_c32c259efb03_15 f = .opposed ↔ Opposed check_c32c259efb03_15 f :=
  opposed_iff _ _
example : probes check_c32c259efb03_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_c32c259efb03_17 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_c32c259efb03_17 (f : Key → Fact) :
    evaluate check_c32c259efb03_17 f = .opposed ↔ Opposed check_c32c259efb03_17 f :=
  opposed_iff _ _
example : probes check_c32c259efb03_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十三条（节选）　规划设计方案未达到规定指标的，规划行政部门不得核发建设工程规划许可证。
条件禁止
-/
def check_f0cabe18ee21_13 : Clause := .ban "规划设计方案未达到规定指标的" "规划行政部门" "核发建设工程规划许可证"
theorem rule_f0cabe18ee21_13 (f : Key → Fact) :
    evaluate check_f0cabe18ee21_13 f = .opposed ↔ Opposed check_f0cabe18ee21_13 f :=
  opposed_iff _ _
example : probes check_f0cabe18ee21_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三十一条（节选）　执行机关应当及时核实代表身份的真实性，并依法办理。
并列义务
-/
def check_476f77a6b93b_31 : Clause := .both "执行机关" "及时核实代表身份的真实性" "依法办理"
theorem rule_476f77a6b93b_31 (f : Key → Fact) :
    evaluate check_476f77a6b93b_31 f = .opposed ↔ Opposed check_476f77a6b93b_31 f :=
  opposed_iff _ _
example : probes check_476f77a6b93b_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十一条（节选）　代表提出的议案列入大会会议议程的，应当按照规定程序进行审议、提请表决。
条件义务
-/
def check_476f77a6b93b_41 : Clause := .duty "代表提出的议案列入大会会议议程的" "" "按照规定程序进行审议、提请表决"
theorem rule_476f77a6b93b_41 (f : Key → Fact) :
    evaluate check_476f77a6b93b_41 f = .opposed ↔ Opposed check_476f77a6b93b_41 f :=
  opposed_iff _ _
example : probes check_476f77a6b93b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十八条（节选）　代表执行代表职务与个人职业活动有利害关系的，应当回避。
条件义务
-/
def check_476f77a6b93b_48 : Clause := .duty "代表执行代表职务与个人职业活动有利害关系的" "" "回避"
theorem rule_476f77a6b93b_48 (f : Key → Fact) :
    evaluate check_476f77a6b93b_48 f = .opposed ↔ Opposed check_476f77a6b93b_48 f :=
  opposed_iff _ _
example : probes check_476f77a6b93b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第五十条（节选）　发现与事实不符的，应当予以澄清。
条件义务
-/
def check_476f77a6b93b_50 : Clause := .duty "发现与事实不符的" "" "予以澄清"
theorem rule_476f77a6b93b_50 (f : Key → Fact) :
    evaluate check_476f77a6b93b_50 f = .opposed ↔ Opposed check_476f77a6b93b_50 f :=
  opposed_iff _ _
example : probes check_476f77a6b93b_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十条（节选）　农村土地承包合同约定的承包期限短于法定期限的，应当延长至法定期限。
条件义务
-/
def check_368ae3638870_10 : Clause := .duty "农村土地承包合同约定的承包期限短于法定期限的" "" "延长至法定期限"
theorem rule_368ae3638870_10 (f : Key → Fact) :
    evaluate check_368ae3638870_10 f = .opposed ↔ Opposed check_368ae3638870_10 f :=
  opposed_iff _ _
example : probes check_368ae3638870_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十六条（节选）　将以转包、出租方式流转的土地实行再流转的，应当取得原承包方的书面同意。
条件义务
-/
def check_368ae3638870_26 : Clause := .duty "将以转包、出租方式流转的土地实行再流转的" "" "取得原承包方的书面同意"
theorem rule_368ae3638870_26 (f : Key → Fact) :
    evaluate check_368ae3638870_26 f = .opposed ↔ Opposed check_368ae3638870_26 f :=
  opposed_iff _ _
example : probes check_368ae3638870_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十八条（节选）　承包方自愿委托发包方或者土地流转中介机构流转其承包土地的，应当由承包方出具土地流转委托书。
条件义务
-/
def check_368ae3638870_28 : Clause := .duty "承包方自愿委托发包方或者土地流转中介机构流转其承包土地的" "" "由承包方出具土地流转委托书"
theorem rule_368ae3638870_28 (f : Key → Fact) :
    evaluate check_368ae3638870_28 f = .opposed ↔ Opposed check_368ae3638870_28 f :=
  opposed_iff _ _
example : probes check_368ae3638870_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三十四条（节选）　承包方申请办理权证变更登记的，应当提交变更的书面申请、已变更的土地承包合同或者其他证明以及土地承包经营权证原件等材料。
条件义务
-/
def check_368ae3638870_34 : Clause := .duty "承包方申请办理权证变更登记的" "" "提交变更的书面申请、已变更的土地承包合同或者其他证明以及土地承包经营权证原件等材料"
theorem rule_368ae3638870_34 (f : Key → Fact) :
    evaluate check_368ae3638870_34 f = .opposed ↔ Opposed check_368ae3638870_34 f :=
  opposed_iff _ _
example : probes check_368ae3638870_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十三条（节选）　调解达成协议的，应当制作调解书。
条件义务
-/
def check_368ae3638870_43 : Clause := .duty "调解达成协议的" "" "制作调解书"
theorem rule_368ae3638870_43 (f : Key → Fact) :
    evaluate check_368ae3638870_43 f = .opposed ↔ Opposed check_368ae3638870_43 f :=
  opposed_iff _ _
example : probes check_368ae3638870_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第五十一条（节选）　侵害承包方土地承包经营权的，应当依法承担民事责任。
条件义务
-/
def check_368ae3638870_51 : Clause := .duty "侵害承包方土地承包经营权的" "" "依法承担民事责任"
theorem rule_368ae3638870_51 (f : Key → Fact) :
    evaluate check_368ae3638870_51 f = .opposed ↔ Opposed check_368ae3638870_51 f :=
  opposed_iff _ _
example : probes check_368ae3638870_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第三十条（节选）　互联网货运、出租汽车等行业的从业人员在服务过程中发现运送黄金等高价值物品、现金的，应当按照规定及时向公安机关报告。
条件义务
-/
def check_45d0e196758b_30 : Clause := .duty "互联网货运、出租汽车等行业的从业人员在服务过程中发现运送黄金等高价值物品、现金的" "" "按照规定及时向公安机关报告"
theorem rule_45d0e196758b_30 (f : Key → Fact) :
    evaluate check_45d0e196758b_30 f = .opposed ↔ Opposed check_45d0e196758b_30 f :=
  opposed_iff _ _
example : probes check_45d0e196758b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二条（节选）　职工依法参加和组织工会的，任何单位和个人不得阻挠和限制。
条件禁止
-/
def check_685ed0246023_2 : Clause := .ban "职工依法参加和组织工会的" "任何单位和个人" "阻挠和限制"
theorem rule_685ed0246023_2 (f : Key → Fact) :
    evaluate check_685ed0246023_2 f = .opposed ↔ Opposed check_685ed0246023_2 f :=
  opposed_iff _ _
example : probes check_685ed0246023_2 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十四条（节选）　工会专职工作人员非本人原因不再从事工会工作的，企业、事业单位、社会组织应当安排从事原工作岗位或者安排与原工作岗位相当的工作。
条件义务
-/
def check_685ed0246023_34 : Clause := .duty "工会专职工作人员非本人原因不再从事工会工作的" "企业、事业单位、社会组织" "安排从事原工作岗位或者安排与原工作岗位相当的工作"
theorem rule_685ed0246023_34 (f : Key → Fact) :
    evaluate check_685ed0246023_34 f = .opposed ↔ Opposed check_685ed0246023_34 f :=
  opposed_iff _ _
example : probes check_685ed0246023_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第六条（节选）　华侨经批准来本省定居的，各级人民政府及有关部门应当给予安置。
条件义务
-/
def check_964c4b0f9b44_6 : Clause := .duty "华侨经批准来本省定居的" "各级人民政府及有关部门" "给予安置"
theorem rule_964c4b0f9b44_6 (f : Key → Fact) :
    evaluate check_964c4b0f9b44_6 f = .opposed ↔ Opposed check_964c4b0f9b44_6 f :=
  opposed_iff _ _
example : probes check_964c4b0f9b44_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第十七条（节选）　捐赠人匿名或者放弃接受捐赠票据的，慈善组织应当做好相关记录。
条件义务
-/
def check_1d33ab4920b9_17 : Clause := .duty "捐赠人匿名或者放弃接受捐赠票据的" "慈善组织" "做好相关记录"
theorem rule_1d33ab4920b9_17 (f : Key → Fact) :
    evaluate check_1d33ab4920b9_17 f = .opposed ↔ Opposed check_1d33ab4920b9_17 f :=
  opposed_iff _ _
example : probes check_1d33ab4920b9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
