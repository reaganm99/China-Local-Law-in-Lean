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

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第九条（节选）　专业技术人员要求脱产或者半脱产接受继续教育的，应当经所在单位同意。
条件义务
-/
def check_b2caf5d37421_9 : Clause := .duty "专业技术人员要求脱产或者半脱产接受继续教育的" "" "经所在单位同意"
theorem rule_b2caf5d37421_9 (f : Key → Fact) :
    evaluate check_b2caf5d37421_9 f = .opposed ↔ Opposed check_b2caf5d37421_9 f :=
  opposed_iff _ _
example : probes check_b2caf5d37421_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十五条（节选）　开展继续教育活动需要收取相关费用的，应当按照国家和省有关规定报价格、财政行政主管部门核准或者备案。
条件义务
-/
def check_b2caf5d37421_15 : Clause := .duty "开展继续教育活动需要收取相关费用的" "" "按照国家和省有关规定报价格、财政行政主管部门核准或者备案"
theorem rule_b2caf5d37421_15 (f : Key → Fact) :
    evaluate check_b2caf5d37421_15 f = .opposed ↔ Opposed check_b2caf5d37421_15 f :=
  opposed_iff _ _
example : probes check_b2caf5d37421_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第九条（节选）　在东平湖生态保护和高质量发展规划范围内进行资源开发、产业布局和结构调整、城镇建设、重大项目选址的，应当严格遵守东平湖生态保护红线、环境质量底线、资源利用上线和生态环境准入清单。
条件义务
-/
def check_600ca6f4045e_9 : Clause := .duty "在东平湖生态保护和高质量发展规划范围内进行资源开发、产业布局和结构调整、城镇建设、重大项目选址的" "" "严格遵守东平湖生态保护红线、环境质量底线、资源利用上线和生态环境准入清单"
theorem rule_600ca6f4045e_9 (f : Key → Fact) :
    evaluate check_600ca6f4045e_9 f = .opposed ↔ Opposed check_600ca6f4045e_9 f :=
  opposed_iff _ _
example : probes check_600ca6f4045e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第十三条（节选）　省人民政府生态环境主管部门应当在大汶河入湖口、南水北调入湖口设立水质监测装置，并组织定期监测。
并列义务
-/
def check_600ca6f4045e_13 : Clause := .both "省人民政府生态环境主管部门" "在大汶河入湖口、南水北调入湖口设立水质监测装置" "组织定期监测"
theorem rule_600ca6f4045e_13 (f : Key → Fact) :
    evaluate check_600ca6f4045e_13 f = .opposed ↔ Opposed check_600ca6f4045e_13 f :=
  opposed_iff _ _
example : probes check_600ca6f4045e_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十二条（节选）　学校应当按照规定接收学生，并公布接收情况。
并列义务
-/
def check_98ff8c4e68c3_12 : Clause := .both "学校" "按照规定接收学生" "公布接收情况"
theorem rule_98ff8c4e68c3_12 (f : Key → Fact) :
    evaluate check_98ff8c4e68c3_12 f = .opposed ↔ Opposed check_98ff8c4e68c3_12 f :=
  opposed_iff _ _
example : probes check_98ff8c4e68c3_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第九条（节选）　社会力量举办的人力资源服务机构提供公益性人力资源服务的，县级以上人民政府应当按照有关规定给予补贴。
条件义务
-/
def check_f5bceec54f28_9 : Clause := .duty "社会力量举办的人力资源服务机构提供公益性人力资源服务的" "县级以上人民政府" "按照有关规定给予补贴"
theorem rule_f5bceec54f28_9 (f : Key → Fact) :
    evaluate check_f5bceec54f28_9 f = .opposed ↔ Opposed check_f5bceec54f28_9 f :=
  opposed_iff _ _
example : probes check_f5bceec54f28_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第十五条（节选）　常务委员会组成人员应当履行参加表决的法定职责，并服从依法表决的结果。
并列义务
-/
def check_5938445851bf_15 : Clause := .both "常务委员会组成人员" "履行参加表决的法定职责" "服从依法表决的结果"
theorem rule_5938445851bf_15 (f : Key → Fact) :
    evaluate check_5938445851bf_15 f = .opposed ↔ Opposed check_5938445851bf_15 f :=
  opposed_iff _ _
example : probes check_5938445851bf_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第二十三条（节选）　未经批准连续三次不出席常务委员会会议的，应当辞去常务委员会组成人员职务。
条件义务
-/
def check_5938445851bf_23 : Clause := .duty "未经批准连续三次不出席常务委员会会议的" "" "辞去常务委员会组成人员职务"
theorem rule_5938445851bf_23 (f : Key → Fact) :
    evaluate check_5938445851bf_23 f = .opposed ↔ Opposed check_5938445851bf_23 f :=
  opposed_iff _ _
example : probes check_5938445851bf_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十三条（节选）　不提请审议的，应当向提议案人作出说明。
条件义务
-/
def check_0328901fc30f_13 : Clause := .duty "不提请审议的" "" "向提议案人作出说明"
theorem rule_0328901fc30f_13 (f : Key → Fact) :
    evaluate check_0328901fc30f_13 f = .opposed ↔ Opposed check_0328901fc30f_13 f :=
  opposed_iff _ _
example : probes check_0328901fc30f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十四条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_54d1c01650ec_64 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_54d1c01650ec_64 (f : Key → Fact) :
    evaluate check_54d1c01650ec_64 f = .opposed ↔ Opposed check_54d1c01650ec_64 f :=
  opposed_iff _ _
example : probes check_54d1c01650ec_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十三条（节选）　经批准兼职的，不得擅自领取兼职报酬。
条件禁止
-/
def check_d4ffc7ba2a70_13 : Clause := .ban "经批准兼职的" "" "擅自领取兼职报酬"
theorem rule_d4ffc7ba2a70_13 (f : Key → Fact) :
    evaluate check_d4ffc7ba2a70_13 f = .opposed ↔ Opposed check_d4ffc7ba2a70_13 f :=
  opposed_iff _ _
example : probes check_d4ffc7ba2a70_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十四条（节选）　涉企收费能够统一收取的，县级以上人民政府财政部门应当协调有关部门集中统一收取。
条件义务
-/
def check_369c706ad985_14 : Clause := .duty "涉企收费能够统一收取的" "县级以上人民政府财政部门" "协调有关部门集中统一收取"
theorem rule_369c706ad985_14 (f : Key → Fact) :
    evaluate check_369c706ad985_14 f = .opposed ↔ Opposed check_369c706ad985_14 f :=
  opposed_iff _ _
example : probes check_369c706ad985_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十九条（节选）　企业财产已被其他国家机关依法查封、冻结的，不得重复查封、冻结。
条件禁止
-/
def check_369c706ad985_19 : Clause := .ban "企业财产已被其他国家机关依法查封、冻结的" "" "重复查封、冻结"
theorem rule_369c706ad985_19 (f : Key → Fact) :
    evaluate check_369c706ad985_19 f = .opposed ↔ Opposed check_369c706ad985_19 f :=
  opposed_iff _ _
example : probes check_369c706ad985_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五十一条（节选）　人民法院、人民检察院和公安机关依法对市场主体的法定代表人、主要管理人员采取限制人身自由的强制措施的，应当严格依照法定条件和法定程序进行。
条件义务
-/
def check_6c39065599ce_51 : Clause := .duty "人民法院、人民检察院和公安机关依法对市场主体的法定代表人、主要管理人员采取限制人身自由的强制措施的" "" "严格依照法定条件和法定程序进行"
theorem rule_6c39065599ce_51 (f : Key → Fact) :
    evaluate check_6c39065599ce_51 f = .opposed ↔ Opposed check_6c39065599ce_51 f :=
  opposed_iff _ _
example : probes check_6c39065599ce_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第三十八条（节选）　经批准拆除公共体育设施或者改变其功能、用途的，应当依照国家有关法律、行政法规的规定择地重建。
条件义务
-/
def check_3c17d88d1e05_38 : Clause := .duty "经批准拆除公共体育设施或者改变其功能、用途的" "" "依照国家有关法律、行政法规的规定择地重建"
theorem rule_3c17d88d1e05_38 (f : Key → Fact) :
    evaluate check_3c17d88d1e05_38 f = .opposed ↔ Opposed check_3c17d88d1e05_38 f :=
  opposed_iff _ _
example : probes check_3c17d88d1e05_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第二十三条（节选）　用户具备分户用热计量条件的，供热企业应当按照用热量收费。
条件义务
-/
def check_a01acc47c94e_23 : Clause := .duty "用户具备分户用热计量条件的" "供热企业" "按照用热量收费"
theorem rule_a01acc47c94e_23 (f : Key → Fact) :
    evaluate check_a01acc47c94e_23 f = .opposed ↔ Opposed check_a01acc47c94e_23 f :=
  opposed_iff _ _
example : probes check_a01acc47c94e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第三十九条（节选）　因工程建设确需改建、迁移、拆除供热设施的，建设单位应当与供热企业协商确定改建、迁移、拆除方案后方可实施。
条件义务
-/
def check_a01acc47c94e_39 : Clause := .duty "因工程建设确需改建、迁移、拆除供热设施的" "建设单位" "与供热企业协商确定改建、迁移、拆除方案后方可实施"
theorem rule_a01acc47c94e_39 (f : Key → Fact) :
    evaluate check_a01acc47c94e_39 f = .opposed ↔ Opposed check_a01acc47c94e_39 f :=
  opposed_iff _ _
