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

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第五条（节选）　市、县（区）人民政府应当将公园规划、建设、保护和管理纳入国民经济和社会发展规划，并将政府投资建设管理的公园所需经费纳入本级财政预算。
并列义务
-/
def check_d3134a3c0314_5 : Clause := .both "市、县（区）人民政府" "将公园规划、建设、保护和管理纳入国民经济和社会发展规划" "将政府投资建设管理的公园所需经费纳入本级财政预算"
theorem rule_d3134a3c0314_5 (f : Key → Fact) :
    evaluate check_d3134a3c0314_5 f = .opposed ↔ Opposed check_d3134a3c0314_5 f :=
  opposed_iff _ _
example : probes check_d3134a3c0314_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十五条（节选）　已建成公园的绿地面积比例未达到规定标准的，不得新建、扩建各类建（构）筑物。
条件禁止
-/
def check_d3134a3c0314_15 : Clause := .ban "已建成公园的绿地面积比例未达到规定标准的" "" "新建、扩建各类建（构）筑物"
theorem rule_d3134a3c0314_15 (f : Key → Fact) :
    evaluate check_d3134a3c0314_15 f = .opposed ↔ Opposed check_d3134a3c0314_15 f :=
  opposed_iff _ _
example : probes check_d3134a3c0314_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十四条（节选）　因故不能开放的，应当提前公示。
条件义务
-/
def check_d3134a3c0314_24 : Clause := .duty "因故不能开放的" "" "提前公示"
theorem rule_d3134a3c0314_24 (f : Key → Fact) :
    evaluate check_d3134a3c0314_24 f = .opposed ↔ Opposed check_d3134a3c0314_24 f :=
  opposed_iff _ _
example : probes check_d3134a3c0314_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十三条（节选）　政府投资建设管理的公园内配套商业设施、场地对外承包、租赁、合作经营的，应当符合国有资产管理的有关规定。
条件义务
-/
def check_d3134a3c0314_33 : Clause := .duty "政府投资建设管理的公园内配套商业设施、场地对外承包、租赁、合作经营的" "" "符合国有资产管理的有关规定"
theorem rule_d3134a3c0314_33 (f : Key → Fact) :
    evaluate check_d3134a3c0314_33 f = .opposed ↔ Opposed check_d3134a3c0314_33 f :=
  opposed_iff _ _
example : probes check_d3134a3c0314_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_7c2358d84109_22 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_7c2358d84109_22 (f : Key → Fact) :
    evaluate check_7c2358d84109_22 f = .opposed ↔ Opposed check_7c2358d84109_22 f :=
  opposed_iff _ _
example : probes check_7c2358d84109_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十九条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_7c2358d84109_29 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_7c2358d84109_29 (f : Key → Fact) :
    evaluate check_7c2358d84109_29 f = .opposed ↔ Opposed check_7c2358d84109_29 f :=
  opposed_iff _ _
example : probes check_7c2358d84109_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十四条（节选）　可能发生重污染天气的，应当及时向市人民政府报告。
条件义务
-/
def check_0246cfbb068a_14 : Clause := .duty "可能发生重污染天气的" "" "及时向市人民政府报告"
theorem rule_0246cfbb068a_14 (f : Key → Fact) :
    evaluate check_0246cfbb068a_14 f = .opposed ↔ Opposed check_0246cfbb068a_14 f :=
  opposed_iff _ _
example : probes check_0246cfbb068a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十二条（节选）　市、县（区）人民政府及有关部门、精神文明建设工作机构应当制定关爱道德模范、身边好人等文明行为先进人物的政策，并对生活有困难的文明行为先进人物给予帮扶。
并列义务
-/
def check_bae0ef3174bd_22 : Clause := .both "市、县（区）人民政府及有关部门、精神文明建设工作机构" "制定关爱道德模范、身边好人等文明行为先进人物的政策" "对生活有困难的文明行为先进人物给予帮扶"
theorem rule_bae0ef3174bd_22 (f : Key → Fact) :
    evaluate check_bae0ef3174bd_22 f = .opposed ↔ Opposed check_bae0ef3174bd_22 f :=
  opposed_iff _ _
