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

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十一条（节选）　城市控制性详细规划报送审批前，应当书面征求本级教育行政部门的意见。
阶段义务
-/
def check_0515e26b9ec8_11 : Clause := .duty "城市控制性详细规划报送审批前" "" "书面征求本级教育行政部门的意见"
theorem rule_0515e26b9ec8_11 (f : Key → Fact) :
    evaluate check_0515e26b9ec8_11 f = .opposed ↔ Opposed check_0515e26b9ec8_11 f :=
  opposed_iff _ _
example : probes check_0515e26b9ec8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十四条（节选）　中小学校、幼儿园竣工验收时，验收组织单位应当及时通知教育行政部门参加。
阶段义务
-/
def check_0515e26b9ec8_24 : Clause := .duty "中小学校、幼儿园竣工验收时" "验收组织单位" "及时通知教育行政部门参加"
theorem rule_0515e26b9ec8_24 (f : Key → Fact) :
    evaluate check_0515e26b9ec8_24 f = .opposed ↔ Opposed check_0515e26b9ec8_24 f :=
  opposed_iff _ _
example : probes check_0515e26b9ec8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第二十一条（节选）　医疗卫生机构签订医疗废物处置协议后，应当按照处置协议的约定向医疗废物集中处置单位支付医疗废物处置费。
阶段义务
-/
def check_d9b4fb1db304_21 : Clause := .duty "医疗卫生机构签订医疗废物处置协议后" "" "按照处置协议的约定向医疗废物集中处置单位支付医疗废物处置费"
theorem rule_d9b4fb1db304_21 (f : Key → Fact) :
    evaluate check_d9b4fb1db304_21 f = .opposed ↔ Opposed check_d9b4fb1db304_21 f :=
  opposed_iff _ _
example : probes check_d9b4fb1db304_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十七条（节选）　法规案在提请市人民代表大会或者其常务委员会审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_f3155e3327e6_17 : Clause := .duty "法规案在提请市人民代表大会或者其常务委员会审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_f3155e3327e6_17 (f : Key → Fact) :
    evaluate check_f3155e3327e6_17 f = .opposed ↔ Opposed check_f3155e3327e6_17 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十五条（节选）　法规草案第一次审议修改后，应当送省人民代表大会常务委员会法制工作委员会进行合法性审查。
阶段义务
-/
def check_f3155e3327e6_55 : Clause := .duty "法规草案第一次审议修改后" "" "送省人民代表大会常务委员会法制工作委员会进行合法性审查"
theorem rule_f3155e3327e6_55 (f : Key → Fact) :
    evaluate check_f3155e3327e6_55 f = .opposed ↔ Opposed check_f3155e3327e6_55 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十六条（节选）　报请批准时，应当提交书面报告、法规文本及其说明。
阶段义务
-/
def check_f3155e3327e6_56 : Clause := .duty "报请批准时" "" "提交书面报告、法规文本及其说明"
theorem rule_f3155e3327e6_56 (f : Key → Fact) :
    evaluate check_f3155e3327e6_56 f = .opposed ↔ Opposed check_f3155e3327e6_56 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十三条（节选）　建筑区划红线内的供热设施建设竣工后，建设单位应当通知供热主管部门、供热企业参加竣工验收。
阶段义务
-/
def check_68e3f826fcbd_13 : Clause := .duty "建筑区划红线内的供热设施建设竣工后" "建设单位" "通知供热主管部门、供热企业参加竣工验收"
theorem rule_68e3f826fcbd_13 (f : Key → Fact) :
    evaluate check_68e3f826fcbd_13 f = .opposed ↔ Opposed check_68e3f826fcbd_13 f :=
  opposed_iff _ _
example : probes check_68e3f826fcbd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二十四条（节选）　市、县人民政府规划和自然资源、文化和旅游、交通运输等部门编制辖区地图、开发公众服务平台、设置旅游交通标志时，应当包含红色文化遗址内容。
阶段义务
-/
def check_833689853cc3_24 : Clause := .duty "市、县人民政府规划和自然资源、文化和旅游、交通运输等部门编制辖区地图、开发公众服务平台、设置旅游交通标志时" "" "包含红色文化遗址内容"
theorem rule_833689853cc3_24 (f : Key → Fact) :
    evaluate check_833689853cc3_24 f = .opposed ↔ Opposed check_833689853cc3_24 f :=
  opposed_iff _ _
example : probes check_833689853cc3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第十五条（节选）　建设工程项目竣工验收时，住房和城乡建设、交通运输、水行政等主管部门应当通知海绵城市建设管理主管部门对海绵城市建设内容的竣工验收进行监督。
阶段义务
-/
def check_f015a54d8ddb_15 : Clause := .duty "建设工程项目竣工验收时" "住房和城乡建设、交通运输、水行政等主管部门" "通知海绵城市建设管理主管部门对海绵城市建设内容的竣工验收进行监督"
theorem rule_f015a54d8ddb_15 (f : Key → Fact) :
    evaluate check_f015a54d8ddb_15 f = .opposed ↔ Opposed check_f015a54d8ddb_15 f :=
  opposed_iff _ _
example : probes check_f015a54d8ddb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
