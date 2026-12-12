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

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第九条（节选）　市、县自然资源主管部门在确定新设置中小学校、幼儿园的建设用地规划红线前，应当征求教育行政部门的意见。
阶段义务
-/
def check_b0480dd66ff8_9 : Clause := .duty "市、县自然资源主管部门在确定新设置中小学校、幼儿园的建设用地规划红线前" "" "征求教育行政部门的意见"
theorem rule_b0480dd66ff8_9 (f : Key → Fact) :
    evaluate check_b0480dd66ff8_9 f = .opposed ↔ Opposed check_b0480dd66ff8_9 f :=
  opposed_iff _ _
example : probes check_b0480dd66ff8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十五条（节选）　市、县住房和城乡建设主管部门在编制住宅建设项目建设条件意见书时，应当征求同级教育行政部门的意见。
阶段义务
-/
def check_b0480dd66ff8_15 : Clause := .duty "市、县住房和城乡建设主管部门在编制住宅建设项目建设条件意见书时" "" "征求同级教育行政部门的意见"
theorem rule_b0480dd66ff8_15 (f : Key → Fact) :
    evaluate check_b0480dd66ff8_15 f = .opposed ↔ Opposed check_b0480dd66ff8_15 f :=
  opposed_iff _ _
example : probes check_b0480dd66ff8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十三条（节选）　自然资源主管部门在审批中小学校、幼儿园建设总平面图和建设工程设计方案时，应当书面征求教育行政部门意见。
阶段义务
-/
def check_b0480dd66ff8_23 : Clause := .duty "自然资源主管部门在审批中小学校、幼儿园建设总平面图和建设工程设计方案时" "" "书面征求教育行政部门意见"
theorem rule_b0480dd66ff8_23 (f : Key → Fact) :
    evaluate check_b0480dd66ff8_23 f = .opposed ↔ Opposed check_b0480dd66ff8_23 f :=
  opposed_iff _ _
example : probes check_b0480dd66ff8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第十三条（节选）　建设工程竣工后，市自然资源管理部门应当就停车场建设是否符合规划条件进行核实。
阶段义务
-/
def check_22daafd5699d_13 : Clause := .duty "建设工程竣工后" "市自然资源管理部门" "就停车场建设是否符合规划条件进行核实"
theorem rule_22daafd5699d_13 (f : Key → Fact) :
    evaluate check_22daafd5699d_13 f = .opposed ↔ Opposed check_22daafd5699d_13 f :=
  opposed_iff _ _
example : probes check_22daafd5699d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十二条（节选）　自然资源主管部门在审定时，应当有园林绿化行政主管部门参加审查。
阶段义务
-/
def check_53f630ee850d_12 : Clause := .duty "自然资源主管部门在审定时" "" "有园林绿化行政主管部门参加审查"
theorem rule_53f630ee850d_12 (f : Key → Fact) :
    evaluate check_53f630ee850d_12 f = .opposed ↔ Opposed check_53f630ee850d_12 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三十二条（节选）　经监测噪声值超过规定音量限值时，应当立即减小音量或者停止使用乐器、音响器材。
阶段义务
-/
def check_53f630ee850d_32 : Clause := .duty "经监测噪声值超过规定音量限值时" "" "立即减小音量或者停止使用乐器、音响器材"
theorem rule_53f630ee850d_32 (f : Key → Fact) :
    evaluate check_53f630ee850d_32 f = .opposed ↔ Opposed check_53f630ee850d_32 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十条（节选）　市、县（市）人民政府自然资源部门作出规划许可前，应当征求同级文化广电和旅游、住房和城乡建设部门的意见。
阶段义务
-/
def check_341b2698eb44_20 : Clause := .duty "市、县（市）人民政府自然资源部门作出规划许可前" "" "征求同级文化广电和旅游、住房和城乡建设部门的意见"
theorem rule_341b2698eb44_20 (f : Key → Fact) :
    evaluate check_341b2698eb44_20 f = .opposed ↔ Opposed check_341b2698eb44_20 f :=
  opposed_iff _ _
example : probes check_341b2698eb44_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第七条（节选）　编制管廊专项规划时，应当征询管线单位、城市轨道交通和管廊的建设、运营单位等相关单位的意见。
阶段义务
-/
def check_a61a62e2ed06_7 : Clause := .duty "编制管廊专项规划时" "" "征询管线单位、城市轨道交通和管廊的建设、运营单位等相关单位的意见"
theorem rule_a61a62e2ed06_7 (f : Key → Fact) :
    evaluate check_a61a62e2ed06_7 f = .opposed ↔ Opposed check_a61a62e2ed06_7 f :=
  opposed_iff _ _