example : probes check_bae0ef3174bd_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十条（节选）　不可移动文物由非文物管理机构使用的，县（区）文物行政部门应当与保护管理责任人签订保护责任书。
条件义务
-/
def check_02008b6a3c1d_20 : Clause := .duty "不可移动文物由非文物管理机构使用的" "县（区）文物行政部门" "与保护管理责任人签订保护责任书"
theorem rule_02008b6a3c1d_20 (f : Key → Fact) :
    evaluate check_02008b6a3c1d_20 f = .opposed ↔ Opposed check_02008b6a3c1d_20 f :=
  opposed_iff _ _
example : probes check_02008b6a3c1d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十四条（节选）　进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、水下文物保护区和历史文化名城范围内进行工程建设的，建设单位应当依法报请组织考古调查、勘探。
条件义务
-/
def check_02008b6a3c1d_24 : Clause := .duty "进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、水下文物保护区和历史文化名城范围内进行工程建设的" "建设单位" "依法报请组织考古调查、勘探"
theorem rule_02008b6a3c1d_24 (f : Key → Fact) :
    evaluate check_02008b6a3c1d_24 f = .opposed ↔ Opposed check_02008b6a3c1d_24 f :=
  opposed_iff _ _
example : probes check_02008b6a3c1d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十三条（节选）　建设单位租售建设项目配建车位的，应当在租售方案中明确标示住宅配建车位和商业、办公等公共建筑配建车位的数量和具体位置（区域）。
条件义务
-/
def check_59751a7ced43_13 : Clause := .duty "建设单位租售建设项目配建车位的" "" "在租售方案中明确标示住宅配建车位和商业、办公等公共建筑配建车位的数量和具体位置（区域）"
theorem rule_59751a7ced43_13 (f : Key → Fact) :
    evaluate check_59751a7ced43_13 f = .opposed ↔ Opposed check_59751a7ced43_13 f :=
  opposed_iff _ _
example : probes check_59751a7ced43_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十四条（节选）　向社会购买运营、维护和管理服务的，应当按照政府采购的程序、方式及其他要求选择停车设施经营者或者管理者。
条件义务
-/
def check_59751a7ced43_24 : Clause := .duty "向社会购买运营、维护和管理服务的" "" "按照政府采购的程序、方式及其他要求选择停车设施经营者或者管理者"
theorem rule_59751a7ced43_24 (f : Key → Fact) :
    evaluate check_59751a7ced43_24 f = .opposed ↔ Opposed check_59751a7ced43_24 f :=
  opposed_iff _ _
example : probes check_59751a7ced43_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十五条（节选）　有关部门和机构发现疑似无船名船号、无船籍港、无船舶证书船舶的，应当向发现地区人民政府申请开展认定工作。
条件义务
-/
def check_7d936bc43c44_25 : Clause := .duty "有关部门和机构发现疑似无船名船号、无船籍港、无船舶证书船舶的" "" "向发现地区人民政府申请开展认定工作"
theorem rule_7d936bc43c44_25 (f : Key → Fact) :
    evaluate check_7d936bc43c44_25 f = .opposed ↔ Opposed check_7d936bc43c44_25 f :=
  opposed_iff _ _
example : probes check_7d936bc43c44_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十七条（节选）　市、区人民政府应当组织海事、交通运输、海洋发展、自然资源和规划、文化和旅游、体育等部门和机构划定海上休闲活动区域，并向社会公布。
并列义务
-/
def check_7d936bc43c44_27 : Clause := .both "市、区人民政府" "组织海事、交通运输、海洋发展、自然资源和规划、文化和旅游、体育等部门和机构划定海上休闲活动区域" "向社会公布"
theorem rule_7d936bc43c44_27 (f : Key → Fact) :
    evaluate check_7d936bc43c44_27 f = .opposed ↔ Opposed check_7d936bc43c44_27 f :=
  opposed_iff _ _
example : probes check_7d936bc43c44_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十七条（节选）　行政执法活动需要其他部门协助的，接到协助请求的部门应当予以协助。
条件义务
-/
def check_12cac828da32_47 : Clause := .duty "行政执法活动需要其他部门协助的" "接到协助请求的部门" "予以协助"
theorem rule_12cac828da32_47 (f : Key → Fact) :
    evaluate check_12cac828da32_47 f = .opposed ↔ Opposed check_12cac828da32_47 f :=
  opposed_iff _ _
