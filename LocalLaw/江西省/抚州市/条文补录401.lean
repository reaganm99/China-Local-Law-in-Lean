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

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第十四条（节选）　业主或者物业使用人变更联系方式的，应当及时告知建设单位、业主委员会或者物业服务企业。
条件义务
-/
def check_2b54dc849111_14 : Clause := .duty "业主或者物业使用人变更联系方式的" "" "及时告知建设单位、业主委员会或者物业服务企业"
theorem rule_2b54dc849111_14 (f : Key → Fact) :
    evaluate check_2b54dc849111_14 f = .opposed ↔ Opposed check_2b54dc849111_14 f :=
  opposed_iff _ _
example : probes check_2b54dc849111_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十四条（节选）　业主共同决定实行自行管理的，应当接受物业所在地的街道办事处或者乡镇人民政府、居（村）民委员会的监督和指导。
条件义务
-/
def check_2b54dc849111_34 : Clause := .duty "业主共同决定实行自行管理的" "" "接受物业所在地的街道办事处或者乡镇人民政府、居（村）民委员会的监督和指导"
theorem rule_2b54dc849111_34 (f : Key → Fact) :
    evaluate check_2b54dc849111_34 f = .opposed ↔ Opposed check_2b54dc849111_34 f :=
  opposed_iff _ _
example : probes check_2b54dc849111_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十五条（节选）　共有物业遭人为损坏的，物业服务企业、业主委员会应当要求责任人承担修复或者赔偿责任。
条件义务
-/
def check_2b54dc849111_35 : Clause := .duty "共有物业遭人为损坏的" "物业服务企业、业主委员会" "要求责任人承担修复或者赔偿责任"
theorem rule_2b54dc849111_35 (f : Key → Fact) :
    evaluate check_2b54dc849111_35 f = .opposed ↔ Opposed check_2b54dc849111_35 f :=
  opposed_iff _ _
example : probes check_2b54dc849111_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第四十二条（节选）　业主或者物业使用人装修物业的，应当事先告知物业服务企业。
条件义务
-/
def check_2b54dc849111_42 : Clause := .duty "业主或者物业使用人装修物业的" "" "事先告知物业服务企业"
theorem rule_2b54dc849111_42 (f : Key → Fact) :
    evaluate check_2b54dc849111_42 f = .opposed ↔ Opposed check_2b54dc849111_42 f :=
  opposed_iff _ _
example : probes check_2b54dc849111_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第十七条（节选）　市场监督管理部门应当依法处理，并反馈处理结果。
并列义务
-/
def check_7de882cb0b8e_17 : Clause := .both "市场监督管理部门" "依法处理" "反馈处理结果"
theorem rule_7de882cb0b8e_17 (f : Key → Fact) :
    evaluate check_7de882cb0b8e_17 f = .opposed ↔ Opposed check_7de882cb0b8e_17 f :=
  opposed_iff _ _
example : probes check_7de882cb0b8e_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第三条（节选）　企业研发投入达到市、县（区）人民政府补助标准的，市、县（区）人民政府应当给予财政补助。
条件义务
-/
def check_7ff552eea3f1_3 : Clause := .duty "企业研发投入达到市、县（区）人民政府补助标准的" "市、县（区）人民政府" "给予财政补助"
theorem rule_7ff552eea3f1_3 (f : Key → Fact) :
    evaluate check_7ff552eea3f1_3 f = .opposed ↔ Opposed check_7ff552eea3f1_3 f :=
  opposed_iff _ _
example : probes check_7ff552eea3f1_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第十六条（节选）　携带未在本市登记的犬只进入本市的，应当持有效的检疫证明和狂犬病免疫证明。
条件义务
-/
def check_ed088fda0b03_16 : Clause := .duty "携带未在本市登记的犬只进入本市的" "" "持有效的检疫证明和狂犬病免疫证明"
theorem rule_ed088fda0b03_16 (f : Key → Fact) :
    evaluate check_ed088fda0b03_16 f = .opposed ↔ Opposed check_ed088fda0b03_16 f :=
  opposed_iff _ _
example : probes check_ed088fda0b03_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第二十一条（节选）　市、县（区）人民政府应当统筹规划建设动物和动物产品无害化处理场所，并向社会公布。
并列义务
-/
def check_ed088fda0b03_21 : Clause := .both "市、县（区）人民政府" "统筹规划建设动物和动物产品无害化处理场所" "向社会公布"
theorem rule_ed088fda0b03_21 (f : Key → Fact) :
    evaluate check_ed088fda0b03_21 f = .opposed ↔ Opposed check_ed088fda0b03_21 f :=
  opposed_iff _ _
example : probes check_ed088fda0b03_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第七条（节选）　新建、改建、扩建地下管线的，建设单位应当向自然资源主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_d8dcdb765c55_7 : Clause := .duty "新建、改建、扩建地下管线的" "建设单位" "向自然资源主管部门申请办理建设工程规划许可证"
theorem rule_d8dcdb765c55_7 (f : Key → Fact) :
    evaluate check_d8dcdb765c55_7 f = .opposed ↔ Opposed check_d8dcdb765c55_7 f :=
  opposed_iff _ _
