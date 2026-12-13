import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十六条（节选）　禁止在下列区域设置道路停车泊位：（一）城市主干道以及其他交通流量大的市区道路的主道；（二）双向通行宽度不足八米或者单向通行宽度不足六米的路段；
按引导语核对前两项禁止事项
-/
def check_222aa06450e5_16 : Rule :=
  ⟨"禁止在下列区域设置道路停车泊位", .ban, "城市主干道以及其他交通流量大的市区道路的主道", "双向通行宽度不足八米或者单向通行宽度不足六米的路段"⟩
theorem rule_222aa06450e5_16 (e : Evidence) (i : Position) :
    review check_222aa06450e5_16 e i = .prohibited ↔
    e.applies check_222aa06450e5_16 i (words check_222aa06450e5_16 i) = .yes ∧
    e.fact check_222aa06450e5_16 i (words check_222aa06450e5_16 i) = .yes :=
  positive_iff check_222aa06450e5_16 e i
example : tests check_222aa06450e5_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十一条（节选）　公民应当参与社区文明建设，自觉遵守下列规定：（一）合理使用公共区域，不乱搭乱建、乱堆乱放，不私拉电线、管线，不私自将公共区域改建为个人庭院或者停车位，不占用公共绿地；（二）在室内进行装饰、装修作业或者健身、娱乐活动时，采取措施控制噪声，减轻对周围居民的干扰，不影响他人正常生活；
按引导语核对前两项义务
-/
def check_5f2e532f03ce_11 : Rule :=
  ⟨"公民应当参与社区文明建设，自觉遵守下列规定", .must, "合理使用公共区域，不乱搭乱建、乱堆乱放，不私拉电线、管线，不私自将公共区域改建为个人庭院或者停车位，不占用公共绿地", "在室内进行装饰、装修作业或者健身、娱乐活动时，采取措施控制噪声，减轻对周围居民的干扰，不影响他人正常生活"⟩
theorem rule_5f2e532f03ce_11 (e : Evidence) (i : Position) :
    review check_5f2e532f03ce_11 e i = .fulfilled ↔
    e.applies check_5f2e532f03ce_11 i (words check_5f2e532f03ce_11 i) = .yes ∧
    e.fact check_5f2e532f03ce_11 i (words check_5f2e532f03ce_11 i) = .yes :=
  positive_iff check_5f2e532f03ce_11 e i
example : tests check_5f2e532f03ce_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十三条（节选）　公民应当维护家庭文明，自觉遵守下列规定：（一）珍爱家庭，重视家教，培养家风；（二）夫妻和睦，互敬互爱，勤劳节俭；
按引导语核对前两项义务
-/
def check_5f2e532f03ce_13 : Rule :=
  ⟨"公民应当维护家庭文明，自觉遵守下列规定", .must, "珍爱家庭，重视家教，培养家风", "夫妻和睦，互敬互爱，勤劳节俭"⟩
theorem rule_5f2e532f03ce_13 (e : Evidence) (i : Position) :
    review check_5f2e532f03ce_13 e i = .fulfilled ↔
    e.applies check_5f2e532f03ce_13 i (words check_5f2e532f03ce_13 i) = .yes ∧
    e.fact check_5f2e532f03ce_13 i (words check_5f2e532f03ce_13 i) = .yes :=
  positive_iff check_5f2e532f03ce_13 e i
example : tests check_5f2e532f03ce_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
