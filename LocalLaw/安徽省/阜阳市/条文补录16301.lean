import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十四条（节选）　责任区的责任要求是：（一）市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱吊挂、乱堆放、乱倾倒、乱挖掘、破坏绿化、违法设置广告、出店经营、店外作业等情形；（二）环境卫生整洁，无暴露垃圾、粪便、污水、渣土，无扬尘，无焚烧烟尘污染，无恶臭污染，餐饮油烟排放达标；
按引导语核对前两项的归属
-/
def check_9747cfaed074_14 : Rule :=
  ⟨"责任区的责任要求是", .member, "市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱吊挂、乱堆放、乱倾倒、乱挖掘、破坏绿化、违法设置广告、出店经营、店外作业等情形", "环境卫生整洁，无暴露垃圾、粪便、污水、渣土，无扬尘，无焚烧烟尘污染，无恶臭污染，餐饮油烟排放达标"⟩
theorem rule_9747cfaed074_14 (e : Evidence) (i : Position) :
    review check_9747cfaed074_14 e i = .listed ↔
    e.applies check_9747cfaed074_14 i (words check_9747cfaed074_14 i) = .yes ∧
    e.fact check_9747cfaed074_14 i (words check_9747cfaed074_14 i) = .yes :=
  positive_iff check_9747cfaed074_14 e i
example : tests check_9747cfaed074_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第九条（节选）　公民应当爱护公共环境卫生，自觉遵守下列行为规范：（一）维护公共场所干净、整洁；（二）不在禁止吸烟的场所吸烟，不劝他人吸烟；
按引导语核对前两项的归属
-/
def check_a05c95beddff_9 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列行为规范", .member, "维护公共场所干净、整洁", "不在禁止吸烟的场所吸烟，不劝他人吸烟"⟩
theorem rule_a05c95beddff_9 (e : Evidence) (i : Position) :
    review check_a05c95beddff_9 e i = .listed ↔
    e.applies check_a05c95beddff_9 i (words check_a05c95beddff_9 i) = .yes ∧
    e.fact check_a05c95beddff_9 i (words check_a05c95beddff_9 i) = .yes :=
  positive_iff check_a05c95beddff_9 e i
example : tests check_a05c95beddff_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十九条（节选）　弘扬社会正气和奉献、友爱、互助、进步的志愿服务精神，鼓励下列行为：（一）积极参与扶贫、济困、扶老、救孤、恤病、助学、助残、赈灾等慈善公益活动；（二）参加抢险救灾救人，依法制止违法犯罪行为，见义勇为；
按引导语核对前两项的归属
-/
def check_a05c95beddff_19 : Rule :=
  ⟨"弘扬社会正气和奉献、友爱、互助、进步的志愿服务精神，鼓励下列行为", .member, "积极参与扶贫、济困、扶老、救孤、恤病、助学、助残、赈灾等慈善公益活动", "参加抢险救灾救人，依法制止违法犯罪行为，见义勇为"⟩
theorem rule_a05c95beddff_19 (e : Evidence) (i : Position) :
    review check_a05c95beddff_19 e i = .listed ↔
    e.applies check_a05c95beddff_19 i (words check_a05c95beddff_19 i) = .yes ∧
    e.fact check_a05c95beddff_19 i (words check_a05c95beddff_19 i) = .yes :=
  positive_iff check_a05c95beddff_19 e i
example : tests check_a05c95beddff_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十一条（节选）　在公共秩序方面，重点治理下列不文明行为：（一）从建筑物中抛掷物品；（二）在公共场所大声喧哗、争吵谩骂；
按引导语核对前两项的归属
-/
def check_a05c95beddff_21 : Rule :=
  ⟨"在公共秩序方面，重点治理下列不文明行为", .member, "从建筑物中抛掷物品", "在公共场所大声喧哗、争吵谩骂"⟩
theorem rule_a05c95beddff_21 (e : Evidence) (i : Position) :
    review check_a05c95beddff_21 e i = .listed ↔
    e.applies check_a05c95beddff_21 i (words check_a05c95beddff_21 i) = .yes ∧
    e.fact check_a05c95beddff_21 i (words check_a05c95beddff_21 i) = .yes :=
  positive_iff check_a05c95beddff_21 e i
example : tests check_a05c95beddff_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
