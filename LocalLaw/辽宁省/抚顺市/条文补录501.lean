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

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第八条（节选）　对具有明显旅游价值、功能的城市标志性建筑、步行街、历史文化景点、大型主题公园以及旅游景区（点）、宾馆饭店等建设项目编制修建性详细规划时，组织编制单位应当征求市、县（区）旅游行政管理部门的意见。
阶段义务
-/
def check_81282ad65c31_8 : Clause := .duty "对具有明显旅游价值、功能的城市标志性建筑、步行街、历史文化景点、大型主题公园以及旅游景区（点）、宾馆饭店等建设项目编制修建性详细规划时" "组织编制单位" "征求市、县（区）旅游行政管理部门的意见"
theorem rule_81282ad65c31_8 (f : Key → Fact) :
    evaluate check_81282ad65c31_8 f = .opposed ↔ Opposed check_81282ad65c31_8 f :=
  opposed_iff _ _
example : probes check_81282ad65c31_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十三条（节选）　市、县（区）人民政府及其有关部门在制定起草涉及民营经济组织利益的地方性法规、规章、公共政策、行政措施、技术标准或者发展规划时，应当广泛听取有关民营经济组织以及行业协会、商会等社会组织的意见和建议。
阶段义务
-/
def check_80aaaaa7d9dc_33 : Clause := .duty "市、县（区）人民政府及其有关部门在制定起草涉及民营经济组织利益的地方性法规、规章、公共政策、行政措施、技术标准或者发展规划时" "" "广泛听取有关民营经济组织以及行业协会、商会等社会组织的意见和建议"
theorem rule_80aaaaa7d9dc_33 (f : Key → Fact) :
    evaluate check_80aaaaa7d9dc_33 f = .opposed ↔ Opposed check_80aaaaa7d9dc_33 f :=
  opposed_iff _ _
example : probes check_80aaaaa7d9dc_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第九条（节选）　年度立法计划由主任会议通过后，应当报送省人民代表大会常务委员会法制工作机构。
阶段义务
-/
def check_b5313527971d_9 : Clause := .duty "年度立法计划由主任会议通过后" "" "报送省人民代表大会常务委员会法制工作机构"
theorem rule_b5313527971d_9 (f : Key → Fact) :
    evaluate check_b5313527971d_9 f = .opposed ↔ Opposed check_b5313527971d_9 f :=
  opposed_iff _ _
example : probes check_b5313527971d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第二十八条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_b5313527971d_28 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_b5313527971d_28 (f : Key → Fact) :
    evaluate check_b5313527971d_28 f = .opposed ↔ Opposed check_b5313527971d_28 f :=
  opposed_iff _ _
example : probes check_b5313527971d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_b5313527971d_32 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_b5313527971d_32 (f : Key → Fact) :
    evaluate check_b5313527971d_32 f = .opposed ↔ Opposed check_b5313527971d_32 f :=
  opposed_iff _ _
example : probes check_b5313527971d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第五十二条（节选）　地方性法规修改后，常务委员会应当及时公布修改该地方性法规的决定和新的地方性法规文本。
阶段义务
-/
def check_b5313527971d_52 : Clause := .duty "地方性法规修改后" "常务委员会" "及时公布修改该地方性法规的决定和新的地方性法规文本"
theorem rule_b5313527971d_52 (f : Key → Fact) :
    evaluate check_b5313527971d_52 f = .opposed ↔ Opposed check_b5313527971d_52 f :=
  opposed_iff _ _
example : probes check_b5313527971d_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十八条（节选）　城乡规划主管部门在办理涉及防洪、水利设施的建设项目规划审批前，应当征求水行政主管部门的意见。
阶段义务
-/
def check_65f26fa73389_28 : Clause := .duty "城乡规划主管部门在办理涉及防洪、水利设施的建设项目规划审批前" "" "征求水行政主管部门的意见"
theorem rule_65f26fa73389_28 (f : Key → Fact) :
    evaluate check_65f26fa73389_28 f = .opposed ↔ Opposed check_65f26fa73389_28 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第三十四条（节选）　建设单位在建设项目的工程放线前，应当在施工现场醒目位置设置建设工程规划公示牌。
阶段义务
-/
def check_65f26fa73389_34 : Clause := .duty "建设单位在建设项目的工程放线前" "" "在施工现场醒目位置设置建设工程规划公示牌"
theorem rule_65f26fa73389_34 (f : Key → Fact) :
    evaluate check_65f26fa73389_34 f = .opposed ↔ Opposed check_65f26fa73389_34 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三十七条（节选）　应急处置期间，公安、交通、城管等有关部门应当予以配合。
阶段义务
-/
def check_8169b94bbb00_37 : Clause := .duty "应急处置期间" "公安、交通、城管等有关部门" "予以配合"
theorem rule_8169b94bbb00_37 (f : Key → Fact) :
    evaluate check_8169b94bbb00_37 f = .opposed ↔ Opposed check_8169b94bbb00_37 f :=
  opposed_iff _ _