example : probes check_12cac828da32_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十二条（节选）　在海洋牧场内建设人工鱼礁的，应当依法办理人工鱼礁建设审批手续。
条件义务
-/
def check_8be92b1744b7_12 : Clause := .duty "在海洋牧场内建设人工鱼礁的" "" "依法办理人工鱼礁建设审批手续"
theorem rule_8be92b1744b7_12 (f : Key → Fact) :
    evaluate check_8be92b1744b7_12 f = .opposed ↔ Opposed check_8be92b1744b7_12 f :=
  opposed_iff _ _
example : probes check_8be92b1744b7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十三条（节选）　建设海洋牧场可能造成跨区域环境影响的，有关生态环境主管部门应当进行会商。
条件义务
-/
def check_8be92b1744b7_13 : Clause := .duty "建设海洋牧场可能造成跨区域环境影响的" "有关生态环境主管部门" "进行会商"
theorem rule_8be92b1744b7_13 (f : Key → Fact) :
    evaluate check_8be92b1744b7_13 f = .opposed ↔ Opposed check_8be92b1744b7_13 f :=
  opposed_iff _ _
example : probes check_8be92b1744b7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十四条（节选）　海洋牧场需要配套建设岸基设施、休闲渔业码头、游客服务中心等功能设施的，市、相关区人民政府应当依法对海洋牧场配套设施用地给予支持。
条件义务
-/
def check_8be92b1744b7_14 : Clause := .duty "海洋牧场需要配套建设岸基设施、休闲渔业码头、游客服务中心等功能设施的" "市、相关区人民政府" "依法对海洋牧场配套设施用地给予支持"
theorem rule_8be92b1744b7_14 (f : Key → Fact) :
    evaluate check_8be92b1744b7_14 f = .opposed ↔ Opposed check_8be92b1744b7_14 f :=
  opposed_iff _ _
example : probes check_8be92b1744b7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二十六条（节选）　海洋牧场生产经营中造成海洋环境污染或者严重破坏海洋景观的，海洋牧场经营人应当予以恢复和整治。
条件义务
-/
def check_8be92b1744b7_26 : Clause := .duty "海洋牧场生产经营中造成海洋环境污染或者严重破坏海洋景观的" "海洋牧场经营人" "予以恢复和整治"
theorem rule_8be92b1744b7_26 (f : Key → Fact) :
    evaluate check_8be92b1744b7_26 f = .opposed ↔ Opposed check_8be92b1744b7_26 f :=
  opposed_iff _ _
example : probes check_8be92b1744b7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第二十七条（节选）　采用电子投票方式实名投票的，应当核实业主身份。
条件义务
-/
def check_72c390d7a7aa_27 : Clause := .duty "采用电子投票方式实名投票的" "" "核实业主身份"
theorem rule_72c390d7a7aa_27 (f : Key → Fact) :
    evaluate check_72c390d7a7aa_27 f = .opposed ↔ Opposed check_72c390d7a7aa_27 f :=
  opposed_iff _ _
example : probes check_72c390d7a7aa_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第四十八条（节选）　业主、物业使用人对公示内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_72c390d7a7aa_48 : Clause := .duty "业主、物业使用人对公示内容有异议的" "物业服务人" "予以答复"
theorem rule_72c390d7a7aa_48 (f : Key → Fact) :
    evaluate check_72c390d7a7aa_48 f = .opposed ↔ Opposed check_72c390d7a7aa_48 f :=
  opposed_iff _ _
example : probes check_72c390d7a7aa_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十六条（节选）　发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物存在安全隐患的，应当通知业主或者物业使用人及时处理。
条件义务
-/
def check_72c390d7a7aa_56 : Clause := .duty "发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物存在安全隐患的" "" "通知业主或者物业使用人及时处理"
theorem rule_72c390d7a7aa_56 (f : Key → Fact) :
    evaluate check_72c390d7a7aa_56 f = .opposed ↔ Opposed check_72c390d7a7aa_56 f :=
  opposed_iff _ _
