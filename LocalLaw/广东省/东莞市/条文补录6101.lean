import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十二条（节选）　物业管理区域内依法属于业主的共有收益包括：（一）利用业主共有的建筑物、停车场地、绿地、道路、通道、楼梯、房屋外墙、电梯、照明设施等共有部分从事经营活动产生的收入，在扣除合理成本之后所得收益；（二）因业主的共有部分被侵占、损害或者被依法征收所得的补偿、赔偿费用；
列举前两项归类核对
-/
def check_0c0536d35958_52 : Rule :=
  ⟨"物业管理区域内依法属于业主的共有收益包括", .member, "利用业主共有的建筑物、停车场地、绿地、道路、通道、楼梯、房屋外墙、电梯、照明设施等共有部分从事经营活动产生的收入，在扣除合理成本之后所得收益", "因业主的共有部分被侵占、损害或者被依法征收所得的补偿、赔偿费用"⟩
theorem rule_0c0536d35958_52 (e : Evidence) (i : Position) :
    review check_0c0536d35958_52 e i = .listed ↔
    e.applies check_0c0536d35958_52 i (words check_0c0536d35958_52 i) = .yes ∧
    e.fact check_0c0536d35958_52 i (words check_0c0536d35958_52 i) = .yes :=
  positive_iff check_0c0536d35958_52 e i
example : tests check_0c0536d35958_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十五条（节选）　在饮用水源一级保护区内，除本条例第二十三条、第二十四条规定禁止的建设项目和行为以外，还禁止建设以下项目和以下行为：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）设置旅游设施、码头；
列举前两项禁止核对
-/
def check_9e981f3d65a4_25 : Rule :=
  ⟨"在饮用水源一级保护区内，除本条例第二十三条、第二十四条规定禁止的建设项目和行为以外，还禁止建设以下项目和以下行为", .ban, "新建、改建、扩建与供水设施和保护水源无关的建设项目", "设置旅游设施、码头"⟩
theorem rule_9e981f3d65a4_25 (e : Evidence) (i : Position) :
    review check_9e981f3d65a4_25 e i = .prohibited ↔
    e.applies check_9e981f3d65a4_25 i (words check_9e981f3d65a4_25 i) = .yes ∧
    e.fact check_9e981f3d65a4_25 i (words check_9e981f3d65a4_25 i) = .yes :=
  positive_iff check_9e981f3d65a4_25 e i
example : tests check_9e981f3d65a4_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