example : probes check_a01acc47c94e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第十五条（节选）　主管部门应当对科技成果转化情况年度报告进行审核、汇总，并于四月底前报送同级科学技术、财政、人力资源社会保障等部门。
并列义务
-/
def check_e048484a5eee_15 : Clause := .both "主管部门" "对科技成果转化情况年度报告进行审核、汇总" "于四月底前报送同级科学技术、财政、人力资源社会保障等部门"
theorem rule_e048484a5eee_15 (f : Key → Fact) :
    evaluate check_e048484a5eee_15 f = .opposed ↔ Opposed check_e048484a5eee_15 f :=
  opposed_iff _ _
example : probes check_e048484a5eee_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第八条（节选）　信息化发展规划因经济和社会发展确需变更的，应当经原批准机关批准。
条件义务
-/
def check_e32593167a61_8 : Clause := .duty "信息化发展规划因经济和社会发展确需变更的" "" "经原批准机关批准"
theorem rule_e32593167a61_8 (f : Key → Fact) :
    evaluate check_e32593167a61_8 f = .opposed ↔ Opposed check_e32593167a61_8 f :=
  opposed_iff _ _
example : probes check_e32593167a61_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第十三条（节选）　从事电子信息产品设计、制造、软件开发的，应当按照《中华人民共和国标准化法》的有关规定组织生产和开发。
条件义务
-/
def check_e32593167a61_13 : Clause := .duty "从事电子信息产品设计、制造、软件开发的" "" "按照《中华人民共和国标准化法》的有关规定组织生产和开发"
theorem rule_e32593167a61_13 (f : Key → Fact) :
    evaluate check_e32593167a61_13 f = .opposed ↔ Opposed check_e32593167a61_13 f :=
  opposed_iff _ _
example : probes check_e32593167a61_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第十六条（节选）　信息化主管部门应当对信息工程项目的需求效益、规划布局、技术标准、网络与信息安全、信息资源共享以及其他相关内容进行审查，并出具审查意见。
并列义务
-/
def check_e32593167a61_16 : Clause := .both "信息化主管部门" "对信息工程项目的需求效益、规划布局、技术标准、网络与信息安全、信息资源共享以及其他相关内容进行审查" "出具审查意见"
theorem rule_e32593167a61_16 (f : Key → Fact) :
    evaluate check_e32593167a61_16 f = .opposed ↔ Opposed check_e32593167a61_16 f :=
  opposed_iff _ _
example : probes check_e32593167a61_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第二十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_e32593167a61_20 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_e32593167a61_20 (f : Key → Fact) :
    evaluate check_e32593167a61_20 f = .opposed ↔ Opposed check_e32593167a61_20 f :=
  opposed_iff _ _
example : probes check_e32593167a61_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第二十九条（节选）　从事信息化培训活动的，应当具备国家和省规定的条件。
条件义务
-/
def check_e32593167a61_29 : Clause := .duty "从事信息化培训活动的" "" "具备国家和省规定的条件"
theorem rule_e32593167a61_29 (f : Key → Fact) :
    evaluate check_e32593167a61_29 f = .opposed ↔ Opposed check_e32593167a61_29 f :=
  opposed_iff _ _
example : probes check_e32593167a61_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三十八条（节选）　已建成的居民住宅区没有按照规定建设体育设施的，应当予以补建。
条件义务
-/
def check_e295a5e49ce0_38 : Clause := .duty "已建成的居民住宅区没有按照规定建设体育设施的" "" "予以补建"
theorem rule_e295a5e49ce0_38 (f : Key → Fact) :
    evaluate check_e295a5e49ce0_38 f = .opposed ↔ Opposed check_e295a5e49ce0_38 f :=
  opposed_iff _ _
example : probes check_e295a5e49ce0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第四十四条（节选）　县（市、区）人民政府应当对向公众开放体育设施的中小学校提供经费保障，并为其办理有关责任保险。
并列义务
-/
def check_e295a5e49ce0_44 : Clause := .both "县（市、区）人民政府" "对向公众开放体育设施的中小学校提供经费保障" "为其办理有关责任保险"
theorem rule_e295a5e49ce0_44 (f : Key → Fact) :
    evaluate check_e295a5e49ce0_44 f = .opposed ↔ Opposed check_e295a5e49ce0_44 f :=
  opposed_iff _ _
example : probes check_e295a5e49ce0_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十二条（节选）　涉及经营性公路的，应当征求公路经营企业的意见。
条件义务
-/
def check_2dc39b38b2df_12 : Clause := .duty "涉及经营性公路的" "" "征求公路经营企业的意见"
theorem rule_2dc39b38b2df_12 (f : Key → Fact) :
    evaluate check_2dc39b38b2df_12 f = .opposed ↔ Opposed check_2dc39b38b2df_12 f :=
  opposed_iff _ _
example : probes check_2dc39b38b2df_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十四条（节选）　涉路工程建设需要占用、挖掘公路、使公路改线或者对公路、公路附属设施造成损坏的，建设单位应当按照不低于原有的技术标准予以修复、改建或者按规定给予相应补偿。
条件义务
-/
def check_2dc39b38b2df_14 : Clause := .duty "涉路工程建设需要占用、挖掘公路、使公路改线或者对公路、公路附属设施造成损坏的" "建设单位" "按照不低于原有的技术标准予以修复、改建或者按规定给予相应补偿"
theorem rule_2dc39b38b2df_14 (f : Key → Fact) :
    evaluate check_2dc39b38b2df_14 f = .opposed ↔ Opposed check_2dc39b38b2df_14 f :=
  opposed_iff _ _
example : probes check_2dc39b38b2df_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第三十二条（节选）　交通运输主管部门、公路经营企业应当收集、汇总公路交通流量、养护施工作业、公路交通阻断等与路网运行有关的信息，并通过媒体、可变情报板等形式及时播发。
并列义务
-/
def check_2dc39b38b2df_32 : Clause := .both "交通运输主管部门、公路经营企业" "收集、汇总公路交通流量、养护施工作业、公路交通阻断等与路网运行有关的信息" "通过媒体、可变情报板等形式及时播发"
theorem rule_2dc39b38b2df_32 (f : Key → Fact) :
    evaluate check_2dc39b38b2df_32 f = .opposed ↔ Opposed check_2dc39b38b2df_32 f :=
  opposed_iff _ _
example : probes check_2dc39b38b2df_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第三十三条（节选）　交通运输主管部门、公路经营企业应当加强公路服务设施建设，并保持服务设施的完好。
并列义务
-/
def check_2dc39b38b2df_33 : Clause := .both "交通运输主管部门、公路经营企业" "加强公路服务设施建设" "保持服务设施的完好"
theorem rule_2dc39b38b2df_33 (f : Key → Fact) :
    evaluate check_2dc39b38b2df_33 f = .opposed ↔ Opposed check_2dc39b38b2df_33 f :=
  opposed_iff _ _
example : probes check_2dc39b38b2df_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十一条（节选）　已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定要求的，所在地县（市、区）人民政府应当通过新建、改建、购置、置换、租赁等方式配置社区养老服务设施。
条件义务
-/
def check_04240c5e77a3_11 : Clause := .duty "已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定要求的" "所在地县（市、区）人民政府" "通过新建、改建、购置、置换、租赁等方式配置社区养老服务设施"
theorem rule_04240c5e77a3_11 (f : Key → Fact) :
    evaluate check_04240c5e77a3_11 f = .opposed ↔ Opposed check_04240c5e77a3_11 f :=
  opposed_iff _ _
example : probes check_04240c5e77a3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十三条（节选）　确需从事上述活动的，必须按照权限报经批准。
条件义务
-/
def check_09fa367ed826_23 : Clause := .duty "确需从事上述活动的" "" "按照权限报经批准"
theorem rule_09fa367ed826_23 (f : Key → Fact) :
    evaluate check_09fa367ed826_23 f = .opposed ↔ Opposed check_09fa367ed826_23 f :=
  opposed_iff _ _
example : probes check_09fa367ed826_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第九条（节选）　省农业机械化主管部门应当会同有关部门确定、公布推广的农业机械产品目录，并定期调整。
并列义务
-/
def check_cac238dd912a_9 : Clause := .both "省农业机械化主管部门" "会同有关部门确定、公布推广的农业机械产品目录" "定期调整"
theorem rule_cac238dd912a_9 (f : Key → Fact) :
    evaluate check_cac238dd912a_9 f = .opposed ↔ Opposed check_cac238dd912a_9 f :=
  opposed_iff _ _
example : probes check_cac238dd912a_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二条（节选）　食品安全法律、法规对食用农产品的市场销售、有关质量安全标准的制定、有关安全信息的公布和农业投入品已经作出规定的，应当遵守其规定。
条件义务
-/
def check_f1aa2e44d4e4_2 : Clause := .duty "食品安全法律、法规对食用农产品的市场销售、有关质量安全标准的制定、有关安全信息的公布和农业投入品已经作出规定的" "" "遵守其规定"
theorem rule_f1aa2e44d4e4_2 (f : Key → Fact) :
    evaluate check_f1aa2e44d4e4_2 f = .opposed ↔ Opposed check_f1aa2e44d4e4_2 f :=
  opposed_iff _ _
