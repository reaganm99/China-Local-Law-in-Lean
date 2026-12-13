import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十六条（节选）　在古茶树保护范围内从事下列活动的，应当依法办理相关手续；造成损失的，应当给予补偿：（一）因基础设施建设等公共利益需要移植古茶树；（二）新修建（构）筑物；
按引导语核对前两项的归属
-/
def check_b9e8f28ef4ae_16 : Rule :=
  ⟨"在古茶树保护范围内从事下列活动的，应当依法办理相关手续；造成损失的，应当给予补偿", .member, "因基础设施建设等公共利益需要移植古茶树", "新修建（构）筑物"⟩
theorem rule_b9e8f28ef4ae_16 (e : Evidence) (i : Position) :
    review check_b9e8f28ef4ae_16 e i = .listed ↔
    e.applies check_b9e8f28ef4ae_16 i (words check_b9e8f28ef4ae_16 i) = .yes ∧
    e.fact check_b9e8f28ef4ae_16 i (words check_b9e8f28ef4ae_16 i) = .yes :=
  positive_iff check_b9e8f28ef4ae_16 e i
example : tests check_b9e8f28ef4ae_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第十条（节选）　倡导、遵守下列公共环境卫生文明行为规范：（一）按照标识分类投放垃圾，不乱扔垃圾、随地吐痰，不违规张贴、涂写广告，不随意刻画、喷绘；（二）文明如厕，保持公共厕所卫生，爱护公共厕所设施；
按引导语核对前两项的归属
-/
def check_3a5fdf284e94_10 : Rule :=
  ⟨"倡导、遵守下列公共环境卫生文明行为规范", .member, "按照标识分类投放垃圾，不乱扔垃圾、随地吐痰，不违规张贴、涂写广告，不随意刻画、喷绘", "文明如厕，保持公共厕所卫生，爱护公共厕所设施"⟩
theorem rule_3a5fdf284e94_10 (e : Evidence) (i : Position) :
    review check_3a5fdf284e94_10 e i = .listed ↔
    e.applies check_3a5fdf284e94_10 i (words check_3a5fdf284e94_10 i) = .yes ∧
    e.fact check_3a5fdf284e94_10 i (words check_3a5fdf284e94_10 i) = .yes :=
  positive_iff check_3a5fdf284e94_10 e i
example : tests check_3a5fdf284e94_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第七条（节选）　鲁史镇人民政府（以下简称镇人民政府）负责鲁史古镇保护管理具体工作，其主要职责：（一）宣传贯彻有关法律法规及政策；（二）组织实施保护规划；
按引导语核对前两项义务
-/
def check_eee20221e20c_7 : Rule :=
  ⟨"鲁史镇人民政府（以下简称镇人民政府）负责鲁史古镇保护管理具体工作，其主要职责", .must, "宣传贯彻有关法律法规及政策", "组织实施保护规划"⟩
theorem rule_eee20221e20c_7 (e : Evidence) (i : Position) :
    review check_eee20221e20c_7 e i = .fulfilled ↔
    e.applies check_eee20221e20c_7 i (words check_eee20221e20c_7 i) = .yes ∧
    e.fact check_eee20221e20c_7 i (words check_eee20221e20c_7 i) = .yes :=
  positive_iff check_eee20221e20c_7 e i
example : tests check_eee20221e20c_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第九条（节选）　鲁史古镇保护对象包括：（一）不可移动文物；（二）茶马古道等各个历史时期有价值的历史文化遗存；
按引导语核对前两项的归属
-/
def check_eee20221e20c_9 : Rule :=
  ⟨"鲁史古镇保护对象包括", .member, "不可移动文物", "茶马古道等各个历史时期有价值的历史文化遗存"⟩
theorem rule_eee20221e20c_9 (e : Evidence) (i : Position) :
    review check_eee20221e20c_9 e i = .listed ↔
    e.applies check_eee20221e20c_9 i (words check_eee20221e20c_9 i) = .yes ∧
    e.fact check_eee20221e20c_9 i (words check_eee20221e20c_9 i) = .yes :=
  positive_iff check_eee20221e20c_9 e i
example : tests check_eee20221e20c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
