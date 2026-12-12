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

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十六条（节选）　成立业主大会的条件具备后，应当及时成立业主大会。
阶段义务
-/
def check_dab41733de86_26 : Clause := .duty "成立业主大会的条件具备后" "" "及时成立业主大会"
theorem rule_dab41733de86_26 (f : Key → Fact) :
    evaluate check_dab41733de86_26 f = .opposed ↔ Opposed check_dab41733de86_26 f :=
  opposed_iff _ _
example : probes check_dab41733de86_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第三十二条（节选）　前期物业承接时，物业服务企业应当与建设单位共同对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_dab41733de86_32 : Clause := .duty "前期物业承接时" "物业服务企业" "与建设单位共同对物业共用部位、共用设施设备进行查验"
theorem rule_dab41733de86_32 (f : Key → Fact) :
    evaluate check_dab41733de86_32 f = .opposed ↔ Opposed check_dab41733de86_32 f :=
  opposed_iff _ _
example : probes check_dab41733de86_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四十三条（节选）　物业服务企业对装饰装修活动进行巡查时，业主、物业使用人应当予以配合。
阶段义务
-/
def check_dab41733de86_43 : Clause := .duty "物业服务企业对装饰装修活动进行巡查时" "业主、物业使用人" "予以配合"
theorem rule_dab41733de86_43 (f : Key → Fact) :
    evaluate check_dab41733de86_43 f = .opposed ↔ Opposed check_dab41733de86_43 f :=
  opposed_iff _ _
example : probes check_dab41733de86_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十六条（节选）　补建或者置换完成前，应当安排过渡性养老服务用房等设施。
阶段义务
-/
def check_045075261cb0_16 : Clause := .duty "补建或者置换完成前" "" "安排过渡性养老服务用房等设施"
theorem rule_045075261cb0_16 (f : Key → Fact) :
    evaluate check_045075261cb0_16 f = .opposed ↔ Opposed check_045075261cb0_16 f :=
  opposed_iff _ _
example : probes check_045075261cb0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十条（节选）　编制涉及风景区和风景协调区的城乡规划和其他规划时，应当征求风景区管理机构意见。
阶段义务
-/
def check_44669932dc69_10 : Clause := .duty "编制涉及风景区和风景协调区的城乡规划和其他规划时" "" "征求风景区管理机构意见"
theorem rule_44669932dc69_10 (f : Key → Fact) :
    evaluate check_44669932dc69_10 f = .opposed ↔ Opposed check_44669932dc69_10 f :=
  opposed_iff _ _
example : probes check_44669932dc69_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二十五条（节选）　在水事纠纷解决前，当事人不得单方面改变现状。
阶段禁止
-/
def check_0ce4f9a2b610_25 : Clause := .ban "在水事纠纷解决前" "当事人" "单方面改变现状"
theorem rule_0ce4f9a2b610_25 (f : Key → Fact) :
    evaluate check_0ce4f9a2b610_25 f = .opposed ↔ Opposed check_0ce4f9a2b610_25 f :=
  opposed_iff _ _
example : probes check_0ce4f9a2b610_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
