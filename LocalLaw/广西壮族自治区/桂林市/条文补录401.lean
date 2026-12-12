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

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第二十五条（节选）　犬只诊疗机构发现犬只未登记的，应当向公安机关报告。
条件义务
-/
def check_01e2342ef382_25 : Clause := .duty "犬只诊疗机构发现犬只未登记的" "" "向公安机关报告"
theorem rule_01e2342ef382_25 (f : Key → Fact) :
    evaluate check_01e2342ef382_25 f = .opposed ↔ Opposed check_01e2342ef382_25 f :=
  opposed_iff _ _
example : probes check_01e2342ef382_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十四条（节选）　报送的相关材料不符合前四款规定的，应当要求提案人补充完善。
条件义务
-/
def check_fdd75db03942_14 : Clause := .duty "报送的相关材料不符合前四款规定的" "" "要求提案人补充完善"
theorem rule_fdd75db03942_14 (f : Key → Fact) :
    evaluate check_fdd75db03942_14 f = .opposed ↔ Opposed check_fdd75db03942_14 f :=
  opposed_iff _ _
example : probes check_fdd75db03942_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十五条（节选）　提案人不能按照立法计划要求的时间提请审议地方性法规案的，应当书面向主任会议说明理由。
条件义务
-/
def check_fdd75db03942_15 : Clause := .duty "提案人不能按照立法计划要求的时间提请审议地方性法规案的" "" "书面向主任会议说明理由"
theorem rule_fdd75db03942_15 (f : Key → Fact) :
    evaluate check_fdd75db03942_15 f = .opposed ↔ Opposed check_fdd75db03942_15 f :=
  opposed_iff _ _
example : probes check_fdd75db03942_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_fdd75db03942_38 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_fdd75db03942_38 (f : Key → Fact) :
    evaluate check_fdd75db03942_38 f = .opposed ↔ Opposed check_fdd75db03942_38 f :=
  opposed_iff _ _
example : probes check_fdd75db03942_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_fdd75db03942_63 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_fdd75db03942_63 (f : Key → Fact) :
    evaluate check_fdd75db03942_63 f = .opposed ↔ Opposed check_fdd75db03942_63 f :=
  opposed_iff _ _
example : probes check_fdd75db03942_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第七条（节选）　因国家技术规范、标准变化或者上位规划变更等原因导致原有规划条件无法适用的，原申请单位应当重新向城乡规划主管部门申请规划条件。
条件义务
-/
def check_086cb1fe16be_7 : Clause := .duty "因国家技术规范、标准变化或者上位规划变更等原因导致原有规划条件无法适用的" "原申请单位" "重新向城乡规划主管部门申请规划条件"
theorem rule_086cb1fe16be_7 (f : Key → Fact) :
    evaluate check_086cb1fe16be_7 f = .opposed ↔ Opposed check_086cb1fe16be_7 f :=
  opposed_iff _ _
example : probes check_086cb1fe16be_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第二十条（节选）　人民法院、行政机关依法处置不动产或者未经规划核实的建设项目的，应当函告城乡规划主管部门对标的物所在地块的相关规划条件进行核实。
条件义务
-/
def check_086cb1fe16be_20 : Clause := .duty "人民法院、行政机关依法处置不动产或者未经规划核实的建设项目的" "" "函告城乡规划主管部门对标的物所在地块的相关规划条件进行核实"
theorem rule_086cb1fe16be_20 (f : Key → Fact) :
    evaluate check_086cb1fe16be_20 f = .opposed ↔ Opposed check_086cb1fe16be_20 f :=
  opposed_iff _ _
example : probes check_086cb1fe16be_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十四条（节选）　经批准挖掘城市道路的，应当在施工现场公示占道范围、占道期限和批准单位。
条件义务
-/
def check_ce749d8b58c7_14 : Clause := .duty "经批准挖掘城市道路的" "" "在施工现场公示占道范围、占道期限和批准单位"
theorem rule_ce749d8b58c7_14 (f : Key → Fact) :
    evaluate check_ce749d8b58c7_14 f = .opposed ↔ Opposed check_ce749d8b58c7_14 f :=
  opposed_iff _ _
