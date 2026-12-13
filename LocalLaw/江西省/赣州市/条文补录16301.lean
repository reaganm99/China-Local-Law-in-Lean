import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十九条（节选）　在第二类、第三类赣南客家围屋的保护范围内，不得从事下列活动：（一）刻划、涂污、损坏赣南客家围屋；（二）刻划、涂污、损毁或者擅自移动赣南客家围屋保护标志；
按引导语核对前两项禁止事项
-/
def check_c6344acd3aa4_19 : Rule :=
  ⟨"在第二类、第三类赣南客家围屋的保护范围内，不得从事下列活动", .ban, "刻划、涂污、损坏赣南客家围屋", "刻划、涂污、损毁或者擅自移动赣南客家围屋保护标志"⟩
theorem rule_c6344acd3aa4_19 (e : Evidence) (i : Position) :
    review check_c6344acd3aa4_19 e i = .prohibited ↔
    e.applies check_c6344acd3aa4_19 i (words check_c6344acd3aa4_19 i) = .yes ∧
    e.fact check_c6344acd3aa4_19 i (words check_c6344acd3aa4_19 i) = .yes :=
  positive_iff check_c6344acd3aa4_19 e i
example : tests check_c6344acd3aa4_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第二十二条（节选）　养犬人应当依法文明养犬，并遵守下列行为规范：（一）不得干扰他人正常生活；（二）不得放任、驱使犬只恐吓、伤害他人；
按引导语核对前两项的归属
-/
def check_49e04f2055dd_22 : Rule :=
  ⟨"养犬人应当依法文明养犬，并遵守下列行为规范", .member, "不得干扰他人正常生活", "不得放任、驱使犬只恐吓、伤害他人"⟩
theorem rule_49e04f2055dd_22 (e : Evidence) (i : Position) :
    review check_49e04f2055dd_22 e i = .listed ↔
    e.applies check_49e04f2055dd_22 i (words check_49e04f2055dd_22 i) = .yes ∧
    e.fact check_49e04f2055dd_22 i (words check_49e04f2055dd_22 i) = .yes :=
  positive_iff check_49e04f2055dd_22 e i
example : tests check_49e04f2055dd_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十七条（节选）　农村村民申请建设住房，有下列情形之一的，不予批准：（一）不是本集体经济组织成员的，但是县（市、区）人民政府组织集中建房的除外；（二）不符合一户一宅的；
按引导语核对前两项的归属
-/
def check_714b3f54f059_17 : Rule :=
  ⟨"农村村民申请建设住房，有下列情形之一的，不予批准", .member, "不是本集体经济组织成员的，但是县（市、区）人民政府组织集中建房的除外", "不符合一户一宅的"⟩
theorem rule_714b3f54f059_17 (e : Evidence) (i : Position) :
    review check_714b3f54f059_17 e i = .listed ↔
    e.applies check_714b3f54f059_17 i (words check_714b3f54f059_17 i) = .yes ∧
    e.fact check_714b3f54f059_17 i (words check_714b3f54f059_17 i) = .yes :=
  positive_iff check_714b3f54f059_17 e i
example : tests check_714b3f54f059_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十三条（节选）　建筑工程施工应当采取下列扬尘污染防治措施：（一）施工工地周围应当设置连续、密闭、硬质的围挡，在本市主要路段和市容景观道路及机场、码头、车站广场设置的围挡，高度不得低于二百五十厘米，其他围挡的高度不得低于一百八十厘米；（二）施工工地出入口、主要道路、材料加工区和堆放区的地面应当进行硬化，并采取喷淋或者洒水等降尘措施；
按引导语核对前两项的归属
-/
def check_7c48223a669e_13 : Rule :=
  ⟨"建筑工程施工应当采取下列扬尘污染防治措施", .member, "施工工地周围应当设置连续、密闭、硬质的围挡，在本市主要路段和市容景观道路及机场、码头、车站广场设置的围挡，高度不得低于二百五十厘米，其他围挡的高度不得低于一百八十厘米", "施工工地出入口、主要道路、材料加工区和堆放区的地面应当进行硬化，并采取喷淋或者洒水等降尘措施"⟩
theorem rule_7c48223a669e_13 (e : Evidence) (i : Position) :
    review check_7c48223a669e_13 e i = .listed ↔
    e.applies check_7c48223a669e_13 i (words check_7c48223a669e_13 i) = .yes ∧
    e.fact check_7c48223a669e_13 i (words check_7c48223a669e_13 i) = .yes :=
  positive_iff check_7c48223a669e_13 e i
example : tests check_7c48223a669e_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十一条（节选）　维护公共场所秩序，遵守下列规范：（一）注重礼仪，衣着得体；（二）文明用语，不说粗话脏话，不大声喧哗；
按引导语核对前两项的归属
-/
def check_f0eecf66679a_11 : Rule :=
  ⟨"维护公共场所秩序，遵守下列规范", .member, "注重礼仪，衣着得体", "文明用语，不说粗话脏话，不大声喧哗"⟩
theorem rule_f0eecf66679a_11 (e : Evidence) (i : Position) :
    review check_f0eecf66679a_11 e i = .listed ↔
    e.applies check_f0eecf66679a_11 i (words check_f0eecf66679a_11 i) = .yes ∧
    e.fact check_f0eecf66679a_11 i (words check_f0eecf66679a_11 i) = .yes :=
  positive_iff check_f0eecf66679a_11 e i
