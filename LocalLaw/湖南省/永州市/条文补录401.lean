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

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十一条（节选）　在乡村集体土地上进行房屋建设确需占用农用地的，应当按照《中华人民共和国土地管理法》等有关法律法规办理转用审批手续。
条件义务
-/
def check_60a7b5b6846c_11 : Clause := .duty "在乡村集体土地上进行房屋建设确需占用农用地的" "" "按照《中华人民共和国土地管理法》等有关法律法规办理转用审批手续"
theorem rule_60a7b5b6846c_11 (f : Key → Fact) :
    evaluate check_60a7b5b6846c_11 f = .opposed ↔ Opposed check_60a7b5b6846c_11 f :=
  opposed_iff _ _
example : probes check_60a7b5b6846c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第十条（节选）　不能完成的，应当向常务委员会主任会议说明理由。
条件义务
-/
def check_bb2df585d2b3_10 : Clause := .duty "不能完成的" "" "向常务委员会主任会议说明理由"
theorem rule_bb2df585d2b3_10 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_10 f = .opposed ↔ Opposed check_bb2df585d2b3_10 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_bb2df585d2b3_13 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_bb2df585d2b3_13 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_13 f = .opposed ↔ Opposed check_bb2df585d2b3_13 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第二十四条（节选）　列入会议议程的，应当提请市人民代表大会审议决定。
条件义务
-/
def check_bb2df585d2b3_24 : Clause := .duty "列入会议议程的" "" "提请市人民代表大会审议决定"
theorem rule_bb2df585d2b3_24 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_24 f = .opposed ↔ Opposed check_bb2df585d2b3_24 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第二十九条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_bb2df585d2b3_29 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_bb2df585d2b3_29 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_29 f = .opposed ↔ Opposed check_bb2df585d2b3_29 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第四十六条（节选）　有关国家机关未能在期限内作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_bb2df585d2b3_46 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_bb2df585d2b3_46 (f : Key → Fact) :
    evaluate check_bb2df585d2b3_46 f = .opposed ↔ Opposed check_bb2df585d2b3_46 f :=
  opposed_iff _ _
example : probes check_bb2df585d2b3_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第十六条（节选）　市、县（区）人民政府应当加强对各类保护规划实施情况的监督检查，并对各类保护对象的保护状况进行评估。
并列义务
-/
def check_a45f5beba1f6_16 : Clause := .both "市、县（区）人民政府" "加强对各类保护规划实施情况的监督检查" "对各类保护对象的保护状况进行评估"
theorem rule_a45f5beba1f6_16 (f : Key → Fact) :
    evaluate check_a45f5beba1f6_16 f = .opposed ↔ Opposed check_a45f5beba1f6_16 f :=
  opposed_iff _ _
example : probes check_a45f5beba1f6_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第十五条（节选）　因建设施工对古树名木生长造成损害的，建设单位应当承担相应的复壮、养护费用。
条件义务
-/
def check_73df2149e8f0_15 : Clause := .duty "因建设施工对古树名木生长造成损害的" "建设单位" "承担相应的复壮、养护费用"
theorem rule_73df2149e8f0_15 (f : Key → Fact) :
    evaluate check_73df2149e8f0_15 f = .opposed ↔ Opposed check_73df2149e8f0_15 f :=
  opposed_iff _ _
example : probes check_73df2149e8f0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第八条（节选）　现有农贸市场不符合建设（改造）标准的，应当按照建设（改造）标准逐步进行升级改造。
条件义务
-/
def check_24c5a6cae68f_8 : Clause := .duty "现有农贸市场不符合建设（改造）标准的" "" "按照建设（改造）标准逐步进行升级改造"
theorem rule_24c5a6cae68f_8 (f : Key → Fact) :
    evaluate check_24c5a6cae68f_8 f = .opposed ↔ Opposed check_24c5a6cae68f_8 f :=
  opposed_iff _ _
