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

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十四条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_f063caa8ad81_34 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_f063caa8ad81_34 (f : Key → Fact) :
    evaluate check_f063caa8ad81_34 f = .opposed ↔ Opposed check_f063caa8ad81_34 f :=
  opposed_iff _ _
example : probes check_f063caa8ad81_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十八条（节选）　法规明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_f063caa8ad81_58 : Clause := .duty "法规明确要求有关国家机关对专门事项作出配套的具体规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_f063caa8ad81_58 (f : Key → Fact) :
    evaluate check_f063caa8ad81_58 f = .opposed ↔ Opposed check_f063caa8ad81_58 f :=
  opposed_iff _ _
example : probes check_f063caa8ad81_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第六十条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_f063caa8ad81_60 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_f063caa8ad81_60 (f : Key → Fact) :
    evaluate check_f063caa8ad81_60 f = .opposed ↔ Opposed check_f063caa8ad81_60 f :=
  opposed_iff _ _
example : probes check_f063caa8ad81_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十三条（节选）　确需改变用途的，应当依法办理。
条件义务
-/
def check_526414e6e088_13 : Clause := .duty "确需改变用途的" "" "依法办理"
theorem rule_526414e6e088_13 (f : Key → Fact) :
    evaluate check_526414e6e088_13 f = .opposed ↔ Opposed check_526414e6e088_13 f :=
  opposed_iff _ _
example : probes check_526414e6e088_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第三十条（节选）　依法配建的人防工程平时用作停车位的，应当优先满足业主使用。
条件义务
-/
def check_526414e6e088_30 : Clause := .duty "依法配建的人防工程平时用作停车位的" "" "优先满足业主使用"
theorem rule_526414e6e088_30 (f : Key → Fact) :
    evaluate check_526414e6e088_30 f = .opposed ↔ Opposed check_526414e6e088_30 f :=
  opposed_iff _ _
example : probes check_526414e6e088_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二十二条（节选）　对携犬进入作出限制的，应当在出入口设置明显标识。
条件义务
-/
def check_10b47653f684_22 : Clause := .duty "对携犬进入作出限制的" "" "在出入口设置明显标识"
theorem rule_10b47653f684_22 (f : Key → Fact) :
    evaluate check_10b47653f684_22 f = .opposed ↔ Opposed check_10b47653f684_22 f :=
  opposed_iff _ _
example : probes check_10b47653f684_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第五条（节选）　规划行政主管部门应当参与商业网点专项规划的编制，并负责商业网点建设项目规划实施的监督管理。
并列义务
-/
def check_0b16ab7dc0c1_5 : Clause := .both "规划行政主管部门" "参与商业网点专项规划的编制" "负责商业网点建设项目规划实施的监督管理"
theorem rule_0b16ab7dc0c1_5 (f : Key → Fact) :
    evaluate check_0b16ab7dc0c1_5 f = .opposed ↔ Opposed check_0b16ab7dc0c1_5 f :=
  opposed_iff _ _
example : probes check_0b16ab7dc0c1_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十六条（节选）　已建成居住区公益性商业网点配套不足的，各级人民政府应当通过调整、购买、租赁等方式逐步予以解决。
条件义务
-/
def check_0b16ab7dc0c1_16 : Clause := .duty "已建成居住区公益性商业网点配套不足的" "各级人民政府" "通过调整、购买、租赁等方式逐步予以解决"
theorem rule_0b16ab7dc0c1_16 (f : Key → Fact) :
    evaluate check_0b16ab7dc0c1_16 f = .opposed ↔ Opposed check_0b16ab7dc0c1_16 f :=
  opposed_iff _ _
example : probes check_0b16ab7dc0c1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十五条（节选）　已建成区域未实行雨水、污水分流的，应当结合老旧小区改造、城市更新、道路建设等逐步实行雨水、污水分流改造。
条件义务
-/
def check_81ad4ce469b3_15 : Clause := .duty "已建成区域未实行雨水、污水分流的" "" "结合老旧小区改造、城市更新、道路建设等逐步实行雨水、污水分流改造"
theorem rule_81ad4ce469b3_15 (f : Key → Fact) :
    evaluate check_81ad4ce469b3_15 f = .opposed ↔ Opposed check_81ad4ce469b3_15 f :=
  opposed_iff _ _
