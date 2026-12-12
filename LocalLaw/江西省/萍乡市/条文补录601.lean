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

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十二条（节选）　任何单位和个人不得侵占、毁坏或者擅自移动、拆除、关闭城市公共设施，不得擅自改变城市公共设施的使用性质。
两项禁止
-/
def check_8af785fc3947_12 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏或者擅自移动、拆除、关闭城市公共设施", "擅自改变城市公共设施的使用性质"⟩
theorem rule_8af785fc3947_12 (e) :
    evaluate check_8af785fc3947_12 e = .opposed ↔ Violated check_8af785fc3947_12 e :=
  conflict_iff _ _
example : tests check_8af785fc3947_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十七条（节选）　在城市公共场地和城市公共设施上张贴、悬挂宣传品的，应当经市容环境卫生主管部门批准，并于期限届满后及时清除。
条件下的两项义务
-/
def check_8af785fc3947_17 : Branch := ⟨.dd, "在城市公共场地和城市公共设施上张贴、悬挂宣传品的", "", "经市容环境卫生主管部门批准", "于期限届满后及时清除"⟩
theorem rule_8af785fc3947_17 (e) :
    evaluate check_8af785fc3947_17 e = .opposed ↔ Violated check_8af785fc3947_17 e :=
  conflict_iff _ _
example : tests check_8af785fc3947_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十八条（节选）　任何单位和个人不得擅自在城市公共场地设置或者撤除停车泊位，不得采用地锁、水泥墩、栅栏等障碍物阻挠、妨碍他人正常使用停车泊位。
两项禁止
-/
def check_8af785fc3947_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自在城市公共场地设置或者撤除停车泊位", "采用地锁、水泥墩、栅栏等障碍物阻挠、妨碍他人正常使用停车泊位"⟩
theorem rule_8af785fc3947_18 (e) :
    evaluate check_8af785fc3947_18 e = .opposed ↔ Violated check_8af785fc3947_18 e :=
  conflict_iff _ _
example : tests check_8af785fc3947_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第八条（节选）　确需修改的，应当按照原编制审批程序报送审批并备案。
分句条件义务
-/
def check_481862debaf4_8 : Branch := ⟨.d, "确需修改的", "", "按照原编制审批程序报送审批并备案", ""⟩
theorem rule_481862debaf4_8 (e) :
    evaluate check_481862debaf4_8 e = .opposed ↔ Violated check_481862debaf4_8 e :=
  conflict_iff _ _
example : tests check_481862debaf4_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第十四条（节选）　从事燃气经营活动的，应当符合国务院《城镇燃气管理条例》规定的条件，并依法取得燃气经营许可证。
条件下的两项义务
-/
def check_481862debaf4_14 : Branch := ⟨.dd, "从事燃气经营活动的", "", "符合国务院《城镇燃气管理条例》规定的条件", "依法取得燃气经营许可证"⟩
theorem rule_481862debaf4_14 (e) :
    evaluate check_481862debaf4_14 e = .opposed ↔ Violated check_481862debaf4_14 e :=
  conflict_iff _ _
example : tests check_481862debaf4_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三十六条（节选）　未制定燃气设施保护方案、未采取相应保护措施或者燃气经营者无专业人员现场指导进行施工的，监理单位应当责令停工，并向燃气主管部门报告。
条件下的两项义务
-/
def check_481862debaf4_36 : Branch := ⟨.dd, "未制定燃气设施保护方案、未采取相应保护措施或者燃气经营者无专业人员现场指导进行施工的", "监理单位", "责令停工", "向燃气主管部门报告"⟩
theorem rule_481862debaf4_36 (e) :
    evaluate check_481862debaf4_36 e = .opposed ↔ Violated check_481862debaf4_36 e :=
  conflict_iff _ _
example : tests check_481862debaf4_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第四十二条（节选）　燃气经营者或者有关部门和单位接到事故或者事故隐患报告后，应当立即处理，不得推诿。
条件下的义务与禁止
-/
def check_481862debaf4_42 : Branch := ⟨.db, "燃气经营者或者有关部门和单位接到事故或者事故隐患报告后", "", "立即处理", "推诿"⟩
theorem rule_481862debaf4_42 (e) :
    evaluate check_481862debaf4_42 e = .opposed ↔ Violated check_481862debaf4_42 e :=
  conflict_iff _ _
example : tests check_481862debaf4_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第八条（节选）　任何单位和个人不得侵占、损毁或者擅自移动雷电监测和预警设施，不得危害雷电监测的探测环境。
两项禁止
-/
def check_b44bc086ec0b_8 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁或者擅自移动雷电监测和预警设施", "危害雷电监测的探测环境"⟩
theorem rule_b44bc086ec0b_8 (e) :
    evaluate check_b44bc086ec0b_8 e = .opposed ↔ Violated check_b44bc086ec0b_8 e :=
  conflict_iff _ _
example : tests check_b44bc086ec0b_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
