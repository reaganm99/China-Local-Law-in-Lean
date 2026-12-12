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

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_94b268257578_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_94b268257578_35 (f : Key → Fact) :
    evaluate check_94b268257578_35 f = .opposed ↔ Opposed check_94b268257578_35 f :=
  opposed_iff _ _
example : probes check_94b268257578_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第二十四条（节选）　建设单位销售房屋时，应当在销售场所公示经批准的规划设计方案、临时管理规约、前期物业服务合同等资料以及物业服务用房和物业共用部位、共用设施设备等信息。
阶段义务
-/
def check_da7643d3e17b_24 : Clause := .duty "建设单位销售房屋时" "" "在销售场所公示经批准的规划设计方案、临时管理规约、前期物业服务合同等资料以及物业服务用房和物业共用部位、共用设施设备等信息"
theorem rule_da7643d3e17b_24 (f : Key → Fact) :
    evaluate check_da7643d3e17b_24 f = .opposed ↔ Opposed check_da7643d3e17b_24 f :=
  opposed_iff _ _
example : probes check_da7643d3e17b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十五条（节选）　专业经营单位对专业经营设施设备进行维修、养护、更新时，业主、物业使用人、物业服务企业应当配合。
阶段义务
-/
def check_da7643d3e17b_45 : Clause := .duty "专业经营单位对专业经营设施设备进行维修、养护、更新时" "业主、物业使用人、物业服务企业" "配合"
theorem rule_da7643d3e17b_45 (f : Key → Fact) :
    evaluate check_da7643d3e17b_45 f = .opposed ↔ Opposed check_da7643d3e17b_45 f :=
  opposed_iff _ _
example : probes check_da7643d3e17b_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十条（节选）　停车场投入使用后，任何单位和个人不得擅自将停车场停止使用或者改变用途。
阶段禁止
-/
def check_eda5b6702c72_20 : Clause := .ban "停车场投入使用后" "任何单位和个人" "擅自将停车场停止使用或者改变用途"
theorem rule_eda5b6702c72_20 (f : Key → Fact) :
    evaluate check_eda5b6702c72_20 f = .opposed ↔ Opposed check_eda5b6702c72_20 f :=
  opposed_iff _ _
example : probes check_eda5b6702c72_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十六条（节选）　发现突发损坏、交通中断等影响农村公路通行的情况时，应当及时按照规定处理和上报。
阶段义务
-/
def check_755d4a1cd18f_16 : Clause := .duty "发现突发损坏、交通中断等影响农村公路通行的情况时" "" "及时按照规定处理和上报"
theorem rule_755d4a1cd18f_16 (f : Key → Fact) :
    evaluate check_755d4a1cd18f_16 f = .opposed ↔ Opposed check_755d4a1cd18f_16 f :=
  opposed_iff _ _
example : probes check_755d4a1cd18f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十三条（节选）　城镇体系规划和城市总体规划、镇（乡）总体规划在报送审批前，应当经本级人民代表大会常务委员会或者镇（乡）人民代表大会审议。
阶段义务
-/
def check_1e8de67a4b4a_13 : Clause := .duty "城镇体系规划和城市总体规划、镇（乡）总体规划在报送审批前" "" "经本级人民代表大会常务委员会或者镇（乡）人民代表大会审议"
theorem rule_1e8de67a4b4a_13 (f : Key → Fact) :
    evaluate check_1e8de67a4b4a_13 f = .opposed ↔ Opposed check_1e8de67a4b4a_13 f :=
  opposed_iff _ _
example : probes check_1e8de67a4b4a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十八条（节选）　报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_1e8de67a4b4a_18 : Clause := .duty "报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_1e8de67a4b4a_18 (f : Key → Fact) :
    evaluate check_1e8de67a4b4a_18 f = .opposed ↔ Opposed check_1e8de67a4b4a_18 f :=
  opposed_iff _ _
example : probes check_1e8de67a4b4a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十二条（节选）　城市道路出现塌陷、断裂等突发情形时，养护、维修责任单位应当及时组织修复。
阶段义务
-/
def check_43dd72750018_12 : Clause := .duty "城市道路出现塌陷、断裂等突发情形时" "养护、维修责任单位" "及时组织修复"
theorem rule_43dd72750018_12 (f : Key → Fact) :
    evaluate check_43dd72750018_12 f = .opposed ↔ Opposed check_43dd72750018_12 f :=
  opposed_iff _ _
example : probes check_43dd72750018_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十四条（节选）　出现污浊、损坏、移位等情形时，权属单位或者管理单位应当及时清洗、更换或者修复。
阶段义务
-/
def check_43dd72750018_14 : Clause := .duty "出现污浊、损坏、移位等情形时" "权属单位或者管理单位" "及时清洗、更换或者修复"
theorem rule_43dd72750018_14 (f : Key → Fact) :
    evaluate check_43dd72750018_14 f = .opposed ↔ Opposed check_43dd72750018_14 f :=
  opposed_iff _ _
example : probes check_43dd72750018_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十四条（节选）　住宅项目配套绿化工程竣工后，建设单位应当在居住区的显著位置公示绿地平面图。
阶段义务
-/
def check_9a0586dae762_14 : Clause := .duty "住宅项目配套绿化工程竣工后" "建设单位" "在居住区的显著位置公示绿地平面图"
theorem rule_9a0586dae762_14 (f : Key → Fact) :
    evaluate check_9a0586dae762_14 f = .opposed ↔ Opposed check_9a0586dae762_14 f :=
  opposed_iff _ _
example : probes check_9a0586dae762_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