example : probes check_81ad4ce469b3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二十条（节选）　城镇排水设施运营维护单位应当组织人员到现场核实，并与建设单位签订移交协议。
并列义务
-/
def check_81ad4ce469b3_20 : Clause := .both "城镇排水设施运营维护单位" "组织人员到现场核实" "与建设单位签订移交协议"
theorem rule_81ad4ce469b3_20 (f : Key → Fact) :
    evaluate check_81ad4ce469b3_20 f = .opposed ↔ Opposed check_81ad4ce469b3_20 f :=
  opposed_iff _ _
example : probes check_81ad4ce469b3_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二十三条（节选）　从事工业、建筑、餐饮、医疗、洗车等活动的企业事业单位、个体工商户（以下简称排水户）向城镇排水设施排放污水的，应当向城镇排水主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）。
条件义务
-/
def check_81ad4ce469b3_23 : Clause := .duty "从事工业、建筑、餐饮、医疗、洗车等活动的企业事业单位、个体工商户（以下简称排水户）向城镇排水设施排放污水的" "" "向城镇排水主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）"
theorem rule_81ad4ce469b3_23 (f : Key → Fact) :
    evaluate check_81ad4ce469b3_23 f = .opposed ↔ Opposed check_81ad4ce469b3_23 f :=
  opposed_iff _ _
example : probes check_81ad4ce469b3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十七条（节选）　市、县（市、区）文物行政主管部门应当向社会公示工业遗产保护责任人，并定期对工业遗产的保护情况进行检查评估。
并列义务
-/
def check_50efdab57984_17 : Clause := .both "市、县（市、区）文物行政主管部门" "向社会公示工业遗产保护责任人" "定期对工业遗产的保护情况进行检查评估"
theorem rule_50efdab57984_17 (f : Key → Fact) :
    evaluate check_50efdab57984_17 f = .opposed ↔ Opposed check_50efdab57984_17 f :=
  opposed_iff _ _
example : probes check_50efdab57984_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十一条（节选）　县（市、区）城市管理部门应当明确市容和环境卫生责任区的具体范围和责任要求，并告知市容和环境卫生责任人。
并列义务
-/
def check_87aa5a181f3a_11 : Clause := .both "县（市、区）城市管理部门" "明确市容和环境卫生责任区的具体范围和责任要求" "告知市容和环境卫生责任人"
theorem rule_87aa5a181f3a_11 (f : Key → Fact) :
    evaluate check_87aa5a181f3a_11 f = .opposed ↔ Opposed check_87aa5a181f3a_11 f :=
  opposed_iff _ _
example : probes check_87aa5a181f3a_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十八条（节选）　对建（构）筑物外立面原有外观造型、主体色调和设计风格实施成片统一改造的，应当报市、县（市）自然资源部门批准。
条件义务
-/
def check_87aa5a181f3a_18 : Clause := .duty "对建（构）筑物外立面原有外观造型、主体色调和设计风格实施成片统一改造的" "" "报市、县（市）自然资源部门批准"
theorem rule_87aa5a181f3a_18 (f : Key → Fact) :
    evaluate check_87aa5a181f3a_18 f = .opposed ↔ Opposed check_87aa5a181f3a_18 f :=
  opposed_iff _ _
example : probes check_87aa5a181f3a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十七条（节选）　县（市、区）城市管理部门应当会同街道办事处、乡镇人民政府等明确生活垃圾分类投放时间、地点、方式，并在本辖区公布。
并列义务
-/
def check_87aa5a181f3a_27 : Clause := .both "县（市、区）城市管理部门" "会同街道办事处、乡镇人民政府等明确生活垃圾分类投放时间、地点、方式" "在本辖区公布"
theorem rule_87aa5a181f3a_27 (f : Key → Fact) :
    evaluate check_87aa5a181f3a_27 f = .opposed ↔ Opposed check_87aa5a181f3a_27 f :=
  opposed_iff _ _