example : probes check_8169b94bbb00_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第二十二条（节选）　未经批准，任何单位和个人不得占用或者挖掘城市道路。
批准或同意等前提
-/
def check_2a502540e6cd_22 : Clause := .ban "未经批准" "任何单位和个人" "占用或者挖掘城市道路"
theorem rule_2a502540e6cd_22 (f : Key → Fact) :
    evaluate check_2a502540e6cd_22 f = .opposed ↔ Opposed check_2a502540e6cd_22 f :=
  opposed_iff _ _
example : probes check_2a502540e6cd_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第三十五条（节选）　未经批准，任何单位和个人不得依附桥涵敷设管线。
批准或同意等前提
-/
def check_2a502540e6cd_35 : Clause := .ban "未经批准" "任何单位和个人" "依附桥涵敷设管线"
theorem rule_2a502540e6cd_35 (f : Key → Fact) :
    evaluate check_2a502540e6cd_35 f = .opposed ↔ Opposed check_2a502540e6cd_35 f :=
  opposed_iff _ _
example : probes check_2a502540e6cd_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第七条（节选）　市、县人民政府及有关行政管理部门对客运出租汽车行业的发展和管理作出重要决策前，应当征求行业协会的意见。
阶段义务
-/
def check_b84f5c8a54a7_7 : Clause := .duty "市、县人民政府及有关行政管理部门对客运出租汽车行业的发展和管理作出重要决策前" "" "征求行业协会的意见"
theorem rule_b84f5c8a54a7_7 (f : Key → Fact) :
    evaluate check_b84f5c8a54a7_7 f = .opposed ↔ Opposed check_b84f5c8a54a7_7 f :=
  opposed_iff _ _
example : probes check_b84f5c8a54a7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十条（节选）　自然资源部门在审查建设项目设计方案时，应当征求同级民政部门意见。
阶段义务
-/
def check_2adb98857260_10 : Clause := .duty "自然资源部门在审查建设项目设计方案时" "" "征求同级民政部门意见"
theorem rule_2adb98857260_10 (f : Key → Fact) :
    evaluate check_2adb98857260_10 f = .opposed ↔ Opposed check_2adb98857260_10 f :=
  opposed_iff _ _
example : probes check_2adb98857260_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十六条（节选）　建设单位组织项目工程验收和分户验收时，应当通知前期物业服务人参与。
阶段义务
-/
def check_59f22f234ef8_26 : Clause := .duty "建设单位组织项目工程验收和分户验收时" "" "通知前期物业服务人参与"
theorem rule_59f22f234ef8_26 (f : Key → Fact) :
    evaluate check_59f22f234ef8_26 f = .opposed ↔ Opposed check_59f22f234ef8_26 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十七条（节选）　建设单位在销售物业之前，应当制定临时管理规约并向物业买受人予以说明。
阶段义务
-/
def check_59f22f234ef8_27 : Clause := .duty "建设单位在销售物业之前" "" "制定临时管理规约并向物业买受人予以说明"
theorem rule_59f22f234ef8_27 (f : Key → Fact) :
    evaluate check_59f22f234ef8_27 f = .opposed ↔ Opposed check_59f22f234ef8_27 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十三条（节选）　城乡规划主管部门在规划许可、竣工验收过程中，应当对物业服务用房建筑面积、位置等作为规划设计指标进行审查。
阶段义务
-/
def check_59f22f234ef8_33 : Clause := .duty "城乡规划主管部门在规划许可、竣工验收过程中" "" "对物业服务用房建筑面积、位置等作为规划设计指标进行审查"
theorem rule_59f22f234ef8_33 (f : Key → Fact) :
    evaluate check_59f22f234ef8_33 f = .opposed ↔ Opposed check_59f22f234ef8_33 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十七条（节选）　物业服务人在维护物业管理区域内的公共秩序时，不得侵害公民的合法权益。
阶段禁止
-/
def check_59f22f234ef8_37 : Clause := .ban "物业服务人在维护物业管理区域内的公共秩序时" "" "侵害公民的合法权益"
theorem rule_59f22f234ef8_37 (f : Key → Fact) :
    evaluate check_59f22f234ef8_37 f = .opposed ↔ Opposed check_59f22f234ef8_37 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第十五条（节选）　在编制历史文化名城名镇名村、历史文化街区、历史建筑、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时，应当体现红色资源保护利用的要求。
阶段义务
-/
def check_b828ce1a951d_15 : Clause := .duty "在编制历史文化名城名镇名村、历史文化街区、历史建筑、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时" "" "体现红色资源保护利用的要求"
theorem rule_b828ce1a951d_15 (f : Key → Fact) :
    evaluate check_b828ce1a951d_15 f = .opposed ↔ Opposed check_b828ce1a951d_15 f :=
  opposed_iff _ _
example : probes check_b828ce1a951d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