example : probes check_f1aa2e44d4e4_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十五条（节选）　乡镇人民政府、街道办事处采取快速检测方式发现农产品不符合农产品质量安全标准的，应当向所在地县（市、区）人民政府农业农村等有关部门报告。
条件义务
-/
def check_f1aa2e44d4e4_55 : Clause := .duty "乡镇人民政府、街道办事处采取快速检测方式发现农产品不符合农产品质量安全标准的" "" "向所在地县（市、区）人民政府农业农村等有关部门报告"
theorem rule_f1aa2e44d4e4_55 (f : Key → Fact) :
    evaluate check_f1aa2e44d4e4_55 f = .opposed ↔ Opposed check_f1aa2e44d4e4_55 f :=
  opposed_iff _ _
example : probes check_f1aa2e44d4e4_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_c8ff79c0c7bf_18 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_c8ff79c0c7bf_18 (f : Key → Fact) :
    evaluate check_c8ff79c0c7bf_18 f = .opposed ↔ Opposed check_c8ff79c0c7bf_18 f :=
  opposed_iff _ _
example : probes check_c8ff79c0c7bf_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第二十七条（节选）　农村居民或农村集体经济组织集中建设农村沼气项目的，县级以上人民政府应当按照国家和省的有关规定给予补贴。
条件义务
-/
def check_32692cda7987_27 : Clause := .duty "农村居民或农村集体经济组织集中建设农村沼气项目的" "县级以上人民政府" "按照国家和省的有关规定给予补贴"
theorem rule_32692cda7987_27 (f : Key → Fact) :
    evaluate check_32692cda7987_27 f = .opposed ↔ Opposed check_32692cda7987_27 f :=
  opposed_iff _ _
example : probes check_32692cda7987_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十五条（节选）　农民专业合作社的名称、住所、成员出资总额、业务范围、法定代表人姓名发生变更的，应当依法办理变更登记手续。
条件义务
-/
def check_902dd3cdc014_15 : Clause := .duty "农民专业合作社的名称、住所、成员出资总额、业务范围、法定代表人姓名发生变更的" "" "依法办理变更登记手续"
theorem rule_902dd3cdc014_15 (f : Key → Fact) :
    evaluate check_902dd3cdc014_15 f = .opposed ↔ Opposed check_902dd3cdc014_15 f :=
  opposed_iff _ _
example : probes check_902dd3cdc014_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十二条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_25adf47f94ad_22 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_25adf47f94ad_22 (f : Key → Fact) :
    evaluate check_25adf47f94ad_22 f = .opposed ↔ Opposed check_25adf47f94ad_22 f :=
  opposed_iff _ _
example : probes check_25adf47f94ad_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十五条（节选）　向无规定动物疫病区输入易感动物、动物产品的，应当在调入前依法向所在地县级动物检疫机构申报检疫。
条件义务
-/
def check_25adf47f94ad_35 : Clause := .duty "向无规定动物疫病区输入易感动物、动物产品的" "" "在调入前依法向所在地县级动物检疫机构申报检疫"
theorem rule_25adf47f94ad_35 (f : Key → Fact) :
    evaluate check_25adf47f94ad_35 f = .opposed ↔ Opposed check_25adf47f94ad_35 f :=
  opposed_iff _ _
example : probes check_25adf47f94ad_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十六条（节选）　未经检验、检疫或者经检验、检疫不合格的，不得出厂（场）。
条件禁止
-/
def check_25adf47f94ad_36 : Clause := .ban "未经检验、检疫或者经检验、检疫不合格的" "" "出厂（场）"
theorem rule_25adf47f94ad_36 (f : Key → Fact) :
    evaluate check_25adf47f94ad_36 f = .opposed ↔ Opposed check_25adf47f94ad_36 f :=
  opposed_iff _ _
example : probes check_25adf47f94ad_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第十三条（节选）　经调解达成协议的，应当制作调解协议书。
条件义务
-/
def check_ad20becafe1b_13 : Clause := .duty "经调解达成协议的" "" "制作调解协议书"
theorem rule_ad20becafe1b_13 (f : Key → Fact) :
    evaluate check_ad20becafe1b_13 f = .opposed ↔ Opposed check_ad20becafe1b_13 f :=
  opposed_iff _ _
example : probes check_ad20becafe1b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十条（节选）　劳动者与原用人单位有竞业限制约定的，应当向用人单位如实说明。
条件义务
-/
def check_7912c8cb29ce_10 : Clause := .duty "劳动者与原用人单位有竞业限制约定的" "" "向用人单位如实说明"
theorem rule_7912c8cb29ce_10 (f : Key → Fact) :
    evaluate check_7912c8cb29ce_10 f = .opposed ↔ Opposed check_7912c8cb29ce_10 f :=
  opposed_iff _ _
example : probes check_7912c8cb29ce_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十四条（节选）　被询问人或者被检查单位的有关人员拒绝签名或者盖章的，应当注明拒绝事由。
条件义务
-/
def check_87fc29f19990_14 : Clause := .duty "被询问人或者被检查单位的有关人员拒绝签名或者盖章的" "" "注明拒绝事由"
theorem rule_87fc29f19990_14 (f : Key → Fact) :
    evaluate check_87fc29f19990_14 f = .opposed ↔ Opposed check_87fc29f19990_14 f :=
  opposed_iff _ _
example : probes check_87fc29f19990_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十条（节选）　华侨因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境的，公安机关出入境管理机构应当根据有关规定及时办理出境手续。
条件义务
-/
def check_bd37acf5fbc1_10 : Clause := .duty "华侨因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境的" "公安机关出入境管理机构" "根据有关规定及时办理出境手续"
theorem rule_bd37acf5fbc1_10 (f : Key → Fact) :
    evaluate check_bd37acf5fbc1_10 f = .opposed ↔ Opposed check_bd37acf5fbc1_10 f :=
  opposed_iff _ _
example : probes check_bd37acf5fbc1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十七条（节选）　华侨捐赠公益事业工程项目的，受赠单位应当将工程建设、建设资金的使用和工程质量验收情况向捐赠人或者其指定的代理人通报。
条件义务
-/
def check_bd37acf5fbc1_17 : Clause := .duty "华侨捐赠公益事业工程项目的" "受赠单位" "将工程建设、建设资金的使用和工程质量验收情况向捐赠人或者其指定的代理人通报"
theorem rule_bd37acf5fbc1_17 (f : Key → Fact) :
    evaluate check_bd37acf5fbc1_17 f = .opposed ↔ Opposed check_bd37acf5fbc1_17 f :=
  opposed_iff _ _
example : probes check_bd37acf5fbc1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第八条（节选）　省人民政府生态环境主管部门应当在河流入湖口和跨县（市、区）界断面设立水质监测装置，并组织定期监测。
并列义务
-/
def check_00050e7e710a_8 : Clause := .both "省人民政府生态环境主管部门" "在河流入湖口和跨县（市、区）界断面设立水质监测装置" "组织定期监测"
theorem rule_00050e7e710a_8 (f : Key → Fact) :
    evaluate check_00050e7e710a_8 f = .opposed ↔ Opposed check_00050e7e710a_8 f :=
  opposed_iff _ _
example : probes check_00050e7e710a_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十四条（节选）　南水北调工程受水区县级以上人民政府应当加强对地下水压采方案和年度计划实施的组织、协调和监督，并将实施情况纳入区域最严格水资源管理制度考核范围。
并列义务
-/
def check_fc34e37477a7_34 : Clause := .both "南水北调工程受水区县级以上人民政府" "加强对地下水压采方案和年度计划实施的组织、协调和监督" "将实施情况纳入区域最严格水资源管理制度考核范围"
theorem rule_fc34e37477a7_34 (f : Key → Fact) :
    evaluate check_fc34e37477a7_34 f = .opposed ↔ Opposed check_fc34e37477a7_34 f :=
  opposed_iff _ _
example : probes check_fc34e37477a7_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十条（节选）　环境保护部门应当按照职责组织对南水北调工程调水水质情况进行监测，并定期向社会发布水质信息。
并列义务
-/
def check_fc34e37477a7_40 : Clause := .both "环境保护部门" "按照职责组织对南水北调工程调水水质情况进行监测" "定期向社会发布水质信息"
theorem rule_fc34e37477a7_40 (f : Key → Fact) :
    evaluate check_fc34e37477a7_40 f = .opposed ↔ Opposed check_fc34e37477a7_40 f :=
  opposed_iff _ _
example : probes check_fc34e37477a7_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第十七条（节选）　经批准为历史文化名城、名镇、名村的，应当保持其标准名称的相对稳定。
条件义务
-/
def check_0e7762a63ea7_17 : Clause := .duty "经批准为历史文化名城、名镇、名村的" "" "保持其标准名称的相对稳定"
theorem rule_0e7762a63ea7_17 (f : Key → Fact) :
    evaluate check_0e7762a63ea7_17 f = .opposed ↔ Opposed check_0e7762a63ea7_17 f :=
  opposed_iff _ _
example : probes check_0e7762a63ea7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第七条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_1e09e07284c3_7 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_1e09e07284c3_7 (f : Key → Fact) :
    evaluate check_1e09e07284c3_7 f = .opposed ↔ Opposed check_1e09e07284c3_7 f :=
  opposed_iff _ _
