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

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十九条（节选）　对重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_a43a4efdddf9_39 : Clause := .duty "对重要意见没有采纳的" "" "予以反馈"
theorem rule_a43a4efdddf9_39 (f : Key → Fact) :
    evaluate check_a43a4efdddf9_39 f = .opposed ↔ Opposed check_a43a4efdddf9_39 f :=
  opposed_iff _ _
example : probes check_a43a4efdddf9_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十七条（节选）　因病或者其他原因不能出席的，应当向会议秘书处书面请假。
条件义务
-/
def check_f8fbae7d799a_17 : Clause := .duty "因病或者其他原因不能出席的" "" "向会议秘书处书面请假"
theorem rule_f8fbae7d799a_17 (f : Key → Fact) :
    evaluate check_f8fbae7d799a_17 f = .opposed ↔ Opposed check_f8fbae7d799a_17 f :=
  opposed_iff _ _
example : probes check_f8fbae7d799a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十八条（节选）　列席会议人员因病或者其他原因不能列席会议的，应当向会议秘书处书面请假。
条件义务
-/
def check_f8fbae7d799a_18 : Clause := .duty "列席会议人员因病或者其他原因不能列席会议的" "" "向会议秘书处书面请假"
theorem rule_f8fbae7d799a_18 (f : Key → Fact) :
    evaluate check_f8fbae7d799a_18 f = .opposed ↔ Opposed check_f8fbae7d799a_18 f :=
  opposed_iff _ _
example : probes check_f8fbae7d799a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第四十五条（节选）　自治区人民代表大会常务委员会接受辞职的，应当报自治区人民代表大会下次会议备案。
条件义务
-/
def check_f8fbae7d799a_45 : Clause := .duty "自治区人民代表大会常务委员会接受辞职的" "" "报自治区人民代表大会下次会议备案"
theorem rule_f8fbae7d799a_45 (f : Key → Fact) :
    evaluate check_f8fbae7d799a_45 f = .opposed ↔ Opposed check_f8fbae7d799a_45 f :=
  opposed_iff _ _
example : probes check_f8fbae7d799a_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十条（节选）　质询案以书面答复的，应当由受质询机关的主要负责人签署。
条件义务
-/
def check_f8fbae7d799a_50 : Clause := .duty "质询案以书面答复的" "" "由受质询机关的主要负责人签署"
theorem rule_f8fbae7d799a_50 (f : Key → Fact) :
    evaluate check_f8fbae7d799a_50 f = .opposed ↔ Opposed check_f8fbae7d799a_50 f :=
  opposed_iff _ _
example : probes check_f8fbae7d799a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十三条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_f8fbae7d799a_53 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_f8fbae7d799a_53 (f : Key → Fact) :
    evaluate check_f8fbae7d799a_53 f = .opposed ↔ Opposed check_f8fbae7d799a_53 f :=
  opposed_iff _ _
example : probes check_f8fbae7d799a_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第四十九条（节选）　申报上一级民族团结进步示范区、示范单位的，应当先获得本级示范命名。
条件义务
-/
def check_4959a571f2ad_49 : Clause := .duty "申报上一级民族团结进步示范区、示范单位的" "" "先获得本级示范命名"
theorem rule_4959a571f2ad_49 (f : Key → Fact) :
    evaluate check_4959a571f2ad_49 f = .opposed ↔ Opposed check_4959a571f2ad_49 f :=
  opposed_iff _ _
example : probes check_4959a571f2ad_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十九条（节选）　当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的，调解组织应当制作调解协议书。
条件义务
-/
def check_ddd6bba47abd_39 : Clause := .duty "当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的" "调解组织" "制作调解协议书"
theorem rule_ddd6bba47abd_39 (f : Key → Fact) :
    evaluate check_ddd6bba47abd_39 f = .opposed ↔ Opposed check_ddd6bba47abd_39 f :=
  opposed_iff _ _
example : probes check_ddd6bba47abd_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十四条（节选）　因建设项目施工损毁通信设施的，建设单位应当按照国家规定的定损和赔偿标准执行。
条件义务
-/
def check_3afcb192b6e7_24 : Clause := .duty "因建设项目施工损毁通信设施的" "建设单位" "按照国家规定的定损和赔偿标准执行"
theorem rule_3afcb192b6e7_24 (f : Key → Fact) :
    evaluate check_3afcb192b6e7_24 f = .opposed ↔ Opposed check_3afcb192b6e7_24 f :=
  opposed_iff _ _
example : probes check_3afcb192b6e7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
