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

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十三条（节选）　未经义工服务组织同意，任何单位和个人不得以义工服务组织名义开展活动。
批准或同意等前提
-/
def check_859ead5dff3e_13 : Clause := .ban "未经义工服务组织同意" "任何单位和个人" "以义工服务组织名义开展活动"
theorem rule_859ead5dff3e_13 (f : Key → Fact) :
    evaluate check_859ead5dff3e_13 f = .opposed ↔ Opposed check_859ead5dff3e_13 f :=
  opposed_iff _ _
example : probes check_859ead5dff3e_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十四条（节选）　提供义工服务时，应当有两名以上义工参加。
阶段义务
-/
def check_859ead5dff3e_24 : Clause := .duty "提供义工服务时" "" "有两名以上义工参加"
theorem rule_859ead5dff3e_24 (f : Key → Fact) :
    evaluate check_859ead5dff3e_24 f = .opposed ↔ Opposed check_859ead5dff3e_24 f :=
  opposed_iff _ _
example : probes check_859ead5dff3e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三十条（节选）　主任会议在确定重点建议、批评和意见时，应当一并指定有关专门委员会、工作委员会作为督办单位具体负责督办工作。
阶段义务
-/
def check_abd9cb42a643_30 : Clause := .duty "主任会议在确定重点建议、批评和意见时" "" "一并指定有关专门委员会、工作委员会作为督办单位具体负责督办工作"
theorem rule_abd9cb42a643_30 (f : Key → Fact) :
    evaluate check_abd9cb42a643_30 f = .opposed ↔ Opposed check_abd9cb42a643_30 f :=
  opposed_iff _ _
example : probes check_abd9cb42a643_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十九条（节选）　修正案通过后，市人民政府应当按照决议修改计划、预算。
阶段义务
-/
def check_4900fe93bf39_19 : Clause := .duty "修正案通过后" "市人民政府" "按照决议修改计划、预算"
theorem rule_4900fe93bf39_19 (f : Key → Fact) :
    evaluate check_4900fe93bf39_19 f = .opposed ↔ Opposed check_4900fe93bf39_19 f :=
  opposed_iff _ _
example : probes check_4900fe93bf39_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十一条（节选）　政府投资项目计划和预算批准后，市人民政府计划、财政部门应当于下达计划和批复预算后的一个月内将下达的计划和批复的预算报计划预算委员会备案。
阶段义务
-/
def check_4900fe93bf39_21 : Clause := .duty "政府投资项目计划和预算批准后" "市人民政府计划、财政部门" "于下达计划和批复预算后的一个月内将下达的计划和批复的预算报计划预算委员会备案"
theorem rule_4900fe93bf39_21 (f : Key → Fact) :
    evaluate check_4900fe93bf39_21 f = .opposed ↔ Opposed check_4900fe93bf39_21 f :=
  opposed_iff _ _
example : probes check_4900fe93bf39_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十四条（节选）　计划预算委员会进行初步审查后，应当向常务委员会提出初审报告。
阶段义务
-/
def check_4900fe93bf39_24 : Clause := .duty "计划预算委员会进行初步审查后" "" "向常务委员会提出初审报告"
theorem rule_4900fe93bf39_24 (f : Key → Fact) :
    evaluate check_4900fe93bf39_24 f = .opposed ↔ Opposed check_4900fe93bf39_24 f :=
  opposed_iff _ _
example : probes check_4900fe93bf39_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十八条（节选）　市人民政府接受返还或者补助款项后，应当向常务委员会报告有关情况。
阶段义务
-/
def check_4900fe93bf39_28 : Clause := .duty "市人民政府接受返还或者补助款项后" "" "向常务委员会报告有关情况"
theorem rule_4900fe93bf39_28 (f : Key → Fact) :
    evaluate check_4900fe93bf39_28 f = .opposed ↔ Opposed check_4900fe93bf39_28 f :=
  opposed_iff _ _
example : probes check_4900fe93bf39_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第三十一条（节选）　初步审查结束后，计划预算委员会应当向常务委员会提出关于决算草案的初审报告。
阶段义务
-/
def check_4900fe93bf39_31 : Clause := .duty "初步审查结束后" "计划预算委员会" "向常务委员会提出关于决算草案的初审报告"
theorem rule_4900fe93bf39_31 (f : Key → Fact) :
    evaluate check_4900fe93bf39_31 f = .opposed ↔ Opposed check_4900fe93bf39_31 f :=
  opposed_iff _ _
example : probes check_4900fe93bf39_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十一条（节选）　有关机关接到任免通知后，应当及时通知被任免人员到职或者离职。
阶段义务
-/
def check_35651e14deb9_21 : Clause := .duty "有关机关接到任免通知后" "" "及时通知被任免人员到职或者离职"
theorem rule_35651e14deb9_21 (f : Key → Fact) :
    evaluate check_35651e14deb9_21 f = .opposed ↔ Opposed check_35651e14deb9_21 f :=
  opposed_iff _ _
