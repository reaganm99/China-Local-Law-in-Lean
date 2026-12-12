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

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十四条（节选）　其他部门编制专业规划涉及水系的，应当征求水行政主管部门的意见。
条件义务
-/
def check_27ec65d568d8_14 : Clause := .duty "其他部门编制专业规划涉及水系的" "" "征求水行政主管部门的意见"
theorem rule_27ec65d568d8_14 (f : Key → Fact) :
    evaluate check_27ec65d568d8_14 f = .opposed ↔ Opposed check_27ec65d568d8_14 f :=
  opposed_iff _ _
example : probes check_27ec65d568d8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十五条（节选）　在水系保护区域内进行各项开发建设的，应当符合水系保护规划。
条件义务
-/
def check_27ec65d568d8_15 : Clause := .duty "在水系保护区域内进行各项开发建设的" "" "符合水系保护规划"
theorem rule_27ec65d568d8_15 (f : Key → Fact) :
    evaluate check_27ec65d568d8_15 f = .opposed ↔ Opposed check_27ec65d568d8_15 f :=
  opposed_iff _ _
example : probes check_27ec65d568d8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十七条（节选）　在水系保护重点区域内建设防洪、改善水环境、生态保护、航运和道路等公共设施的，应当进行生态环境影响评价。
条件义务
-/
def check_27ec65d568d8_17 : Clause := .duty "在水系保护重点区域内建设防洪、改善水环境、生态保护、航运和道路等公共设施的" "" "进行生态环境影响评价"
theorem rule_27ec65d568d8_17 (f : Key → Fact) :
    evaluate check_27ec65d568d8_17 f = .opposed ↔ Opposed check_27ec65d568d8_17 f :=
  opposed_iff _ _
example : probes check_27ec65d568d8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三十五条（节选）　市、区人民政府应当组织城市管理行政主管部门、渔业行政主管部门合理确定禁钓区、禁钓期，并向社会公布。
并列义务
-/
def check_27ec65d568d8_35 : Clause := .both "市、区人民政府" "组织城市管理行政主管部门、渔业行政主管部门合理确定禁钓区、禁钓期" "向社会公布"
theorem rule_27ec65d568d8_35 (f : Key → Fact) :
    evaluate check_27ec65d568d8_35 f = .opposed ↔ Opposed check_27ec65d568d8_35 f :=
  opposed_iff _ _
example : probes check_27ec65d568d8_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十九条（节选）　在城市、镇总体规划确定的建设用地范围内进行临时建设的，建设单位或者个人应当向市、县（市）城乡规划主管部门申请取得临时建设用地规划许可证和临时建设工程规划许可证。
条件义务
-/
def check_751fefcb07a5_29 : Clause := .duty "在城市、镇总体规划确定的建设用地范围内进行临时建设的" "建设单位或者个人" "向市、县（市）城乡规划主管部门申请取得临时建设用地规划许可证和临时建设工程规划许可证"
theorem rule_751fefcb07a5_29 (f : Key → Fact) :
    evaluate check_751fefcb07a5_29 f = .opposed ↔ Opposed check_751fefcb07a5_29 f :=
  opposed_iff _ _
example : probes check_751fefcb07a5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十五条（节选）　不能清掏或者密闭运输的，应当委托环境卫生专业单位或者有资质的社会性服务企业进行有偿代办。
条件义务
-/
def check_9835f3a0e0aa_25 : Clause := .duty "不能清掏或者密闭运输的" "" "委托环境卫生专业单位或者有资质的社会性服务企业进行有偿代办"
theorem rule_9835f3a0e0aa_25 (f : Key → Fact) :
    evaluate check_9835f3a0e0aa_25 f = .opposed ↔ Opposed check_9835f3a0e0aa_25 f :=
  opposed_iff _ _
example : probes check_9835f3a0e0aa_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第八条（节选）　市人民政府应当制定建筑垃圾分类处理规范，并向社会公布。
并列义务
-/
def check_8a509f1694d2_8 : Clause := .both "市人民政府" "制定建筑垃圾分类处理规范" "向社会公布"
theorem rule_8a509f1694d2_8 (f : Key → Fact) :
    evaluate check_8a509f1694d2_8 f = .opposed ↔ Opposed check_8a509f1694d2_8 f :=
  opposed_iff _ _
example : probes check_8a509f1694d2_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第八条（节选）　因调整绿线减少规划绿地的，应当在相邻地块或者其他地块补足原有面积的绿地。
条件义务
-/
def check_a4212af67cb9_8 : Clause := .duty "因调整绿线减少规划绿地的" "" "在相邻地块或者其他地块补足原有面积的绿地"
theorem rule_a4212af67cb9_8 (f : Key → Fact) :
    evaluate check_a4212af67cb9_8 f = .opposed ↔ Opposed check_a4212af67cb9_8 f :=
  opposed_iff _ _
example : probes check_a4212af67cb9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十条（节选）　已经种植的，应当治理或者改良。
条件义务
-/
def check_a4212af67cb9_10 : Clause := .duty "已经种植的" "" "治理或者改良"
theorem rule_a4212af67cb9_10 (f : Key → Fact) :
    evaluate check_a4212af67cb9_10 f = .opposed ↔ Opposed check_a4212af67cb9_10 f :=
  opposed_iff _ _