example : probes check_1e09e07284c3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十三条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_1e09e07284c3_33 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_1e09e07284c3_33 (f : Key → Fact) :
    evaluate check_1e09e07284c3_33 f = .opposed ↔ Opposed check_1e09e07284c3_33 f :=
  opposed_iff _ _
example : probes check_1e09e07284c3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第五条（节选）　未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_056e36bc6b07_5 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_056e36bc6b07_5 (f : Key → Fact) :
    evaluate check_056e36bc6b07_5 f = .opposed ↔ Opposed check_056e36bc6b07_5 f :=
  opposed_iff _ _
example : probes check_056e36bc6b07_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十一条（节选）　选择外部供餐单位的，应当将反食品浪费作为引进、评价餐饮服务的重要指标。
条件义务
-/
def check_8eb69f845e54_11 : Clause := .duty "选择外部供餐单位的" "" "将反食品浪费作为引进、评价餐饮服务的重要指标"
theorem rule_8eb69f845e54_11 (f : Key → Fact) :
    evaluate check_8eb69f845e54_11 f = .opposed ↔ Opposed check_8eb69f845e54_11 f :=
  opposed_iff _ _
example : probes check_8eb69f845e54_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十条（节选）　未经验收或者验收不合格的，不得对外开放。
条件禁止
-/
def check_f9bad2dc8c42_10 : Clause := .ban "未经验收或者验收不合格的" "" "对外开放"
theorem rule_f9bad2dc8c42_10 (f : Key → Fact) :
    evaluate check_f9bad2dc8c42_10 f = .opposed ↔ Opposed check_f9bad2dc8c42_10 f :=
  opposed_iff _ _
example : probes check_f9bad2dc8c42_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二十三条（节选）　货物发生残损、短缺或者全票灭失的，货运部门应当出具商务记录。
条件义务
-/
def check_f9bad2dc8c42_23 : Clause := .duty "货物发生残损、短缺或者全票灭失的" "货运部门" "出具商务记录"
theorem rule_f9bad2dc8c42_23 (f : Key → Fact) :
    evaluate check_f9bad2dc8c42_23 f = .opposed ↔ Opposed check_f9bad2dc8c42_23 f :=
  opposed_iff _ _
example : probes check_f9bad2dc8c42_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第十三条（节选）　涉及两个以上有关专门委员会或者常务委员会工作机构职责范围的，备案审查工作机构应当同时分送。
条件义务
-/
def check_3e603cd6703c_13 : Clause := .duty "涉及两个以上有关专门委员会或者常务委员会工作机构职责范围的" "备案审查工作机构" "同时分送"
theorem rule_3e603cd6703c_13 (f : Key → Fact) :
    evaluate check_3e603cd6703c_13 f = .opposed ↔ Opposed check_3e603cd6703c_13 f :=
  opposed_iff _ _
example : probes check_3e603cd6703c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十九条（节选）　规范性文件明显违反法律、法规规定的，应当立即停止执行或者立即停止执行其中明显违反法律、法规的规定。
条件义务
-/
def check_3e603cd6703c_29 : Clause := .duty "规范性文件明显违反法律、法规规定的" "" "立即停止执行或者立即停止执行其中明显违反法律、法规的规定"
theorem rule_3e603cd6703c_29 (f : Key → Fact) :
    evaluate check_3e603cd6703c_29 f = .opposed ↔ Opposed check_3e603cd6703c_29 f :=
  opposed_iff _ _
example : probes check_3e603cd6703c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第六条（节选）　未取得商品房预售许可证明的，不得进行商品房预售。
条件禁止
-/
def check_7ee3cbba4920_6 : Clause := .ban "未取得商品房预售许可证明的" "" "进行商品房预售"
theorem rule_7ee3cbba4920_6 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_6 f = .opposed ↔ Opposed check_7ee3cbba4920_6 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十六条（节选）　采取代销方式销售商品房的，房地产开发企业应当与商品房承销机构订立书面代销合同。
条件义务
-/
def check_7ee3cbba4920_16 : Clause := .duty "采取代销方式销售商品房的" "房地产开发企业" "与商品房承销机构订立书面代销合同"
theorem rule_7ee3cbba4920_16 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_16 f = .opposed ↔ Opposed check_7ee3cbba4920_16 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十二条（节选）　当事人违反的，应当依法承担违约责任。
条件义务
-/
def check_7ee3cbba4920_22 : Clause := .duty "当事人违反的" "" "依法承担违约责任"
theorem rule_7ee3cbba4920_22 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_22 f = .opposed ↔ Opposed check_7ee3cbba4920_22 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十三条（节选）　按照建筑面积计价的，当事人应当在合同中载明合同约定面积与交付使用面积发生误差的处理方式。
条件义务
-/
def check_7ee3cbba4920_33 : Clause := .duty "按照建筑面积计价的" "当事人" "在合同中载明合同约定面积与交付使用面积发生误差的处理方式"
theorem rule_7ee3cbba4920_33 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_33 f = .opposed ↔ Opposed check_7ee3cbba4920_33 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十七条（节选）　房地产开发企业交付的商品房质量有瑕疵的，应当及时予以维修。
条件义务
-/
def check_7ee3cbba4920_37 : Clause := .duty "房地产开发企业交付的商品房质量有瑕疵的" "" "及时予以维修"
theorem rule_7ee3cbba4920_37 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_37 f = .opposed ↔ Opposed check_7ee3cbba4920_37 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三条（节选）　征收个人住宅的，应当保障被征收人的居住条件。
条件义务
-/
def check_344b89e5164a_3 : Clause := .duty "征收个人住宅的" "" "保障被征收人的居住条件"
theorem rule_344b89e5164a_3 (f : Key → Fact) :
    evaluate check_344b89e5164a_3 f = .opposed ↔ Opposed check_344b89e5164a_3 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第十五条（节选）　房屋征收决定涉及被征收人数量较多的，应当经政府常务会议讨论。
条件义务
-/
def check_344b89e5164a_15 : Clause := .duty "房屋征收决定涉及被征收人数量较多的" "" "经政府常务会议讨论"
theorem rule_344b89e5164a_15 (f : Key → Fact) :
    evaluate check_344b89e5164a_15 f = .opposed ↔ Opposed check_344b89e5164a_15 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十一条（节选）　被征收人选择房屋产权调换的，作出房屋征收决定的人民政府应当以所提供的产权调换房屋与被征收人的房屋进行产权调换。
条件义务
-/
def check_344b89e5164a_21 : Clause := .duty "被征收人选择房屋产权调换的" "作出房屋征收决定的人民政府" "以所提供的产权调换房屋与被征收人的房屋进行产权调换"
theorem rule_344b89e5164a_21 (f : Key → Fact) :
    evaluate check_344b89e5164a_21 f = .opposed ↔ Opposed check_344b89e5164a_21 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十七条（节选）　因征收房屋造成搬迁的，房屋征收部门应当向被征收人支付搬迁费。
条件义务
-/
def check_344b89e5164a_27 : Clause := .duty "因征收房屋造成搬迁的" "房屋征收部门" "向被征收人支付搬迁费"
theorem rule_344b89e5164a_27 (f : Key → Fact) :
    evaluate check_344b89e5164a_27 f = .opposed ↔ Opposed check_344b89e5164a_27 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十九条（节选）　因征收非住宅房屋给被征收人造成停产停业损失的，房屋征收部门应当向被征收人支付停产停业损失补偿费。
条件义务
-/
def check_344b89e5164a_29 : Clause := .duty "因征收非住宅房屋给被征收人造成停产停业损失的" "房屋征收部门" "向被征收人支付停产停业损失补偿费"
theorem rule_344b89e5164a_29 (f : Key → Fact) :
    evaluate check_344b89e5164a_29 f = .opposed ↔ Opposed check_344b89e5164a_29 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十六条（节选）　占地单位应当按规定向被占用林地的国有林场支付林地补偿费、林木及其他地上附着物补偿费和安置补助费，并向省林业行政主管部门交纳森林植被恢复费。
并列义务
-/
def check_da28f18c756f_26 : Clause := .both "占地单位" "按规定向被占用林地的国有林场支付林地补偿费、林木及其他地上附着物补偿费和安置补助费" "向省林业行政主管部门交纳森林植被恢复费"
theorem rule_da28f18c756f_26 (f : Key → Fact) :
    evaluate check_da28f18c756f_26 f = .opposed ↔ Opposed check_da28f18c756f_26 f :=
  opposed_iff _ _
example : probes check_da28f18c756f_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十三条（节选）　因国家政策变动、重点基础设施建设、自然灾害等原因确需修改、调整的，应当按照原编制程序办理。
条件义务
-/
def check_e93f5c3223c4_13 : Clause := .duty "因国家政策变动、重点基础设施建设、自然灾害等原因确需修改、调整的" "" "按照原编制程序办理"
theorem rule_e93f5c3223c4_13 (f : Key → Fact) :
    evaluate check_e93f5c3223c4_13 f = .opposed ↔ Opposed check_e93f5c3223c4_13 f :=
  opposed_iff _ _
