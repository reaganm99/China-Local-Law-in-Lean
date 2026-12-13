import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四十四条（节选）　市、旗县区人民政府应当组织农牧、水行政、生态环境等主管部门开展农业面源污染综合防治，控制农业污染源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48e279dddc45_44 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "组织农牧、水行政、生态环境等主管部门开展农业面源污染综合防治，控制农业污染源", .duty⟩
theorem rule_48e279dddc45_44 (e : Evidence) :
    review check_48e279dddc45_44 e = outcome check_48e279dddc45_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e279dddc45_44.context = .yes ∧ e.party check_48e279dddc45_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e279dddc45_44.action = .yes ∧ qualification check_48e279dddc45_44 e = .yes :=
  review_iff check_48e279dddc45_44 e
example : tests check_48e279dddc45_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d40e41838301_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_d40e41838301_68 (e : Evidence) :
    review check_d40e41838301_68 e = outcome check_d40e41838301_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_d40e41838301_68.context = .yes ∧ e.party check_d40e41838301_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d40e41838301_68.action = .yes ∧ qualification check_d40e41838301_68 e = .yes :=
  review_iff check_d40e41838301_68 e
example : tests check_d40e41838301_68 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第十四条（节选）　农药使用者购买农药应当确认标签清晰，农药登记证号、农药生产许可证号或者产品质量标准号齐全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96e963d41a3b_14 : Rule :=
  ⟨"农药使用者购买农药", "本分句依上下文确定的适用主体", "", "确认标签清晰，农药登记证号、农药生产许可证号或者产品质量标准号齐全", .duty⟩
theorem rule_96e963d41a3b_14 (e : Evidence) :
    review check_96e963d41a3b_14 e = outcome check_96e963d41a3b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e963d41a3b_14.context = .yes ∧ e.party check_96e963d41a3b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e963d41a3b_14.action = .yes ∧ qualification check_96e963d41a3b_14 e = .yes :=
  review_iff check_96e963d41a3b_14 e
example : tests check_96e963d41a3b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第十六条（节选）　登记记录应当保存两年以上。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96e963d41a3b_16 : Rule :=
  ⟨"登记记录", "登记记录", "", "保存两年以上", .duty⟩
theorem rule_96e963d41a3b_16 (e : Evidence) :
    review check_96e963d41a3b_16 e = outcome check_96e963d41a3b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e963d41a3b_16.context = .yes ∧ e.party check_96e963d41a3b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e963d41a3b_16.action = .yes ∧ qualification check_96e963d41a3b_16 e = .yes :=
  review_iff check_96e963d41a3b_16 e
example : tests check_96e963d41a3b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十二条（节选）　农药生产者、经营者应当履行相应的农药包装废弃物回收义务，并将农药包装废弃物交由市人民政府生态环境主管部门确定的回收机构或者持有危险废物经营许可证的单位进行处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96e963d41a3b_22 : Rule :=
  ⟨"农药生产者、经营者", "农药生产者、经营者", "", "履行相应的农药包装废弃物回收义务，并将农药包装废弃物交由市人民政府生态环境主管部门确定的回收机构或者持有危险废物经营许可证的单位进行处置", .duty⟩
theorem rule_96e963d41a3b_22 (e : Evidence) :
    review check_96e963d41a3b_22 e = outcome check_96e963d41a3b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e963d41a3b_22.context = .yes ∧ e.party check_96e963d41a3b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e963d41a3b_22.action = .yes ∧ qualification check_96e963d41a3b_22 e = .yes :=
  review_iff check_96e963d41a3b_22 e
example : tests check_96e963d41a3b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十四条（节选）　农药经营者、农药包装废弃物回收机构应当按照属地原则回收农药包装废弃物，建立回收处置台账，记录包装废弃物的类型、数量、回收日期、流向等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96e963d41a3b_24 : Rule :=
  ⟨"农药经营者、农药包装废弃物回收机构", "农药经营者、农药包装废弃物回收机构", "", "按照属地原则回收农药包装废弃物，建立回收处置台账，记录包装废弃物的类型、数量、回收日期、流向等信息", .duty⟩
theorem rule_96e963d41a3b_24 (e : Evidence) :
    review check_96e963d41a3b_24 e = outcome check_96e963d41a3b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e963d41a3b_24.context = .yes ∧ e.party check_96e963d41a3b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e963d41a3b_24.action = .yes ∧ qualification check_96e963d41a3b_24 e = .yes :=
  review_iff check_96e963d41a3b_24 e
example : tests check_96e963d41a3b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