example : tests check_f0eecf66679a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十二条（节选）　维护公共环境，遵守下列规范：（一）参加爱国卫生运动，维护干净、整洁的人居环境；（二）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有感冒、呼吸系统疾病时主动佩戴口罩；
按引导语核对前两项的归属
-/
def check_f0eecf66679a_12 : Rule :=
  ⟨"维护公共环境，遵守下列规范", .member, "参加爱国卫生运动，维护干净、整洁的人居环境", "在公共场所咳嗽、打喷嚏时遮掩口鼻，患有感冒、呼吸系统疾病时主动佩戴口罩"⟩
theorem rule_f0eecf66679a_12 (e : Evidence) (i : Position) :
    review check_f0eecf66679a_12 e i = .listed ↔
    e.applies check_f0eecf66679a_12 i (words check_f0eecf66679a_12 i) = .yes ∧
    e.fact check_f0eecf66679a_12 i (words check_f0eecf66679a_12 i) = .yes :=
  positive_iff check_f0eecf66679a_12 e i
example : tests check_f0eecf66679a_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十三条（节选）　践行文明健康生活方式，遵守下列规范：（一）节约资源，使用环保产品；（二）绿色出行，优先选择公共交通工具；
按引导语核对前两项的归属
-/
def check_f0eecf66679a_13 : Rule :=
  ⟨"践行文明健康生活方式，遵守下列规范", .member, "节约资源，使用环保产品", "绿色出行，优先选择公共交通工具"⟩
theorem rule_f0eecf66679a_13 (e : Evidence) (i : Position) :
    review check_f0eecf66679a_13 e i = .listed ↔
    e.applies check_f0eecf66679a_13 i (words check_f0eecf66679a_13 i) = .yes ∧
    e.fact check_f0eecf66679a_13 i (words check_f0eecf66679a_13 i) = .yes :=
  positive_iff check_f0eecf66679a_13 e i
example : tests check_f0eecf66679a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十八条（节选）　树立文明乡风，遵守下列规范：（一）遵守村规民约，推动移风易俗，破除陈规陋习；（二）保持房前屋后整洁卫生，不随意堆放土石、柴草等物品；
按引导语核对前两项的归属
-/
def check_f0eecf66679a_18 : Rule :=
  ⟨"树立文明乡风，遵守下列规范", .member, "遵守村规民约，推动移风易俗，破除陈规陋习", "保持房前屋后整洁卫生，不随意堆放土石、柴草等物品"⟩
theorem rule_f0eecf66679a_18 (e : Evidence) (i : Position) :
    review check_f0eecf66679a_18 e i = .listed ↔
    e.applies check_f0eecf66679a_18 i (words check_f0eecf66679a_18 i) = .yes ∧
    e.fact check_f0eecf66679a_18 i (words check_f0eecf66679a_18 i) = .yes :=
  positive_iff check_f0eecf66679a_18 e i
example : tests check_f0eecf66679a_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第二十三条（节选）　重点治理下列不文明行为：（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头等废弃物；（二）在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品；
按引导语核对前两项的归属
-/
def check_f0eecf66679a_23 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "随地吐痰、便溺，乱扔果皮、纸屑、烟头等废弃物", "在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品"⟩
theorem rule_f0eecf66679a_23 (e : Evidence) (i : Position) :
    review check_f0eecf66679a_23 e i = .listed ↔
    e.applies check_f0eecf66679a_23 i (words check_f0eecf66679a_23 i) = .yes ∧
    e.fact check_f0eecf66679a_23 i (words check_f0eecf66679a_23 i) = .yes :=
  positive_iff check_f0eecf66679a_23 e i
example : tests check_f0eecf66679a_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第十七条（节选）　管道燃气经营者除遵守本条例第十六条规定外，还应当遵守下列规定：（一）公布管道燃气报装、改装条件，不得拒绝市政燃气管网覆盖范围内符合用气条件的单位和个人的报装、改装申请。（二）设立、公布二十四小时用户服务电话，并为用户缴纳、查询燃气收费等提供便利。
按引导语核对前两项的归属
-/
def check_0193af348d4b_17 : Rule :=
  ⟨"管道燃气经营者除遵守本条例第十六条规定外，还应当遵守下列规定", .member, "公布管道燃气报装、改装条件，不得拒绝市政燃气管网覆盖范围内符合用气条件的单位和个人的报装、改装申请", "设立、公布二十四小时用户服务电话，并为用户缴纳、查询燃气收费等提供便利"⟩
theorem rule_0193af348d4b_17 (e : Evidence) (i : Position) :
    review check_0193af348d4b_17 e i = .listed ↔
    e.applies check_0193af348d4b_17 i (words check_0193af348d4b_17 i) = .yes ∧
    e.fact check_0193af348d4b_17 i (words check_0193af348d4b_17 i) = .yes :=
  positive_iff check_0193af348d4b_17 e i
example : tests check_0193af348d4b_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第六条（节选）　除应当由市人民代表大会制定地方性法规以外的下列事项，市人民代表大会常务委员会可以制定地方性法规：（一）市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项；（二）市人民代表大会依法授权常务委员会作出规定的事项；
按引导语核对前两项的归属
-/
def check_b2672f70f034_6 : Rule :=
  ⟨"除应当由市人民代表大会制定地方性法规以外的下列事项，市人民代表大会常务委员会可以制定地方性法规", .member, "市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项", "市人民代表大会依法授权常务委员会作出规定的事项"⟩
theorem rule_b2672f70f034_6 (e : Evidence) (i : Position) :
    review check_b2672f70f034_6 e i = .listed ↔
    e.applies check_b2672f70f034_6 i (words check_b2672f70f034_6 i) = .yes ∧
    e.fact check_b2672f70f034_6 i (words check_b2672f70f034_6 i) = .yes :=
  positive_iff check_b2672f70f034_6 e i
example : tests check_b2672f70f034_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