example : probes check_35651e14deb9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十七条（节选）　常务委员会组成人员和代表依法就办理工作提出质询或者询问时，市政府及其承办部门应当予以答复。
阶段义务
-/
def check_058c7ceaaf3c_17 : Clause := .duty "常务委员会组成人员和代表依法就办理工作提出质询或者询问时" "市政府及其承办部门" "予以答复"
theorem rule_058c7ceaaf3c_17 (f : Key → Fact) :
    evaluate check_058c7ceaaf3c_17 f = .opposed ↔ Opposed check_058c7ceaaf3c_17 f :=
  opposed_iff _ _
example : probes check_058c7ceaaf3c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十三条（节选）　常务委员会在市人民代表大会会议召开前，应当组织代表对拟审议的会议议案进行视察。
阶段义务
-/
def check_a6ad4f9b4303_13 : Clause := .duty "常务委员会在市人民代表大会会议召开前" "" "组织代表对拟审议的会议议案进行视察"
theorem rule_a6ad4f9b4303_13 (f : Key → Fact) :
    evaluate check_a6ad4f9b4303_13 f = .opposed ↔ Opposed check_a6ad4f9b4303_13 f :=
  opposed_iff _ _
example : probes check_a6ad4f9b4303_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十六条（节选）　常务委员会举行会议时，应当邀请代表列席。
阶段义务
-/
def check_a6ad4f9b4303_16 : Clause := .duty "常务委员会举行会议时" "" "邀请代表列席"
theorem rule_a6ad4f9b4303_16 (f : Key → Fact) :
    evaluate check_a6ad4f9b4303_16 f = .opposed ↔ Opposed check_a6ad4f9b4303_16 f :=
  opposed_iff _ _
example : probes check_a6ad4f9b4303_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第八条（节选）　市规划和自然资源等部门组织编制新建片区或者小区、旧城改造规划时，应当按照城市规划标准和准则规划停车场。
阶段义务
-/
def check_e77d893e5646_8 : Clause := .duty "市规划和自然资源等部门组织编制新建片区或者小区、旧城改造规划时" "" "按照城市规划标准和准则规划停车场"
theorem rule_e77d893e5646_8 (f : Key → Fact) :
    evaluate check_e77d893e5646_8 f = .opposed ↔ Opposed check_e77d893e5646_8 f :=
  opposed_iff _ _
example : probes check_e77d893e5646_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十九条（节选）　市交通运输等部门在编制道路临时停放方案时，应当根据停车需求状况在非繁忙路段设置适当的免费临时停车位。
阶段义务
-/
def check_e77d893e5646_29 : Clause := .duty "市交通运输等部门在编制道路临时停放方案时" "" "根据停车需求状况在非繁忙路段设置适当的免费临时停车位"
theorem rule_e77d893e5646_29 (f : Key → Fact) :
    evaluate check_e77d893e5646_29 f = .opposed ↔ Opposed check_e77d893e5646_29 f :=
  opposed_iff _ _
example : probes check_e77d893e5646_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第三十八条（节选）　机动车在住宅区停车场停放期间，应当防止发出噪声。
阶段义务
-/
def check_e77d893e5646_38 : Clause := .duty "机动车在住宅区停车场停放期间" "" "防止发出噪声"
theorem rule_e77d893e5646_38 (f : Key → Fact) :
    evaluate check_e77d893e5646_38 f = .opposed ↔ Opposed check_e77d893e5646_38 f :=
  opposed_iff _ _
example : probes check_e77d893e5646_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十四条（节选）　未经市政府同意，不得以转让或者出租、质押等方式处分特许经营权。
批准或同意等前提
-/
def check_0549520b35d8_24 : Clause := .ban "未经市政府同意" "" "以转让或者出租、质押等方式处分特许经营权"
theorem rule_0549520b35d8_24 (f : Key → Fact) :
    evaluate check_0549520b35d8_24 f = .opposed ↔ Opposed check_0549520b35d8_24 f :=
  opposed_iff _ _
example : probes check_0549520b35d8_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十八条（节选）　市人民代表大会法制委员会同其他有关专门委员会、常务委员会工作机构对法规案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_eed50226ea34_48 : Clause := .duty "市人民代表大会法制委员会同其他有关专门委员会、常务委员会工作机构对法规案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_eed50226ea34_48 (f : Key → Fact) :
    evaluate check_eed50226ea34_48 f = .opposed ↔ Opposed check_eed50226ea34_48 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十九条（节选）　常务委员会会议审议法规案时，应当邀请市人民代表大会代表列席会议。
