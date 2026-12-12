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

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第十一条（节选）　新建、改建、扩建农村住房的，应当配建卫生户厕。
条件义务
-/
def check_7f8750089561_11 : Clause := .duty "新建、改建、扩建农村住房的" "" "配建卫生户厕"
theorem rule_7f8750089561_11 (f : Key → Fact) :
    evaluate check_7f8750089561_11 f = .opposed ↔ Opposed check_7f8750089561_11 f :=
  opposed_iff _ _
example : probes check_7f8750089561_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第四十条（节选）　法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_ce7feb9a3e25_40 : Clause := .duty "法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_ce7feb9a3e25_40 (f : Key → Fact) :
    evaluate check_ce7feb9a3e25_40 f = .opposed ↔ Opposed check_ce7feb9a3e25_40 f :=
  opposed_iff _ _
example : probes check_ce7feb9a3e25_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第五十四条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_ce7feb9a3e25_54 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_ce7feb9a3e25_54 (f : Key → Fact) :
    evaluate check_ce7feb9a3e25_54 f = .opposed ↔ Opposed check_ce7feb9a3e25_54 f :=
  opposed_iff _ _
example : probes check_ce7feb9a3e25_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第九条（节选）　市、县（区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，并将推进生活垃圾源头减量、全程分类、资源化利用、无害化处置作为重要内容。
并列义务
-/
def check_8aaffd0a314c_9 : Clause := .both "市、县（区）人民政府" "将生活垃圾分类管理工作纳入国民经济和社会发展规划" "将推进生活垃圾源头减量、全程分类、资源化利用、无害化处置作为重要内容"
theorem rule_8aaffd0a314c_9 (f : Key → Fact) :
    evaluate check_8aaffd0a314c_9 f = .opposed ↔ Opposed check_8aaffd0a314c_9 f :=
  opposed_iff _ _
example : probes check_8aaffd0a314c_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十四条（节选）　已建成的生活垃圾分类收集设施不符合生活垃圾分类投放标准的，应当予以改造。
条件义务
-/
def check_8aaffd0a314c_14 : Clause := .duty "已建成的生活垃圾分类收集设施不符合生活垃圾分类投放标准的" "" "予以改造"
theorem rule_8aaffd0a314c_14 (f : Key → Fact) :
    evaluate check_8aaffd0a314c_14 f = .opposed ↔ Opposed check_8aaffd0a314c_14 f :=
  opposed_iff _ _
example : probes check_8aaffd0a314c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第二十六条（节选）　确需停业、歇业的，应当按照规定报经有关部门批准。
条件义务
-/
def check_8aaffd0a314c_26 : Clause := .duty "确需停业、歇业的" "" "按照规定报经有关部门批准"
theorem rule_8aaffd0a314c_26 (f : Key → Fact) :
    evaluate check_8aaffd0a314c_26 f = .opposed ↔ Opposed check_8aaffd0a314c_26 f :=
  opposed_iff _ _
example : probes check_8aaffd0a314c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第八条（节选）　确需修改的，应当依法按审批程序报原审批机关批准。
条件义务
-/
def check_66e083786c55_8 : Clause := .duty "确需修改的" "" "依法按审批程序报原审批机关批准"
theorem rule_66e083786c55_8 (f : Key → Fact) :
    evaluate check_66e083786c55_8 f = .opposed ↔ Opposed check_66e083786c55_8 f :=
  opposed_iff _ _
example : probes check_66e083786c55_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二十七条（节选）　陈旧、破损、显示不完整和有安全隐患的，应当由设置者及时维修、更换或者拆除。
条件义务
-/
def check_66e083786c55_27 : Clause := .duty "陈旧、破损、显示不完整和有安全隐患的" "" "由设置者及时维修、更换或者拆除"
theorem rule_66e083786c55_27 (f : Key → Fact) :
    evaluate check_66e083786c55_27 f = .opposed ↔ Opposed check_66e083786c55_27 f :=
  opposed_iff _ _
