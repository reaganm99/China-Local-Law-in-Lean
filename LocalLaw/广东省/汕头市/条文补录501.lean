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

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十四条（节选）　延期听证原因消除后，应当恢复听证。
阶段义务
-/
def check_273e78f1c4f8_24 : Clause := .duty "延期听证原因消除后" "" "恢复听证"
theorem rule_273e78f1c4f8_24 (f : Key → Fact) :
    evaluate check_273e78f1c4f8_24 f = .opposed ↔ Opposed check_273e78f1c4f8_24 f :=
  opposed_iff _ _
example : probes check_273e78f1c4f8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十八条（节选）　供水企业抢修供水设施时，应当采取必要的安全保障措施。
阶段义务
-/
def check_1483ca679844_18 : Clause := .duty "供水企业抢修供水设施时" "" "采取必要的安全保障措施"
theorem rule_1483ca679844_18 (f : Key → Fact) :
    evaluate check_1483ca679844_18 f = .opposed ↔ Opposed check_1483ca679844_18 f :=
  opposed_iff _ _
example : probes check_1483ca679844_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第五十九条（节选）　采取供水管制措施时，应当优先保障居民生活基本用水。
阶段义务
-/
def check_1483ca679844_59 : Clause := .duty "采取供水管制措施时" "" "优先保障居民生活基本用水"
theorem rule_1483ca679844_59 (f : Key → Fact) :
    evaluate check_1483ca679844_59 f = .opposed ↔ Opposed check_1483ca679844_59 f :=
  opposed_iff _ _
example : probes check_1483ca679844_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十五条（节选）　未经市政设施管理行政主管部门同意和城市规划行政管理部门批准，任何单位和个人不得利用市政设施设置各类管线、杆线或者广告架、灯箱等设施。
批准或同意等前提
-/
def check_cd6c3d1270a5_15 : Clause := .ban "未经市政设施管理行政主管部门同意和城市规划行政管理部门批准" "任何单位和个人" "利用市政设施设置各类管线、杆线或者广告架、灯箱等设施"
theorem rule_cd6c3d1270a5_15 (f : Key → Fact) :
    evaluate check_cd6c3d1270a5_15 f = .opposed ↔ Opposed check_cd6c3d1270a5_15 f :=
  opposed_iff _ _
example : probes check_cd6c3d1270a5_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第六条（节选）　组织开展潮汕菜特色品牌的评定与潮汕菜特色品牌名录的编制工作时，不得收取任何费用。
阶段禁止
-/
def check_ec445cf7a004_6 : Clause := .ban "组织开展潮汕菜特色品牌的评定与潮汕菜特色品牌名录的编制工作时" "" "收取任何费用"
theorem rule_ec445cf7a004_6 (f : Key → Fact) :
    evaluate check_ec445cf7a004_6 f = .opposed ↔ Opposed check_ec445cf7a004_6 f :=
  opposed_iff _ _
example : probes check_ec445cf7a004_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十二条（节选）　立法建议项目列入年度立法计划前，法制工作委员会应当采用论证会、协调会以及专题调研、实地考察等方式对立法计划建议项目的必要性、合理性、可行性、合法性等进行论证。
阶段义务
-/
def check_93fd6904b1ab_12 : Clause := .duty "立法建议项目列入年度立法计划前" "法制工作委员会" "采用论证会、协调会以及专题调研、实地考察等方式对立法计划建议项目的必要性、合理性、可行性、合法性等进行论证"
theorem rule_93fd6904b1ab_12 (f : Key → Fact) :
    evaluate check_93fd6904b1ab_12 f = .opposed ↔ Opposed check_93fd6904b1ab_12 f :=
  opposed_iff _ _
example : probes check_93fd6904b1ab_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十六条（节选）　法制委员会与有关的专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_93fd6904b1ab_36 : Clause := .duty "法制委员会与有关的专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_93fd6904b1ab_36 (f : Key → Fact) :
    evaluate check_93fd6904b1ab_36 f = .opposed ↔ Opposed check_93fd6904b1ab_36 f :=
  opposed_iff _ _
example : probes check_93fd6904b1ab_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十七条（节选）　常务委员会会议审议法规案时，应当邀请提出法规案或者立法建议的人大代表以及有关的人大代表列席会议。
阶段义务
-/
def check_93fd6904b1ab_37 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请提出法规案或者立法建议的人大代表以及有关的人大代表列席会议"
theorem rule_93fd6904b1ab_37 (f : Key → Fact) :
    evaluate check_93fd6904b1ab_37 f = .opposed ↔ Opposed check_93fd6904b1ab_37 f :=
  opposed_iff _ _
example : probes check_93fd6904b1ab_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第五十五条（节选）　法规公布后，应当及时在《汕头市人民代表大会常务委员会公报》、汕头人大网及其媒体公众号和《汕头日报》上刊登。
阶段义务
-/
def check_93fd6904b1ab_55 : Clause := .duty "法规公布后" "" "及时在《汕头市人民代表大会常务委员会公报》、汕头人大网及其媒体公众号和《汕头日报》上刊登"
theorem rule_93fd6904b1ab_55 (f : Key → Fact) :
    evaluate check_93fd6904b1ab_55 f = .opposed ↔ Opposed check_93fd6904b1ab_55 f :=
  opposed_iff _ _
example : probes check_93fd6904b1ab_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十三条（节选）　法规实施满一年后，组织实施单位应当向常务委员会报告法规实施情况。
阶段义务
-/
def check_93fd6904b1ab_63 : Clause := .duty "法规实施满一年后" "组织实施单位" "向常务委员会报告法规实施情况"
theorem rule_93fd6904b1ab_63 (f : Key → Fact) :
    evaluate check_93fd6904b1ab_63 f = .opposed ↔ Opposed check_93fd6904b1ab_63 f :=
  opposed_iff _ _
example : probes check_93fd6904b1ab_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第十条（节选）　青年志愿服务组织向社会招募青年志愿者时，应当公开招募青年志愿者的条件、数量、服务内容等有关信息并告知志愿服务过程中可能出现的风险。
阶段义务
-/
def check_5c67d4ab7ea2_10 : Clause := .duty "青年志愿服务组织向社会招募青年志愿者时" "" "公开招募青年志愿者的条件、数量、服务内容等有关信息并告知志愿服务过程中可能出现的风险"
theorem rule_5c67d4ab7ea2_10 (f : Key → Fact) :
    evaluate check_5c67d4ab7ea2_10 f = .opposed ↔ Opposed check_5c67d4ab7ea2_10 f :=
  opposed_iff _ _
example : probes check_5c67d4ab7ea2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