阶段义务
-/
def check_eed50226ea34_49 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请市人民代表大会代表列席会议"
theorem rule_eed50226ea34_49 (f : Key → Fact) :
    evaluate check_eed50226ea34_49 f = .opposed ↔ Opposed check_eed50226ea34_49 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十二条（节选）　人力资源主管部门依法对用人单位工资支付情况进行监督检查时，公安、市场监管和住房建设等有关部门应当根据人力资源主管部门的要求予以协助。
阶段义务
-/
def check_6ddc9235b69d_42 : Clause := .duty "人力资源主管部门依法对用人单位工资支付情况进行监督检查时" "公安、市场监管和住房建设等有关部门" "根据人力资源主管部门的要求予以协助"
theorem rule_6ddc9235b69d_42 (f : Key → Fact) :
    evaluate check_6ddc9235b69d_42 f = .opposed ↔ Opposed check_6ddc9235b69d_42 f :=
  opposed_iff _ _
example : probes check_6ddc9235b69d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十五条（节选）　学校发生安全事故时，有关部门应当按照规定进行调查并及时做出处理意见。
阶段义务
-/
def check_63f3a9233628_55 : Clause := .duty "学校发生安全事故时" "有关部门" "按照规定进行调查并及时做出处理意见"
theorem rule_63f3a9233628_55 (f : Key → Fact) :
    evaluate check_63f3a9233628_55 f = .opposed ↔ Opposed check_63f3a9233628_55 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十四条（节选）　移转或者委托的国家机关在人民调解委员会调解纠纷期间，应当给予必要的指导和协助。
阶段义务
-/
def check_121760d8b423_14 : Clause := .duty "移转或者委托的国家机关在人民调解委员会调解纠纷期间" "" "给予必要的指导和协助"
theorem rule_121760d8b423_14 (f : Key → Fact) :
    evaluate check_121760d8b423_14 f = .opposed ↔ Opposed check_121760d8b423_14 f :=
  opposed_iff _ _
example : probes check_121760d8b423_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十九条（节选）　在进行实质性谈判时，双方首席谈判代表应当出席。
阶段义务
-/
def check_9e380eab44db_29 : Clause := .duty "在进行实质性谈判时" "双方首席谈判代表" "出席"
theorem rule_9e380eab44db_29 (f : Key → Fact) :
    evaluate check_9e380eab44db_29 f = .opposed ↔ Opposed check_9e380eab44db_29 f :=
  opposed_iff _ _
example : probes check_9e380eab44db_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十条（节选）　市、区人大常委会向本级人民代表大会报告工作时，应当报告执法检查计划的执行情况。
阶段义务
-/
def check_8fc50242d53c_10 : Clause := .duty "市、区人大常委会向本级人民代表大会报告工作时" "" "报告执法检查计划的执行情况"
theorem rule_8fc50242d53c_10 (f : Key → Fact) :
    evaluate check_8fc50242d53c_10 f = .opposed ↔ Opposed check_8fc50242d53c_10 f :=
  opposed_iff _ _
example : probes check_8fc50242d53c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十九条（节选）　建设单位在与工程承包单位签订工程承包合同前，应当向工程承包单位提供由金融、保险或者担保机构出具的工程款支付担保。
阶段义务
-/
def check_0fff5969e256_19 : Clause := .duty "建设单位在与工程承包单位签订工程承包合同前" "" "向工程承包单位提供由金融、保险或者担保机构出具的工程款支付担保"
theorem rule_0fff5969e256_19 (f : Key → Fact) :
    evaluate check_0fff5969e256_19 f = .opposed ↔ Opposed check_0fff5969e256_19 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十条（节选）　房屋建筑工程竣工验收合格后，建设单位应当在三个月内向城建档案管理部门移交工程竣工档案。
阶段义务
-/
def check_0fff5969e256_60 : Clause := .duty "房屋建筑工程竣工验收合格后" "建设单位" "在三个月内向城建档案管理部门移交工程竣工档案"
theorem rule_0fff5969e256_60 (f : Key → Fact) :
    evaluate check_0fff5969e256_60 f = .opposed ↔ Opposed check_0fff5969e256_60 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第三十三条（节选）　法律援助机构收到结案材料后，应当向承办案件的法律援助人员支付法律援助办案补贴。
阶段义务
-/
def check_f5ff2b8418a7_33 : Clause := .duty "法律援助机构收到结案材料后" "" "向承办案件的法律援助人员支付法律援助办案补贴"
theorem rule_f5ff2b8418a7_33 (f : Key → Fact) :
    evaluate check_f5ff2b8418a7_33 f = .opposed ↔ Opposed check_f5ff2b8418a7_33 f :=
  opposed_iff _ _
