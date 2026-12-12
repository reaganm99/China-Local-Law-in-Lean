import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第三条（节选）　本市的海丝史迹包括：（一）合浦汉墓群等古墓葬；（二）大浪古城遗址、草鞋村遗址等古遗址；
列举前两项归类核对
-/
def check_cdb6d0aa831b_3 : Rule :=
  ⟨"本市的海丝史迹包括", .member, "合浦汉墓群等古墓葬", "大浪古城遗址、草鞋村遗址等古遗址"⟩
theorem rule_cdb6d0aa831b_3 (e : Evidence) (i : Position) :
    review check_cdb6d0aa831b_3 e i = .listed ↔
    e.applies check_cdb6d0aa831b_3 i (words check_cdb6d0aa831b_3 i) = .yes ∧
    e.fact check_cdb6d0aa831b_3 i (words check_cdb6d0aa831b_3 i) = .yes :=
  positive_iff check_cdb6d0aa831b_3 e i
example : tests check_cdb6d0aa831b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第十七条（节选）　在海丝史迹保护范围内禁止以下行为：（一）刻划、涂污、损坏、攀登、踩踏海丝史迹本体及其保护设施；（二）擅自移动、损坏保护标志及其说明、界标、标志碑（牌）；
列举前两项禁止核对
-/
def check_cdb6d0aa831b_17 : Rule :=
  ⟨"在海丝史迹保护范围内禁止以下行为", .ban, "刻划、涂污、损坏、攀登、踩踏海丝史迹本体及其保护设施", "擅自移动、损坏保护标志及其说明、界标、标志碑（牌）"⟩
theorem rule_cdb6d0aa831b_17 (e : Evidence) (i : Position) :
    review check_cdb6d0aa831b_17 e i = .prohibited ↔
    e.applies check_cdb6d0aa831b_17 i (words check_cdb6d0aa831b_17 i) = .yes ∧
    e.fact check_cdb6d0aa831b_17 i (words check_cdb6d0aa831b_17 i) = .yes :=
  positive_iff check_cdb6d0aa831b_17 e i
example : tests check_cdb6d0aa831b_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第十八条（节选）　任何单位和个人都应当保护涠洲岛生态环境，禁止下列行为：（一）在非指定地点丢弃建筑垃圾、报废车辆和废旧电池；（二）在公共场所、沙滩、公路、乡村道路、林地及田间倾倒生产、生活垃圾，排放污水，丢弃废弃物和畜禽尸体；
列举前两项禁止核对
-/
def check_f3bf2095b7ad_18 : Rule :=
  ⟨"任何单位和个人都应当保护涠洲岛生态环境，禁止下列行为", .ban, "在非指定地点丢弃建筑垃圾、报废车辆和废旧电池", "在公共场所、沙滩、公路、乡村道路、林地及田间倾倒生产、生活垃圾，排放污水，丢弃废弃物和畜禽尸体"⟩
theorem rule_f3bf2095b7ad_18 (e : Evidence) (i : Position) :
    review check_f3bf2095b7ad_18 e i = .prohibited ↔
    e.applies check_f3bf2095b7ad_18 i (words check_f3bf2095b7ad_18 i) = .yes ∧
    e.fact check_f3bf2095b7ad_18 i (words check_f3bf2095b7ad_18 i) = .yes :=
  positive_iff check_f3bf2095b7ad_18 e i
example : tests check_f3bf2095b7ad_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