example : probes check_ce749d8b58c7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十七条（节选）　路灯照明设施损坏、断亮的，应当及时维修或者更换。
条件义务
-/
def check_ce749d8b58c7_17 : Clause := .duty "路灯照明设施损坏、断亮的" "" "及时维修或者更换"
theorem rule_ce749d8b58c7_17 (f : Key → Fact) :
    evaluate check_ce749d8b58c7_17 f = .opposed ↔ Opposed check_ce749d8b58c7_17 f :=
  opposed_iff _ _
example : probes check_ce749d8b58c7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十条（节选）　在城市道路和公共场所停车位停放机动车辆、非机动车辆的，应当在停放线内有序停放。
条件义务
-/
def check_ce749d8b58c7_20 : Clause := .duty "在城市道路和公共场所停车位停放机动车辆、非机动车辆的" "" "在停放线内有序停放"
theorem rule_ce749d8b58c7_20 (f : Key → Fact) :
    evaluate check_ce749d8b58c7_20 f = .opposed ↔ Opposed check_ce749d8b58c7_20 f :=
  opposed_iff _ _
example : probes check_ce749d8b58c7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第十五条（节选）　达不到规定标准的，不得投入使用。
条件禁止
-/
def check_745aa61d92a0_15 : Clause := .ban "达不到规定标准的" "" "投入使用"
theorem rule_745aa61d92a0_15 (f : Key → Fact) :
    evaluate check_745aa61d92a0_15 f = .opposed ↔ Opposed check_745aa61d92a0_15 f :=
  opposed_iff _ _
example : probes check_745aa61d92a0_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十条（节选）　旅行社经与旅游者协商一致或者应旅游者要求安排购物活动或者增加另行付费旅游项目的，应当与全体旅游者订立书面合同。
条件义务
-/
def check_21f5f5333ce7_20 : Clause := .duty "旅行社经与旅游者协商一致或者应旅游者要求安排购物活动或者增加另行付费旅游项目的" "" "与全体旅游者订立书面合同"
theorem rule_21f5f5333ce7_20 (f : Key → Fact) :
    evaluate check_21f5f5333ce7_20 f = .opposed ↔ Opposed check_21f5f5333ce7_20 f :=
  opposed_iff _ _
example : probes check_21f5f5333ce7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十六条（节选）　住宿经营者以公示价格接受旅游者预订的，不得以超额接受预订为借口拒绝旅游者入住或者以其他方式强迫旅游者接受高于预订价格入住。
条件禁止
-/
def check_21f5f5333ce7_26 : Clause := .ban "住宿经营者以公示价格接受旅游者预订的" "" "以超额接受预订为借口拒绝旅游者入住或者以其他方式强迫旅游者接受高于预订价格入住"
theorem rule_21f5f5333ce7_26 (f : Key → Fact) :
    evaluate check_21f5f5333ce7_26 f = .opposed ↔ Opposed check_21f5f5333ce7_26 f :=
  opposed_iff _ _
example : probes check_21f5f5333ce7_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三十四条（节选）　经营高风险旅游项目的，应当按照国家规定取得经营许可。
条件义务
-/
def check_21f5f5333ce7_34 : Clause := .duty "经营高风险旅游项目的" "" "按照国家规定取得经营许可"
theorem rule_21f5f5333ce7_34 (f : Key → Fact) :
    evaluate check_21f5f5333ce7_34 f = .opposed ↔ Opposed check_21f5f5333ce7_34 f :=
  opposed_iff _ _
example : probes check_21f5f5333ce7_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第十二条（节选）　未经排放检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_8c644459e7ab_12 : Clause := .ban "未经排放检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_8c644459e7ab_12 (f : Key → Fact) :
    evaluate check_8c644459e7ab_12 f = .opposed ↔ Opposed check_8c644459e7ab_12 f :=
  opposed_iff _ _
