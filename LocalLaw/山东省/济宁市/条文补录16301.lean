import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第十一条（节选）　公民应当自觉践行公共交通行为规范，遵守下列规定：（一）机动车、非机动车驾驶人和行人应当按照交通信号指示通行，服从交通警察指挥，让行执行紧急任务的警车、消防车、救护车、工程抢险车；（二）按照规定地点、时间停放机动车，规范停放自行车、电动车、共享单车等非机动车；
按引导语核对前两项义务
-/
def check_cc49fe915bac_11 : Rule :=
  ⟨"公民应当自觉践行公共交通行为规范，遵守下列规定", .must, "机动车、非机动车驾驶人和行人应当按照交通信号指示通行，服从交通警察指挥，让行执行紧急任务的警车、消防车、救护车、工程抢险车", "按照规定地点、时间停放机动车，规范停放自行车、电动车、共享单车等非机动车"⟩
theorem rule_cc49fe915bac_11 (e : Evidence) (i : Position) :
    review check_cc49fe915bac_11 e i = .fulfilled ↔
    e.applies check_cc49fe915bac_11 i (words check_cc49fe915bac_11 i) = .yes ∧
    e.fact check_cc49fe915bac_11 i (words check_cc49fe915bac_11 i) = .yes :=
  positive_iff check_cc49fe915bac_11 e i
example : tests check_cc49fe915bac_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第十条（节选）　物业服务区域内的下列部分属于业主共有：（一）道路、绿地，但是属于城镇公共道路、公共绿地或者明示属于个人的除外；（二）物业服务用房和其他公共场所、公用设施；
按引导语核对前两项的归属
-/
def check_c8b7975faa86_10 : Rule :=
  ⟨"物业服务区域内的下列部分属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、公共绿地或者明示属于个人的除外", "物业服务用房和其他公共场所、公用设施"⟩
theorem rule_c8b7975faa86_10 (e : Evidence) (i : Position) :
    review check_c8b7975faa86_10 e i = .listed ↔
    e.applies check_c8b7975faa86_10 i (words check_c8b7975faa86_10 i) = .yes ∧
    e.fact check_c8b7975faa86_10 i (words check_c8b7975faa86_10 i) = .yes :=
  positive_iff check_c8b7975faa86_10 e i
example : tests check_c8b7975faa86_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
