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

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第十五条（节选）　畜禽散养的，应当实行人畜分离、人禽分离。
条件义务
-/
def check_27e85ef42534_15 : Clause := .duty "畜禽散养的" "" "实行人畜分离、人禽分离"
theorem rule_27e85ef42534_15 (f : Key → Fact) :
    evaluate check_27e85ef42534_15 f = .opposed ↔ Opposed check_27e85ef42534_15 f :=
  opposed_iff _ _
example : probes check_27e85ef42534_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第三十八条（节选）　对常务委员会组成人员和有关委员会的重要审议意见没有采纳的，应当向其说明。
条件义务
-/
def check_c0867edde735_38 : Clause := .duty "对常务委员会组成人员和有关委员会的重要审议意见没有采纳的" "" "向其说明"
theorem rule_c0867edde735_38 (f : Key → Fact) :
    evaluate check_c0867edde735_38 f = .opposed ↔ Opposed check_c0867edde735_38 f :=
  opposed_iff _ _
example : probes check_c0867edde735_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第五十一条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_c0867edde735_51 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_c0867edde735_51 (f : Key → Fact) :
    evaluate check_c0867edde735_51 f = .opposed ↔ Opposed check_c0867edde735_51 f :=
  opposed_iff _ _
example : probes check_c0867edde735_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十八条（节选）　民政、财政、审计等部门应当对养老服务机构、组织使用政府补贴、补助资金情况进行监督、检查，并依法公布监督检查结果。
并列义务
-/
def check_0acd04453aeb_48 : Clause := .both "民政、财政、审计等部门" "对养老服务机构、组织使用政府补贴、补助资金情况进行监督、检查" "依法公布监督检查结果"
theorem rule_0acd04453aeb_48 (f : Key → Fact) :
    evaluate check_0acd04453aeb_48 f = .opposed ↔ Opposed check_0acd04453aeb_48 f :=
  opposed_iff _ _
example : probes check_0acd04453aeb_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第二十七条（节选）　临时占用城市道路、公共场地举办各类公益、商业活动的，应当经住房和城乡建设行政主管部门及公安交通管理部门批准。
条件义务
-/
def check_7e1e9b627027_27 : Clause := .duty "临时占用城市道路、公共场地举办各类公益、商业活动的" "" "经住房和城乡建设行政主管部门及公安交通管理部门批准"
theorem rule_7e1e9b627027_27 (f : Key → Fact) :
    evaluate check_7e1e9b627027_27 f = .opposed ↔ Opposed check_7e1e9b627027_27 f :=
  opposed_iff _ _
example : probes check_7e1e9b627027_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第三十条（节选）　携带其他宠物出户的，应当牵系。
条件义务
-/
def check_7e1e9b627027_30 : Clause := .duty "携带其他宠物出户的" "" "牵系"
theorem rule_7e1e9b627027_30 (f : Key → Fact) :
    evaluate check_7e1e9b627027_30 f = .opposed ↔ Opposed check_7e1e9b627027_30 f :=
  opposed_iff _ _
example : probes check_7e1e9b627027_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