example : probes check_e93f5c3223c4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十八条（节选）　因自然灾害等不可抗力因素确需变更的，应当按照原审批程序报经批准。
条件义务
-/
def check_e93f5c3223c4_18 : Clause := .duty "因自然灾害等不可抗力因素确需变更的" "" "按照原审批程序报经批准"
theorem rule_e93f5c3223c4_18 (f : Key → Fact) :
    evaluate check_e93f5c3223c4_18 f = .opposed ↔ Opposed check_e93f5c3223c4_18 f :=
  opposed_iff _ _
example : probes check_e93f5c3223c4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十二条（节选）　未经耕地质量等级评定或者经评定耕地质量等级未达到项目设计质量等级的，不得进行土地整治项目竣工验收。
条件禁止
-/
def check_e93f5c3223c4_22 : Clause := .ban "未经耕地质量等级评定或者经评定耕地质量等级未达到项目设计质量等级的" "" "进行土地整治项目竣工验收"
theorem rule_e93f5c3223c4_22 (f : Key → Fact) :
    evaluate check_e93f5c3223c4_22 f = .opposed ↔ Opposed check_e93f5c3223c4_22 f :=
  opposed_iff _ _
example : probes check_e93f5c3223c4_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三十八条（节选）　跨设区的市进行指标有偿调剂使用的，应当在省土地指标交易平台公开进行。
条件义务
-/
def check_e93f5c3223c4_38 : Clause := .duty "跨设区的市进行指标有偿调剂使用的" "" "在省土地指标交易平台公开进行"
theorem rule_e93f5c3223c4_38 (f : Key → Fact) :
    evaluate check_e93f5c3223c4_38 f = .opposed ↔ Opposed check_e93f5c3223c4_38 f :=
  opposed_iff _ _
example : probes check_e93f5c3223c4_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十六条（节选）　转运的污染土壤属于危险废物的，应当依照相关法律法规和标准的要求进行处置。
条件义务
-/
def check_3bab600ae07f_36 : Clause := .duty "转运的污染土壤属于危险废物的" "" "依照相关法律法规和标准的要求进行处置"
theorem rule_3bab600ae07f_36 (f : Key → Fact) :
    evaluate check_3bab600ae07f_36 f = .opposed ↔ Opposed check_3bab600ae07f_36 f :=
  opposed_iff _ _
example : probes check_3bab600ae07f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十四条（节选）　发现污染扩散的，应当立即采取阻隔、阻断等风险管控措施或者开展修复。
条件义务
-/
def check_3bab600ae07f_54 : Clause := .duty "发现污染扩散的" "" "立即采取阻隔、阻断等风险管控措施或者开展修复"
theorem rule_3bab600ae07f_54 (f : Key → Fact) :
    evaluate check_3bab600ae07f_54 f = .opposed ↔ Opposed check_3bab600ae07f_54 f :=
  opposed_iff _ _
example : probes check_3bab600ae07f_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0a3ad8d73c99_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_0a3ad8d73c99_35 (f : Key → Fact) :
    evaluate check_0a3ad8d73c99_35 f = .opposed ↔ Opposed check_0a3ad8d73c99_35 f :=
  opposed_iff _ _
example : probes check_0a3ad8d73c99_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十三条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_0a3ad8d73c99_43 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_0a3ad8d73c99_43 (f : Key → Fact) :
    evaluate check_0a3ad8d73c99_43 f = .opposed ↔ Opposed check_0a3ad8d73c99_43 f :=
  opposed_iff _ _
example : probes check_0a3ad8d73c99_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十五条（节选）　举行听证会的，听证机构应当公告听证会的时间、地点、听证内容以及陈述人报名方法等有关事项。
条件义务
-/
def check_0a3ad8d73c99_45 : Clause := .duty "举行听证会的" "听证机构" "公告听证会的时间、地点、听证内容以及陈述人报名方法等有关事项"
theorem rule_0a3ad8d73c99_45 (f : Key → Fact) :
    evaluate check_0a3ad8d73c99_45 f = .opposed ↔ Opposed check_0a3ad8d73c99_45 f :=
  opposed_iff _ _
example : probes check_0a3ad8d73c99_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_0a3ad8d73c99_87 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_0a3ad8d73c99_87 (f : Key → Fact) :
    evaluate check_0a3ad8d73c99_87 f = .opposed ↔ Opposed check_0a3ad8d73c99_87 f :=
  opposed_iff _ _
example : probes check_0a3ad8d73c99_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第二十一条（节选）　确需提前拆除的，应当报上一级人民政府地震行政主管部门批准。
条件义务
-/
def check_ea48909bb21a_21 : Clause := .duty "确需提前拆除的" "" "报上一级人民政府地震行政主管部门批准"
theorem rule_ea48909bb21a_21 (f : Key → Fact) :
    evaluate check_ea48909bb21a_21 f = .opposed ↔ Opposed check_ea48909bb21a_21 f :=
  opposed_iff _ _
example : probes check_ea48909bb21a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十四条（节选）　对未按照规划条件签订国有土地使用权出让合同的，不得核发建设用地规划许可证。
条件禁止
-/
def check_7633544400d9_44 : Clause := .ban "对未按照规划条件签订国有土地使用权出让合同的" "" "核发建设用地规划许可证"
theorem rule_7633544400d9_44 (f : Key → Fact) :
    evaluate check_7633544400d9_44 f = .opposed ↔ Opposed check_7633544400d9_44 f :=
  opposed_iff _ _
example : probes check_7633544400d9_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十七条（节选）　变更内容不符合控制性详细规划的，不得批准。
条件禁止
-/
def check_7633544400d9_47 : Clause := .ban "变更内容不符合控制性详细规划的" "" "批准"
theorem rule_7633544400d9_47 (f : Key → Fact) :
    evaluate check_7633544400d9_47 f = .opposed ↔ Opposed check_7633544400d9_47 f :=
  opposed_iff _ _
example : probes check_7633544400d9_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十五条（节选）　因撤销行政许可给当事人合法权益造成损失的，应当依法给予赔偿。
条件义务
-/
def check_7633544400d9_65 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "" "依法给予赔偿"
theorem rule_7633544400d9_65 (f : Key → Fact) :
    evaluate check_7633544400d9_65 f = .opposed ↔ Opposed check_7633544400d9_65 f :=
  opposed_iff _ _
example : probes check_7633544400d9_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十二条（节选）　检查井、箱盖及城市道路附属设施出现破损、移位或者丢失的，设置或者养护单位应当及时修复、正位或者补缺。
条件义务
-/
def check_64e2ab4459f9_22 : Clause := .duty "检查井、箱盖及城市道路附属设施出现破损、移位或者丢失的" "设置或者养护单位" "及时修复、正位或者补缺"
theorem rule_64e2ab4459f9_22 (f : Key → Fact) :
    evaluate check_64e2ab4459f9_22 f = .opposed ↔ Opposed check_64e2ab4459f9_22 f :=
  opposed_iff _ _
example : probes check_64e2ab4459f9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十二条（节选）　举报线索经查证属实的，生态环境主管部门和其他负有监督管理职责的部门应当按照有关规定对举报人给予奖励。
条件义务
-/
def check_3a96df763123_22 : Clause := .duty "举报线索经查证属实的" "生态环境主管部门和其他负有监督管理职责的部门" "按照有关规定对举报人给予奖励"
theorem rule_3a96df763123_22 (f : Key → Fact) :
    evaluate check_3a96df763123_22 f = .opposed ↔ Opposed check_3a96df763123_22 f :=
  opposed_iff _ _
example : probes check_3a96df763123_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十九条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_4a21d4f72ac0_19 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_4a21d4f72ac0_19 (f : Key → Fact) :
    evaluate check_4a21d4f72ac0_19 f = .opposed ↔ Opposed check_4a21d4f72ac0_19 f :=
  opposed_iff _ _
example : probes check_4a21d4f72ac0_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第二十二条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_4a21d4f72ac0_22 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_4a21d4f72ac0_22 (f : Key → Fact) :
    evaluate check_4a21d4f72ac0_22 f = .opposed ↔ Opposed check_4a21d4f72ac0_22 f :=
  opposed_iff _ _
example : probes check_4a21d4f72ac0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十一条（节选）　父亲死亡、无监护能力或者有其他情形不能担任未成年子女的监护人的，母亲的监护权任何组织和个人不得干涉。
条件禁止
-/
def check_4a21d4f72ac0_51 : Clause := .ban "父亲死亡、无监护能力或者有其他情形不能担任未成年子女的监护人的" "母亲的监护权任何组织和个人" "干涉"
theorem rule_4a21d4f72ac0_51 (f : Key → Fact) :
    evaluate check_4a21d4f72ac0_51 f = .opposed ↔ Opposed check_4a21d4f72ac0_51 f :=
  opposed_iff _ _
example : probes check_4a21d4f72ac0_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十六条（节选）　幼儿园变更审批、登记事项或者终止的，应当向原审批、登记管理机关申请办理变更或者注销手续。
条件义务
-/
def check_1aa457435d95_26 : Clause := .duty "幼儿园变更审批、登记事项或者终止的" "" "向原审批、登记管理机关申请办理变更或者注销手续"
theorem rule_1aa457435d95_26 (f : Key → Fact) :
    evaluate check_1aa457435d95_26 f = .opposed ↔ Opposed check_1aa457435d95_26 f :=
  opposed_iff _ _