example : probes check_8c644459e7ab_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第二十条（节选）　排放不合格的，不得使用。
条件禁止
-/
def check_8c644459e7ab_20 : Clause := .ban "排放不合格的" "" "使用"
theorem rule_8c644459e7ab_20 (f : Key → Fact) :
    evaluate check_8c644459e7ab_20 f = .opposed ↔ Opposed check_8c644459e7ab_20 f :=
  opposed_iff _ _
example : probes check_8c644459e7ab_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第十六条（节选）　因运行维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运行维护责任人应当按照海绵城市建设标准恢复原状。
条件义务
-/
def check_a67b02c10b18_16 : Clause := .duty "因运行维护不当造成海绵城市设施损坏或者无法发挥正常功能的" "运行维护责任人" "按照海绵城市建设标准恢复原状"
theorem rule_a67b02c10b18_16 (f : Key → Fact) :
    evaluate check_a67b02c10b18_16 f = .opposed ↔ Opposed check_a67b02c10b18_16 f :=
  opposed_iff _ _
example : probes check_a67b02c10b18_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第七条（节选）　洲岛、滩涂生态环境遭受破坏的，应当及时修复。
条件义务
-/
def check_72284afa040c_7 : Clause := .duty "洲岛、滩涂生态环境遭受破坏的" "" "及时修复"
theorem rule_72284afa040c_7 (f : Key → Fact) :
    evaluate check_72284afa040c_7 f = .opposed ↔ Opposed check_72284afa040c_7 f :=
  opposed_iff _ _
example : probes check_72284afa040c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第八条（节选）　灵渠保护管理机构发现灵渠保护管理中存在问题或者涉嫌违法行为的，应当及时处理和制止。
条件义务
-/
def check_7d08e748f54f_8 : Clause := .duty "灵渠保护管理机构发现灵渠保护管理中存在问题或者涉嫌违法行为的" "" "及时处理和制止"
theorem rule_7d08e748f54f_8 (f : Key → Fact) :
    evaluate check_7d08e748f54f_8 f = .opposed ↔ Opposed check_7d08e748f54f_8 f :=
  opposed_iff _ _
example : probes check_7d08e748f54f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第三条（节选）　市、县级人民政府自然资源主管部门应当建立健全举报制度，并向社会公开举报电话、电子邮箱、微信公众号等。
并列义务
-/
def check_0e38b0e07293_3 : Clause := .both "市、县级人民政府自然资源主管部门" "建立健全举报制度" "向社会公开举报电话、电子邮箱、微信公众号等"
theorem rule_0e38b0e07293_3 (f : Key → Fact) :
    evaluate check_0e38b0e07293_3 f = .opposed ↔ Opposed check_0e38b0e07293_3 f :=
  opposed_iff _ _
example : probes check_0e38b0e07293_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第五条（节选）　不能修复治理的，应当依法承担损害赔偿责任。
条件义务
-/
def check_0e38b0e07293_5 : Clause := .duty "不能修复治理的" "" "依法承担损害赔偿责任"
theorem rule_0e38b0e07293_5 (f : Key → Fact) :
    evaluate check_0e38b0e07293_5 f = .opposed ↔ Opposed check_0e38b0e07293_5 f :=
  opposed_iff _ _
example : probes check_0e38b0e07293_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第九条（节选）　物业服务企业以及其他社会组织和单位在其管理服务范围内发现疑似违法建设行为的，应当及时向城乡规划主管部门或者乡（镇）人民政府报告。
条件义务
-/
def check_7dd1fb7a5705_9 : Clause := .duty "物业服务企业以及其他社会组织和单位在其管理服务范围内发现疑似违法建设行为的" "" "及时向城乡规划主管部门或者乡（镇）人民政府报告"
theorem rule_7dd1fb7a5705_9 (f : Key → Fact) :
    evaluate check_7dd1fb7a5705_9 f = .opposed ↔ Opposed check_7dd1fb7a5705_9 f :=
  opposed_iff _ _
example : probes check_7dd1fb7a5705_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
