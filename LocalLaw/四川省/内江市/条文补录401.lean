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

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第二十条（节选）　市人民政府法制机构应当加强协调指导，并对地方性法规草案必要性、可行性、合法性等进行重点审查。
并列义务
-/
def check_0ce8f41ab7e1_20 : Clause := .both "市人民政府法制机构" "加强协调指导" "对地方性法规草案必要性、可行性、合法性等进行重点审查"
theorem rule_0ce8f41ab7e1_20 (f : Key → Fact) :
    evaluate check_0ce8f41ab7e1_20 f = .opposed ↔ Opposed check_0ce8f41ab7e1_20 f :=
  opposed_iff _ _
example : probes check_0ce8f41ab7e1_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第二十四条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_0ce8f41ab7e1_24 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_0ce8f41ab7e1_24 (f : Key → Fact) :
    evaluate check_0ce8f41ab7e1_24 f = .opposed ↔ Opposed check_0ce8f41ab7e1_24 f :=
  opposed_iff _ _
example : probes check_0ce8f41ab7e1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0ce8f41ab7e1_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_0ce8f41ab7e1_35 (f : Key → Fact) :
    evaluate check_0ce8f41ab7e1_35 f = .opposed ↔ Opposed check_0ce8f41ab7e1_35 f :=
  opposed_iff _ _
example : probes check_0ce8f41ab7e1_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十四条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_0ce8f41ab7e1_44 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_0ce8f41ab7e1_44 (f : Key → Fact) :
    evaluate check_0ce8f41ab7e1_44 f = .opposed ↔ Opposed check_0ce8f41ab7e1_44 f :=
  opposed_iff _ _
example : probes check_0ce8f41ab7e1_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_0ce8f41ab7e1_68 : Clause := .duty "市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自地方性法规施行之日起一年内作出规定"
theorem rule_0ce8f41ab7e1_68 (f : Key → Fact) :
    evaluate check_0ce8f41ab7e1_68 f = .opposed ↔ Opposed check_0ce8f41ab7e1_68 f :=
  opposed_iff _ _
example : probes check_0ce8f41ab7e1_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三十条（节选）　同一行政执法主体对同一检查对象实施多项检查的，应当合并一次进行。
条件义务
-/
def check_8dd29563165c_30 : Clause := .duty "同一行政执法主体对同一检查对象实施多项检查的" "" "合并一次进行"
theorem rule_8dd29563165c_30 (f : Key → Fact) :
    evaluate check_8dd29563165c_30 f = .opposed ↔ Opposed check_8dd29563165c_30 f :=
  opposed_iff _ _
example : probes check_8dd29563165c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三十三条（节选）　确需采取普遍停产停业等措施的，应当提前书面通知企业或者向社会公告。
条件义务
-/
def check_8dd29563165c_33 : Clause := .duty "确需采取普遍停产停业等措施的" "" "提前书面通知企业或者向社会公告"
theorem rule_8dd29563165c_33 (f : Key → Fact) :
    evaluate check_8dd29563165c_33 f = .opposed ↔ Opposed check_8dd29563165c_33 f :=
  opposed_iff _ _
example : probes check_8dd29563165c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第五条（节选）　市、县（市）人民政府应当组织城乡规划行政主管部门和城市园林绿化行政主管部门共同编制城市园林绿化规划，并纳入城市总体规划。
并列义务
-/
def check_01d02694f337_5 : Clause := .both "市、县（市）人民政府" "组织城乡规划行政主管部门和城市园林绿化行政主管部门共同编制城市园林绿化规划" "纳入城市总体规划"
theorem rule_01d02694f337_5 (f : Key → Fact) :
    evaluate check_01d02694f337_5 f = .opposed ↔ Opposed check_01d02694f337_5 f :=
  opposed_iff _ _
example : probes check_01d02694f337_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十七条（节选）　招牌破旧、图文破损、污渍明显的，招牌所有人应当及时清洁、修复、更换。
条件义务
-/
def check_3a2a65458642_17 : Clause := .duty "招牌破旧、图文破损、污渍明显的" "招牌所有人" "及时清洁、修复、更换"
theorem rule_3a2a65458642_17 (f : Key → Fact) :
    evaluate check_3a2a65458642_17 f = .opposed ↔ Opposed check_3a2a65458642_17 f :=
  opposed_iff _ _
example : probes check_3a2a65458642_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十四条（节选）　携带犬只等宠物外出的，应当束带牵引并及时清理其排泄物。
条件义务
-/
def check_3a2a65458642_24 : Clause := .duty "携带犬只等宠物外出的" "" "束带牵引并及时清理其排泄物"
theorem rule_3a2a65458642_24 (f : Key → Fact) :
    evaluate check_3a2a65458642_24 f = .opposed ↔ Opposed check_3a2a65458642_24 f :=
  opposed_iff _ _
example : probes check_3a2a65458642_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十四条（节选）　市、县（市、区）人民政府有关部门应当向社会公布举报、投诉不文明行为的方式和途径，并及时处理举报、投诉。
并列义务
-/
def check_7f85c67e7fd1_24 : Clause := .both "市、县（市、区）人民政府有关部门" "向社会公布举报、投诉不文明行为的方式和途径" "及时处理举报、投诉"
theorem rule_7f85c67e7fd1_24 (f : Key → Fact) :
    evaluate check_7f85c67e7fd1_24 f = .opposed ↔ Opposed check_7f85c67e7fd1_24 f :=
  opposed_iff _ _
example : probes check_7f85c67e7fd1_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十三条（节选）　市、县（市、区）人民政府应当将石窟石刻保护规划纳入国土空间规划，并与相关专项规划相衔接。
并列义务
-/
def check_6023f0a55c06_13 : Clause := .both "市、县（市、区）人民政府" "将石窟石刻保护规划纳入国土空间规划" "与相关专项规划相衔接"
theorem rule_6023f0a55c06_13 (f : Key → Fact) :
    evaluate check_6023f0a55c06_13 f = .opposed ↔ Opposed check_6023f0a55c06_13 f :=
  opposed_iff _ _
example : probes check_6023f0a55c06_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二十条（节选）　当事人逾期不拆除的，城市管理行政执法主管部门、镇人民政府应当依法履行催告、公告程序。
条件义务
-/
def check_ba3efecb2ba9_20 : Clause := .duty "当事人逾期不拆除的" "城市管理行政执法主管部门、镇人民政府" "依法履行催告、公告程序"
theorem rule_ba3efecb2ba9_20 (f : Key → Fact) :
    evaluate check_ba3efecb2ba9_20 f = .opposed ↔ Opposed check_ba3efecb2ba9_20 f :=
  opposed_iff _ _
example : probes check_ba3efecb2ba9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二十一条（节选）　逾期不领取的，实施强制拆除的部门应当依照有关规定处理。
条件义务
-/
def check_ba3efecb2ba9_21 : Clause := .duty "逾期不领取的" "实施强制拆除的部门" "依照有关规定处理"
theorem rule_ba3efecb2ba9_21 (f : Key → Fact) :
    evaluate check_ba3efecb2ba9_21 f = .opposed ↔ Opposed check_ba3efecb2ba9_21 f :=
  opposed_iff _ _
example : probes check_ba3efecb2ba9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
