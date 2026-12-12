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

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十三条（节选）　常务委员会会议审议法规案时，常务委员会组成人员应当围绕法规案提出简洁、明确的审议意见。
阶段义务
-/
def check_90be3d8a3bbb_43 : Clause := .duty "常务委员会会议审议法规案时" "常务委员会组成人员" "围绕法规案提出简洁、明确的审议意见"
theorem rule_90be3d8a3bbb_43 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_43 f = .opposed ↔ Opposed check_90be3d8a3bbb_43 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十二条（节选）　责任区和责任人确定后，应当书面通知责任人。
阶段义务
-/
def check_a084b2183d8e_12 : Clause := .duty "责任区和责任人确定后" "" "书面通知责任人"
theorem rule_a084b2183d8e_12 (f : Key → Fact) :
    evaluate check_a084b2183d8e_12 f = .opposed ↔ Opposed check_a084b2183d8e_12 f :=
  opposed_iff _ _
example : probes check_a084b2183d8e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十条（节选）　遇有紧急情况时，应当立即驶离。
阶段义务
-/
def check_8f469c6285a3_20 : Clause := .duty "遇有紧急情况时" "" "立即驶离"
theorem rule_8f469c6285a3_20 (f : Key → Fact) :
    evaluate check_8f469c6285a3_20 f = .opposed ↔ Opposed check_8f469c6285a3_20 f :=
  opposed_iff _ _
example : probes check_8f469c6285a3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第二十条（节选）　城市公共绿地项目竣工后，应当由城市绿化行政主管部门会同相关部门进行竣工验收。
阶段义务
-/
def check_ef3f9f89286a_20 : Clause := .duty "城市公共绿地项目竣工后" "" "由城市绿化行政主管部门会同相关部门进行竣工验收"
theorem rule_ef3f9f89286a_20 (f : Key → Fact) :
    evaluate check_ef3f9f89286a_20 f = .opposed ↔ Opposed check_ef3f9f89286a_20 f :=
  opposed_iff _ _
example : probes check_ef3f9f89286a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第四十七条（节选）　业主或者物业使用人在住宅室内装饰装修工程开工前，应当向物业服务企业申报登记。
阶段义务
-/
def check_1e496df3e292_47 : Clause := .duty "业主或者物业使用人在住宅室内装饰装修工程开工前" "" "向物业服务企业申报登记"
theorem rule_1e496df3e292_47 (f : Key → Fact) :
    evaluate check_1e496df3e292_47 f = .opposed ↔ Opposed check_1e496df3e292_47 f :=
  opposed_iff _ _
example : probes check_1e496df3e292_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第四十八条（节选）　物业共用部位、共用设施设备维修、更新时，相关业主、物业使用人应当予以配合。
阶段义务
-/
def check_1e496df3e292_48 : Clause := .duty "物业共用部位、共用设施设备维修、更新时" "相关业主、物业使用人" "予以配合"
theorem rule_1e496df3e292_48 (f : Key → Fact) :
    evaluate check_1e496df3e292_48 f = .opposed ↔ Opposed check_1e496df3e292_48 f :=
  opposed_iff _ _
example : probes check_1e496df3e292_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