example : probes check_d8dcdb765c55_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第八条（节选）　未经验线或者验线不合格的，不得开工建设。
条件禁止
-/
def check_d8dcdb765c55_8 : Clause := .ban "未经验线或者验线不合格的" "" "开工建设"
theorem rule_d8dcdb765c55_8 (f : Key → Fact) :
    evaluate check_d8dcdb765c55_8 f = .opposed ↔ Opposed check_d8dcdb765c55_8 f :=
  opposed_iff _ _
example : probes check_d8dcdb765c55_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十四条（节选）　地下管线工程施工临时占用或者挖掘由城市管理部门管理的城市道路的，建设单位应当按照规定交纳城市道路占用费或者城市道路挖掘修复费。
条件义务
-/
def check_d8dcdb765c55_14 : Clause := .duty "地下管线工程施工临时占用或者挖掘由城市管理部门管理的城市道路的" "建设单位" "按照规定交纳城市道路占用费或者城市道路挖掘修复费"
theorem rule_d8dcdb765c55_14 (f : Key → Fact) :
    evaluate check_d8dcdb765c55_14 f = .opposed ↔ Opposed check_d8dcdb765c55_14 f :=
  opposed_iff _ _
example : probes check_d8dcdb765c55_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第三十五条（节选）　建设工程施工中发现未建档地下管线的，建设单位应当及时报告自然资源、住房和城乡建设主管部门。
条件义务
-/
def check_d8dcdb765c55_35 : Clause := .duty "建设工程施工中发现未建档地下管线的" "建设单位" "及时报告自然资源、住房和城乡建设主管部门"
theorem rule_d8dcdb765c55_35 (f : Key → Fact) :
    evaluate check_d8dcdb765c55_35 f = .opposed ↔ Opposed check_d8dcdb765c55_35 f :=
  opposed_iff _ _
example : probes check_d8dcdb765c55_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十二条（节选）　电动自行车号牌、登记证丢失或者损毁的，车辆所有人应当向公安机关交通管理部门申请补领或者换领。
条件义务
-/
def check_3508e9d211d4_12 : Clause := .duty "电动自行车号牌、登记证丢失或者损毁的" "车辆所有人" "向公安机关交通管理部门申请补领或者换领"
theorem rule_3508e9d211d4_12 (f : Key → Fact) :
    evaluate check_3508e9d211d4_12 f = .opposed ↔ Opposed check_3508e9d211d4_12 f :=
  opposed_iff _ _
example : probes check_3508e9d211d4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十二条（节选）　法规草案不能按照年度立法计划预定时间提请常务委员会会议审议的，提请机关应当向主任会议书面说明推迟理由及时间。
条件义务
-/
def check_69034bfeb53f_12 : Clause := .duty "法规草案不能按照年度立法计划预定时间提请常务委员会会议审议的" "提请机关" "向主任会议书面说明推迟理由及时间"
theorem rule_69034bfeb53f_12 (f : Key → Fact) :
    evaluate check_69034bfeb53f_12 f = .opposed ↔ Opposed check_69034bfeb53f_12 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十七条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_69034bfeb53f_17 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_69034bfeb53f_17 (f : Key → Fact) :
    evaluate check_69034bfeb53f_17 f = .opposed ↔ Opposed check_69034bfeb53f_17 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二十六条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_69034bfeb53f_26 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_69034bfeb53f_26 (f : Key → Fact) :
    evaluate check_69034bfeb53f_26 f = .opposed ↔ Opposed check_69034bfeb53f_26 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十二条（节选）　对有关专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的，应当向有关的专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_69034bfeb53f_32 : Clause := .duty "对有关专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的" "" "向有关的专门委员会或者常务委员会工作机构反馈"
theorem rule_69034bfeb53f_32 (f : Key → Fact) :
    evaluate check_69034bfeb53f_32 f = .opposed ↔ Opposed check_69034bfeb53f_32 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十四条（节选）　法规案涉及老年人、妇女、未成年人和残疾人等群体权益重大问题的，应当听取有关群体和组织的意见。
条件义务
-/
def check_69034bfeb53f_34 : Clause := .duty "法规案涉及老年人、妇女、未成年人和残疾人等群体权益重大问题的" "" "听取有关群体和组织的意见"
theorem rule_69034bfeb53f_34 (f : Key → Fact) :
    evaluate check_69034bfeb53f_34 f = .opposed ↔ Opposed check_69034bfeb53f_34 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第五十九条（节选）　本市法规施行后上位法制定、修改或者废止的，本市法规的实施部门应当及时提出是否修改或者废止该法规的意见和建议。
条件义务
-/
def check_69034bfeb53f_59 : Clause := .duty "本市法规施行后上位法制定、修改或者废止的" "本市法规的实施部门" "及时提出是否修改或者废止该法规的意见和建议"
theorem rule_69034bfeb53f_59 (f : Key → Fact) :
    evaluate check_69034bfeb53f_59 f = .opposed ↔ Opposed check_69034bfeb53f_59 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十条（节选）　责任牌信息发生变更的，责任人应当及时报告市、县（区）人民政府城市管理部门予以更换。
条件义务
-/
def check_8a5e562fd23f_10 : Clause := .duty "责任牌信息发生变更的" "责任人" "及时报告市、县（区）人民政府城市管理部门予以更换"
theorem rule_8a5e562fd23f_10 (f : Key → Fact) :
    evaluate check_8a5e562fd23f_10 f = .opposed ↔ Opposed check_8a5e562fd23f_10 f :=
  opposed_iff _ _
example : probes check_8a5e562fd23f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