example : probes check_a61a62e2ed06_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第十三条（节选）　政府投资建设的管廊建设工程竣工验收合格后，应当移交给政府确定的管廊运营单位运营和维护管理。
阶段义务
-/
def check_a61a62e2ed06_13 : Clause := .duty "政府投资建设的管廊建设工程竣工验收合格后" "" "移交给政府确定的管廊运营单位运营和维护管理"
theorem rule_a61a62e2ed06_13 (f : Key → Fact) :
    evaluate check_a61a62e2ed06_13 f = .opposed ↔ Opposed check_a61a62e2ed06_13 f :=
  opposed_iff _ _
example : probes check_a61a62e2ed06_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十二条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_1cf7b48db569_42 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_1cf7b48db569_42 (f : Key → Fact) :
    evaluate check_1cf7b48db569_42 f = .opposed ↔ Opposed check_1cf7b48db569_42 f :=
  opposed_iff _ _
example : probes check_1cf7b48db569_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四十三条（节选）　乡（镇）人民政府在编制村庄规划时，应当将村民居住区和牲畜饲养区、生活垃圾集中堆放点分离。
阶段义务
-/
def check_51533e75f860_43 : Clause := .duty "乡（镇）人民政府在编制村庄规划时" "" "将村民居住区和牲畜饲养区、生活垃圾集中堆放点分离"
theorem rule_51533e75f860_43 (f : Key → Fact) :
    evaluate check_51533e75f860_43 f = .opposed ↔ Opposed check_51533e75f860_43 f :=
  opposed_iff _ _
example : probes check_51533e75f860_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四十九条（节选）　建设单位在进行新区开发、旧区改造、建设大型公用建筑以及房地产开发项目建设时，应当依照有关规定配套建设公共厕所和生活垃圾的收集、处理等环境卫生设施。
阶段义务
-/
def check_51533e75f860_49 : Clause := .duty "建设单位在进行新区开发、旧区改造、建设大型公用建筑以及房地产开发项目建设时" "" "依照有关规定配套建设公共厕所和生活垃圾的收集、处理等环境卫生设施"
theorem rule_51533e75f860_49 (f : Key → Fact) :
    evaluate check_51533e75f860_49 f = .opposed ↔ Opposed check_51533e75f860_49 f :=
  opposed_iff _ _
example : probes check_51533e75f860_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十条（节选）　城市公共供水工程验收合格后，建设单位应当将供水设施及相关资料移交城市供水企业统一管理。
阶段义务
-/
def check_517714ca337b_10 : Clause := .duty "城市公共供水工程验收合格后" "建设单位" "将供水设施及相关资料移交城市供水企业统一管理"
theorem rule_517714ca337b_10 (f : Key → Fact) :
    evaluate check_517714ca337b_10 f = .opposed ↔ Opposed check_517714ca337b_10 f :=
  opposed_iff _ _
example : probes check_517714ca337b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第五条（节选）　桥梁竣工后，应当按照国家有关建设程序组织竣工验收。
阶段义务
-/
def check_3146eda80855_5 : Clause := .duty "桥梁竣工后" "" "按照国家有关建设程序组织竣工验收"
theorem rule_3146eda80855_5 (f : Key → Fact) :
    evaluate check_3146eda80855_5 f = .opposed ↔ Opposed check_3146eda80855_5 f :=
  opposed_iff _ _
example : probes check_3146eda80855_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十二条（节选）　有关部门在审批涉及湿地公园的建设项目的建设用地许可、建设工程规划许可、环境影响评价文件前，应当征求管理机构的意见。
阶段义务
-/
def check_73f5c7c48a90_12 : Clause := .duty "有关部门在审批涉及湿地公园的建设项目的建设用地许可、建设工程规划许可、环境影响评价文件前" "" "征求管理机构的意见"
theorem rule_73f5c7c48a90_12 (f : Key → Fact) :
    evaluate check_73f5c7c48a90_12 f = .opposed ↔ Opposed check_73f5c7c48a90_12 f :=
  opposed_iff _ _
