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

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第三十条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_68191288a642_30 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_68191288a642_30 (f : Key → Fact) :
    evaluate check_68191288a642_30 f = .opposed ↔ Opposed check_68191288a642_30 f :=
  opposed_iff _ _
example : probes check_68191288a642_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_68191288a642_57 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_68191288a642_57 (f : Key → Fact) :
    evaluate check_68191288a642_57 f = .opposed ↔ Opposed check_68191288a642_57 f :=
  opposed_iff _ _
example : probes check_68191288a642_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十八条（节选）　实行行政审批告知承诺的，有关部门应当一次性告知申请人审批条件和需要提交的材料。
条件义务
-/
def check_f5e52353b555_18 : Clause := .duty "实行行政审批告知承诺的" "有关部门" "一次性告知申请人审批条件和需要提交的材料"
theorem rule_f5e52353b555_18 (f : Key → Fact) :
    evaluate check_f5e52353b555_18 f = .opposed ↔ Opposed check_f5e52353b555_18 f :=
  opposed_iff _ _
example : probes check_f5e52353b555_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十三条（节选）　市、旗县区人民政府农牧和市场监督管理等部门应当对小米及其产品定期抽样检测，并依据有关规定向社会公布检测结果。
并列义务
-/
def check_d2e50ce4c58f_33 : Clause := .both "市、旗县区人民政府农牧和市场监督管理等部门" "对小米及其产品定期抽样检测" "依据有关规定向社会公布检测结果"
theorem rule_d2e50ce4c58f_33 (f : Key → Fact) :
    evaluate check_d2e50ce4c58f_33 f = .opposed ↔ Opposed check_d2e50ce4c58f_33 f :=
  opposed_iff _ _
example : probes check_d2e50ce4c58f_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第十三条（节选）　已建农牧业地下水灌溉工程尚未采用高效节水技术的，应当限期开展高效节水改造。
条件义务
-/
def check_793c0398bb33_13 : Clause := .duty "已建农牧业地下水灌溉工程尚未采用高效节水技术的" "" "限期开展高效节水改造"
theorem rule_793c0398bb33_13 (f : Key → Fact) :
    evaluate check_793c0398bb33_13 f = .opposed ↔ Opposed check_793c0398bb33_13 f :=
  opposed_iff _ _
example : probes check_793c0398bb33_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_8cfeb20a30c7_10 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_8cfeb20a30c7_10 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_10 f = .opposed ↔ Opposed check_8cfeb20a30c7_10 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第二十四条（节选）　热用户逾期未交纳热费的，应当按照供用热合同约定支付违约金。
条件义务
-/
def check_8cfeb20a30c7_24 : Clause := .duty "热用户逾期未交纳热费的" "" "按照供用热合同约定支付违约金"
theorem rule_8cfeb20a30c7_24 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_24 f = .opposed ↔ Opposed check_8cfeb20a30c7_24 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第三十二条（节选）　温度不达标原因属于热源企业的，供热企业应当先行退还热费。
条件义务
-/
def check_8cfeb20a30c7_32 : Clause := .duty "温度不达标原因属于热源企业的" "供热企业" "先行退还热费"
theorem rule_8cfeb20a30c7_32 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_32 f = .opposed ↔ Opposed check_8cfeb20a30c7_32 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十九条（节选）　受送达的单位、组织应当对行为人进行批评教育，并向记录机关及时反馈。
并列义务
-/
def check_ca1911cce052_39 : Clause := .both "受送达的单位、组织" "对行为人进行批评教育" "向记录机关及时反馈"
theorem rule_ca1911cce052_39 (f : Key → Fact) :
    evaluate check_ca1911cce052_39 f = .opposed ↔ Opposed check_ca1911cce052_39 f :=
  opposed_iff _ _
example : probes check_ca1911cce052_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第十四条（节选）　电动车号牌损坏或者丢失的，当事人应当向公安机关交通管理部门申请换领或者补领。
条件义务
-/
def check_0519e3739ad1_14 : Clause := .duty "电动车号牌损坏或者丢失的" "当事人" "向公安机关交通管理部门申请换领或者补领"
theorem rule_0519e3739ad1_14 (f : Key → Fact) :
    evaluate check_0519e3739ad1_14 f = .opposed ↔ Opposed check_0519e3739ad1_14 f :=
  opposed_iff _ _
example : probes check_0519e3739ad1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十七条（节选）　市、旗县区人民政府林业草原主管部门应当运用多种手段开展对禁牧休牧和草畜平衡效果的监测，并定期通报监测结果。
并列义务
-/
def check_eb9d6bd10dd5_17 : Clause := .both "市、旗县区人民政府林业草原主管部门" "运用多种手段开展对禁牧休牧和草畜平衡效果的监测" "定期通报监测结果"
theorem rule_eb9d6bd10dd5_17 (f : Key → Fact) :
    evaluate check_eb9d6bd10dd5_17 f = .opposed ↔ Opposed check_eb9d6bd10dd5_17 f :=
  opposed_iff _ _
example : probes check_eb9d6bd10dd5_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十一条（节选）　市、长城所在地旗县区人民政府应当按照规定编制本行政区域重要点段长城保护规划，并组织实施。
并列义务
-/
def check_f87695877851_11 : Clause := .both "市、长城所在地旗县区人民政府" "按照规定编制本行政区域重要点段长城保护规划" "组织实施"
theorem rule_f87695877851_11 (f : Key → Fact) :
    evaluate check_f87695877851_11 f = .opposed ↔ Opposed check_f87695877851_11 f :=
  opposed_iff _ _
example : probes check_f87695877851_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