example : probes check_72c390d7a7aa_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十九条（节选）　业主要求承租车库的，建设单位不得以只售不租为由拒绝。
条件禁止
-/
def check_72c390d7a7aa_59 : Clause := .ban "业主要求承租车库的" "建设单位" "以只售不租为由拒绝"
theorem rule_72c390d7a7aa_59 (f : Key → Fact) :
    evaluate check_72c390d7a7aa_59 f = .opposed ↔ Opposed check_72c390d7a7aa_59 f :=
  opposed_iff _ _
example : probes check_72c390d7a7aa_59 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十条（节选）　业主委员会应当将共有部分经营收益单独列账，并将收支情况定期在物业服务区域内公示。
并列义务
-/
def check_72c390d7a7aa_60 : Clause := .both "业主委员会" "将共有部分经营收益单独列账" "将收支情况定期在物业服务区域内公示"
theorem rule_72c390d7a7aa_60 (f : Key → Fact) :
    evaluate check_72c390d7a7aa_60 f = .opposed ↔ Opposed check_72c390d7a7aa_60 f :=
  opposed_iff _ _
example : probes check_72c390d7a7aa_60 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十四条（节选）　业主转让、出租物业专有部分、设立居住权或者依法改变共有部分用途的，应当及时将相关情况告知物业服务人。
条件义务
-/
def check_72c390d7a7aa_64 : Clause := .duty "业主转让、出租物业专有部分、设立居住权或者依法改变共有部分用途的" "" "及时将相关情况告知物业服务人"
theorem rule_72c390d7a7aa_64 (f : Key → Fact) :
    evaluate check_72c390d7a7aa_64 f = .opposed ↔ Opposed check_72c390d7a7aa_64 f :=
  opposed_iff _ _
example : probes check_72c390d7a7aa_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第六条（节选）　分期建设的，应当与首期工程同步交付使用。
条件义务
-/
def check_39147acbc030_6 : Clause := .duty "分期建设的" "" "与首期工程同步交付使用"
theorem rule_39147acbc030_6 (f : Key → Fact) :
    evaluate check_39147acbc030_6 f = .opposed ↔ Opposed check_39147acbc030_6 f :=
  opposed_iff _ _
example : probes check_39147acbc030_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十一条（节选）　餐饮业、旅游业、渔家乐、民宿等相关行业协会应当制定本行业生活垃圾减量工作措施，并组织会员单位实施。
并列义务
-/
def check_39147acbc030_21 : Clause := .both "餐饮业、旅游业、渔家乐、民宿等相关行业协会" "制定本行业生活垃圾减量工作措施" "组织会员单位实施"
theorem rule_39147acbc030_21 (f : Key → Fact) :
    evaluate check_39147acbc030_21 f = .opposed ↔ Opposed check_39147acbc030_21 f :=
  opposed_iff _ _
example : probes check_39147acbc030_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十一条（节选）　在阳光海岸范围内开展项目建设的，应当按照规定进行生态环境影响评价。
条件义务
-/
def check_1fb9812f3fb9_21 : Clause := .duty "在阳光海岸范围内开展项目建设的" "" "按照规定进行生态环境影响评价"
theorem rule_1fb9812f3fb9_21 (f : Key → Fact) :
    evaluate check_1fb9812f3fb9_21 f = .opposed ↔ Opposed check_1fb9812f3fb9_21 f :=
  opposed_iff _ _
example : probes check_1fb9812f3fb9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十二条（节选）　市、县（区）人民政府应当将水质良好、水量稳定的水库、河流作为区域发展预留饮用水水源，并按照水功能区划确定的要求加以保护。
并列义务
-/
def check_bf14dc861168_12 : Clause := .both "市、县（区）人民政府" "将水质良好、水量稳定的水库、河流作为区域发展预留饮用水水源" "按照水功能区划确定的要求加以保护"
theorem rule_bf14dc861168_12 (f : Key → Fact) :
    evaluate check_bf14dc861168_12 f = .opposed ↔ Opposed check_bf14dc861168_12 f :=
  opposed_iff _ _
example : probes check_bf14dc861168_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
