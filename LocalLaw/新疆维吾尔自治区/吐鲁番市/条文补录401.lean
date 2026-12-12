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

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十八条（节选）　因病或者其他原因不能出席的，应当通过所在的代表团向会议秘书处书面请假。
条件义务
-/
def check_e0cec71978f7_18 : Clause := .duty "因病或者其他原因不能出席的" "" "通过所在的代表团向会议秘书处书面请假"
theorem rule_e0cec71978f7_18 (f : Key → Fact) :
    evaluate check_e0cec71978f7_18 f = .opposed ↔ Opposed check_e0cec71978f7_18 f :=
  opposed_iff _ _
example : probes check_e0cec71978f7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十九条（节选）　列席会议人员因病或者其他原因不能列席会议的，应当向会议秘书处书面请假。
条件义务
-/
def check_e0cec71978f7_19 : Clause := .duty "列席会议人员因病或者其他原因不能列席会议的" "" "向会议秘书处书面请假"
theorem rule_e0cec71978f7_19 (f : Key → Fact) :
    evaluate check_e0cec71978f7_19 f = .opposed ↔ Opposed check_e0cec71978f7_19 f :=
  opposed_iff _ _
example : probes check_e0cec71978f7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十七条（节选）　市人民代表大会常务委员会接受辞职的，应当报市人民代表大会下次会议备案。
条件义务
-/
def check_e0cec71978f7_47 : Clause := .duty "市人民代表大会常务委员会接受辞职的" "" "报市人民代表大会下次会议备案"
theorem rule_e0cec71978f7_47 (f : Key → Fact) :
    evaluate check_e0cec71978f7_47 f = .opposed ↔ Opposed check_e0cec71978f7_47 f :=
  opposed_iff _ _
example : probes check_e0cec71978f7_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十二条（节选）　质询案以书面答复的，应当由受质询机关的主要负责人签署。
条件义务
-/
def check_e0cec71978f7_52 : Clause := .duty "质询案以书面答复的" "" "由受质询机关的主要负责人签署"
theorem rule_e0cec71978f7_52 (f : Key → Fact) :
    evaluate check_e0cec71978f7_52 f = .opposed ↔ Opposed check_e0cec71978f7_52 f :=
  opposed_iff _ _
example : probes check_e0cec71978f7_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十五条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_e0cec71978f7_55 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_e0cec71978f7_55 (f : Key → Fact) :
    evaluate check_e0cec71978f7_55 f = .opposed ↔ Opposed check_e0cec71978f7_55 f :=
  opposed_iff _ _
example : probes check_e0cec71978f7_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十五条（节选）　对有关专门委员会、常务委员会有关工作委员会的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_6a70113aa015_35 : Clause := .duty "对有关专门委员会、常务委员会有关工作委员会的重要意见没有采纳的" "" "予以反馈"
theorem rule_6a70113aa015_35 (f : Key → Fact) :
    evaluate check_6a70113aa015_35 f = .opposed ↔ Opposed check_6a70113aa015_35 f :=
  opposed_iff _ _
example : probes check_6a70113aa015_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十六条（节选）　地方性法规部分条文被修改或者废止的，必须公布新的地方性法规文本。
条件义务
-/
def check_6a70113aa015_66 : Clause := .duty "地方性法规部分条文被修改或者废止的" "" "公布新的地方性法规文本"
theorem rule_6a70113aa015_66 (f : Key → Fact) :
    evaluate check_6a70113aa015_66 f = .opposed ↔ Opposed check_6a70113aa015_66 f :=
  opposed_iff _ _
example : probes check_6a70113aa015_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第二十条（节选）　生态绿化具备水源置换条件的，应当将地下水水源置换为再生水等其他水源。
条件义务
-/
def check_ae5f29ab3957_20 : Clause := .duty "生态绿化具备水源置换条件的" "" "将地下水水源置换为再生水等其他水源"
theorem rule_ae5f29ab3957_20 (f : Key → Fact) :
    evaluate check_ae5f29ab3957_20 f = .opposed ↔ Opposed check_ae5f29ab3957_20 f :=
  opposed_iff _ _
example : probes check_ae5f29ab3957_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十六条（节选）　市、区（县）农业农村部门应当加强肥料、农药等农业投入品使用、葡萄晾晒制干的监督管理，并建立健全农业投入品的安全使用制度。
并列义务
-/
def check_c22d4a6dd07b_26 : Clause := .both "市、区（县）农业农村部门" "加强肥料、农药等农业投入品使用、葡萄晾晒制干的监督管理" "建立健全农业投入品的安全使用制度"
theorem rule_c22d4a6dd07b_26 (f : Key → Fact) :
    evaluate check_c22d4a6dd07b_26 f = .opposed ↔ Opposed check_c22d4a6dd07b_26 f :=
  opposed_iff _ _
example : probes check_c22d4a6dd07b_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十七条（节选）　发现葡萄干质量问题的，应当及时依法予以处理。
条件义务
-/
def check_c22d4a6dd07b_27 : Clause := .duty "发现葡萄干质量问题的" "" "及时依法予以处理"
theorem rule_c22d4a6dd07b_27 (f : Key → Fact) :
    evaluate check_c22d4a6dd07b_27 f = .opposed ↔ Opposed check_c22d4a6dd07b_27 f :=
  opposed_iff _ _
example : probes check_c22d4a6dd07b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
