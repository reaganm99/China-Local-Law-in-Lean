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

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_6debdb6cee23_47 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_6debdb6cee23_47 (f : Key → Fact) :
    evaluate check_6debdb6cee23_47 f = .opposed ↔ Opposed check_6debdb6cee23_47 f :=
  opposed_iff _ _
example : probes check_6debdb6cee23_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第二十六条（节选）　县级人民政府批准后，应当报市人民政府备案。
阶段义务
-/
def check_b4f1c5c264b9_26 : Clause := .duty "县级人民政府批准后" "" "报市人民政府备案"
theorem rule_b4f1c5c264b9_26 (f : Key → Fact) :
    evaluate check_b4f1c5c264b9_26 f = .opposed ↔ Opposed check_b4f1c5c264b9_26 f :=
  opposed_iff _ _
example : probes check_b4f1c5c264b9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十三条（节选）　当施工地段无地下管线资料时，建设单位应当委托具备资质的测绘单位探明地下管线情况。
阶段义务
-/
def check_5791222809b9_13 : Clause := .duty "当施工地段无地下管线资料时" "建设单位" "委托具备资质的测绘单位探明地下管线情况"
theorem rule_5791222809b9_13 (f : Key → Fact) :
    evaluate check_5791222809b9_13 f = .opposed ↔ Opposed check_5791222809b9_13 f :=
  opposed_iff _ _
example : probes check_5791222809b9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第二十五条（节选）　地下管线工程竣工后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_5791222809b9_25 : Clause := .duty "地下管线工程竣工后" "建设单位" "依法组织竣工验收"
theorem rule_5791222809b9_25 (f : Key → Fact) :
    evaluate check_5791222809b9_25 f = .opposed ↔ Opposed check_5791222809b9_25 f :=
  opposed_iff _ _
example : probes check_5791222809b9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第十二条（节选）　相关部门在审批前，应当征求文物主管部门和李庄古镇景区管理机构的意见。
阶段义务
-/
def check_d25f127fa427_12 : Clause := .duty "相关部门在审批前" "" "征求文物主管部门和李庄古镇景区管理机构的意见"
theorem rule_d25f127fa427_12 (f : Key → Fact) :
    evaluate check_d25f127fa427_12 f = .opposed ↔ Opposed check_d25f127fa427_12 f :=
  opposed_iff _ _
example : probes check_d25f127fa427_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十条（节选）　规划报送审批前，市规划行政主管部门应当采取论证会、听证会或者其他方式征求社会和公众的意见。
阶段义务
-/
def check_17c773133541_10 : Clause := .duty "规划报送审批前" "市规划行政主管部门" "采取论证会、听证会或者其他方式征求社会和公众的意见"
theorem rule_17c773133541_10 (f : Key → Fact) :
    evaluate check_17c773133541_10 f = .opposed ↔ Opposed check_17c773133541_10 f :=
  opposed_iff _ _
example : probes check_17c773133541_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十一条（节选）　市人民政府批准翠屏山总体规划前，应当将规划制定情况向市人民代表大会常务委员会报告。
阶段义务
-/
def check_17c773133541_11 : Clause := .duty "市人民政府批准翠屏山总体规划前" "" "将规划制定情况向市人民代表大会常务委员会报告"
theorem rule_17c773133541_11 (f : Key → Fact) :
    evaluate check_17c773133541_11 f = .opposed ↔ Opposed check_17c773133541_11 f :=
  opposed_iff _ _
example : probes check_17c773133541_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十七条（节选）　有关主管部门在作出批准决定前，应当征求翠屏山保护管理机构的意见。
阶段义务
-/
def check_17c773133541_17 : Clause := .duty "有关主管部门在作出批准决定前" "" "征求翠屏山保护管理机构的意见"
theorem rule_17c773133541_17 (f : Key → Fact) :
    evaluate check_17c773133541_17 f = .opposed ↔ Opposed check_17c773133541_17 f :=
  opposed_iff _ _
example : probes check_17c773133541_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