example : probes check_1aa457435d95_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十七条（节选）　县（市、区）人民政府教育行政部门应当按照有关规定组织认定普惠性民办幼儿园，并向社会公布。
并列义务
-/
def check_1aa457435d95_27 : Clause := .both "县（市、区）人民政府教育行政部门" "按照有关规定组织认定普惠性民办幼儿园" "向社会公布"
theorem rule_1aa457435d95_27 (f : Key → Fact) :
    evaluate check_1aa457435d95_27 f = .opposed ↔ Opposed check_1aa457435d95_27 f :=
  opposed_iff _ _
example : probes check_1aa457435d95_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十四条（节选）　幼儿园接收有困难的，所在地县（市、区）人民政府教育行政部门应当按照就近原则统筹协调安排入园。
条件义务
-/
def check_1aa457435d95_34 : Clause := .duty "幼儿园接收有困难的" "所在地县（市、区）人民政府教育行政部门" "按照就近原则统筹协调安排入园"
theorem rule_1aa457435d95_34 (f : Key → Fact) :
    evaluate check_1aa457435d95_34 f = .opposed ↔ Opposed check_1aa457435d95_34 f :=
  opposed_iff _ _
example : probes check_1aa457435d95_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第十六条（节选）　学校应当每学年至少举办一次综合性运动会，并经常开展以班级、团体为单位的体育竞赛。
并列义务
-/
def check_a63d5fe1ef8c_16 : Clause := .both "学校" "每学年至少举办一次综合性运动会" "经常开展以班级、团体为单位的体育竞赛"
theorem rule_a63d5fe1ef8c_16 (f : Key → Fact) :
    evaluate check_a63d5fe1ef8c_16 f = .opposed ↔ Opposed check_a63d5fe1ef8c_16 f :=
  opposed_iff _ _
example : probes check_a63d5fe1ef8c_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第二十九条（节选）　学校食堂委托经营的，应当将食品安全、膳食营养作为合同的必要条款。
条件义务
-/
def check_a63d5fe1ef8c_29 : Clause := .duty "学校食堂委托经营的" "" "将食品安全、膳食营养作为合同的必要条款"
theorem rule_a63d5fe1ef8c_29 (f : Key → Fact) :
    evaluate check_a63d5fe1ef8c_29 f = .opposed ↔ Opposed check_a63d5fe1ef8c_29 f :=
  opposed_iff _ _
example : probes check_a63d5fe1ef8c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第九条（节选）　需要实行统一监督检查、定期监督检查和日常监督检查的，必须按照国家和省质量技术监督部门批准的计划实行。
条件义务
-/
def check_cc2341f87d88_9 : Clause := .duty "需要实行统一监督检查、定期监督检查和日常监督检查的" "" "按照国家和省质量技术监督部门批准的计划实行"
theorem rule_cc2341f87d88_9 (f : Key → Fact) :
    evaluate check_cc2341f87d88_9 f = .opposed ↔ Opposed check_cc2341f87d88_9 f :=
  opposed_iff _ _
example : probes check_cc2341f87d88_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十一条（节选）　裸装食品和其他难以在每一产品上附加合格证明的，应当有批量检验合格证明。
条件义务
-/
def check_cc2341f87d88_21 : Clause := .duty "裸装食品和其他难以在每一产品上附加合格证明的" "" "有批量检验合格证明"
theorem rule_cc2341f87d88_21 (f : Key → Fact) :
    evaluate check_cc2341f87d88_21 f = .opposed ↔ Opposed check_cc2341f87d88_21 f :=
  opposed_iff _ _
example : probes check_cc2341f87d88_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十一条（节选）　执行机关应当及时核实代表身份的真实性，并依法办理。
并列义务
-/
def check_23bea56af515_41 : Clause := .both "执行机关" "及时核实代表身份的真实性" "依法办理"
theorem rule_23bea56af515_41 (f : Key → Fact) :
    evaluate check_23bea56af515_41 f = .opposed ↔ Opposed check_23bea56af515_41 f :=
  opposed_iff _ _
example : probes check_23bea56af515_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第七条（节选）　农村集体经济组织成员自愿放弃农村土地承包经营权的，应当向发包方提交由本人签名的书面声明。
条件义务
-/
def check_8d42223c7d3d_7 : Clause := .duty "农村集体经济组织成员自愿放弃农村土地承包经营权的" "" "向发包方提交由本人签名的书面声明"
theorem rule_8d42223c7d3d_7 (f : Key → Fact) :
    evaluate check_8d42223c7d3d_7 f = .opposed ↔ Opposed check_8d42223c7d3d_7 f :=
  opposed_iff _ _
example : probes check_8d42223c7d3d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十一条（节选）　国家征收已承包的土地的，应当制定公平、合理的补偿安置方案。
条件义务
-/
def check_8d42223c7d3d_21 : Clause := .duty "国家征收已承包的土地的" "" "制定公平、合理的补偿安置方案"
theorem rule_8d42223c7d3d_21 (f : Key → Fact) :
    evaluate check_8d42223c7d3d_21 f = .opposed ↔ Opposed check_8d42223c7d3d_21 f :=
  opposed_iff _ _
example : probes check_8d42223c7d3d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十二条（节选）　所占耕地不符合国土空间规划和土地利用年度计划的，有关部门不得办理农用地转用审批手续。
条件禁止
-/
def check_8d42223c7d3d_22 : Clause := .ban "所占耕地不符合国土空间规划和土地利用年度计划的" "有关部门" "办理农用地转用审批手续"
theorem rule_8d42223c7d3d_22 (f : Key → Fact) :
    evaluate check_8d42223c7d3d_22 f = .opposed ↔ Opposed check_8d42223c7d3d_22 f :=
  opposed_iff _ _
example : probes check_8d42223c7d3d_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第七条（节选）　依法改变土地权属和用途的，必须办理土地变更登记手续。
条件义务
-/
def check_feb9c044a4c4_7 : Clause := .duty "依法改变土地权属和用途的" "" "办理土地变更登记手续"
theorem rule_feb9c044a4c4_7 (f : Key → Fact) :
    evaluate check_feb9c044a4c4_7 f = .opposed ↔ Opposed check_feb9c044a4c4_7 f :=
  opposed_iff _ _
example : probes check_feb9c044a4c4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十条（节选）　原使用单位需要搬迁的，建设单位应当负责搬迁。
条件义务
-/
def check_feb9c044a4c4_30 : Clause := .duty "原使用单位需要搬迁的" "建设单位" "负责搬迁"
theorem rule_feb9c044a4c4_30 (f : Key → Fact) :
    evaluate check_feb9c044a4c4_30 f = .opposed ↔ Opposed check_feb9c044a4c4_30 f :=
  opposed_iff _ _
example : probes check_feb9c044a4c4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第八条（节选）　居民之间有近亲属关系的，不得同时担任居民委员会成员。
条件禁止
-/
def check_4af06e34dada_8 : Clause := .ban "居民之间有近亲属关系的" "" "同时担任居民委员会成员"
theorem rule_4af06e34dada_8 (f : Key → Fact) :
    evaluate check_4af06e34dada_8 f = .opposed ↔ Opposed check_4af06e34dada_8 f :=
  opposed_iff _ _
example : probes check_4af06e34dada_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第十四条（节选）　居民之间有近亲属关系的，不得同时担任居民选举委员会成员。
条件禁止
-/
def check_4af06e34dada_14 : Clause := .ban "居民之间有近亲属关系的" "" "同时担任居民选举委员会成员"
theorem rule_4af06e34dada_14 (f : Key → Fact) :
    evaluate check_4af06e34dada_14 f = .opposed ↔ Opposed check_4af06e34dada_14 f :=
  opposed_iff _ _
example : probes check_4af06e34dada_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第三十四条（节选）　居务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的，应当向街道办事处、乡镇人民政府或者县（市、区）人民政府和监察机关反映。
条件义务
-/
def check_4af06e34dada_34 : Clause := .duty "居务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的" "" "向街道办事处、乡镇人民政府或者县（市、区）人民政府和监察机关反映"
theorem rule_4af06e34dada_34 (f : Key → Fact) :
    evaluate check_4af06e34dada_34 f = .opposed ↔ Opposed check_4af06e34dada_34 f :=
  opposed_iff _ _
example : probes check_4af06e34dada_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第四十一条（节选）　县（市、区）人民政府或者街道办事处、乡镇人民政府需要居民委员会协助开展工作的，应当提供必要的经费和条件。
条件义务
-/
def check_4af06e34dada_41 : Clause := .duty "县（市、区）人民政府或者街道办事处、乡镇人民政府需要居民委员会协助开展工作的" "" "提供必要的经费和条件"
theorem rule_4af06e34dada_41 (f : Key → Fact) :
    evaluate check_4af06e34dada_41 f = .opposed ↔ Opposed check_4af06e34dada_41 f :=
  opposed_iff _ _
example : probes check_4af06e34dada_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十三条（节选）　涉及女职工权益保护事项的，应当有女职工代表参加。
条件义务
-/
def check_b99f33e7e036_23 : Clause := .duty "涉及女职工权益保护事项的" "" "有女职工代表参加"
theorem rule_b99f33e7e036_23 (f : Key → Fact) :
    evaluate check_b99f33e7e036_23 f = .opposed ↔ Opposed check_b99f33e7e036_23 f :=
  opposed_iff _ _