example : probes check_24c5a6cae68f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第十六条（节选）　场内经营者、消费者以及其他人员应当在农贸市场指定区域停放车辆，并自觉遵守农贸市场管理规定。
并列义务
-/
def check_24c5a6cae68f_16 : Clause := .both "场内经营者、消费者以及其他人员" "在农贸市场指定区域停放车辆" "自觉遵守农贸市场管理规定"
theorem rule_24c5a6cae68f_16 (f : Key → Fact) :
    evaluate check_24c5a6cae68f_16 f = .opposed ↔ Opposed check_24c5a6cae68f_16 f :=
  opposed_iff _ _
example : probes check_24c5a6cae68f_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第二十四条（节选）　市、县（市、区）人民政府相关部门应当及时受理农贸市场开办者、场内经营者、消费者以及其他公民、法人、组织的投诉、举报，并按照规定时限告知处理结果。
并列义务
-/
def check_24c5a6cae68f_24 : Clause := .both "市、县（市、区）人民政府相关部门" "及时受理农贸市场开办者、场内经营者、消费者以及其他公民、法人、组织的投诉、举报" "按照规定时限告知处理结果"
theorem rule_24c5a6cae68f_24 (f : Key → Fact) :
    evaluate check_24c5a6cae68f_24 f = .opposed ↔ Opposed check_24c5a6cae68f_24 f :=
  opposed_iff _ _
example : probes check_24c5a6cae68f_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第三十一条（节选）　因重大节庆活动确需燃放的，应当依法办理手续。
条件义务
-/
def check_4d364b380e72_31 : Clause := .duty "因重大节庆活动确需燃放的" "" "依法办理手续"
theorem rule_4d364b380e72_31 (f : Key → Fact) :
    evaluate check_4d364b380e72_31 f = .opposed ↔ Opposed check_4d364b380e72_31 f :=
  opposed_iff _ _
example : probes check_4d364b380e72_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第三十三条（节选）　从事车辆清洗、维修及废品收购、废弃物接纳作业的，应当严格按照相关专项规划设置场所。
条件义务
-/
def check_4d364b380e72_33 : Clause := .duty "从事车辆清洗、维修及废品收购、废弃物接纳作业的" "" "严格按照相关专项规划设置场所"
theorem rule_4d364b380e72_33 (f : Key → Fact) :
    evaluate check_4d364b380e72_33 f = .opposed ↔ Opposed check_4d364b380e72_33 f :=
  opposed_iff _ _
example : probes check_4d364b380e72_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第十一条（节选）　现有住宅区、公共建筑、公共场所等的生活垃圾分类收集设施不符合分类收集要求的，应当依照相关标准予以改造。
条件义务
-/
def check_e5618af11904_11 : Clause := .duty "现有住宅区、公共建筑、公共场所等的生活垃圾分类收集设施不符合分类收集要求的" "" "依照相关标准予以改造"
theorem rule_e5618af11904_11 (f : Key → Fact) :
    evaluate check_e5618af11904_11 f = .opposed ↔ Opposed check_e5618af11904_11 f :=
  opposed_iff _ _
example : probes check_e5618af11904_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第七条（节选）　信息调整的，应当及时更新。
条件义务
-/
def check_1fbc785466e6_7 : Clause := .duty "信息调整的" "" "及时更新"
theorem rule_1fbc785466e6_7 (f : Key → Fact) :
    evaluate check_1fbc785466e6_7 f = .opposed ↔ Opposed check_1fbc785466e6_7 f :=
  opposed_iff _ _
example : probes check_1fbc785466e6_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第十条（节选）　承办单位应当在规定时限内办理，并反馈办理结果。
并列义务
-/
def check_1fbc785466e6_10 : Clause := .both "承办单位" "在规定时限内办理" "反馈办理结果"
theorem rule_1fbc785466e6_10 (f : Key → Fact) :
    evaluate check_1fbc785466e6_10 f = .opposed ↔ Opposed check_1fbc785466e6_10 f :=
  opposed_iff _ _
example : probes check_1fbc785466e6_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
