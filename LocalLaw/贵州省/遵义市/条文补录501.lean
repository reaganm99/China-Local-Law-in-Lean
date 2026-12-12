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

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第十八条（节选）　历史文化名城、历史文化街区保护规划报送审批前，应当经市人民代表大会常务委员会审议。
阶段义务
-/
def check_44cd8f29d895_18 : Clause := .duty "历史文化名城、历史文化街区保护规划报送审批前" "" "经市人民代表大会常务委员会审议"
theorem rule_44cd8f29d895_18 (f : Key → Fact) :
    evaluate check_44cd8f29d895_18 f = .opposed ↔ Opposed check_44cd8f29d895_18 f :=
  opposed_iff _ _
example : probes check_44cd8f29d895_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十九条（节选）　有关专门委员会审议法规案时，应当召开全体会议审议。
阶段义务
-/
def check_125278d274f5_29 : Clause := .duty "有关专门委员会审议法规案时" "" "召开全体会议审议"
theorem rule_125278d274f5_29 (f : Key → Fact) :
    evaluate check_125278d274f5_29 f = .opposed ↔ Opposed check_125278d274f5_29 f :=
  opposed_iff _ _
example : probes check_125278d274f5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人大代表列席会议。
阶段义务
-/
def check_125278d274f5_30 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人大代表列席会议"
theorem rule_125278d274f5_30 (f : Key → Fact) :
    evaluate check_125278d274f5_30 f = .opposed ↔ Opposed check_125278d274f5_30 f :=
  opposed_iff _ _
example : probes check_125278d274f5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十八条（节选）　城乡规划行政主管部门对建设项目进行规划条件核实时，城市绿化行政主管部门应当对配套绿化工程是否符合规划条件提出意见。
阶段义务
-/
def check_1ee5a8e4eebe_18 : Clause := .duty "城乡规划行政主管部门对建设项目进行规划条件核实时" "城市绿化行政主管部门" "对配套绿化工程是否符合规划条件提出意见"
theorem rule_1ee5a8e4eebe_18 (f : Key → Fact) :
    evaluate check_1ee5a8e4eebe_18 f = .opposed ↔ Opposed check_1ee5a8e4eebe_18 f :=
  opposed_iff _ _
example : probes check_1ee5a8e4eebe_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第十一条（节选）　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_4d130ce14541_11 : Clause := .duty "燃气设施建设工程竣工后" "建设单位" "依法组织竣工验收"
theorem rule_4d130ce14541_11 (f : Key → Fact) :
    evaluate check_4d130ce14541_11 f = .opposed ↔ Opposed check_4d130ce14541_11 f :=
  opposed_iff _ _
example : probes check_4d130ce14541_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十九条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等有关部门。
阶段义务
-/
def check_45ea263bbe27_29 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等有关部门"
theorem rule_45ea263bbe27_29 (f : Key → Fact) :
    evaluate check_45ea263bbe27_29 f = .opposed ↔ Opposed check_45ea263bbe27_29 f :=
  opposed_iff _ _
example : probes check_45ea263bbe27_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第二十条（节选）　文物行政主管部门和海龙屯管理机构接到报告后，应当立即采取相应保护措施。
阶段义务
-/
def check_8fba0bbacc4f_20 : Clause := .duty "文物行政主管部门和海龙屯管理机构接到报告后" "" "立即采取相应保护措施"
theorem rule_8fba0bbacc4f_20 (f : Key → Fact) :
    evaluate check_8fba0bbacc4f_20 f = .opposed ↔ Opposed check_8fba0bbacc4f_20 f :=
  opposed_iff _ _
example : probes check_8fba0bbacc4f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第十七条（节选）　取水单位和个人年度取水总量超过取水许可量时，水行政主管部门应当责令其停止取水。
阶段义务
-/
def check_1c72648fcff6_17 : Clause := .duty "取水单位和个人年度取水总量超过取水许可量时" "水行政主管部门" "责令其停止取水"
theorem rule_1c72648fcff6_17 (f : Key → Fact) :
    evaluate check_1c72648fcff6_17 f = .opposed ↔ Opposed check_1c72648fcff6_17 f :=
  opposed_iff _ _
example : probes check_1c72648fcff6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
