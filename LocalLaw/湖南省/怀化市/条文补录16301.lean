import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第二十三条（节选）　建立容错机制，在怀化国际陆港建设活动中因改革创新、先行先试，未达到预期效果，同时符合以下情形的，予以免除责任：（一）决策内容和程序不违反法律、法规、规章以及政策的规定；（二）个人和单位未牟取不正当利益；
按引导语核对前两项的归属
-/
def check_c32f4876f2f3_23 : Rule :=
  ⟨"建立容错机制，在怀化国际陆港建设活动中因改革创新、先行先试，未达到预期效果，同时符合以下情形的，予以免除责任", .member, "决策内容和程序不违反法律、法规、规章以及政策的规定", "个人和单位未牟取不正当利益"⟩
theorem rule_c32f4876f2f3_23 (e : Evidence) (i : Position) :
    review check_c32f4876f2f3_23 e i = .listed ↔
    e.applies check_c32f4876f2f3_23 i (words check_c32f4876f2f3_23 i) = .yes ∧
    e.fact check_c32f4876f2f3_23 i (words check_c32f4876f2f3_23 i) = .yes :=
  positive_iff check_c32f4876f2f3_23 e i
example : tests check_c32f4876f2f3_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第十条（节选）　工程施工应当符合下列一般要求：（一）施工工地周围按照规范要求设置硬质围挡；（二）施工工地出入口、内部主要道路、加工区和物料堆放场地硬化并辅以喷淋、洒水等有效措施；
按引导语核对前两项义务
-/
def check_0abd37a36a3b_10 : Rule :=
  ⟨"工程施工应当符合下列一般要求", .must, "施工工地周围按照规范要求设置硬质围挡", "施工工地出入口、内部主要道路、加工区和物料堆放场地硬化并辅以喷淋、洒水等有效措施"⟩
theorem rule_0abd37a36a3b_10 (e : Evidence) (i : Position) :
    review check_0abd37a36a3b_10 e i = .fulfilled ↔
    e.applies check_0abd37a36a3b_10 i (words check_0abd37a36a3b_10 i) = .yes ∧
    e.fact check_0abd37a36a3b_10 i (words check_0abd37a36a3b_10 i) = .yes :=
  positive_iff check_0abd37a36a3b_10 e i
example : tests check_0abd37a36a3b_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第八条（节选）　公民应当维护公共环境卫生，遵守下列行为规范：（一）不得随地吐痰、吐渣、便溺，不得乱扔烟头、果皮、纸屑等废弃物；（二）不得在墙面、楼道、电梯、厕所、电杆、配电箱、公交站台等公共设施上乱涂乱画乱贴；
按引导语核对前两项的归属
-/
def check_14cdf8b422bc_8 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列行为规范", .member, "不得随地吐痰、吐渣、便溺，不得乱扔烟头、果皮、纸屑等废弃物", "不得在墙面、楼道、电梯、厕所、电杆、配电箱、公交站台等公共设施上乱涂乱画乱贴"⟩
theorem rule_14cdf8b422bc_8 (e : Evidence) (i : Position) :
    review check_14cdf8b422bc_8 e i = .listed ↔
    e.applies check_14cdf8b422bc_8 i (words check_14cdf8b422bc_8 i) = .yes ∧
    e.fact check_14cdf8b422bc_8 i (words check_14cdf8b422bc_8 i) = .yes :=
  positive_iff check_14cdf8b422bc_8 e i
example : tests check_14cdf8b422bc_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第三十四条（节选）　本条例中下列用语的含义是：（一）停车设施，是指供机动车停放的室内或者露天场所以及相关配套设施，包括公共停车场、专用停车场和道路停车泊位及其配套的无障碍设施、充电设施等附属设施。（二）公共停车场，是指根据规划独立建设、与公共建筑配套建设或者临时占地建设的供社会公众停放机动车的场所。
按引导语核对前两项的归属
-/
def check_30470bf9a6cb_34 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "停车设施，是指供机动车停放的室内或者露天场所以及相关配套设施，包括公共停车场、专用停车场和道路停车泊位及其配套的无障碍设施、充电设施等附属设施", "公共停车场，是指根据规划独立建设、与公共建筑配套建设或者临时占地建设的供社会公众停放机动车的场所"⟩
theorem rule_30470bf9a6cb_34 (e : Evidence) (i : Position) :
    review check_30470bf9a6cb_34 e i = .listed ↔
    e.applies check_30470bf9a6cb_34 i (words check_30470bf9a6cb_34 i) = .yes ∧
    e.fact check_30470bf9a6cb_34 i (words check_30470bf9a6cb_34 i) = .yes :=
  positive_iff check_30470bf9a6cb_34 e i
example : tests check_30470bf9a6cb_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第二条（节选）　本条例所称民族民间医药包括：（一）民族民间医药知识；（二）民族民间医疗技能、技法和器材；
按引导语核对前两项的归属
-/
def check_64dc73caf45f_2 : Rule :=
  ⟨"本条例所称民族民间医药包括", .member, "民族民间医药知识", "民族民间医疗技能、技法和器材"⟩
theorem rule_64dc73caf45f_2 (e : Evidence) (i : Position) :
    review check_64dc73caf45f_2 e i = .listed ↔
    e.applies check_64dc73caf45f_2 i (words check_64dc73caf45f_2 i) = .yes ∧
    e.fact check_64dc73caf45f_2 i (words check_64dc73caf45f_2 i) = .yes :=
  positive_iff check_64dc73caf45f_2 e i
example : tests check_64dc73caf45f_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
