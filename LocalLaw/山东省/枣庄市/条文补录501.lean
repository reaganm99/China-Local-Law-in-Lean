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

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十六条（节选）　行政机关为实现行政管理目的有多种行政措施可供选择时，应当依法采用对市场主体权益影响最小的行政措施。
阶段义务
-/
def check_41a42e14d482_46 : Clause := .duty "行政机关为实现行政管理目的有多种行政措施可供选择时" "" "依法采用对市场主体权益影响最小的行政措施"
theorem rule_41a42e14d482_46 (f : Key → Fact) :
    evaluate check_41a42e14d482_46 f = .opposed ↔ Opposed check_41a42e14d482_46 f :=
  opposed_iff _ _
example : probes check_41a42e14d482_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三十二条（节选）　公安机关交通管理部门在非严管路段查处停车违法行为时，应当通过短信、电话等方式通知车主限时驶离。
阶段义务
-/
def check_69a74300a38c_32 : Clause := .duty "公安机关交通管理部门在非严管路段查处停车违法行为时" "" "通过短信、电话等方式通知车主限时驶离"
theorem rule_69a74300a38c_32 (f : Key → Fact) :
    evaluate check_69a74300a38c_32 f = .opposed ↔ Opposed check_69a74300a38c_32 f :=
  opposed_iff _ _
example : probes check_69a74300a38c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十六条（节选）　农村公路建设项目完工后，应当按照国家有关规定组织交工、竣工验收。
阶段义务
-/
def check_896bd4a8338d_16 : Clause := .duty "农村公路建设项目完工后" "" "按照国家有关规定组织交工、竣工验收"
theorem rule_896bd4a8338d_16 (f : Key → Fact) :
    evaluate check_896bd4a8338d_16 f = .opposed ↔ Opposed check_896bd4a8338d_16 f :=
  opposed_iff _ _
example : probes check_896bd4a8338d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第三十四条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_1a1ff0c24bb8_34 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_1a1ff0c24bb8_34 (f : Key → Fact) :
    evaluate check_1a1ff0c24bb8_34 f = .opposed ↔ Opposed check_1a1ff0c24bb8_34 f :=
  opposed_iff _ _
example : probes check_1a1ff0c24bb8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第十一条（节选）　古树名木认定公布后，应当划定保护范围。
阶段义务
-/
def check_2063620f0223_11 : Clause := .duty "古树名木认定公布后" "" "划定保护范围"
theorem rule_2063620f0223_11 (f : Key → Fact) :
    evaluate check_2063620f0223_11 f = .opposed ↔ Opposed check_2063620f0223_11 f :=
  opposed_iff _ _
example : probes check_2063620f0223_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第五条（节选）　未经批准，任何单位和个人不得擅自决定对地名进行命名、更名。
批准或同意等前提
-/
def check_5d1fd4a28513_5 : Clause := .ban "未经批准" "任何单位和个人" "擅自决定对地名进行命名、更名"
theorem rule_5d1fd4a28513_5 (f : Key → Fact) :
    evaluate check_5d1fd4a28513_5 f = .opposed ↔ Opposed check_5d1fd4a28513_5 f :=
  opposed_iff _ _
example : probes check_5d1fd4a28513_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第二十八条（节选）　改建、扩建城市道路时，应当采取避让、移植等措施保护原有大型乔木。
阶段义务
-/
def check_51c709f4ad2e_28 : Clause := .duty "改建、扩建城市道路时" "" "采取避让、移植等措施保护原有大型乔木"
theorem rule_51c709f4ad2e_28 (f : Key → Fact) :
    evaluate check_51c709f4ad2e_28 f = .opposed ↔ Opposed check_51c709f4ad2e_28 f :=
  opposed_iff _ _
example : probes check_51c709f4ad2e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十条（节选）　大运河文化遗产保护名录报送批准前，应当广泛征求有关部门、专家和社会公众的意见。
阶段义务
-/
def check_fbddfb168f8a_10 : Clause := .duty "大运河文化遗产保护名录报送批准前" "" "广泛征求有关部门、专家和社会公众的意见"
theorem rule_fbddfb168f8a_10 (f : Key → Fact) :
    evaluate check_fbddfb168f8a_10 f = .opposed ↔ Opposed check_fbddfb168f8a_10 f :=
  opposed_iff _ _
example : probes check_fbddfb168f8a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十五条（节选）　在大运河沿线可能存在地下文物的区域进行土地出让、划拨前，市人民政府应当依法报请省文物行政部门组织考古调查、勘探。
阶段义务
-/
def check_fbddfb168f8a_15 : Clause := .duty "在大运河沿线可能存在地下文物的区域进行土地出让、划拨前" "市人民政府" "依法报请省文物行政部门组织考古调查、勘探"
theorem rule_fbddfb168f8a_15 (f : Key → Fact) :
    evaluate check_fbddfb168f8a_15 f = .opposed ↔ Opposed check_fbddfb168f8a_15 f :=
  opposed_iff _ _
example : probes check_fbddfb168f8a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十六条（节选）　涉及燃气设施的建设工程施工前，建设单位或者施工单位应当查明施工范围内燃气设施相关情况。
阶段义务
-/
def check_82a418a2be96_36 : Clause := .duty "涉及燃气设施的建设工程施工前" "建设单位或者施工单位" "查明施工范围内燃气设施相关情况"
theorem rule_82a418a2be96_36 (f : Key → Fact) :
    evaluate check_82a418a2be96_36 f = .opposed ↔ Opposed check_82a418a2be96_36 f :=
  opposed_iff _ _
example : probes check_82a418a2be96_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第三十一条（节选）　电梯检验、检测机构在本市首次开展电梯检验、检测工作前，应当书面告知市特种设备安全监督管理部门。
阶段义务
-/
def check_89b9dfa76827_31 : Clause := .duty "电梯检验、检测机构在本市首次开展电梯检验、检测工作前" "" "书面告知市特种设备安全监督管理部门"
theorem rule_89b9dfa76827_31 (f : Key → Fact) :
    evaluate check_89b9dfa76827_31 f = .opposed ↔ Opposed check_89b9dfa76827_31 f :=
  opposed_iff _ _
example : probes check_89b9dfa76827_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第四十三条（节选）　维护保养单位接到电梯困人故障报告后，应当安排维护保养人员在三十分钟内赶到现场实施救援。
阶段义务
-/
def check_89b9dfa76827_43 : Clause := .duty "维护保养单位接到电梯困人故障报告后" "" "安排维护保养人员在三十分钟内赶到现场实施救援"
theorem rule_89b9dfa76827_43 (f : Key → Fact) :
    evaluate check_89b9dfa76827_43 f = .opposed ↔ Opposed check_89b9dfa76827_43 f :=
  opposed_iff _ _
example : probes check_89b9dfa76827_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
