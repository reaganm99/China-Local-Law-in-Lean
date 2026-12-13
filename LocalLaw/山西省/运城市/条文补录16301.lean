import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十一条（节选）　公民应当维护公共环境卫生，遵守下列文明行为规范：（一）不随地吐痰、便溺；（二）不乱扔果皮（核）、纸屑、烟头、口香糖、废电池、塑料袋、一次性餐（饮）具等废弃物；
按引导语核对前两项义务
-/
def check_731e89f3927c_11 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列文明行为规范", .must, "不随地吐痰、便溺", "不乱扔果皮（核）、纸屑、烟头、口香糖、废电池、塑料袋、一次性餐（饮）具等废弃物"⟩
theorem rule_731e89f3927c_11 (e : Evidence) (i : Position) :
    review check_731e89f3927c_11 e i = .fulfilled ↔
    e.applies check_731e89f3927c_11 i (words check_731e89f3927c_11 i) = .yes ∧
    e.fact check_731e89f3927c_11 i (words check_731e89f3927c_11 i) = .yes :=
  positive_iff check_731e89f3927c_11 e i
example : tests check_731e89f3927c_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十八条（节选）　本市倡导下列文明行为：（一）诚实守信；（二）见义勇为；
按引导语核对前两项的归属
-/
def check_731e89f3927c_18 : Rule :=
  ⟨"本市倡导下列文明行为", .member, "诚实守信", "见义勇为"⟩
theorem rule_731e89f3927c_18 (e : Evidence) (i : Position) :
    review check_731e89f3927c_18 e i = .listed ↔
    e.applies check_731e89f3927c_18 i (words check_731e89f3927c_18 i) = .yes ∧
    e.fact check_731e89f3927c_18 i (words check_731e89f3927c_18 i) = .yes :=
  positive_iff check_731e89f3927c_18 e i
example : tests check_731e89f3927c_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第九条（节选）　任何单位和个人不得实施下列影响电动自行车安全性能的行为：（一）拼装电动自行车；（二）加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置；
按引导语核对前两项禁止事项
-/
def check_d2a646298fb4_9 : Rule :=
  ⟨"任何单位和个人不得实施下列影响电动自行车安全性能的行为", .ban, "拼装电动自行车", "加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置"⟩
theorem rule_d2a646298fb4_9 (e : Evidence) (i : Position) :
    review check_d2a646298fb4_9 e i = .prohibited ↔
    e.applies check_d2a646298fb4_9 i (words check_d2a646298fb4_9 i) = .yes ∧
    e.fact check_d2a646298fb4_9 i (words check_d2a646298fb4_9 i) = .yes :=
  positive_iff check_d2a646298fb4_9 e i
example : tests check_d2a646298fb4_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第十七条（节选）　在遗址保护范围内，禁止进行下列可能影响遗址安全及其环境的活动：（一）挖塘、挖渠、挖砂、取土、取砖、建坟、立碑、垦荒、放牧、打井、焚烧；（二）在文物本体上刻划、涂污、涂画、张贴、攀爬踩踏；
按引导语核对前两项禁止事项
-/
def check_66cb47dcb11d_17 : Rule :=
  ⟨"在遗址保护范围内，禁止进行下列可能影响遗址安全及其环境的活动", .ban, "挖塘、挖渠、挖砂、取土、取砖、建坟、立碑、垦荒、放牧、打井、焚烧", "在文物本体上刻划、涂污、涂画、张贴、攀爬踩踏"⟩
theorem rule_66cb47dcb11d_17 (e : Evidence) (i : Position) :
    review check_66cb47dcb11d_17 e i = .prohibited ↔
    e.applies check_66cb47dcb11d_17 i (words check_66cb47dcb11d_17 i) = .yes ∧
    e.fact check_66cb47dcb11d_17 i (words check_66cb47dcb11d_17 i) = .yes :=
  positive_iff check_66cb47dcb11d_17 e i
example : tests check_66cb47dcb11d_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
