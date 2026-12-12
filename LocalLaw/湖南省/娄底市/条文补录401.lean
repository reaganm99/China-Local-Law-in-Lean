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

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c7b1e84ae1de_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c7b1e84ae1de_18 (f : Key → Fact) :
    evaluate check_c7b1e84ae1de_18 f = .opposed ↔ Opposed check_c7b1e84ae1de_18 f :=
  opposed_iff _ _
example : probes check_c7b1e84ae1de_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_c7b1e84ae1de_25 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_c7b1e84ae1de_25 (f : Key → Fact) :
    evaluate check_c7b1e84ae1de_25 f = .opposed ↔ Opposed check_c7b1e84ae1de_25 f :=
  opposed_iff _ _
example : probes check_c7b1e84ae1de_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四十八条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_c7b1e84ae1de_48 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_c7b1e84ae1de_48 (f : Key → Fact) :
    evaluate check_c7b1e84ae1de_48 f = .opposed ↔ Opposed check_c7b1e84ae1de_48 f :=
  opposed_iff _ _
example : probes check_c7b1e84ae1de_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第十二条（节选）　已经建成的，娄星区人民政府应当依法组织予以改造或者迁出。
条件义务
-/
def check_4f09f67f024d_12 : Clause := .duty "已经建成的" "娄星区人民政府" "依法组织予以改造或者迁出"
theorem rule_4f09f67f024d_12 (f : Key → Fact) :
    evaluate check_4f09f67f024d_12 f = .opposed ↔ Opposed check_4f09f67f024d_12 f :=
  opposed_iff _ _
example : probes check_4f09f67f024d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第六条（节选）　现有厕所不符合有关规定的，应当进行改造。
条件义务
-/
def check_27f368b6d440_6 : Clause := .duty "现有厕所不符合有关规定的" "" "进行改造"
theorem rule_27f368b6d440_6 (f : Key → Fact) :
    evaluate check_27f368b6d440_6 f = .opposed ↔ Opposed check_27f368b6d440_6 f :=
  opposed_iff _ _
example : probes check_27f368b6d440_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第二十二条（节选）　村民要求使用不合格的建筑材料、建筑构（配）件和设备的，农村建筑工匠或者建筑施工企业应当予以劝阻、拒绝。
条件义务
-/
def check_a48e59a5e5f7_22 : Clause := .duty "村民要求使用不合格的建筑材料、建筑构（配）件和设备的" "农村建筑工匠或者建筑施工企业" "予以劝阻、拒绝"
theorem rule_a48e59a5e5f7_22 (f : Key → Fact) :
    evaluate check_a48e59a5e5f7_22 f = .opposed ↔ Opposed check_a48e59a5e5f7_22 f :=
  opposed_iff _ _
example : probes check_a48e59a5e5f7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第三十条（节选）　经批准进入的，应当采取适当的防护措施、配备必要的防护用品和应急救援器材。
条件义务
-/
def check_eda45f650239_30 : Clause := .duty "经批准进入的" "" "采取适当的防护措施、配备必要的防护用品和应急救援器材"
theorem rule_eda45f650239_30 (f : Key → Fact) :
    evaluate check_eda45f650239_30 f = .opposed ↔ Opposed check_eda45f650239_30 f :=
  opposed_iff _ _
example : probes check_eda45f650239_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第二十三条（节选）　受理投诉、举报的行政主管部门应当依法及时处理，并为投诉人、举报人保密。
并列义务
-/
def check_b0d5e4261d63_23 : Clause := .both "受理投诉、举报的行政主管部门" "依法及时处理" "为投诉人、举报人保密"
theorem rule_b0d5e4261d63_23 (f : Key → Fact) :
    evaluate check_b0d5e4261d63_23 f = .opposed ↔ Opposed check_b0d5e4261d63_23 f :=
  opposed_iff _ _
example : probes check_b0d5e4261d63_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第三十条（节选）　行为人完成社会服务的，应当依法从轻或者减轻罚款处罚。
条件义务
-/
def check_b0d5e4261d63_30 : Clause := .duty "行为人完成社会服务的" "" "依法从轻或者减轻罚款处罚"
theorem rule_b0d5e4261d63_30 (f : Key → Fact) :
    evaluate check_b0d5e4261d63_30 f = .opposed ↔ Opposed check_b0d5e4261d63_30 f :=
  opposed_iff _ _
example : probes check_b0d5e4261d63_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十五条（节选）　市、资江流域县（市）人民政府生态环境、农业农村、住房和城乡建设等有关主管部门应当推广选用低能耗、易维护、高效率、经济适用的污水处理技术，并组织相关业务培训。
并列义务
-/
def check_38abec50d712_15 : Clause := .both "市、资江流域县（市）人民政府生态环境、农业农村、住房和城乡建设等有关主管部门" "推广选用低能耗、易维护、高效率、经济适用的污水处理技术" "组织相关业务培训"
theorem rule_38abec50d712_15 (f : Key → Fact) :
    evaluate check_38abec50d712_15 f = .opposed ↔ Opposed check_38abec50d712_15 f :=
  opposed_iff _ _
example : probes check_38abec50d712_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
