import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十二条（节选）　公园广场的设施维护、植被养护和环境卫生管理等应当符合以下要求：（一）建筑物、构筑物、公共服务设施、标志标牌保持完好、整洁，及时维护、更换；（二）植被生长良好，植物造型美观；
按引导语核对前两项义务
-/
def check_2908e4d3bf54_12 : Rule :=
  ⟨"公园广场的设施维护、植被养护和环境卫生管理等应当符合以下要求", .must, "建筑物、构筑物、公共服务设施、标志标牌保持完好、整洁，及时维护、更换", "植被生长良好，植物造型美观"⟩
theorem rule_2908e4d3bf54_12 (e : Evidence) (i : Position) :
    review check_2908e4d3bf54_12 e i = .fulfilled ↔
    e.applies check_2908e4d3bf54_12 i (words check_2908e4d3bf54_12 i) = .yes ∧
    e.fact check_2908e4d3bf54_12 i (words check_2908e4d3bf54_12 i) = .yes :=
  positive_iff check_2908e4d3bf54_12 e i
example : tests check_2908e4d3bf54_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第二十二条（节选）　违反本条例规定有下列行为之一的，由生态环境行政主管部门按照下列规定处罚：（一）在水源保护区内投放可能危害水生态环境的水生生物的，责令停止违法行为，采取补救措施，处以二千元以上一万元以下的罚款。（二）在水源保护区水体中洗刷车辆、农药器皿和其他污染水源水质的物品的，责令停止违法行为，采取补救措施，对单位处以二千元以上一万元以下的罚款，对个人处以五百元以下的罚款。
按引导语核对前两项的归属
-/
def check_3fd96715f185_22 : Rule :=
  ⟨"违反本条例规定有下列行为之一的，由生态环境行政主管部门按照下列规定处罚", .member, "在水源保护区内投放可能危害水生态环境的水生生物的，责令停止违法行为，采取补救措施，处以二千元以上一万元以下的罚款", "在水源保护区水体中洗刷车辆、农药器皿和其他污染水源水质的物品的，责令停止违法行为，采取补救措施，对单位处以二千元以上一万元以下的罚款，对个人处以五百元以下的罚款"⟩
theorem rule_3fd96715f185_22 (e : Evidence) (i : Position) :
    review check_3fd96715f185_22 e i = .listed ↔
    e.applies check_3fd96715f185_22 i (words check_3fd96715f185_22 i) = .yes ∧
    e.fact check_3fd96715f185_22 i (words check_3fd96715f185_22 i) = .yes :=
  positive_iff check_3fd96715f185_22 e i
example : tests check_3fd96715f185_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
