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

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十九条（节选）　行业主管部门制定本行业领域人才评定标准时，应当将同行评价、市场评价和社会评价等作为评定要素。
阶段义务
-/
def check_34d62b761880_29 : Clause := .duty "行业主管部门制定本行业领域人才评定标准时" "" "将同行评价、市场评价和社会评价等作为评定要素"
theorem rule_34d62b761880_29 (f : Key → Fact) :
    evaluate check_34d62b761880_29 f = .opposed ↔ Opposed check_34d62b761880_29 f :=
  opposed_iff _ _
example : probes check_34d62b761880_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十二条（节选）　参加全体会议时，不得中途擅自退席。
阶段禁止
-/
def check_f389d2a4726d_12 : Clause := .ban "参加全体会议时" "" "中途擅自退席"
theorem rule_f389d2a4726d_12 (f : Key → Fact) :
    evaluate check_f389d2a4726d_12 f = .opposed ↔ Opposed check_f389d2a4726d_12 f :=
  opposed_iff _ _
example : probes check_f389d2a4726d_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十八条（节选）　市人民代表大会常务委员会对议案办理情况的报告审议通过后，应当向市人民代表大会下次会议作出书面报告。
阶段义务
-/
def check_cad2e06e1f75_28 : Clause := .duty "市人民代表大会常务委员会对议案办理情况的报告审议通过后" "" "向市人民代表大会下次会议作出书面报告"
theorem rule_cad2e06e1f75_28 (f : Key → Fact) :
    evaluate check_cad2e06e1f75_28 f = .opposed ↔ Opposed check_cad2e06e1f75_28 f :=
  opposed_iff _ _
example : probes check_cad2e06e1f75_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十二条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加。
阶段义务
-/
def check_cad2e06e1f75_32 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会代表参加"
theorem rule_cad2e06e1f75_32 (f : Key → Fact) :
    evaluate check_cad2e06e1f75_32 f = .opposed ↔ Opposed check_cad2e06e1f75_32 f :=
  opposed_iff _ _
example : probes check_cad2e06e1f75_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十七条（节选）　市人民代表大会常务委员会决定接受辞职后，应当报市人民代表大会下次会议备案。
阶段义务
-/
def check_cad2e06e1f75_47 : Clause := .duty "市人民代表大会常务委员会决定接受辞职后" "" "报市人民代表大会下次会议备案"
theorem rule_cad2e06e1f75_47 (f : Key → Fact) :
    evaluate check_cad2e06e1f75_47 f = .opposed ↔ Opposed check_cad2e06e1f75_47 f :=
  opposed_iff _ _
example : probes check_cad2e06e1f75_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十四条（节选）　业主大会成立后，应当根据业主大会的决定选择物业管理方式、选聘物业服务人。
阶段义务
-/
def check_60b93c32470a_44 : Clause := .duty "业主大会成立后" "" "根据业主大会的决定选择物业管理方式、选聘物业服务人"
theorem rule_60b93c32470a_44 (f : Key → Fact) :
    evaluate check_60b93c32470a_44 f = .opposed ↔ Opposed check_60b93c32470a_44 f :=
  opposed_iff _ _
example : probes check_60b93c32470a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十四条（节选）　市、区人民政府作出房屋征收决定前，应当组织自然资源、城市管理行政执法、住房和城乡建设、市场监督管理、税务等有关部门以及街道办事处、乡（镇）人民政府依法对征收范围内未经登记的建筑进行调查、认定和处理。
阶段义务
-/
def check_bd5c2bb2fe08_14 : Clause := .duty "市、区人民政府作出房屋征收决定前" "" "组织自然资源、城市管理行政执法、住房和城乡建设、市场监督管理、税务等有关部门以及街道办事处、乡（镇）人民政府依法对征收范围内未经登记的建筑进行调查、认定和处理"
theorem rule_bd5c2bb2fe08_14 (f : Key → Fact) :
    evaluate check_bd5c2bb2fe08_14 f = .opposed ↔ Opposed check_bd5c2bb2fe08_14 f :=
  opposed_iff _ _