example : probes check_66e083786c55_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第三十六条（节选）　存在交通安全隐患的，公安机关交通管理部门应当会同设置部门在限期内撤除相关设施。
条件义务
-/
def check_66e083786c55_36 : Clause := .duty "存在交通安全隐患的" "公安机关交通管理部门" "会同设置部门在限期内撤除相关设施"
theorem rule_66e083786c55_36 (f : Key → Fact) :
    evaluate check_66e083786c55_36 f = .opposed ↔ Opposed check_66e083786c55_36 f :=
  opposed_iff _ _
example : probes check_66e083786c55_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第九条（节选）　利用历史文化名城名镇名村、名胜古迹、传统村落、民族文化资源、非物质文化遗产等人文资源开发旅游项目的，应当保持其传统格局、历史风貌和地方民族特色。
条件义务
-/
def check_d62a4ddcdbe3_9 : Clause := .duty "利用历史文化名城名镇名村、名胜古迹、传统村落、民族文化资源、非物质文化遗产等人文资源开发旅游项目的" "" "保持其传统格局、历史风貌和地方民族特色"
theorem rule_d62a4ddcdbe3_9 (f : Key → Fact) :
    evaluate check_d62a4ddcdbe3_9 f = .opposed ↔ Opposed check_d62a4ddcdbe3_9 f :=
  opposed_iff _ _
example : probes check_d62a4ddcdbe3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十六条（节选）　因划定或者调整保护区给自然人、法人或者非法人组织的合法财产造成损失的，应当依法给予补偿。
条件义务
-/
def check_c3ea6ddcb00c_16 : Clause := .duty "因划定或者调整保护区给自然人、法人或者非法人组织的合法财产造成损失的" "" "依法给予补偿"
theorem rule_c3ea6ddcb00c_16 (f : Key → Fact) :
    evaluate check_c3ea6ddcb00c_16 f = .opposed ↔ Opposed check_c3ea6ddcb00c_16 f :=
  opposed_iff _ _
example : probes check_c3ea6ddcb00c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十二条（节选）　确实无法避开的，市、县（区）人民政府及其有关部门应当按照相关规定采取相应的安全防护措施。
条件义务
-/
def check_c3ea6ddcb00c_22 : Clause := .duty "确实无法避开的" "市、县（区）人民政府及其有关部门" "按照相关规定采取相应的安全防护措施"
theorem rule_c3ea6ddcb00c_22 (f : Key → Fact) :
    evaluate check_c3ea6ddcb00c_22 f = .opposed ↔ Opposed check_c3ea6ddcb00c_22 f :=
  opposed_iff _ _
example : probes check_c3ea6ddcb00c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十八条（节选）　市、县（区）生态环境部门应当会同水行政主管部门定期组织开展对饮用水水源水质、水量和水源保护情况的综合评估，并将评估结果报告本级人民政府。
并列义务
-/
def check_c3ea6ddcb00c_28 : Clause := .both "市、县（区）生态环境部门" "会同水行政主管部门定期组织开展对饮用水水源水质、水量和水源保护情况的综合评估" "将评估结果报告本级人民政府"
theorem rule_c3ea6ddcb00c_28 (f : Key → Fact) :
    evaluate check_c3ea6ddcb00c_28 f = .opposed ↔ Opposed check_c3ea6ddcb00c_28 f :=
  opposed_iff _ _
example : probes check_c3ea6ddcb00c_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第三十二条（节选）　市、县（区）人民政府应当组织编制饮用水安全突发事件应急预案，并根据实际情况定期修改完善。
并列义务
-/
def check_c3ea6ddcb00c_32 : Clause := .both "市、县（区）人民政府" "组织编制饮用水安全突发事件应急预案" "根据实际情况定期修改完善"
theorem rule_c3ea6ddcb00c_32 (f : Key → Fact) :
    evaluate check_c3ea6ddcb00c_32 f = .opposed ↔ Opposed check_c3ea6ddcb00c_32 f :=
  opposed_iff _ _
example : probes check_c3ea6ddcb00c_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
