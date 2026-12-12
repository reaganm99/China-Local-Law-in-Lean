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

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划许可手续；
分句条件义务
-/
def check_751fefcb07a5_20 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划许可手续", ""⟩
theorem rule_751fefcb07a5_20 (e) :
    evaluate check_751fefcb07a5_20 e = .opposed ↔ Violated check_751fefcb07a5_20 e :=
  conflict_iff _ _
example : tests check_751fefcb07a5_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四十条（节选）　对属于本部门职责范围的，相关部门应当及时受理并组织核查、处理；
分句条件义务
-/
def check_751fefcb07a5_40 : Branch := ⟨.d, "对属于本部门职责范围的", "相关部门", "及时受理并组织核查、处理", ""⟩
theorem rule_751fefcb07a5_40 (e) :
    evaluate check_751fefcb07a5_40 e = .opposed ↔ Violated check_751fefcb07a5_40 e :=
  conflict_iff _ _
example : tests check_751fefcb07a5_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十四条（节选）　城市临街建（构）筑物外部装修施工工地影响市容的，应当按规定设置围挡，保持周边环境卫生整洁。
分句条件义务
-/
def check_9835f3a0e0aa_14 : Branch := ⟨.d, "城市临街建（构）筑物外部装修施工工地影响市容的", "", "按规定设置围挡，保持周边环境卫生整洁", ""⟩
theorem rule_9835f3a0e0aa_14 (e) :
    evaluate check_9835f3a0e0aa_14 e = .opposed ↔ Violated check_9835f3a0e0aa_14 e :=
  conflict_iff _ _
example : tests check_9835f3a0e0aa_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十一条（节选）　任何单位和个人不得在树木、地面、电杆、建（构）筑物或者其他设施上涂写、刻画，不得擅自张贴、悬挂宣传品。
两项禁止
-/
def check_9835f3a0e0aa_21 : Branch := ⟨.bb, "", "任何单位和个人", "在树木、地面、电杆、建（构）筑物或者其他设施上涂写、刻画", "擅自张贴、悬挂宣传品"⟩
theorem rule_9835f3a0e0aa_21 (e) :
    evaluate check_9835f3a0e0aa_21 e = .opposed ↔ Violated check_9835f3a0e0aa_21 e :=
  conflict_iff _ _
example : tests check_9835f3a0e0aa_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十四条（节选）　任何单位和个人不得阻挠环境卫生设施的建设和改造，不得擅自关闭、闲置或者拆除环境卫生设施。
两项禁止
-/
def check_9835f3a0e0aa_24 : Branch := ⟨.bb, "", "任何单位和个人", "阻挠环境卫生设施的建设和改造", "擅自关闭、闲置或者拆除环境卫生设施"⟩
theorem rule_9835f3a0e0aa_24 (e) :
    evaluate check_9835f3a0e0aa_24 e = .opposed ↔ Violated check_9835f3a0e0aa_24 e :=
  conflict_iff _ _
example : tests check_9835f3a0e0aa_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十七条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，不得影响周围环境卫生。
条件下的义务与禁止
-/
def check_9835f3a0e0aa_27 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响周围环境卫生"⟩
theorem rule_9835f3a0e0aa_27 (e) :
    evaluate check_9835f3a0e0aa_27 e = .opposed ↔ Violated check_9835f3a0e0aa_27 e :=
  conflict_iff _ _
example : tests check_9835f3a0e0aa_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十八条（节选）　不能自行运送的，应当委托环境卫生专业单位或者有资质的社会性服务企业代运。
分句条件义务
-/
def check_9835f3a0e0aa_28 : Branch := ⟨.d, "不能自行运送的", "", "委托环境卫生专业单位或者有资质的社会性服务企业代运", ""⟩
theorem rule_9835f3a0e0aa_28 (e) :
    evaluate check_9835f3a0e0aa_28 e = .opposed ↔ Violated check_9835f3a0e0aa_28 e :=
  conflict_iff _ _