example : probes check_b99f33e7e036_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第八条（节选）　村民之间有近亲属关系的，不得同时担任村民委员会成员。
条件禁止
-/
def check_6b19ac689f38_8 : Clause := .ban "村民之间有近亲属关系的" "" "同时担任村民委员会成员"
theorem rule_6b19ac689f38_8 (f : Key → Fact) :
    evaluate check_6b19ac689f38_8 f = .opposed ↔ Opposed check_6b19ac689f38_8 f :=
  opposed_iff _ _
example : probes check_6b19ac689f38_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第十四条（节选）　村民之间有近亲属关系的，不得同时担任村民选举委员会成员。
条件禁止
-/
def check_6b19ac689f38_14 : Clause := .ban "村民之间有近亲属关系的" "" "同时担任村民选举委员会成员"
theorem rule_6b19ac689f38_14 (f : Key → Fact) :
    evaluate check_6b19ac689f38_14 f = .opposed ↔ Opposed check_6b19ac689f38_14 f :=
  opposed_iff _ _
example : probes check_6b19ac689f38_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第四十六条（节选）　村务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的，应当向乡镇人民政府、街道办事处或者县（市、区）人民政府和监察机关反映。
条件义务
-/
def check_6b19ac689f38_46 : Clause := .duty "村务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的" "" "向乡镇人民政府、街道办事处或者县（市、区）人民政府和监察机关反映"
theorem rule_6b19ac689f38_46 (f : Key → Fact) :
    evaluate check_6b19ac689f38_46 f = .opposed ↔ Opposed check_6b19ac689f38_46 f :=
  opposed_iff _ _
example : probes check_6b19ac689f38_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十二条（节选）　县（市、区）人民政府或者乡镇人民政府、街道办事处需要村民委员会协助开展工作的，应当提供必要的经费和条件。
条件义务
-/
def check_6b19ac689f38_52 : Clause := .duty "县（市、区）人民政府或者乡镇人民政府、街道办事处需要村民委员会协助开展工作的" "" "提供必要的经费和条件"
theorem rule_6b19ac689f38_52 (f : Key → Fact) :
    evaluate check_6b19ac689f38_52 f = .opposed ↔ Opposed check_6b19ac689f38_52 f :=
  opposed_iff _ _
example : probes check_6b19ac689f38_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第二十八条（节选）　普通教育机构必须接收具有接受普通教育能力的残疾儿童、少年随班就读，并为其学习、生活、康复提供帮助。
并列义务
-/
def check_e6aa27b1e2a6_28 : Clause := .both "普通教育机构" "接收具有接受普通教育能力的残疾儿童、少年随班就读" "为其学习、生活、康复提供帮助"
theorem rule_e6aa27b1e2a6_28 (f : Key → Fact) :
    evaluate check_e6aa27b1e2a6_28 f = .opposed ↔ Opposed check_e6aa27b1e2a6_28 f :=
  opposed_iff _ _
example : probes check_e6aa27b1e2a6_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十一条（节选）　企业事业单位发生合并、分立、转制等情形的，承继其权利义务的单位应当依法为残疾职工缴纳社会保险费和住房公积金。
条件义务
-/
def check_e6aa27b1e2a6_41 : Clause := .duty "企业事业单位发生合并、分立、转制等情形的" "承继其权利义务的单位" "依法为残疾职工缴纳社会保险费和住房公积金"
theorem rule_e6aa27b1e2a6_41 (f : Key → Fact) :
    evaluate check_e6aa27b1e2a6_41 f = .opposed ↔ Opposed check_e6aa27b1e2a6_41 f :=
  opposed_iff _ _
example : probes check_e6aa27b1e2a6_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第十七条（节选）　进口、出口水产苗种、亲体的，应当按照国家规定办理审批手续。
条件义务
-/
def check_18009cbf8e22_17 : Clause := .duty "进口、出口水产苗种、亲体的" "" "按照国家规定办理审批手续"
theorem rule_18009cbf8e22_17 (f : Key → Fact) :
    evaluate check_18009cbf8e22_17 f = .opposed ↔ Opposed check_18009cbf8e22_17 f :=
  opposed_iff _ _
example : probes check_18009cbf8e22_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十四条（节选）　未取得安全生产许可证的，不得从事煤炭生产。
条件禁止
-/
def check_f44f060c38a5_14 : Clause := .ban "未取得安全生产许可证的" "" "从事煤炭生产"
theorem rule_f44f060c38a5_14 (f : Key → Fact) :
    evaluate check_f44f060c38a5_14 f = .opposed ↔ Opposed check_f44f060c38a5_14 f :=
  opposed_iff _ _
example : probes check_f44f060c38a5_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十六条（节选）　开采煤炭资源的，必须达到国家规定的煤炭资源回采率。
条件义务
-/
def check_f44f060c38a5_16 : Clause := .duty "开采煤炭资源的" "" "达到国家规定的煤炭资源回采率"
theorem rule_f44f060c38a5_16 (f : Key → Fact) :
    evaluate check_f44f060c38a5_16 f = .opposed ↔ Opposed check_f44f060c38a5_16 f :=
  opposed_iff _ _
example : probes check_f44f060c38a5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十七条（节选）　因开采煤炭造成地表土地塌陷、挖损的，应当由煤矿企业依法承担复垦义务。
条件义务
-/
def check_f44f060c38a5_17 : Clause := .duty "因开采煤炭造成地表土地塌陷、挖损的" "" "由煤矿企业依法承担复垦义务"
theorem rule_f44f060c38a5_17 (f : Key → Fact) :
    evaluate check_f44f060c38a5_17 f = .opposed ↔ Opposed check_f44f060c38a5_17 f :=
  opposed_iff _ _
example : probes check_f44f060c38a5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三十一条（节选）　确需兴建的，兴建单位应当与煤矿企业达成兴建协议。
条件义务
-/
def check_f44f060c38a5_31 : Clause := .duty "确需兴建的" "兴建单位" "与煤矿企业达成兴建协议"
theorem rule_f44f060c38a5_31 (f : Key → Fact) :
    evaluate check_f44f060c38a5_31 f = .opposed ↔ Opposed check_f44f060c38a5_31 f :=
  opposed_iff _ _
example : probes check_f44f060c38a5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十五条（节选）　从事机动车维修经营业务的，应当依法登记和备案。
条件义务
-/
def check_f8d99323e4e3_15 : Clause := .duty "从事机动车维修经营业务的" "" "依法登记和备案"
theorem rule_f8d99323e4e3_15 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_15 f = .opposed ↔ Opposed check_f8d99323e4e3_15 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十五条（节选）　非机动车号牌丢失的，车辆所有人应当持本人身份证明到原号牌发放机关补领。
条件义务
-/
def check_f8d99323e4e3_25 : Clause := .duty "非机动车号牌丢失的" "车辆所有人" "持本人身份证明到原号牌发放机关补领"
theorem rule_f8d99323e4e3_25 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_25 f = .opposed ↔ Opposed check_f8d99323e4e3_25 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十四条（节选）　停车泊位不足的，应当及时改建或者扩建。
条件义务
-/
def check_f8d99323e4e3_34 : Clause := .duty "停车泊位不足的" "" "及时改建或者扩建"
theorem rule_f8d99323e4e3_34 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_34 f = .opposed ↔ Opposed check_f8d99323e4e3_34 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十八条（节选）　新建、改建、扩建城市道路有条件的，应当设置公交专用车道和港湾式停靠站台。
条件义务
-/
def check_f8d99323e4e3_38 : Clause := .duty "新建、改建、扩建城市道路有条件的" "" "设置公交专用车道和港湾式停靠站台"
theorem rule_f8d99323e4e3_38 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_38 f = .opposed ↔ Opposed check_f8d99323e4e3_38 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十一条（节选）　医疗机构因医务人员、技术或者设备限制无法正常实施救治的，应当经必要的处置后派医护人员护送到具备条件的医疗机构救治。
条件义务
-/
def check_f8d99323e4e3_61 : Clause := .duty "医疗机构因医务人员、技术或者设备限制无法正常实施救治的" "" "经必要的处置后派医护人员护送到具备条件的医疗机构救治"
theorem rule_f8d99323e4e3_61 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_61 f = .opposed ↔ Opposed check_f8d99323e4e3_61 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二十三条（节选）　外国人对省重点保护野生动物进行野外考察或者在野外拍摄电影、录像的，必须经县级人民政府野生动物保护主管部门批准。
条件义务
-/
def check_4f44749c8740_23 : Clause := .duty "外国人对省重点保护野生动物进行野外考察或者在野外拍摄电影、录像的" "" "经县级人民政府野生动物保护主管部门批准"
theorem rule_4f44749c8740_23 (f : Key → Fact) :
    evaluate check_4f44749c8740_23 f = .opposed ↔ Opposed check_4f44749c8740_23 f :=
  opposed_iff _ _
example : probes check_4f44749c8740_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_97c81e100efc_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_97c81e100efc_9 (f : Key → Fact) :
    evaluate check_97c81e100efc_9 f = .opposed ↔ Opposed check_97c81e100efc_9 f :=
  opposed_iff _ _
