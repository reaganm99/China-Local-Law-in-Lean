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

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第十六条（节选）　城乡规划行政主管部门在编制新建城区、开发区规划时，应当足额预留中小学校、幼儿园建设用地。
阶段义务
-/
def check_bc5d833a08e2_16 : Clause := .duty "城乡规划行政主管部门在编制新建城区、开发区规划时" "" "足额预留中小学校、幼儿园建设用地"
theorem rule_bc5d833a08e2_16 (f : Key → Fact) :
    evaluate check_bc5d833a08e2_16 f = .opposed ↔ Opposed check_bc5d833a08e2_16 f :=
  opposed_iff _ _
example : probes check_bc5d833a08e2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第三十条（节选）　新建、改建、扩建居民住宅区或者住宅小区时，市、县（市、区）人民政府应当支持鼓励开发建设单位按照中小学校、幼儿园专项规划或者国家有关规定配套建设中小学校、幼儿园。
阶段义务
-/
def check_bc5d833a08e2_30 : Clause := .duty "新建、改建、扩建居民住宅区或者住宅小区时" "市、县（市、区）人民政府" "支持鼓励开发建设单位按照中小学校、幼儿园专项规划或者国家有关规定配套建设中小学校、幼儿园"
theorem rule_bc5d833a08e2_30 (f : Key → Fact) :
    evaluate check_bc5d833a08e2_30 f = .opposed ↔ Opposed check_bc5d833a08e2_30 f :=
  opposed_iff _ _
example : probes check_bc5d833a08e2_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第十九条（节选）　矿山生态修复工程竣工后，矿产资源开发企业或者项目承担单位应当按照竣工验收的相关规定办理验收。
阶段义务
-/
def check_01f1c77c94f8_19 : Clause := .duty "矿山生态修复工程竣工后" "矿产资源开发企业或者项目承担单位" "按照竣工验收的相关规定办理验收"
theorem rule_01f1c77c94f8_19 (f : Key → Fact) :
    evaluate check_01f1c77c94f8_19 f = .opposed ↔ Opposed check_01f1c77c94f8_19 f :=
  opposed_iff _ _
example : probes check_01f1c77c94f8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第十五条（节选）　挖掘完工后，应当及时拆除临时设施、清理现场、恢复原状。
阶段义务
-/
def check_c7acdcf67786_15 : Clause := .duty "挖掘完工后" "" "及时拆除临时设施、清理现场、恢复原状"
theorem rule_c7acdcf67786_15 (f : Key → Fact) :
    evaluate check_c7acdcf67786_15 f = .opposed ↔ Opposed check_c7acdcf67786_15 f :=
  opposed_iff _ _
example : probes check_c7acdcf67786_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十三条（节选）　未经城市市容和环境卫生行政主管部门或者其他有关部门批准，不得擅自张贴、悬挂宣传品。
批准或同意等前提
-/
def check_c7acdcf67786_23 : Clause := .ban "未经城市市容和环境卫生行政主管部门或者其他有关部门批准" "" "擅自张贴、悬挂宣传品"
theorem rule_c7acdcf67786_23 (f : Key → Fact) :
    evaluate check_c7acdcf67786_23 f = .opposed ↔ Opposed check_c7acdcf67786_23 f :=
  opposed_iff _ _
example : probes check_c7acdcf67786_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第十三条（节选）　市、县（市）人民政府城市管理主管部门会同自然资源和规划、住房城乡建设、交通运输、水利等部门编制环境卫生设施专项规划时，应当明确建筑垃圾处置场所、综合利用场所和中转场所建设专项内容。
阶段义务
-/
def check_fc7c392e9bd1_13 : Clause := .duty "市、县（市）人民政府城市管理主管部门会同自然资源和规划、住房城乡建设、交通运输、水利等部门编制环境卫生设施专项规划时" "" "明确建筑垃圾处置场所、综合利用场所和中转场所建设专项内容"
theorem rule_fc7c392e9bd1_13 (f : Key → Fact) :
    evaluate check_fc7c392e9bd1_13 f = .opposed ↔ Opposed check_fc7c392e9bd1_13 f :=
  opposed_iff _ _
example : probes check_fc7c392e9bd1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十二条（节选）　绿线确定后，任何单位和个人不得擅自改变。
阶段禁止
-/
def check_bb090d543ca6_12 : Clause := .ban "绿线确定后" "任何单位和个人" "擅自改变"
theorem rule_bb090d543ca6_12 (f : Key → Fact) :
    evaluate check_bb090d543ca6_12 f = .opposed ↔ Opposed check_bb090d543ca6_12 f :=
  opposed_iff _ _
example : probes check_bb090d543ca6_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十条（节选）　市、县（市）自然资源和规划部门在依法办理有关规划许可手续前，应当征求城市绿化行政主管部门的意见。
阶段义务
-/
def check_bb090d543ca6_20 : Clause := .duty "市、县（市）自然资源和规划部门在依法办理有关规划许可手续前" "" "征求城市绿化行政主管部门的意见"
theorem rule_bb090d543ca6_20 (f : Key → Fact) :
    evaluate check_bb090d543ca6_20 f = .opposed ↔ Opposed check_bb090d543ca6_20 f :=
  opposed_iff _ _
example : probes check_bb090d543ca6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第二十九条（节选）　申请人线下办理相关政务服务事项时，政务服务部门应当提供现金、银行卡、电子支付等多元化支付方式。
阶段义务
-/
def check_2ddb49be5c22_29 : Clause := .duty "申请人线下办理相关政务服务事项时" "政务服务部门" "提供现金、银行卡、电子支付等多元化支付方式"
theorem rule_2ddb49be5c22_29 (f : Key → Fact) :
    evaluate check_2ddb49be5c22_29 f = .opposed ↔ Opposed check_2ddb49be5c22_29 f :=
  opposed_iff _ _
example : probes check_2ddb49be5c22_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