example : probes check_73f5c7c48a90_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十条（节选）　保护责任人发现危害历史建筑安全的险情时，应当立即采取救护措施并向古镇保护管理机构、江西镇人民政府报告。
阶段义务
-/
def check_7983f969d207_20 : Clause := .duty "保护责任人发现危害历史建筑安全的险情时" "" "立即采取救护措施并向古镇保护管理机构、江西镇人民政府报告"
theorem rule_7983f969d207_20 (f : Key → Fact) :
    evaluate check_7983f969d207_20 f = .opposed ↔ Opposed check_7983f969d207_20 f :=
  opposed_iff _ _
example : probes check_7983f969d207_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十二条（节选）　国家规定允许土葬的少数民族公民死亡后，应当在政府划定的区域内土葬。
阶段义务
-/
def check_cb2c1575f409_12 : Clause := .duty "国家规定允许土葬的少数民族公民死亡后" "" "在政府划定的区域内土葬"
theorem rule_cb2c1575f409_12 (f : Key → Fact) :
    evaluate check_cb2c1575f409_12 f = .opposed ↔ Opposed check_cb2c1575f409_12 f :=
  opposed_iff _ _
example : probes check_cb2c1575f409_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十二条（节选）　房地产开发企业预（销）售新建居民住宅时，应当在居民住宅销售场所公示该建设项目的环境噪声影响评价文件。
阶段义务
-/
def check_19822b9404c3_12 : Clause := .duty "房地产开发企业预（销）售新建居民住宅时" "" "在居民住宅销售场所公示该建设项目的环境噪声影响评价文件"
theorem rule_19822b9404c3_12 (f : Key → Fact) :
    evaluate check_19822b9404c3_12 f = .opposed ↔ Opposed check_19822b9404c3_12 f :=
  opposed_iff _ _
example : probes check_19822b9404c3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十条（节选）　有关部门组织编制国土空间规划时，应当统筹考虑城乡生活垃圾资源化利用和无害化处置的需要。
阶段义务
-/
def check_6a263c1c4962_10 : Clause := .duty "有关部门组织编制国土空间规划时" "" "统筹考虑城乡生活垃圾资源化利用和无害化处置的需要"
theorem rule_6a263c1c4962_10 (f : Key → Fact) :
    evaluate check_6a263c1c4962_10 f = .opposed ↔ Opposed check_6a263c1c4962_10 f :=
  opposed_iff _ _
example : probes check_6a263c1c4962_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第二十二条（节选）　急救医护人员在执行急救医疗任务时，应当统一着装、佩戴统一标识。
阶段义务
-/
def check_22dd605bb453_22 : Clause := .duty "急救医护人员在执行急救医疗任务时" "" "统一着装、佩戴统一标识"
theorem rule_22dd605bb453_22 (f : Key → Fact) :
    evaluate check_22dd605bb453_22 f = .opposed ↔ Opposed check_22dd605bb453_22 f :=
  opposed_iff _ _
example : probes check_22dd605bb453_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第六条（节选）　未经当事人同意，不得向其本人或者其住宅、商铺、交通工具等发送小广告。
批准或同意等前提
-/
def check_cdbf14db2846_6 : Clause := .ban "未经当事人同意" "" "向其本人或者其住宅、商铺、交通工具等发送小广告"
theorem rule_cdbf14db2846_6 (f : Key → Fact) :
    evaluate check_cdbf14db2846_6 f = .opposed ↔ Opposed check_cdbf14db2846_6 f :=
  opposed_iff _ _
example : probes check_cdbf14db2846_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第六条（节选）　注册登记时，公安机关交通管理部门应当对电动自行车、残疾人机动轮椅车驾驶人进行道路交通安全教育。
阶段义务
-/
def check_c0ea741b3101_6 : Clause := .duty "注册登记时" "公安机关交通管理部门" "对电动自行车、残疾人机动轮椅车驾驶人进行道路交通安全教育"
theorem rule_c0ea741b3101_6 (f : Key → Fact) :
    evaluate check_c0ea741b3101_6 f = .opposed ↔ Opposed check_c0ea741b3101_6 f :=
  opposed_iff _ _
example : probes check_c0ea741b3101_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十四条（节选）　机动车右转进入沿街单位、小区时，应当在最右侧机动车道依次排队进入。
阶段义务
-/
def check_c0ea741b3101_24 : Clause := .duty "机动车右转进入沿街单位、小区时" "" "在最右侧机动车道依次排队进入"
theorem rule_c0ea741b3101_24 (f : Key → Fact) :
    evaluate check_c0ea741b3101_24 f = .opposed ↔ Opposed check_c0ea741b3101_24 f :=
  opposed_iff _ _
example : probes check_c0ea741b3101_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