example : tests check_9835f3a0e0aa_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第十五条（节选）　政务服务部门应当依法编制、更新并公布证明事项清单，不得向申请人索要清单之外的证明。
义务与禁止
-/
def check_c8ebe208d210_15 : Branch := ⟨.db, "", "政务服务部门", "依法编制、更新并公布证明事项清单", "向申请人索要清单之外的证明"⟩
theorem rule_c8ebe208d210_15 (e) :
    evaluate check_c8ebe208d210_15 e = .opposed ↔ Violated check_c8ebe208d210_15 e :=
  conflict_iff _ _
example : tests check_c8ebe208d210_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十三条（节选）　申请材料不齐全或者不符合法定形式的，应当一次性告知申请人需要补齐补正的材料。
分句条件义务
-/
def check_c8ebe208d210_23 : Branch := ⟨.d, "申请材料不齐全或者不符合法定形式的", "", "一次性告知申请人需要补齐补正的材料", ""⟩
theorem rule_c8ebe208d210_23 (e) :
    evaluate check_c8ebe208d210_23 e = .opposed ↔ Violated check_c8ebe208d210_23 e :=
  conflict_iff _ _
example : tests check_c8ebe208d210_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第三十三条（节选）　自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件应对期间，政务服务管理部门、政务服务部门应当通过线上办理、专窗服务等方式，集中统一办理相关政务服务事项。
分句条件义务
-/
def check_c8ebe208d210_33 : Branch := ⟨.d, "自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件应对期间", "政务服务管理部门、政务服务部门", "通过线上办理、专窗服务等方式，集中统一办理相关政务服务事项", ""⟩
theorem rule_c8ebe208d210_33 (e) :
    evaluate check_c8ebe208d210_33 e = .opposed ↔ Violated check_c8ebe208d210_33 e :=
  conflict_iff _ _
example : tests check_c8ebe208d210_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十七条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_52e7d72d2274_17 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_52e7d72d2274_17 (e) :
    evaluate check_52e7d72d2274_17 e = .opposed ↔ Violated check_52e7d72d2274_17 e :=
  conflict_iff _ _
example : tests check_52e7d72d2274_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十三条（节选）　在用机动车、非道路移动机械排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_52e7d72d2274_23 : Branch := ⟨.d, "在用机动车、非道路移动机械排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_52e7d72d2274_23 (e) :
    evaluate check_52e7d72d2274_23 e = .opposed ↔ Violated check_52e7d72d2274_23 e :=
  conflict_iff _ _
example : tests check_52e7d72d2274_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十四条（节选）　需要敷设或者改造供热管网的，集中供热行政主管部门应当依据集中供热专项规划，组织热经营企业做好供热管网的同步敷设或者改造工作。
分句条件义务
-/
def check_c1de39ad20a4_14 : Branch := ⟨.d, "需要敷设或者改造供热管网的", "集中供热行政主管部门", "依据集中供热专项规划，组织热经营企业做好供热管网的同步敷设或者改造工作", ""⟩
theorem rule_c1de39ad20a4_14 (e) :
    evaluate check_c1de39ad20a4_14 e = .opposed ↔ Violated check_c1de39ad20a4_14 e :=
  conflict_iff _ _
example : tests check_c1de39ad20a4_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十六条（节选）　热生产企业、热经营企业发现供热事故或者接到供热事故报告后，应当在一小时内到达现场并组织抢修，同时报告集中供热行政主管部门。
分句条件义务
-/
def check_c1de39ad20a4_36 : Branch := ⟨.d, "热生产企业、热经营企业发现供热事故或者接到供热事故报告后", "", "在一小时内到达现场并组织抢修，同时报告集中供热行政主管部门", ""⟩
theorem rule_c1de39ad20a4_36 (e) :
    evaluate check_c1de39ad20a4_36 e = .opposed ↔ Violated check_c1de39ad20a4_36 e :=
  conflict_iff _ _
example : tests check_c1de39ad20a4_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
