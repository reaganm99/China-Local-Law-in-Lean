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
第十条（节选）　市、县（区）人民政府自然资源主管部门在住宅区建设项目规划许可和规划条件核实过程中，应当审查住宅区基础设施和配套公共服务设施的设计指标及其具体部位。
阶段义务
-/
def check_2b54dc849111_10 : Clause := .duty "市、县（区）人民政府自然资源主管部门在住宅区建设项目规划许可和规划条件核实过程中" "" "审查住宅区基础设施和配套公共服务设施的设计指标及其具体部位"
theorem rule_2b54dc849111_10 (f : Key → Fact) :
    evaluate check_2b54dc849111_10 f = .opposed ↔ Opposed check_2b54dc849111_10 f :=
  opposed_iff _ _
example : probes check_2b54dc849111_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第四十四条（节选）　城市管理等有关主管部门在接到报告后，应当依法对违法行为予以制止或者处理。
阶段义务
-/
def check_2b54dc849111_44 : Clause := .duty "城市管理等有关主管部门在接到报告后" "" "依法对违法行为予以制止或者处理"
theorem rule_2b54dc849111_44 (f : Key → Fact) :
    evaluate check_2b54dc849111_44 f = .opposed ↔ Opposed check_2b54dc849111_44 f :=
  opposed_iff _ _
example : probes check_2b54dc849111_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第九条（节选）　取得建设工程规划许可证的地下管线工程竣工后，建设单位应当向自然资源主管部门申请规划条件核实。
阶段义务
-/
def check_d8dcdb765c55_9 : Clause := .duty "取得建设工程规划许可证的地下管线工程竣工后" "建设单位" "向自然资源主管部门申请规划条件核实"
theorem rule_d8dcdb765c55_9 (f : Key → Fact) :
    evaluate check_d8dcdb765c55_9 f = .opposed ↔ Opposed check_d8dcdb765c55_9 f :=
  opposed_iff _ _
example : probes check_d8dcdb765c55_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十九条（节选）　电动自行车道路交通违法行为被交通技术监控设备记录确认后，公安机关交通管理部门应当通知电动自行车所有人并提供查询。
阶段义务
-/
def check_3508e9d211d4_19 : Clause := .duty "电动自行车道路交通违法行为被交通技术监控设备记录确认后" "公安机关交通管理部门" "通知电动自行车所有人并提供查询"
theorem rule_3508e9d211d4_19 (f : Key → Fact) :
    evaluate check_3508e9d211d4_19 f = .opposed ↔ Opposed check_3508e9d211d4_19 f :=
  opposed_iff _ _
example : probes check_3508e9d211d4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第二十条（节选）　驾驶人接受罚款处罚后，应当及时退还扣留车辆。
阶段义务
-/
def check_3508e9d211d4_20 : Clause := .duty "驾驶人接受罚款处罚后" "" "及时退还扣留车辆"
theorem rule_3508e9d211d4_20 (f : Key → Fact) :
    evaluate check_3508e9d211d4_20 f = .opposed ↔ Opposed check_3508e9d211d4_20 f :=
  opposed_iff _ _
example : probes check_3508e9d211d4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十条（节选）　有关机关、单位提出立法建议项目时，应当说明立法依据、立法的必要性和可行性、法规拟规范的主要内容等。
阶段义务
-/
def check_69034bfeb53f_10 : Clause := .duty "有关机关、单位提出立法建议项目时" "" "说明立法依据、立法的必要性和可行性、法规拟规范的主要内容等"
theorem rule_69034bfeb53f_10 (f : Key → Fact) :
    evaluate check_69034bfeb53f_10 f = .opposed ↔ Opposed check_69034bfeb53f_10 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十三条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_69034bfeb53f_33 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_69034bfeb53f_33 (f : Key → Fact) :
    evaluate check_69034bfeb53f_33 f = .opposed ↔ Opposed check_69034bfeb53f_33 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第五十一条（节选）　法规和法规解释公布后，应当及时在《抚州市人民代表大会常务委员会公报》《抚州日报》和抚州人大网站等媒体上刊载。
阶段义务
-/
def check_69034bfeb53f_51 : Clause := .duty "法规和法规解释公布后" "" "及时在《抚州市人民代表大会常务委员会公报》《抚州日报》和抚州人大网站等媒体上刊载"
theorem rule_69034bfeb53f_51 (f : Key → Fact) :
    evaluate check_69034bfeb53f_51 f = .opposed ↔ Opposed check_69034bfeb53f_51 f :=
  opposed_iff _ _
example : probes check_69034bfeb53f_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
