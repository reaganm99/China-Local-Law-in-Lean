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

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_239aa8b2b51d_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_239aa8b2b51d_18 (f : Key → Fact) :
    evaluate check_239aa8b2b51d_18 f = .opposed ↔ Opposed check_239aa8b2b51d_18 f :=
  opposed_iff _ _
example : probes check_239aa8b2b51d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十六条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_239aa8b2b51d_26 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_239aa8b2b51d_26 (f : Key → Fact) :
    evaluate check_239aa8b2b51d_26 f = .opposed ↔ Opposed check_239aa8b2b51d_26 f :=
  opposed_iff _ _
example : probes check_239aa8b2b51d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五十二条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_239aa8b2b51d_52 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自地方性法规施行之日起一年内作出规定"
theorem rule_239aa8b2b51d_52 (f : Key → Fact) :
    evaluate check_239aa8b2b51d_52 f = .opposed ↔ Opposed check_239aa8b2b51d_52 f :=
  opposed_iff _ _
example : probes check_239aa8b2b51d_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第七条（节选）　确需修改的，应当依照法定程序组织修改。
条件义务
-/
def check_22518f8f11f9_7 : Clause := .duty "确需修改的" "" "依照法定程序组织修改"
theorem rule_22518f8f11f9_7 (f : Key → Fact) :
    evaluate check_22518f8f11f9_7 f = .opposed ↔ Opposed check_22518f8f11f9_7 f :=
  opposed_iff _ _
example : probes check_22518f8f11f9_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二十一条（节选）　已设矿权的，应当依法退出。
条件义务
-/
def check_0aa0c0866e5c_21 : Clause := .duty "已设矿权的" "" "依法退出"
theorem rule_0aa0c0866e5c_21 (f : Key → Fact) :
    evaluate check_0aa0c0866e5c_21 f = .opposed ↔ Opposed check_0aa0c0866e5c_21 f :=
  opposed_iff _ _
example : probes check_0aa0c0866e5c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第三十四条（节选）　举报内容查证属实的，应当给予奖励。
条件义务
-/
def check_729396205fcc_34 : Clause := .duty "举报内容查证属实的" "" "给予奖励"
theorem rule_729396205fcc_34 (f : Key → Fact) :
    evaluate check_729396205fcc_34 f = .opposed ↔ Opposed check_729396205fcc_34 f :=
  opposed_iff _ _
example : probes check_729396205fcc_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第八条（节选）　业主要求以按月、按年等租期形式承租尚未处置的配建停车设施泊位的，建设单位不得以只售不租为由拒绝出租。
条件禁止
-/
def check_107252bc72e6_8 : Clause := .ban "业主要求以按月、按年等租期形式承租尚未处置的配建停车设施泊位的" "建设单位" "以只售不租为由拒绝出租"
theorem rule_107252bc72e6_8 (f : Key → Fact) :
    evaluate check_107252bc72e6_8 f = .opposed ↔ Opposed check_107252bc72e6_8 f :=
  opposed_iff _ _
example : probes check_107252bc72e6_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第三十二条（节选）　村（居）民委员会发现本区域内直接排放畜禽、水产养殖废弃物、丢弃畜禽尸体等污染环境行为的，应当及时制止并向乡镇人民政府、街道办事处报告。
条件义务
-/
def check_dde632f7bb66_32 : Clause := .duty "村（居）民委员会发现本区域内直接排放畜禽、水产养殖废弃物、丢弃畜禽尸体等污染环境行为的" "" "及时制止并向乡镇人民政府、街道办事处报告"
theorem rule_dde632f7bb66_32 (f : Key → Fact) :
    evaluate check_dde632f7bb66_32 f = .opposed ↔ Opposed check_dde632f7bb66_32 f :=
  opposed_iff _ _
example : probes check_dde632f7bb66_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十四条（节选）　城镇污水管网能够延伸到农村区域的，应当将农村污水接入城镇污水管网集中处理。
条件义务
-/
def check_3903067399c5_14 : Clause := .duty "城镇污水管网能够延伸到农村区域的" "" "将农村污水接入城镇污水管网集中处理"
theorem rule_3903067399c5_14 (f : Key → Fact) :
    evaluate check_3903067399c5_14 f = .opposed ↔ Opposed check_3903067399c5_14 f :=
  opposed_iff _ _
example : probes check_3903067399c5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十八条（节选）　市、资江流域县(区)人民政府应当在港口、码头等场所合理规划和设置船舶污染物接收设施，并对收集的污染物和废弃物进行无害化处理和资源化利用。
并列义务
-/
def check_3903067399c5_18 : Clause := .both "市、资江流域县(区)人民政府" "在港口、码头等场所合理规划和设置船舶污染物接收设施" "对收集的污染物和废弃物进行无害化处理和资源化利用"
theorem rule_3903067399c5_18 (f : Key → Fact) :
    evaluate check_3903067399c5_18 f = .opposed ↔ Opposed check_3903067399c5_18 f :=
  opposed_iff _ _
example : probes check_3903067399c5_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
