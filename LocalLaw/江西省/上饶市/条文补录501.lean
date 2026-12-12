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

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第二十六条（节选）　业主代表在参加业主代表大会前，应当就业主代表大会会议拟讨论的事项书面征求所代表的业主的意见。
阶段义务
-/
def check_59faf37ad97a_26 : Clause := .duty "业主代表在参加业主代表大会前" "" "就业主代表大会会议拟讨论的事项书面征求所代表的业主的意见"
theorem rule_59faf37ad97a_26 (f : Key → Fact) :
    evaluate check_59faf37ad97a_26 f = .opposed ↔ Opposed check_59faf37ad97a_26 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十二条（节选）　物业服务企业退出物业管理区域时，不得损坏、隐匿、销毁物业资料和财物。
阶段禁止
-/
def check_59faf37ad97a_52 : Clause := .ban "物业服务企业退出物业管理区域时" "" "损坏、隐匿、销毁物业资料和财物"
theorem rule_59faf37ad97a_52 (f : Key → Fact) :
    evaluate check_59faf37ad97a_52 f = .opposed ↔ Opposed check_59faf37ad97a_52 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十五条（节选）　业主、物业使用人使用物业时，应当遵守有关法律法规的规定以及临时管理规约、管理规约。
阶段义务
-/
def check_59faf37ad97a_55 : Clause := .duty "业主、物业使用人使用物业时" "" "遵守有关法律法规的规定以及临时管理规约、管理规约"
theorem rule_59faf37ad97a_55 (f : Key → Fact) :
    evaluate check_59faf37ad97a_55 f = .opposed ↔ Opposed check_59faf37ad97a_55 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十七条（节选）　业主在装饰装修房屋过程中，不得破坏、改变房屋外立面。
阶段禁止
-/
def check_59faf37ad97a_57 : Clause := .ban "业主在装饰装修房屋过程中" "" "破坏、改变房屋外立面"
theorem rule_59faf37ad97a_57 (f : Key → Fact) :
    evaluate check_59faf37ad97a_57 f = .opposed ↔ Opposed check_59faf37ad97a_57 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_57 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第六十六条（节选）　有关主管部门在接到报告后，应当依法对违法行为予以处理。
阶段义务
-/
def check_59faf37ad97a_66 : Clause := .duty "有关主管部门在接到报告后" "" "依法对违法行为予以处理"
theorem rule_59faf37ad97a_66 (f : Key → Fact) :
    evaluate check_59faf37ad97a_66 f = .opposed ↔ Opposed check_59faf37ad97a_66 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第九条（节选）　建设单位取得证明后，应当至少提前二十四小时在施工现场显著位置公示或者以其他方式公告附近居民。
阶段义务
-/
def check_8a2ee72a6d2a_9 : Clause := .duty "建设单位取得证明后" "" "至少提前二十四小时在施工现场显著位置公示或者以其他方式公告附近居民"
theorem rule_8a2ee72a6d2a_9 (f : Key → Fact) :
    evaluate check_8a2ee72a6d2a_9 f = .opposed ↔ Opposed check_8a2ee72a6d2a_9 f :=
  opposed_iff _ _
example : probes check_8a2ee72a6d2a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第二十二条（节选）　安全隐患整改到位后，燃气经营者应当在保证安全的前提下及时恢复供气。
阶段义务
-/
def check_b5f1390bb0a3_22 : Clause := .duty "安全隐患整改到位后" "燃气经营者" "在保证安全的前提下及时恢复供气"
theorem rule_b5f1390bb0a3_22 (f : Key → Fact) :
    evaluate check_b5f1390bb0a3_22 f = .opposed ↔ Opposed check_b5f1390bb0a3_22 f :=
  opposed_iff _ _
example : probes check_b5f1390bb0a3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第五条（节选）　编制立法规划项目库和年度立法计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_fd807b6b9127_5 : Clause := .duty "编制立法规划项目库和年度立法计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_fd807b6b9127_5 (f : Key → Fact) :
    evaluate check_fd807b6b9127_5 f = .opposed ↔ Opposed check_fd807b6b9127_5 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第九条（节选）　立法项目列入市人民代表大会常务委员会立法规划项目库和年度立法计划前，市人民代表大会常务委员会法制工作机构应当组织论证。
阶段义务
-/
def check_fd807b6b9127_9 : Clause := .duty "立法项目列入市人民代表大会常务委员会立法规划项目库和年度立法计划前" "市人民代表大会常务委员会法制工作机构" "组织论证"
theorem rule_fd807b6b9127_9 (f : Key → Fact) :
    evaluate check_fd807b6b9127_9 f = .opposed ↔ Opposed check_fd807b6b9127_9 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十六条（节选）　市人民代表大会法制委员会与其他有关专门委员会或者市人民代表大会常务委员会有关工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_fd807b6b9127_36 : Clause := .duty "市人民代表大会法制委员会与其他有关专门委员会或者市人民代表大会常务委员会有关工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_fd807b6b9127_36 (f : Key → Fact) :
    evaluate check_fd807b6b9127_36 f = .opposed ↔ Opposed check_fd807b6b9127_36 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会制定的法规公布后，应当及时在《上饶市人民代表大会常务委员会公报》《上饶日报》和上饶人大网站等媒体上刊登。
阶段义务
-/
def check_fd807b6b9127_66 : Clause := .duty "市人民代表大会及其常务委员会制定的法规公布后" "" "及时在《上饶市人民代表大会常务委员会公报》《上饶日报》和上饶人大网站等媒体上刊登"
theorem rule_fd807b6b9127_66 (f : Key → Fact) :
    evaluate check_fd807b6b9127_66 f = .opposed ↔ Opposed check_fd807b6b9127_66 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十三条（节选）　建设项目竣工后，自然资源主管部门应当会同公安机关交通管理部门对交通影响评价落实情况进行核实、验收。
阶段义务
-/
def check_5d7f81370d13_23 : Clause := .duty "建设项目竣工后" "自然资源主管部门" "会同公安机关交通管理部门对交通影响评价落实情况进行核实、验收"
theorem rule_5d7f81370d13_23 (f : Key → Fact) :
    evaluate check_5d7f81370d13_23 f = .opposed ↔ Opposed check_5d7f81370d13_23 f :=
  opposed_iff _ _
example : probes check_5d7f81370d13_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
