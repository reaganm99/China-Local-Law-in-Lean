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

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_18a350655311_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_18a350655311_8 (f : Key → Fact) :
    evaluate check_18a350655311_8 f = .opposed ↔ Opposed check_18a350655311_8 f :=
  opposed_iff _ _
example : probes check_18a350655311_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第十七条（节选）　对有关专门委员会或者工作委员会的重要意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_18a350655311_17 : Clause := .duty "对有关专门委员会或者工作委员会的重要意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_18a350655311_17 (f : Key → Fact) :
    evaluate check_18a350655311_17 f = .opposed ↔ Opposed check_18a350655311_17 f :=
  opposed_iff _ _
example : probes check_18a350655311_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十四条（节选）　因国家利益、公共利益需要改变政策承诺、合同约定的，应当依法进行。
条件义务
-/
def check_6de6d2071930_14 : Clause := .duty "因国家利益、公共利益需要改变政策承诺、合同约定的" "" "依法进行"
theorem rule_6de6d2071930_14 (f : Key → Fact) :
    evaluate check_6de6d2071930_14 f = .opposed ↔ Opposed check_6de6d2071930_14 f :=
  opposed_iff _ _
example : probes check_6de6d2071930_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十六条（节选）　实行行政审批告知承诺的，相关部门应当一次性告知申请人审批条件和需要提交的材料。
条件义务
-/
def check_6de6d2071930_16 : Clause := .duty "实行行政审批告知承诺的" "相关部门" "一次性告知申请人审批条件和需要提交的材料"
theorem rule_6de6d2071930_16 (f : Key → Fact) :
    evaluate check_6de6d2071930_16 f = .opposed ↔ Opposed check_6de6d2071930_16 f :=
  opposed_iff _ _
example : probes check_6de6d2071930_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第九条（节选）　公安、农业农村、城市管理行政执法等部门应当及时处理举报、投诉，并将处理结果告知举报人。
并列义务
-/
def check_50f446337642_9 : Clause := .both "公安、农业农村、城市管理行政执法等部门" "及时处理举报、投诉" "将处理结果告知举报人"
theorem rule_50f446337642_9 (f : Key → Fact) :
    evaluate check_50f446337642_9 f = .opposed ↔ Opposed check_50f446337642_9 f :=
  opposed_iff _ _
example : probes check_50f446337642_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十条（节选）　携带犬只乘坐出租车、网约车的，应当征得驾驶人和同乘人员同意。
条件义务
-/
def check_50f446337642_20 : Clause := .duty "携带犬只乘坐出租车、网约车的" "" "征得驾驶人和同乘人员同意"
theorem rule_50f446337642_20 (f : Key → Fact) :
    evaluate check_50f446337642_20 f = .opposed ↔ Opposed check_50f446337642_20 f :=
  opposed_iff _ _
example : probes check_50f446337642_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十八条（节选）　从事犬只销售、诊疗、护理、展览、训练等经营活动的，应当依法办理登记、防疫、检疫等相关手续。
条件义务
-/
def check_50f446337642_28 : Clause := .duty "从事犬只销售、诊疗、护理、展览、训练等经营活动的" "" "依法办理登记、防疫、检疫等相关手续"
theorem rule_50f446337642_28 (f : Key → Fact) :
    evaluate check_50f446337642_28 f = .opposed ↔ Opposed check_50f446337642_28 f :=
  opposed_iff _ _
example : probes check_50f446337642_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第二十六条（节选）　符合法定从轻或者减轻行政处罚情形的，应当从轻或者减轻行政处罚。
条件义务
-/
def check_0ab94f3eed60_26 : Clause := .duty "符合法定从轻或者减轻行政处罚情形的" "" "从轻或者减轻行政处罚"
theorem rule_0ab94f3eed60_26 (f : Key → Fact) :
    evaluate check_0ab94f3eed60_26 f = .opposed ↔ Opposed check_0ab94f3eed60_26 f :=
  opposed_iff _ _
example : probes check_0ab94f3eed60_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十四条（节选）　用地单位应当按照要求落实处置、保护措施，并接受城市绿化行政主管部门的监督。
并列义务
-/
def check_118ab32d3244_14 : Clause := .both "用地单位" "按照要求落实处置、保护措施" "接受城市绿化行政主管部门的监督"
theorem rule_118ab32d3244_14 (f : Key → Fact) :
    evaluate check_118ab32d3244_14 f = .opposed ↔ Opposed check_118ab32d3244_14 f :=
  opposed_iff _ _
