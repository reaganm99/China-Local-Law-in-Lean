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

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十五条（节选）　市场主体在线下办理业务时，不得强制要求其先进行线上预约或者在线提交材料。
阶段禁止
-/
def check_b18b82cdcd80_25 : Clause := .ban "市场主体在线下办理业务时" "" "强制要求其先进行线上预约或者在线提交材料"
theorem rule_b18b82cdcd80_25 (f : Key → Fact) :
    evaluate check_b18b82cdcd80_25 f = .opposed ↔ Opposed check_b18b82cdcd80_25 f :=
  opposed_iff _ _
example : probes check_b18b82cdcd80_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第二十九条（节选）　物业服务企业承接住宅物业时，应当对物业共有部分进行查验。
阶段义务
-/
def check_c919c7221288_29 : Clause := .duty "物业服务企业承接住宅物业时" "" "对物业共有部分进行查验"
theorem rule_c919c7221288_29 (f : Key → Fact) :
    evaluate check_c919c7221288_29 f = .opposed ↔ Opposed check_c919c7221288_29 f :=
  opposed_iff _ _
example : probes check_c919c7221288_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十一条（节选）　自然资源和规划部门在核发建设工程规划许可证时，应当对规划图纸中标注的物业服务用房的位置和面积进行审核。
阶段义务
-/
def check_c919c7221288_31 : Clause := .duty "自然资源和规划部门在核发建设工程规划许可证时" "" "对规划图纸中标注的物业服务用房的位置和面积进行审核"
theorem rule_c919c7221288_31 (f : Key → Fact) :
    evaluate check_c919c7221288_31 f = .opposed ↔ Opposed check_c919c7221288_31 f :=
  opposed_iff _ _
example : probes check_c919c7221288_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十五条（节选）　市、县级市（区）人民政府每年在向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当含有农业面源污染防治的相关内容。
阶段义务
-/
def check_ffefa8f52340_35 : Clause := .duty "市、县级市（区）人民政府每年在向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "含有农业面源污染防治的相关内容"
theorem rule_ffefa8f52340_35 (f : Key → Fact) :
    evaluate check_ffefa8f52340_35 f = .opposed ↔ Opposed check_ffefa8f52340_35 f :=
  opposed_iff _ _
example : probes check_ffefa8f52340_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_d069e9d7b926_39 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_d069e9d7b926_39 (f : Key → Fact) :
    evaluate check_d069e9d7b926_39 f = .opposed ↔ Opposed check_d069e9d7b926_39 f :=
  opposed_iff _ _
example : probes check_d069e9d7b926_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十五条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_d069e9d7b926_75 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门等方面的意见"
theorem rule_d069e9d7b926_75 (f : Key → Fact) :
    evaluate check_d069e9d7b926_75 f = .opposed ↔ Opposed check_d069e9d7b926_75 f :=
  opposed_iff _ _
example : probes check_d069e9d7b926_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第十一条（节选）　任何单位和个人燃放烟花爆竹后，应当及时清理现场残留物。
阶段义务
-/
def check_2141999e58a5_11 : Clause := .duty "任何单位和个人燃放烟花爆竹后" "" "及时清理现场残留物"
theorem rule_2141999e58a5_11 (f : Key → Fact) :
    evaluate check_2141999e58a5_11 f = .opposed ↔ Opposed check_2141999e58a5_11 f :=
  opposed_iff _ _
example : probes check_2141999e58a5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第二十五条（节选）　未经采取临时查封措施的消防救援机构同意，不得拆封或者使用被查封的场所、部位。
批准或同意等前提
-/
def check_4aaa91f4290a_25 : Clause := .ban "未经采取临时查封措施的消防救援机构同意" "" "拆封或者使用被查封的场所、部位"
theorem rule_4aaa91f4290a_25 (f : Key → Fact) :
    evaluate check_4aaa91f4290a_25 f = .opposed ↔ Opposed check_4aaa91f4290a_25 f :=
  opposed_iff _ _
example : probes check_4aaa91f4290a_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第九条（节选）　建制镇人民政府在编制镇国土空间规划时，应当包含绿地规划内容。
阶段义务
-/
def check_737f61e9ffd7_9 : Clause := .duty "建制镇人民政府在编制镇国土空间规划时" "" "包含绿地规划内容"
theorem rule_737f61e9ffd7_9 (f : Key → Fact) :
    evaluate check_737f61e9ffd7_9 f = .opposed ↔ Opposed check_737f61e9ffd7_9 f :=
  opposed_iff _ _
example : probes check_737f61e9ffd7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
