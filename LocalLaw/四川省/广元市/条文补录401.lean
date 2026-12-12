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

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十七条（节选）　由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_b6c931c2d55c_17 : Clause := .duty "由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_b6c931c2d55c_17 (f : Key → Fact) :
    evaluate check_b6c931c2d55c_17 f = .opposed ↔ Opposed check_b6c931c2d55c_17 f :=
  opposed_iff _ _
example : probes check_b6c931c2d55c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十二条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_b6c931c2d55c_22 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_b6c931c2d55c_22 (f : Key → Fact) :
    evaluate check_b6c931c2d55c_22 f = .opposed ↔ Opposed check_b6c931c2d55c_22 f :=
  opposed_iff _ _
example : probes check_b6c931c2d55c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b6c931c2d55c_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b6c931c2d55c_33 (f : Key → Fact) :
    evaluate check_b6c931c2d55c_33 f = .opposed ↔ Opposed check_b6c931c2d55c_33 f :=
  opposed_iff _ _
example : probes check_b6c931c2d55c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十二条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_b6c931c2d55c_42 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_b6c931c2d55c_42 (f : Key → Fact) :
    evaluate check_b6c931c2d55c_42 f = .opposed ↔ Opposed check_b6c931c2d55c_42 f :=
  opposed_iff _ _
example : probes check_b6c931c2d55c_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十三条（节选）　有关机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b6c931c2d55c_53 : Clause := .duty "有关机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_b6c931c2d55c_53 (f : Key → Fact) :
    evaluate check_b6c931c2d55c_53 f = .opposed ↔ Opposed check_b6c931c2d55c_53 f :=
  opposed_iff _ _
example : probes check_b6c931c2d55c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十六条（节选）　市、县（区）人民政府有关部门应当制定年度行政执法计划，并向社会公布。
并列义务
-/
def check_d8e580e6f49d_36 : Clause := .both "市、县（区）人民政府有关部门" "制定年度行政执法计划" "向社会公布"
theorem rule_d8e580e6f49d_36 (f : Key → Fact) :
    evaluate check_d8e580e6f49d_36 f = .opposed ↔ Opposed check_d8e580e6f49d_36 f :=
  opposed_iff _ _
example : probes check_d8e580e6f49d_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第二十一条（节选）　绿地（带）损坏、行道树缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_76ff025e8a28_21 : Clause := .duty "绿地（带）损坏、行道树缺株、枯死的" "" "及时补植、更换"
theorem rule_76ff025e8a28_21 (f : Key → Fact) :
    evaluate check_76ff025e8a28_21 f = .opposed ↔ Opposed check_76ff025e8a28_21 f :=
  opposed_iff _ _
example : probes check_76ff025e8a28_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十五条（节选）　市、县区人民政府文物主管部门应当每年组织开展对红色革命遗址遗迹保护情况的检查评估，并将检查评估的情况记入档案。
并列义务
-/
def check_51abef99a56e_25 : Clause := .both "市、县区人民政府文物主管部门" "每年组织开展对红色革命遗址遗迹保护情况的检查评估" "将检查评估的情况记入档案"
theorem rule_51abef99a56e_25 (f : Key → Fact) :
    evaluate check_51abef99a56e_25 f = .opposed ↔ Opposed check_51abef99a56e_25 f :=
  opposed_iff _ _
example : probes check_51abef99a56e_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十七条（节选）　非国有红色革命遗址遗迹所有人自愿维护、修缮红色革命遗址遗迹的，当地人民政府应当给予鼓励、支持和指导。
条件义务
-/
def check_51abef99a56e_27 : Clause := .duty "非国有红色革命遗址遗迹所有人自愿维护、修缮红色革命遗址遗迹的" "当地人民政府" "给予鼓励、支持和指导"
theorem rule_51abef99a56e_27 (f : Key → Fact) :
    evaluate check_51abef99a56e_27 f = .opposed ↔ Opposed check_51abef99a56e_27 f :=
  opposed_iff _ _
example : probes check_51abef99a56e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十条（节选）　市、县区人民政府和有关部门应当对举报人予以保护，并对在饮用水水源地保护中有突出贡献的单位和个人给予表彰。
并列义务
-/
def check_8c227f46cd81_10 : Clause := .both "市、县区人民政府和有关部门" "对举报人予以保护" "对在饮用水水源地保护中有突出贡献的单位和个人给予表彰"
theorem rule_8c227f46cd81_10 (f : Key → Fact) :
    evaluate check_8c227f46cd81_10 f = .opposed ↔ Opposed check_8c227f46cd81_10 f :=
  opposed_iff _ _
example : probes check_8c227f46cd81_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第二十三条（节选）　保护区内有道路交通穿越的，应当建设防撞护栏、事故导流槽和应急池等设施。
条件义务
-/
def check_8c227f46cd81_23 : Clause := .duty "保护区内有道路交通穿越的" "" "建设防撞护栏、事故导流槽和应急池等设施"
theorem rule_8c227f46cd81_23 (f : Key → Fact) :
    evaluate check_8c227f46cd81_23 f = .opposed ↔ Opposed check_8c227f46cd81_23 f :=
  opposed_iff _ _
example : probes check_8c227f46cd81_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第二十五条（节选）　家庭分散养殖畜禽的，应当实施畜禽粪便资源化利用。
条件义务
-/
def check_8c227f46cd81_25 : Clause := .duty "家庭分散养殖畜禽的" "" "实施畜禽粪便资源化利用"
theorem rule_8c227f46cd81_25 (f : Key → Fact) :
    evaluate check_8c227f46cd81_25 f = .opposed ↔ Opposed check_8c227f46cd81_25 f :=
  opposed_iff _ _
example : probes check_8c227f46cd81_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