example : probes check_118ab32d3244_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十九条（节选）　设计方案确需变更的，应当经原批准机关审批。
条件义务
-/
def check_118ab32d3244_19 : Clause := .duty "设计方案确需变更的" "" "经原批准机关审批"
theorem rule_118ab32d3244_19 (f : Key → Fact) :
    evaluate check_118ab32d3244_19 f = .opposed ↔ Opposed check_118ab32d3244_19 f :=
  opposed_iff _ _
example : probes check_118ab32d3244_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十条（节选）　对经督促仍未按规定进行编码登记的，相关部门应当及时将有关信息通报生态环境主管部门。
条件义务
-/
def check_d9ed3b481b33_10 : Clause := .duty "对经督促仍未按规定进行编码登记的" "相关部门" "及时将有关信息通报生态环境主管部门"
theorem rule_d9ed3b481b33_10 (f : Key → Fact) :
    evaluate check_d9ed3b481b33_10 f = .opposed ↔ Opposed check_d9ed3b481b33_10 f :=
  opposed_iff _ _
example : probes check_d9ed3b481b33_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十四条（节选）　未经检验或者检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_d9ed3b481b33_14 : Clause := .ban "未经检验或者检验不合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_d9ed3b481b33_14 (f : Key → Fact) :
    evaluate check_d9ed3b481b33_14 f = .opposed ↔ Opposed check_d9ed3b481b33_14 f :=
  opposed_iff _ _
example : probes check_d9ed3b481b33_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市燃放经营烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
原文节选
第十六条（节选）　相关部门依照本规定对行政相对人作出行政处罚的，应当在政府网站公开行政处罚等信息。
条件义务
-/
def check_349555d1f05d_16 : Clause := .duty "相关部门依照本规定对行政相对人作出行政处罚的" "" "在政府网站公开行政处罚等信息"
theorem rule_349555d1f05d_16 (f : Key → Fact) :
    evaluate check_349555d1f05d_16 f = .opposed ↔ Opposed check_349555d1f05d_16 f :=
  opposed_iff _ _
example : probes check_349555d1f05d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十四条（节选）　市和县、区人民政府应当建立生活垃圾分类管理工作综合考核制度，并纳入政府目标管理考核。
并列义务
-/
def check_31ab88d00845_34 : Clause := .both "市和县、区人民政府" "建立生活垃圾分类管理工作综合考核制度" "纳入政府目标管理考核"
theorem rule_31ab88d00845_34 (f : Key → Fact) :
    evaluate check_31ab88d00845_34 f = .opposed ↔ Opposed check_31ab88d00845_34 f :=
  opposed_iff _ _
example : probes check_31ab88d00845_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十八条（节选）　生活垃圾收集、运输和处置单位应当制定生活垃圾管理应急预案，并报所在地市容环境卫生主管部门备案。
并列义务
-/
def check_31ab88d00845_38 : Clause := .both "生活垃圾收集、运输和处置单位" "制定生活垃圾管理应急预案" "报所在地市容环境卫生主管部门备案"
theorem rule_31ab88d00845_38 (f : Key → Fact) :
    evaluate check_31ab88d00845_38 f = .opposed ↔ Opposed check_31ab88d00845_38 f :=
  opposed_iff _ _
example : probes check_31ab88d00845_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第七条（节选）　未取得代表性项目保护单位和代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_474061609a1e_7 : Clause := .ban "未取得代表性项目保护单位和代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_474061609a1e_7 (f : Key → Fact) :
    evaluate check_474061609a1e_7 f = .opposed ↔ Opposed check_474061609a1e_7 f :=
  opposed_iff _ _
example : probes check_474061609a1e_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十三条（节选）　公民、法人或者其他组织合理利用代表性项目的，市和县、区人民政府应当给予融资、土地使用等政策扶持。
条件义务
-/
def check_474061609a1e_13 : Clause := .duty "公民、法人或者其他组织合理利用代表性项目的" "市和县、区人民政府" "给予融资、土地使用等政策扶持"
theorem rule_474061609a1e_13 (f : Key → Fact) :
    evaluate check_474061609a1e_13 f = .opposed ↔ Opposed check_474061609a1e_13 f :=
  opposed_iff _ _
example : probes check_474061609a1e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第六条（节选）　不具备条件的，不得从事餐厨垃圾经营性收集、运输、处置活动。
条件禁止
-/
def check_0a50ec50996c_6 : Clause := .ban "不具备条件的" "" "从事餐厨垃圾经营性收集、运输、处置活动"
theorem rule_0a50ec50996c_6 (f : Key → Fact) :
    evaluate check_0a50ec50996c_6 f = .opposed ↔ Opposed check_0a50ec50996c_6 f :=
  opposed_iff _ _
example : probes check_0a50ec50996c_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
