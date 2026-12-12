import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第九条（节选）　经评估认为相关事项需要调整或者取消的，应当及时调整或者取消。
分句条件义务
-/
def check_6504949c0f4e_9 : Branch := ⟨.d, "经评估认为相关事项需要调整或者取消的", "", "及时调整或者取消", ""⟩
theorem rule_6504949c0f4e_9 (e) :
    evaluate check_6504949c0f4e_9 e = .opposed ↔ Violated check_6504949c0f4e_9 e :=
  conflict_iff _ _
example : tests check_6504949c0f4e_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十一条（节选）　各级人民政府、有关部门、开发区管理机构应当按照合同约定全面履行义务，不得以行政区划调整、政府换届、机构或者职能调整、相关责任人更替等为由拒绝履行、不完全履行或者迟延履行。
义务与禁止
-/
def check_6504949c0f4e_11 : Branch := ⟨.db, "", "各级人民政府、有关部门、开发区管理机构", "按照合同约定全面履行义务", "以行政区划调整、政府换届、机构或者职能调整、相关责任人更替等为由拒绝履行、不完全履行或者迟延履行"⟩
theorem rule_6504949c0f4e_11 (e) :
    evaluate check_6504949c0f4e_11 e = .opposed ↔ Violated check_6504949c0f4e_11 e :=
  conflict_iff _ _
example : tests check_6504949c0f4e_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第十六条（节选）　餐饮经营者不得设置最低消费额，不得以包间费、开瓶费等方式变相设置最低消费额。
两项禁止
-/
def check_a359bb679691_16 : Branch := ⟨.bb, "", "餐饮经营者", "设置最低消费额", "以包间费、开瓶费等方式变相设置最低消费额"⟩
theorem rule_a359bb679691_16 (e) :
    evaluate check_a359bb679691_16 e = .opposed ↔ Violated check_a359bb679691_16 e :=
  conflict_iff _ _
example : tests check_a359bb679691_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第十一条（节选）　改变绿地性质、用途造成绿地面积减少的，应当在城镇绿化行政主管部门会同城乡规划行政主管部门、国土资源行政主管部门确定的地点，补足相应面积的绿地。
分句条件义务
-/
def check_1f22c159645e_11 : Branch := ⟨.d, "改变绿地性质、用途造成绿地面积减少的", "", "在城镇绿化行政主管部门会同城乡规划行政主管部门、国土资源行政主管部门确定的地点，补足相应面积的绿地", ""⟩
theorem rule_1f22c159645e_11 (e) :
    evaluate check_1f22c159645e_11 e = .opposed ↔ Violated check_1f22c159645e_11 e :=
  conflict_iff _ _
example : tests check_1f22c159645e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第十七条（节选）　设计方案确需变更的，应当经原批准机关审批，并不得降低绿化指标。
条件下的义务与禁止
-/
def check_1f22c159645e_17 : Branch := ⟨.db, "设计方案确需变更的", "", "经原批准机关审批", "降低绿化指标"⟩
theorem rule_1f22c159645e_17 (e) :
    evaluate check_1f22c159645e_17 e = .opposed ↔ Violated check_1f22c159645e_17 e :=
  conflict_iff _ _
example : tests check_1f22c159645e_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十二条（节选）　任何单位和个人不得擅自挖掘城市道路或者在城市道路范围内设置障碍物、坡道，不得损坏、移动道缘石、人行道板、井盖等设施。
两项禁止
-/
def check_14f988fc7124_12 : Branch := ⟨.bb, "", "任何单位和个人", "擅自挖掘城市道路或者在城市道路范围内设置障碍物、坡道", "损坏、移动道缘石、人行道板、井盖等设施"⟩
theorem rule_14f988fc7124_12 (e) :
    evaluate check_14f988fc7124_12 e = .opposed ↔ Violated check_14f988fc7124_12 e :=
  conflict_iff _ _
example : tests check_14f988fc7124_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十五条（节选）　任何单位和个人不得阻碍或者设置障碍影响公众使用机动车停车泊位，不得擅自在城市道路范围内设置、取消机动车停车泊位。
两项禁止
-/
def check_14f988fc7124_15 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍或者设置障碍影响公众使用机动车停车泊位", "擅自在城市道路范围内设置、取消机动车停车泊位"⟩
theorem rule_14f988fc7124_15 (e) :
    evaluate check_14f988fc7124_15 e = .opposed ↔ Violated check_14f988fc7124_15 e :=
  conflict_iff _ _
