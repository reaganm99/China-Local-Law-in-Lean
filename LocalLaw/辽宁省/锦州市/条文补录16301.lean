import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十六条（节选）　有下列情形之一的项目，一般不列入年度立法计划：（一）相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的；（二）制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外；
按引导语核对前两项的归属
-/
def check_66e50e816a9c_16 : Rule :=
  ⟨"有下列情形之一的项目，一般不列入年度立法计划", .member, "相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的", "制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外"⟩
theorem rule_66e50e816a9c_16 (e : Evidence) (i : Position) :
    review check_66e50e816a9c_16 e i = .listed ↔
    e.applies check_66e50e816a9c_16 i (words check_66e50e816a9c_16 i) = .yes ∧
    e.fact check_66e50e816a9c_16 i (words check_66e50e816a9c_16 i) = .yes :=
  positive_iff check_66e50e816a9c_16 e i
example : tests check_66e50e816a9c_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十九条（节选）　公园内禁止下列行为：（一）翻越栏杆、绿篱，随地吐痰、便溺，乱扔瓜果皮核、纸屑和烟蒂等废弃物；（二）乱涂、乱刻、乱画，擅自悬挂、张贴、散发宣传品；
按引导语核对前两项禁止事项
-/
def check_d9fef56c45ff_19 : Rule :=
  ⟨"公园内禁止下列行为", .ban, "翻越栏杆、绿篱，随地吐痰、便溺，乱扔瓜果皮核、纸屑和烟蒂等废弃物", "乱涂、乱刻、乱画，擅自悬挂、张贴、散发宣传品"⟩
theorem rule_d9fef56c45ff_19 (e : Evidence) (i : Position) :
    review check_d9fef56c45ff_19 e i = .prohibited ↔
    e.applies check_d9fef56c45ff_19 i (words check_d9fef56c45ff_19 i) = .yes ∧
    e.fact check_d9fef56c45ff_19 i (words check_d9fef56c45ff_19 i) = .yes :=
  positive_iff check_d9fef56c45ff_19 e i
example : tests check_d9fef56c45ff_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十四条（节选）　鼓励和支持下列行为：（一）采取合法、适当的方式见义勇为、扶危救难；（二）开展扶贫济困、助残救孤、赈灾捐赠以及助老、助学、助医等慈善公益活动；
按引导语核对前两项的归属
-/
def check_83f7e081f7a3_14 : Rule :=
  ⟨"鼓励和支持下列行为", .member, "采取合法、适当的方式见义勇为、扶危救难", "开展扶贫济困、助残救孤、赈灾捐赠以及助老、助学、助医等慈善公益活动"⟩
theorem rule_83f7e081f7a3_14 (e : Evidence) (i : Position) :
    review check_83f7e081f7a3_14 e i = .listed ↔
    e.applies check_83f7e081f7a3_14 i (words check_83f7e081f7a3_14 i) = .yes ∧
    e.fact check_83f7e081f7a3_14 i (words check_83f7e081f7a3_14 i) = .yes :=
  positive_iff check_83f7e081f7a3_14 e i
example : tests check_83f7e081f7a3_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
