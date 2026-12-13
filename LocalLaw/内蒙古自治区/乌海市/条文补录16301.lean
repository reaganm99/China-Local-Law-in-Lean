import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十二条（节选）　各区城市管理综合执法部门对下列行为依法进行综合管理，集中行使行政处罚权：（一）城市市容环境卫生管理方面的违法行为；（二）城市市政道路、公用设施管理方面的违法行为；
按引导语核对前两项的归属
-/
def check_86381279d0c8_12 : Rule :=
  ⟨"各区城市管理综合执法部门对下列行为依法进行综合管理，集中行使行政处罚权", .member, "城市市容环境卫生管理方面的违法行为", "城市市政道路、公用设施管理方面的违法行为"⟩
theorem rule_86381279d0c8_12 (e : Evidence) (i : Position) :
    review check_86381279d0c8_12 e i = .listed ↔
    e.applies check_86381279d0c8_12 i (words check_86381279d0c8_12 i) = .yes ∧
    e.fact check_86381279d0c8_12 i (words check_86381279d0c8_12 i) = .yes :=
  positive_iff check_86381279d0c8_12 e i
example : tests check_86381279d0c8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第二十九条（节选）　商业经营、施工、装修等作业不得干扰他人正常生活、工作和学习，并符合以下规定：（一）在商业经营活动中使用空调器、排风扇、冷却塔等可能产生环境噪声污染的设备、设施的，其边界噪声不得超过国家规定的环境噪声排放标准；（二）晚十时至次日六时，不得在已竣工交付使用的住宅楼内使用电钻、电锯、电刨、冲击钻等产生环境噪声污染的工具进行作业；
按引导语核对前两项禁止事项
-/
def check_86381279d0c8_29 : Rule :=
  ⟨"商业经营、施工、装修等作业不得干扰他人正常生活、工作和学习，并符合以下规定", .ban, "在商业经营活动中使用空调器、排风扇、冷却塔等可能产生环境噪声污染的设备、设施的，其边界噪声不得超过国家规定的环境噪声排放标准", "晚十时至次日六时，不得在已竣工交付使用的住宅楼内使用电钻、电锯、电刨、冲击钻等产生环境噪声污染的工具进行作业"⟩
theorem rule_86381279d0c8_29 (e : Evidence) (i : Position) :
    review check_86381279d0c8_29 e i = .prohibited ↔
    e.applies check_86381279d0c8_29 i (words check_86381279d0c8_29 i) = .yes ∧
    e.fact check_86381279d0c8_29 i (words check_86381279d0c8_29 i) = .yes :=
  positive_iff check_86381279d0c8_29 e i
example : tests check_86381279d0c8_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