example : probes check_87aa5a181f3a_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十条（节选）　房屋发生蚁害的，房屋安全责任人应当及时委托、配合检查和灭治白蚁。
条件义务
-/
def check_706422380809_20 : Clause := .duty "房屋发生蚁害的" "房屋安全责任人" "及时委托、配合检查和灭治白蚁"
theorem rule_706422380809_20 (f : Key → Fact) :
    evaluate check_706422380809_20 f = .opposed ↔ Opposed check_706422380809_20 f :=
  opposed_iff _ _
example : probes check_706422380809_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十条（节选）　县（市、区）人民政府应当对房屋安全责任人采取的安全防护措施以及处理情况进行督促检查，并加强动态监测。
并列义务
-/
def check_706422380809_30 : Clause := .both "县（市、区）人民政府" "对房屋安全责任人采取的安全防护措施以及处理情况进行督促检查" "加强动态监测"
theorem rule_706422380809_30 (f : Key → Fact) :
    evaluate check_706422380809_30 f = .opposed ↔ Opposed check_706422380809_30 f :=
  opposed_iff _ _
example : probes check_706422380809_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十二条（节选）　设计单位应当依据有关法律、法规及工程建设强制性标准进行专项设计，并对专项设计的质量和安全负责。
并列义务
-/
def check_5f2d3d3fe0f5_12 : Clause := .both "设计单位" "依据有关法律、法规及工程建设强制性标准进行专项设计" "对专项设计的质量和安全负责"
theorem rule_5f2d3d3fe0f5_12 (f : Key → Fact) :
    evaluate check_5f2d3d3fe0f5_12 f = .opposed ↔ Opposed check_5f2d3d3fe0f5_12 f :=
  opposed_iff _ _
example : probes check_5f2d3d3fe0f5_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_5f2d3d3fe0f5_21 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_5f2d3d3fe0f5_21 (f : Key → Fact) :
    evaluate check_5f2d3d3fe0f5_21 f = .opposed ↔ Opposed check_5f2d3d3fe0f5_21 f :=
  opposed_iff _ _
example : probes check_5f2d3d3fe0f5_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第二十三条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_1dc2b558c1ff_23 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_1dc2b558c1ff_23 (f : Key → Fact) :
    evaluate check_1dc2b558c1ff_23 f = .opposed ↔ Opposed check_1dc2b558c1ff_23 f :=
  opposed_iff _ _
example : probes check_1dc2b558c1ff_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第十七条（节选）　已经登记的电动自行车所有人姓名、名称或者联系方式等登记内容发生变更的，应当及时向公安机关交通管理部门申请变更登记。
条件义务
-/
def check_0f57e5f208ac_17 : Clause := .duty "已经登记的电动自行车所有人姓名、名称或者联系方式等登记内容发生变更的" "" "及时向公安机关交通管理部门申请变更登记"
theorem rule_0f57e5f208ac_17 (f : Key → Fact) :
    evaluate check_0f57e5f208ac_17 f = .opposed ↔ Opposed check_0f57e5f208ac_17 f :=
  opposed_iff _ _
example : probes check_0f57e5f208ac_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第十八条（节选）　已经登记的电动自行车号牌或者行驶证灭失、丢失、毁损的，车辆所有人应当持身份证明到原登记机关补领或者换领。
条件义务
-/
def check_0f57e5f208ac_18 : Clause := .duty "已经登记的电动自行车号牌或者行驶证灭失、丢失、毁损的" "车辆所有人" "持身份证明到原登记机关补领或者换领"
theorem rule_0f57e5f208ac_18 (f : Key → Fact) :
    evaluate check_0f57e5f208ac_18 f = .opposed ↔ Opposed check_0f57e5f208ac_18 f :=
  opposed_iff _ _
example : probes check_0f57e5f208ac_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