example : probes check_97c81e100efc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第七条（节选）　审计人员应当具备与其从事的审计工作相适应的专业知识和业务能力，并按规定实行审计专业技术资格制度。
并列义务
-/
def check_a35c85e95ada_7 : Clause := .both "审计人员" "具备与其从事的审计工作相适应的专业知识和业务能力" "按规定实行审计专业技术资格制度"
theorem rule_a35c85e95ada_7 (f : Key → Fact) :
    evaluate check_a35c85e95ada_7 f = .opposed ↔ Opposed check_a35c85e95ada_7 f :=
  opposed_iff _ _
example : probes check_a35c85e95ada_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十二条（节选）　对社会审计机构存在违反法律、法规或者执业准则等情况的，应当移送有关主管机关处理。
条件义务
-/
def check_a35c85e95ada_22 : Clause := .duty "对社会审计机构存在违反法律、法规或者执业准则等情况的" "" "移送有关主管机关处理"
theorem rule_a35c85e95ada_22 (f : Key → Fact) :
    evaluate check_a35c85e95ada_22 f = .opposed ↔ Opposed check_a35c85e95ada_22 f :=
  opposed_iff _ _
example : probes check_a35c85e95ada_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十六条（节选）　被审计单位负责人应当对本单位提供资料的真实性和完整性负责，并作出书面承诺。
并列义务
-/
def check_a35c85e95ada_26 : Clause := .both "被审计单位负责人" "对本单位提供资料的真实性和完整性负责" "作出书面承诺"
theorem rule_a35c85e95ada_26 (f : Key → Fact) :
    evaluate check_a35c85e95ada_26 f = .opposed ↔ Opposed check_a35c85e95ada_26 f :=
  opposed_iff _ _
example : probes check_a35c85e95ada_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第十条（节选）　资质证书有效期届满需要延续的，应当在资质证书有效期届满六十日前向原发证机关提出延续申请。
条件义务
-/
def check_a1f0a083c243_10 : Clause := .duty "资质证书有效期届满需要延续的" "" "在资质证书有效期届满六十日前向原发证机关提出延续申请"
theorem rule_a1f0a083c243_10 (f : Key → Fact) :
    evaluate check_a1f0a083c243_10 f = .opposed ↔ Opposed check_a1f0a083c243_10 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第十一条（节选）　建设工程勘察、设计企业终止、合并或者分立的，应当按照有关规定到原发证机关注销资质证书或者重新申领资质证书。
条件义务
-/
def check_a1f0a083c243_11 : Clause := .duty "建设工程勘察、设计企业终止、合并或者分立的" "" "按照有关规定到原发证机关注销资质证书或者重新申领资质证书"
theorem rule_a1f0a083c243_11 (f : Key → Fact) :
    evaluate check_a1f0a083c243_11 f = .opposed ↔ Opposed check_a1f0a083c243_11 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第十三条（节选）　建设工程勘察、设计企业的资质条件发生变化的，省住房城乡建设主管部门应当按照规定权限调整其资质等级或者注销其资质证书。
条件义务
-/
def check_a1f0a083c243_13 : Clause := .duty "建设工程勘察、设计企业的资质条件发生变化的" "省住房城乡建设主管部门" "按照规定权限调整其资质等级或者注销其资质证书"
theorem rule_a1f0a083c243_13 (f : Key → Fact) :
    evaluate check_a1f0a083c243_13 f = .opposed ↔ Opposed check_a1f0a083c243_13 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十五条（节选）　无勘察文件依据、勘察文件未经审查或者经审查未通过的，建设工程设计企业不得进行建设工程设计。
条件禁止
-/
def check_a1f0a083c243_35 : Clause := .ban "无勘察文件依据、勘察文件未经审查或者经审查未通过的" "建设工程设计企业" "进行建设工程设计"
theorem rule_a1f0a083c243_35 (f : Key → Fact) :
    evaluate check_a1f0a083c243_35 f = .opposed ↔ Opposed check_a1f0a083c243_35 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十七条（节选）　超限高层建筑工程未经抗震设防专项审查或者经审查未通过的，建设单位不得交付施工。
条件禁止
-/
def check_a1f0a083c243_37 : Clause := .ban "超限高层建筑工程未经抗震设防专项审查或者经审查未通过的" "建设单位" "交付施工"
theorem rule_a1f0a083c243_37 (f : Key → Fact) :
    evaluate check_a1f0a083c243_37 f = .opposed ↔ Opposed check_a1f0a083c243_37 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十九条（节选）　施工图设计文件未经审查或者经审查未通过的，建设单位不得交付施工。
条件禁止
-/
def check_a1f0a083c243_39 : Clause := .ban "施工图设计文件未经审查或者经审查未通过的" "建设单位" "交付施工"
theorem rule_a1f0a083c243_39 (f : Key → Fact) :
    evaluate check_a1f0a083c243_39 f = .opposed ↔ Opposed check_a1f0a083c243_39 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十六条（节选）　在施工、监理过程中发现施工图设计文件有错漏的，应当及时向建设单位和建设工程设计企业提出。
条件义务
-/
def check_a1f0a083c243_46 : Clause := .duty "在施工、监理过程中发现施工图设计文件有错漏的" "" "及时向建设单位和建设工程设计企业提出"
theorem rule_a1f0a083c243_46 (f : Key → Fact) :
    evaluate check_a1f0a083c243_46 f = .opposed ↔ Opposed check_a1f0a083c243_46 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十八条（节选）　施工单位应当编制隔震减震装置安装专项施工方案，并组织论证。
并列义务
-/
def check_6d8e39b17234_28 : Clause := .both "施工单位" "编制隔震减震装置安装专项施工方案" "组织论证"
theorem rule_6d8e39b17234_28 (f : Key → Fact) :
    evaluate check_6d8e39b17234_28 f = .opposed ↔ Opposed check_6d8e39b17234_28 f :=
  opposed_iff _ _
example : probes check_6d8e39b17234_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十八条（节选）　建设工程抗震加固有关结构形式或者技术未纳入现行工程建设抗震技术标准的，建设单位应当组织进行抗震设计专项论证。
条件义务
-/
def check_6d8e39b17234_38 : Clause := .duty "建设工程抗震加固有关结构形式或者技术未纳入现行工程建设抗震技术标准的" "建设单位" "组织进行抗震设计专项论证"
theorem rule_6d8e39b17234_38 (f : Key → Fact) :
    evaluate check_6d8e39b17234_38 f = .opposed ↔ Opposed check_6d8e39b17234_38 f :=
  opposed_iff _ _
example : probes check_6d8e39b17234_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第四条（节选）　与华侨、归侨有五年以上扶养关系的其他亲属申请确认侨眷身份的，应当提供由公证机构出具的具有五年以上扶养关系的公证书。
条件义务
-/
def check_91da483a32ec_4 : Clause := .duty "与华侨、归侨有五年以上扶养关系的其他亲属申请确认侨眷身份的" "" "提供由公证机构出具的具有五年以上扶养关系的公证书"
theorem rule_91da483a32ec_4 (f : Key → Fact) :
    evaluate check_91da483a32ec_4 f = .opposed ↔ Opposed check_91da483a32ec_4 f :=
  opposed_iff _ _
example : probes check_91da483a32ec_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十六条（节选）　华侨子女在其国内监护人工作地或者居住地接受学前教育、义务教育的，应当视同当地居民子女办理入学手续。
条件义务
-/
def check_91da483a32ec_16 : Clause := .duty "华侨子女在其国内监护人工作地或者居住地接受学前教育、义务教育的" "" "视同当地居民子女办理入学手续"
theorem rule_91da483a32ec_16 (f : Key → Fact) :
    evaluate check_91da483a32ec_16 f = .opposed ↔ Opposed check_91da483a32ec_16 f :=
  opposed_iff _ _
example : probes check_91da483a32ec_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第二十条（节选）　归侨、侨眷的给据邮件丢失、损毁、内件短少的，有关单位应当依法赔偿。
条件义务
-/
def check_91da483a32ec_20 : Clause := .duty "归侨、侨眷的给据邮件丢失、损毁、内件短少的" "有关单位" "依法赔偿"
theorem rule_91da483a32ec_20 (f : Key → Fact) :
    evaluate check_91da483a32ec_20 f = .opposed ↔ Opposed check_91da483a32ec_20 f :=
  opposed_iff _ _
example : probes check_91da483a32ec_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十一条（节选）　通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。
条件义务
-/
def check_bc1e5508ad48_11 : Clause := .duty "通过志愿服务组织进行注册的" "志愿服务组织" "及时将相关信息录入志愿服务信息系统"
theorem rule_bc1e5508ad48_11 (f : Key → Fact) :
    evaluate check_bc1e5508ad48_11 f = .opposed ↔ Opposed check_bc1e5508ad48_11 f :=
  opposed_iff _ _
example : probes check_bc1e5508ad48_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十一条（节选）　志愿服务组织安排志愿者参与的志愿服务活动需要专门知识、技能的，应当对志愿者开展相关培训。
条件义务
-/
def check_bc1e5508ad48_21 : Clause := .duty "志愿服务组织安排志愿者参与的志愿服务活动需要专门知识、技能的" "" "对志愿者开展相关培训"
theorem rule_bc1e5508ad48_21 (f : Key → Fact) :
    evaluate check_bc1e5508ad48_21 f = .opposed ↔ Opposed check_bc1e5508ad48_21 f :=
  opposed_iff _ _
example : probes check_bc1e5508ad48_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
