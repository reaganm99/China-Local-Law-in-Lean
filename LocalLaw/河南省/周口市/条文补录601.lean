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

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十二条（节选）　审批时，应当征求园林绿化主管部门的意见。
分句条件义务
-/
def check_e469d20e0ef2_12 : Branch := ⟨.d, "审批时", "", "征求园林绿化主管部门的意见", ""⟩
theorem rule_e469d20e0ef2_12 (e) :
    evaluate check_e469d20e0ef2_12 e = .opposed ↔ Violated check_e469d20e0ef2_12 e :=
  conflict_iff _ _
example : tests check_e469d20e0ef2_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十八条（节选）　需要临时占用公园用地的，应当经园林绿化主管部门同意，并办理临时用地审批手续；
条件下的两项义务
-/
def check_e469d20e0ef2_18 : Branch := ⟨.dd, "需要临时占用公园用地的", "", "经园林绿化主管部门同意", "办理临时用地审批手续"⟩
theorem rule_e469d20e0ef2_18 (e) :
    evaluate check_e469d20e0ef2_18 e = .opposed ↔ Violated check_e469d20e0ef2_18 e :=
  conflict_iff _ _
example : tests check_e469d20e0ef2_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十五条（节选）　城市临街建筑物、构筑物外部装修施工影响市容的，应当按规定设置围挡，保持周边环境卫生整洁。
分句条件义务
-/
def check_36b59f62c8a6_15 : Branch := ⟨.d, "城市临街建筑物、构筑物外部装修施工影响市容的", "", "按规定设置围挡，保持周边环境卫生整洁", ""⟩
theorem rule_36b59f62c8a6_15 (e) :
    evaluate check_36b59f62c8a6_15 e = .opposed ↔ Violated check_36b59f62c8a6_15 e :=
  conflict_iff _ _
example : tests check_36b59f62c8a6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二十六条（节选）　出现污损、破损、残缺等影响市容市貌的，应当及时维修、刷新、更换；
分句条件义务
-/
def check_36b59f62c8a6_26 : Branch := ⟨.d, "出现污损、破损、残缺等影响市容市貌的", "", "及时维修、刷新、更换", ""⟩
theorem rule_36b59f62c8a6_26 (e) :
    evaluate check_36b59f62c8a6_26 e = .opposed ↔ Violated check_36b59f62c8a6_26 e :=
  conflict_iff _ _
example : tests check_36b59f62c8a6_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二十七条（节选）　任何单位和个人不得在树木、地面、电杆、建筑物、构筑物或者其他公共设施上刻画、涂写，不得擅自张贴、悬挂宣传品。
两项禁止
-/
def check_36b59f62c8a6_27 : Branch := ⟨.bb, "", "任何单位和个人", "在树木、地面、电杆、建筑物、构筑物或者其他公共设施上刻画、涂写", "擅自张贴、悬挂宣传品"⟩
theorem rule_36b59f62c8a6_27 (e) :
    evaluate check_36b59f62c8a6_27 e = .opposed ↔ Violated check_36b59f62c8a6_27 e :=
  conflict_iff _ _
example : tests check_36b59f62c8a6_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十五条（节选）　开发利用绿地地下空间的，应当符合国家有关建设规范，不得影响树木正常生长和绿地使用功能。
条件下的义务与禁止
-/
def check_c638dae2c9b7_25 : Branch := ⟨.db, "开发利用绿地地下空间的", "", "符合国家有关建设规范", "影响树木正常生长和绿地使用功能"⟩
theorem rule_c638dae2c9b7_25 (e) :
    evaluate check_c638dae2c9b7_25 e = .opposed ↔ Violated check_c638dae2c9b7_25 e :=
  conflict_iff _ _
example : tests check_c638dae2c9b7_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十六条（节选）　已建成的，应当限期改造，并使用清洁低碳能源。
条件下的两项义务
-/
def check_d287388a737c_16 : Branch := ⟨.dd, "已建成的", "", "限期改造", "使用清洁低碳能源"⟩
theorem rule_d287388a737c_16 (e) :
    evaluate check_d287388a737c_16 e = .opposed ↔ Violated check_d287388a737c_16 e :=
  conflict_iff _ _
example : tests check_d287388a737c_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十九条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_d287388a737c_19 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_d287388a737c_19 (e) :
    evaluate check_d287388a737c_19 e = .opposed ↔ Violated check_d287388a737c_19 e :=
  conflict_iff _ _
example : tests check_d287388a737c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十三条（节选）　任何单位和个人不得无证（照）或者证照不齐建设经营加油站（点），不得利用流动加油车等方式违法销售机动车燃油。
两项禁止
-/
def check_d287388a737c_23 : Branch := ⟨.bb, "", "任何单位和个人", "无证（照）或者证照不齐建设经营加油站（点）", "利用流动加油车等方式违法销售机动车燃油"⟩
theorem rule_d287388a737c_23 (e) :
    evaluate check_d287388a737c_23 e = .opposed ↔ Violated check_d287388a737c_23 e :=
  conflict_iff _ _
example : tests check_d287388a737c_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十六条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_d287388a737c_26 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_d287388a737c_26 (e) :
    evaluate check_d287388a737c_26 e = .opposed ↔ Violated check_d287388a737c_26 e :=
  conflict_iff _ _
example : tests check_d287388a737c_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十六条（节选）　取水单位或者个人应当依照取水许可证的规定取水，不得擅自变更取水许可事项。
义务与禁止
-/
def check_15da487a9699_16 : Branch := ⟨.db, "", "取水单位或者个人", "依照取水许可证的规定取水", "擅自变更取水许可事项"⟩
theorem rule_15da487a9699_16 (e) :
    evaluate check_15da487a9699_16 e = .opposed ↔ Violated check_15da487a9699_16 e :=
  conflict_iff _ _
example : tests check_15da487a9699_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十六条（节选）　确需变更的，应当按照法律、法规以及有关规定办理。
分句条件义务
-/
def check_d8893af754f2_16 : Branch := ⟨.d, "确需变更的", "", "按照法律、法规以及有关规定办理", ""⟩
theorem rule_d8893af754f2_16 (e) :
    evaluate check_d8893af754f2_16 e = .opposed ↔ Violated check_d8893af754f2_16 e :=
  conflict_iff _ _
example : tests check_d8893af754f2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三十三条（节选）　整治河道涉及航道的，应当符合国家规定的通航标准和技术要求，并事先征求港航管理部门的意见。
条件下的两项义务
-/
def check_d8893af754f2_33 : Branch := ⟨.dd, "整治河道涉及航道的", "", "符合国家规定的通航标准和技术要求", "事先征求港航管理部门的意见"⟩
theorem rule_d8893af754f2_33 (e) :
    evaluate check_d8893af754f2_33 e = .opposed ↔ Violated check_d8893af754f2_33 e :=
  conflict_iff _ _
example : tests check_d8893af754f2_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
