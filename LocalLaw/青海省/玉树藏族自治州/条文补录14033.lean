import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十一条（节选）　传统村落应当保持其传统格局和历史风貌的完整性，不得改变与其相互依存的自然环境和景观，维护文化遗产形态、内涵和村民生产生活的真实性、延续性。
同句分段核对义务与禁止
-/
def check_2523b0ec3d4b_21 : Rule :=
  ⟨⟨"传统村落", .duty, "保持其传统格局和历史风貌的完整性"⟩, ⟨"", .ban, "改变与其相互依存的自然环境和景观，维护文化遗产形态、内涵和村民生产生活的真实性、延续性"⟩⟩
theorem rule_2523b0ec3d4b_21 (a b : Evidence) :
    review check_2523b0ec3d4b_21 a b =
      (interpret check_2523b0ec3d4b_21.first.mode .yes, interpret check_2523b0ec3d4b_21.second.mode .yes) ↔
      (a.applies check_2523b0ec3d4b_21.first = .yes ∧ a.occurrence check_2523b0ec3d4b_21.first = .yes) ∧
      (b.applies check_2523b0ec3d4b_21.second = .yes ∧ b.occurrence check_2523b0ec3d4b_21.second = .yes) :=
  review_iff check_2523b0ec3d4b_21 a b
example : tests check_2523b0ec3d4b_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十四条（节选）　在传统村落核心保护范围内，新建、扩建必要的基础设施和公共服务设施的，县（市）人民政府有关主管部门在核发乡村建设规划许可证前，应当征求县（市）人民政府住房和城乡建设主管部门的意见，涉及文物保护单位的应当征求县（市）人民政府文物主管部门的意见。
同句分段核对义务与义务
-/
def check_2523b0ec3d4b_24 : Rule :=
  ⟨⟨"在传统村落核心保护范围内，新建、扩建必要的基础设施和公共服务设施的，县（市）人民政府有关主管部门在核发乡村建设规划许可证前，", .duty, "征求县（市）人民政府住房和城乡建设主管部门的意见"⟩, ⟨"涉及文物保护单位的", .duty, "征求县（市）人民政府文物主管部门的意见"⟩⟩
theorem rule_2523b0ec3d4b_24 (a b : Evidence) :
    review check_2523b0ec3d4b_24 a b =
      (interpret check_2523b0ec3d4b_24.first.mode .yes, interpret check_2523b0ec3d4b_24.second.mode .yes) ↔
      (a.applies check_2523b0ec3d4b_24.first = .yes ∧ a.occurrence check_2523b0ec3d4b_24.first = .yes) ∧
      (b.applies check_2523b0ec3d4b_24.second = .yes ∧ b.occurrence check_2523b0ec3d4b_24.second = .yes) :=
  review_iff check_2523b0ec3d4b_24 a b
example : tests check_2523b0ec3d4b_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十二条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区等，应当按规定配建、增建公共厕所、停车场、便民超市、环卫人员休息场点和残疾人出行无障碍设施；投入使用的公共厕所、停车场、便民超市不得擅自停止使用或者改作他用。
同句分段核对义务与禁止
-/
def check_925c3ed63582_22 : Rule :=
  ⟨⟨"新建、改建、扩建的公共建筑、商业街区、居住区等，", .duty, "按规定配建、增建公共厕所、停车场、便民超市、环卫人员休息场点和残疾人出行无障碍设施"⟩, ⟨"投入使用的公共厕所、停车场、便民超市", .ban, "擅自停止使用或者改作他用"⟩⟩
theorem rule_925c3ed63582_22 (a b : Evidence) :
    review check_925c3ed63582_22 a b =
      (interpret check_925c3ed63582_22.first.mode .yes, interpret check_925c3ed63582_22.second.mode .yes) ↔
      (a.applies check_925c3ed63582_22.first = .yes ∧ a.occurrence check_925c3ed63582_22.first = .yes) ∧
      (b.applies check_925c3ed63582_22.second = .yes ∧ b.occurrence check_925c3ed63582_22.second = .yes) :=
  review_iff check_925c3ed63582_22 a b
example : tests check_925c3ed63582_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十五条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物。
同句分段核对义务与禁止
-/
def check_6fea64d53765_25 : Rule :=
  ⟨⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，", .duty, "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施"⟩, ⟨"", .ban, "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物"⟩⟩
theorem rule_6fea64d53765_25 (a b : Evidence) :
    review check_6fea64d53765_25 a b =
      (interpret check_6fea64d53765_25.first.mode .yes, interpret check_6fea64d53765_25.second.mode .yes) ↔
      (a.applies check_6fea64d53765_25.first = .yes ∧ a.occurrence check_6fea64d53765_25.first = .yes) ∧
      (b.applies check_6fea64d53765_25.second = .yes ∧ b.occurrence check_6fea64d53765_25.second = .yes) :=
  review_iff check_6fea64d53765_25 a b
example : tests check_6fea64d53765_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十九条（节选）　单位和个人因装饰、建造、维修等产生的零星建筑垃圾，应当投放至物业服务人、村（居）民委员会或者乡镇人民政府、街道办事处确定的临时堆放点，不得混入生活垃圾。
同句分段核对义务与禁止
-/
def check_6fea64d53765_29 : Rule :=
  ⟨⟨"单位和个人因装饰、建造、维修等产生的零星建筑垃圾，", .duty, "投放至物业服务人、村（居）民委员会或者乡镇人民政府、街道办事处确定的临时堆放点"⟩, ⟨"", .ban, "混入生活垃圾"⟩⟩
theorem rule_6fea64d53765_29 (a b : Evidence) :
    review check_6fea64d53765_29 a b =
      (interpret check_6fea64d53765_29.first.mode .yes, interpret check_6fea64d53765_29.second.mode .yes) ↔
      (a.applies check_6fea64d53765_29.first = .yes ∧ a.occurrence check_6fea64d53765_29.first = .yes) ∧
      (b.applies check_6fea64d53765_29.second = .yes ∧ b.occurrence check_6fea64d53765_29.second = .yes) :=
  review_iff check_6fea64d53765_29 a b
example : tests check_6fea64d53765_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十条（节选）　本行政区域内长江、黄河、澜沧江流域范围内的区域规划应当服从流域规划，专业规划应当服从综合规划。
同句分段核对义务与义务
-/
def check_5548bee23828_10 : Rule :=
  ⟨⟨"本行政区域内长江、黄河、澜沧江流域范围内的区域规划", .duty, "服从流域规划"⟩, ⟨"专业规划", .duty, "服从综合规划"⟩⟩
theorem rule_5548bee23828_10 (a b : Evidence) :
    review check_5548bee23828_10 a b =
      (interpret check_5548bee23828_10.first.mode .yes, interpret check_5548bee23828_10.second.mode .yes) ↔
      (a.applies check_5548bee23828_10.first = .yes ∧ a.occurrence check_5548bee23828_10.first = .yes) ∧
      (b.applies check_5548bee23828_10.second = .yes ∧ b.occurrence check_5548bee23828_10.second = .yes) :=
  review_iff check_5548bee23828_10 a b
example : tests check_5548bee23828_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