example : probes check_f5ff2b8418a7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十七条（节选）　法律援助机构收到申请后，应当将符合辅助性法律援助条件的案件情况以适当方式公告五个工作日。
阶段义务
-/
def check_f5ff2b8418a7_47 : Clause := .duty "法律援助机构收到申请后" "" "将符合辅助性法律援助条件的案件情况以适当方式公告五个工作日"
theorem rule_f5ff2b8418a7_47 (f : Key → Fact) :
    evaluate check_f5ff2b8418a7_47 f = .opposed ↔ Opposed check_f5ff2b8418a7_47 f :=
  opposed_iff _ _
example : probes check_f5ff2b8418a7_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十二条（节选）　船舶航行时，应当遵守海事部门有关限速的规定。
阶段义务
-/
def check_160e86615b3c_12 : Clause := .duty "船舶航行时" "" "遵守海事部门有关限速的规定"
theorem rule_160e86615b3c_12 (f : Key → Fact) :
    evaluate check_160e86615b3c_12 f = .opposed ↔ Opposed check_160e86615b3c_12 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十二条（节选）　新建、改建或者扩建的航道、港池、泊位竣工后，建设单位应当及时进行扫海测量并将测量结果报告海事部门和交通运输部门。
阶段义务
-/
def check_160e86615b3c_42 : Clause := .duty "新建、改建或者扩建的航道、港池、泊位竣工后" "建设单位" "及时进行扫海测量并将测量结果报告海事部门和交通运输部门"
theorem rule_160e86615b3c_42 (f : Key → Fact) :
    evaluate check_160e86615b3c_42 f = .opposed ↔ Opposed check_160e86615b3c_42 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第五十条（节选）　船舶、设施、人员海上遇险时，应当及时将遇险的时间、地点、遇险状况以及救助要求向海事部门报告。
阶段义务
-/
def check_160e86615b3c_50 : Clause := .duty "船舶、设施、人员海上遇险时" "" "及时将遇险的时间、地点、遇险状况以及救助要求向海事部门报告"
theorem rule_160e86615b3c_50 (f : Key → Fact) :
    evaluate check_160e86615b3c_50 f = .opposed ↔ Opposed check_160e86615b3c_50 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第五十一条（节选）　海事部门收到求救信号后，应当立即核实情况并及时向海救机构报告。
阶段义务
-/
def check_160e86615b3c_51 : Clause := .duty "海事部门收到求救信号后" "" "立即核实情况并及时向海救机构报告"
theorem rule_160e86615b3c_51 (f : Key → Fact) :
    evaluate check_160e86615b3c_51 f = .opposed ↔ Opposed check_160e86615b3c_51 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第五十六条（节选）　发生海上交通事故时，船舶、设施及其所有人或者经营人应当立即向海事部门报告。
阶段义务
-/
def check_160e86615b3c_56 : Clause := .duty "发生海上交通事故时" "船舶、设施及其所有人或者经营人" "立即向海事部门报告"
theorem rule_160e86615b3c_56 (f : Key → Fact) :
    evaluate check_160e86615b3c_56 f = .opposed ↔ Opposed check_160e86615b3c_56 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十条（节选）　区主管部门接到未按照规定分类投放、分类收集、分类运输、分类处理生活垃圾的报告后，应当在二十四小时内依法处理。
阶段义务
-/
def check_c9757f2a337c_40 : Clause := .duty "区主管部门接到未按照规定分类投放、分类收集、分类运输、分类处理生活垃圾的报告后" "" "在二十四小时内依法处理"
theorem rule_c9757f2a337c_40 (f : Key → Fact) :
    evaluate check_c9757f2a337c_40 f = .opposed ↔ Opposed check_c9757f2a337c_40 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第六十四条（节选）　有关部门、行业协会在开展文明单位、文明街道、文明社区、文明家庭等评选活动时，应当将生活垃圾分类情况纳入评选要求。
阶段义务
-/
def check_c9757f2a337c_64 : Clause := .duty "有关部门、行业协会在开展文明单位、文明街道、文明社区、文明家庭等评选活动时" "" "将生活垃圾分类情况纳入评选要求"
theorem rule_c9757f2a337c_64 (f : Key → Fact) :
    evaluate check_c9757f2a337c_64 f = .opposed ↔ Opposed check_c9757f2a337c_64 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十五条（节选）　建设项目竣工后，建设单位应当将节约用水设施竣工验收结果报水务主管部门备案。
阶段义务
-/
def check_cbe905faf8ac_25 : Clause := .duty "建设项目竣工后" "建设单位" "将节约用水设施竣工验收结果报水务主管部门备案"
theorem rule_cbe905faf8ac_25 (f : Key → Fact) :
    evaluate check_cbe905faf8ac_25 f = .opposed ↔ Opposed check_cbe905faf8ac_25 f :=
  opposed_iff _ _
example : probes check_cbe905faf8ac_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