example : probes check_bd5c2bb2fe08_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第二十一条（节选）　房屋征收范围公布后，房屋征收部门应当通过本级人民政府或者部门网站公开发布征收评估报名公告。
阶段义务
-/
def check_bd5c2bb2fe08_21 : Clause := .duty "房屋征收范围公布后" "房屋征收部门" "通过本级人民政府或者部门网站公开发布征收评估报名公告"
theorem rule_bd5c2bb2fe08_21 (f : Key → Fact) :
    evaluate check_bd5c2bb2fe08_21 f = .opposed ↔ Opposed check_bd5c2bb2fe08_21 f :=
  opposed_iff _ _
example : probes check_bd5c2bb2fe08_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第五十一条（节选）　实施强制搬迁前，房屋征收部门应当就被拆除房屋的有关事项向公证机关办理证据保全。
阶段义务
-/
def check_bd5c2bb2fe08_51 : Clause := .duty "实施强制搬迁前" "房屋征收部门" "就被拆除房屋的有关事项向公证机关办理证据保全"
theorem rule_bd5c2bb2fe08_51 (f : Key → Fact) :
    evaluate check_bd5c2bb2fe08_51 f = .opposed ↔ Opposed check_bd5c2bb2fe08_51 f :=
  opposed_iff _ _
example : probes check_bd5c2bb2fe08_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十二条（节选）　立法规划和年度立法计划确定前，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_1eeca84e8c15_12 : Clause := .duty "立法规划和年度立法计划确定前" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_1eeca84e8c15_12 (f : Key → Fact) :
    evaluate check_1eeca84e8c15_12 f = .opposed ↔ Opposed check_1eeca84e8c15_12 f :=
  opposed_iff _ _
example : probes check_1eeca84e8c15_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十九条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_1eeca84e8c15_39 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_1eeca84e8c15_39 (f : Key → Fact) :
    evaluate check_1eeca84e8c15_39 f = .opposed ↔ Opposed check_1eeca84e8c15_39 f :=
  opposed_iff _ _
example : probes check_1eeca84e8c15_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十二条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_b6e1b55a61ba_12 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_b6e1b55a61ba_12 (f : Key → Fact) :
    evaluate check_b6e1b55a61ba_12 f = .opposed ↔ Opposed check_b6e1b55a61ba_12 f :=
  opposed_iff _ _
example : probes check_b6e1b55a61ba_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十四条（节选）　建设单位或者个人在建设工程放线前，应当在施工现场设置建设工程规划公示牌。
阶段义务
-/
def check_b6e1b55a61ba_24 : Clause := .duty "建设单位或者个人在建设工程放线前" "" "在施工现场设置建设工程规划公示牌"
theorem rule_b6e1b55a61ba_24 (f : Key → Fact) :
    evaluate check_b6e1b55a61ba_24 f = .opposed ↔ Opposed check_b6e1b55a61ba_24 f :=
  opposed_iff _ _
example : probes check_b6e1b55a61ba_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第八条（节选）　城市供热管线需要穿越单位庭院、厂区或者住宅小区时，相关单位和个人应当配合。
阶段义务
-/
def check_46eb281add11_8 : Clause := .duty "城市供热管线需要穿越单位庭院、厂区或者住宅小区时" "相关单位和个人" "配合"
theorem rule_46eb281add11_8 (f : Key → Fact) :
    evaluate check_46eb281add11_8 f = .opposed ↔ Opposed check_46eb281add11_8 f :=
  opposed_iff _ _
example : probes check_46eb281add11_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二十四条（节选）　在居民用热和生产用热发生矛盾时，热经营企业应当优先保证居民供热。
阶段义务
-/
def check_46eb281add11_24 : Clause := .duty "在居民用热和生产用热发生矛盾时" "热经营企业" "优先保证居民供热"
theorem rule_46eb281add11_24 (f : Key → Fact) :
    evaluate check_46eb281add11_24 f = .opposed ↔ Opposed check_46eb281add11_24 f :=
  opposed_iff _ _
example : probes check_46eb281add11_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十三条（节选）　涉及城市供热设施安全的建设工程开工前，建设单位应当向有管理权的单位查明供热管网情况。
阶段义务
-/
def check_46eb281add11_33 : Clause := .duty "涉及城市供热设施安全的建设工程开工前" "建设单位" "向有管理权的单位查明供热管网情况"
theorem rule_46eb281add11_33 (f : Key → Fact) :
    evaluate check_46eb281add11_33 f = .opposed ↔ Opposed check_46eb281add11_33 f :=
  opposed_iff _ _
example : probes check_46eb281add11_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
