import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强下列与乡村人居环境治理有关的基础设施建设，具体包括：（一）供水、供电、供气、排水、生产生活污水处理设施；（二）公共厕所和生活垃圾、建筑垃圾处理设施；
列举前两项归类核对
-/
def check_e42f7b6b9aee_10 : Rule :=
  ⟨"市、县（市、区）人民政府应当加强下列与乡村人居环境治理有关的基础设施建设，具体包括", .member, "供水、供电、供气、排水、生产生活污水处理设施", "公共厕所和生活垃圾、建筑垃圾处理设施"⟩
theorem rule_e42f7b6b9aee_10 (e : Evidence) (i : Position) :
    review check_e42f7b6b9aee_10 e i = .listed ↔
    e.applies check_e42f7b6b9aee_10 i (words check_e42f7b6b9aee_10 i) = .yes ∧
    e.fact check_e42f7b6b9aee_10 i (words check_e42f7b6b9aee_10 i) = .yes :=
  positive_iff check_e42f7b6b9aee_10 e i
example : tests check_e42f7b6b9aee_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十三条（节选）　五台山风景名胜区的保护资金包括：（一）门票收入；（二）风景区资源有偿使用费；
列举前两项归类核对
-/
def check_0862ef7bf1b2_13 : Rule :=
  ⟨"五台山风景名胜区的保护资金包括", .member, "门票收入", "风景区资源有偿使用费"⟩
theorem rule_0862ef7bf1b2_13 (e : Evidence) (i : Position) :
    review check_0862ef7bf1b2_13 e i = .listed ↔
    e.applies check_0862ef7bf1b2_13 i (words check_0862ef7bf1b2_13 i) = .yes ∧
    e.fact check_0862ef7bf1b2_13 i (words check_0862ef7bf1b2_13 i) = .yes :=
  positive_iff check_0862ef7bf1b2_13 e i
example : tests check_0862ef7bf1b2_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第十四条（节选）　电动车所有人申请办理注册登记，应当现场交验车辆并提交以下材料：（一）所有人的身份证明；（二）购车发票等车辆来源证明；
列举前两项分别核对
-/
def check_b9a31a5a3abc_14 : Rule :=
  ⟨"电动车所有人申请办理注册登记，应当现场交验车辆并提交以下材料", .must, "所有人的身份证明", "购车发票等车辆来源证明"⟩
theorem rule_b9a31a5a3abc_14 (e : Evidence) (i : Position) :
    review check_b9a31a5a3abc_14 e i = .fulfilled ↔
    e.applies check_b9a31a5a3abc_14 i (words check_b9a31a5a3abc_14 i) = .yes ∧
    e.fact check_b9a31a5a3abc_14 i (words check_b9a31a5a3abc_14 i) = .yes :=
  positive_iff check_b9a31a5a3abc_14 e i
example : tests check_b9a31a5a3abc_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