example : tests check_14f988fc7124_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十五条（节选）　淮海战役红色资源中属于不可移动文物、历史建筑、烈士纪念设施的旧址、遗址、纪念设施或者场所的，应当依法划定保护范围、建设控制地带，并采取相应的保护措施。
条件下的两项义务
-/
def check_194f2de6a466_15 : Branch := ⟨.dd, "淮海战役红色资源中属于不可移动文物、历史建筑、烈士纪念设施的旧址、遗址、纪念设施或者场所的", "", "依法划定保护范围、建设控制地带", "采取相应的保护措施"⟩
theorem rule_194f2de6a466_15 (e) :
    evaluate check_194f2de6a466_15 e = .opposed ↔ Violated check_194f2de6a466_15 e :=
  conflict_iff _ _
example : tests check_194f2de6a466_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十六条（节选）　依法在淮海战役不可移动红色物质资源建设控制地带内进行工程建设的，应当确保建设规模、体量、风格、色调与不可移动红色物质资源的历史风貌相协调，不得破坏其历史风貌。
条件下的义务与禁止
-/
def check_194f2de6a466_16 : Branch := ⟨.db, "依法在淮海战役不可移动红色物质资源建设控制地带内进行工程建设的", "", "确保建设规模、体量、风格、色调与不可移动红色物质资源的历史风貌相协调", "破坏其历史风貌"⟩
theorem rule_194f2de6a466_16 (e) :
    evaluate check_194f2de6a466_16 e = .opposed ↔ Violated check_194f2de6a466_16 e :=
  conflict_iff _ _
example : tests check_194f2de6a466_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第七条（节选）　采矿权人扩大开采规模、变更矿区范围以及开采方式的，应当重新编制和报批采石场修复方案。
分句条件义务
-/
def check_5c8d379578ef_7 : Branch := ⟨.d, "采矿权人扩大开采规模、变更矿区范围以及开采方式的", "", "重新编制和报批采石场修复方案", ""⟩
theorem rule_5c8d379578ef_7 (e) :
    evaluate check_5c8d379578ef_7 e = .opposed ↔ Violated check_5c8d379578ef_7 e :=
  conflict_iff _ _
example : tests check_5c8d379578ef_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第九条（节选）　采矿权人不履行修复义务的，颁发采矿许可证的国土资源行政主管部门应当责令采矿权人限期修复；
分句条件义务
-/
def check_5c8d379578ef_9 : Branch := ⟨.d, "采矿权人不履行修复义务的", "颁发采矿许可证的国土资源行政主管部门", "责令采矿权人限期修复", ""⟩
theorem rule_5c8d379578ef_9 (e) :
    evaluate check_5c8d379578ef_9 e = .opposed ↔ Violated check_5c8d379578ef_9 e :=
  conflict_iff _ _
example : tests check_5c8d379578ef_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十三条（节选）　市、县（区）人民政府负责采石场修复的，应当将修复工作所需经费列入财政预算，并积极组织符合条件的采石场修复项目申报上级人民政府资金补助。
条件下的两项义务
-/
def check_5c8d379578ef_13 : Branch := ⟨.dd, "市、县（区）人民政府负责采石场修复的", "", "将修复工作所需经费列入财政预算", "积极组织符合条件的采石场修复项目申报上级人民政府资金补助"⟩
theorem rule_5c8d379578ef_13 (e) :
    evaluate check_5c8d379578ef_13 e = .opposed ↔ Violated check_5c8d379578ef_13 e :=
  conflict_iff _ _
example : tests check_5c8d379578ef_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第十五条（节选）　发现保护措施未能有效实施的，应当及时处理。
分句条件义务
-/
def check_84a1fb93c52a_15 : Branch := ⟨.d, "发现保护措施未能有效实施的", "", "及时处理", ""⟩
theorem rule_84a1fb93c52a_15 (e) :
    evaluate check_84a1fb93c52a_15 e = .opposed ↔ Violated check_84a1fb93c52a_15 e :=
  conflict_iff _ _
example : tests check_84a1fb93c52a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十二条（节选）　政府组织实施的高标准农田建设项目竣工验收后，县（区）人民政府农业农村部门应当在一个月内与项目所在乡镇人民政府办理高标准农田建设工程移交手续，并通告有关部门。
条件下的两项义务
-/
def check_0245da39adc3_12 : Branch := ⟨.dd, "政府组织实施的高标准农田建设项目竣工验收后", "县（区）人民政府农业农村部门", "在一个月内与项目所在乡镇人民政府办理高标准农田建设工程移交手续", "通告有关部门"⟩
theorem rule_0245da39adc3_12 (e) :
    evaluate check_0245da39adc3_12 e = .opposed ↔ Violated check_0245da39adc3_12 e :=
  conflict_iff _ _
example : tests check_0245da39adc3_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