example : probes check_a4212af67cb9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十五条（节选）　敷设设施对树木生长有影响的，应当采取保护措施。
条件义务
-/
def check_a4212af67cb9_15 : Clause := .duty "敷设设施对树木生长有影响的" "" "采取保护措施"
theorem rule_a4212af67cb9_15 (f : Key → Fact) :
    evaluate check_a4212af67cb9_15 f = .opposed ↔ Opposed check_a4212af67cb9_15 f :=
  opposed_iff _ _
example : probes check_a4212af67cb9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十八条（节选）　改变永久保护绿地使用性质的，应当按照不低于改变面积标准补建新的永久保护绿地。
条件义务
-/
def check_a4212af67cb9_18 : Clause := .duty "改变永久保护绿地使用性质的" "" "按照不低于改变面积标准补建新的永久保护绿地"
theorem rule_a4212af67cb9_18 (f : Key → Fact) :
    evaluate check_a4212af67cb9_18 f = .opposed ↔ Opposed check_a4212af67cb9_18 f :=
  opposed_iff _ _
example : probes check_a4212af67cb9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文节选
第四条（节选）　有关单位应当及时调查核实，并依法处理。
并列义务
-/
def check_61699d00a318_4 : Clause := .both "有关单位" "及时调查核实" "依法处理"
theorem rule_61699d00a318_4 (f : Key → Fact) :
    evaluate check_61699d00a318_4 f = .opposed ↔ Opposed check_61699d00a318_4 f :=
  opposed_iff _ _
example : probes check_61699d00a318_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第十七条（节选）　因涉及国家秘密或者公共安全、场地或者设施限制等特殊原因不能进入政务服务中心办理的，应当报本级人民政府批准。
条件义务
-/
def check_c8ebe208d210_17 : Clause := .duty "因涉及国家秘密或者公共安全、场地或者设施限制等特殊原因不能进入政务服务中心办理的" "" "报本级人民政府批准"
theorem rule_c8ebe208d210_17 (f : Key → Fact) :
    evaluate check_c8ebe208d210_17 f = .opposed ↔ Opposed check_c8ebe208d210_17 f :=
  opposed_iff _ _
example : probes check_c8ebe208d210_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十一条（节选）　投诉、举报内容经查证属实的，应当按照有关规定给予投诉举报人奖励。
条件义务
-/
def check_52e7d72d2274_11 : Clause := .duty "投诉、举报内容经查证属实的" "" "按照有关规定给予投诉举报人奖励"
theorem rule_52e7d72d2274_11 (f : Key → Fact) :
    evaluate check_52e7d72d2274_11 f = .opposed ↔ Opposed check_52e7d72d2274_11 f :=
  opposed_iff _ _
example : probes check_52e7d72d2274_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第十五条（节选）　投诉、举报事项涉及的部门应当及时调查、处理和反馈，并对投诉举报人的相关信息予以保密。
并列义务
-/
def check_683f9d47e9aa_15 : Clause := .both "投诉、举报事项涉及的部门" "及时调查、处理和反馈" "对投诉举报人的相关信息予以保密"
theorem rule_683f9d47e9aa_15 (f : Key → Fact) :
    evaluate check_683f9d47e9aa_15 f = .opposed ↔ Opposed check_683f9d47e9aa_15 f :=
  opposed_iff _ _
example : probes check_683f9d47e9aa_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十三条（节选）　连续停热十二小时以上的，热经营企业应当根据停热时间相应减收热费。
条件义务
-/
def check_c1de39ad20a4_23 : Clause := .duty "连续停热十二小时以上的" "热经营企业" "根据停热时间相应减收热费"
theorem rule_c1de39ad20a4_23 (f : Key → Fact) :
    evaluate check_c1de39ad20a4_23 f = .opposed ↔ Opposed check_c1de39ad20a4_23 f :=
  opposed_iff _ _
example : probes check_c1de39ad20a4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十五条（节选）　具备分户用热计量条件的，热经营企业应当按照分户用热计量的方式收费。
条件义务
-/
def check_c1de39ad20a4_25 : Clause := .duty "具备分户用热计量条件的" "热经营企业" "按照分户用热计量的方式收费"
theorem rule_c1de39ad20a4_25 (f : Key → Fact) :
    evaluate check_c1de39ad20a4_25 f = .opposed ↔ Opposed check_c1de39ad20a4_25 f :=
  opposed_iff _ _
example : probes check_c1de39ad20a4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十八条（节选）　确需停业、歇业的，应当在当年集中供热开始之日六个月前与集中供热行政主管部门协商一致。
条件义务
-/
def check_c1de39ad20a4_28 : Clause := .duty "确需停业、歇业的" "" "在当年集中供热开始之日六个月前与集中供热行政主管部门协商一致"
theorem rule_c1de39ad20a4_28 (f : Key → Fact) :
    evaluate check_c1de39ad20a4_28 f = .opposed ↔ Opposed check_c1de39ad20a4_28 f :=
  opposed_iff _ _
example : probes check_c1de39ad20a4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
