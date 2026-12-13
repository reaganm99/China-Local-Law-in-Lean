import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十八条（节选）　单位或者个人敷设电线、使用电器产品和燃气用具应当符合消防安全规定，并定期检测、清洗和维护，及时更新老化电器设施、器具，不得超负荷用电、违规操作。
并列分句核对义务与禁止
-/
def check_f1006d1b24f5_38 : Rule :=
  ⟨⟨"单位或者个人敷设电线、使用电器产品和燃气用具", .duty, "符合消防安全规定，并定期检测、清洗和维护，及时更新老化电器设施、器具"⟩, ⟨"", .ban, "超负荷用电、违规操作"⟩⟩
theorem rule_f1006d1b24f5_38 (a b : Evidence) :
    review check_f1006d1b24f5_38 a b =
      (interpret check_f1006d1b24f5_38.first.mode .yes, interpret check_f1006d1b24f5_38.second.mode .yes) ↔
      (a.applies check_f1006d1b24f5_38.first = .yes ∧ a.occurrence check_f1006d1b24f5_38.first = .yes) ∧
      (b.applies check_f1006d1b24f5_38.second = .yes ∧ b.occurrence check_f1006d1b24f5_38.second = .yes) :=
  review_iff check_f1006d1b24f5_38 a b
example : tests check_f1006d1b24f5_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十三条（节选）　市场监督管理部门对计量器具的产品质量和商品量实施的监督检查不得收取费用，被检查的单位和个人应当按规定提供样品。
并列分句核对禁止与义务
-/
def check_67c8054eef66_23 : Rule :=
  ⟨⟨"市场监督管理部门对计量器具的产品质量和商品量实施的监督检查", .ban, "收取费用"⟩, ⟨"被检查的单位和个人", .duty, "按规定提供样品"⟩⟩
theorem rule_67c8054eef66_23 (a b : Evidence) :
    review check_67c8054eef66_23 a b =
      (interpret check_67c8054eef66_23.first.mode .yes, interpret check_67c8054eef66_23.second.mode .yes) ↔
      (a.applies check_67c8054eef66_23.first = .yes ∧ a.occurrence check_67c8054eef66_23.first = .yes) ∧
      (b.applies check_67c8054eef66_23.second = .yes ∧ b.occurrence check_67c8054eef66_23.second = .yes) :=
  review_iff check_67c8054eef66_23 a b
example : tests check_67c8054eef66_23 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十六条（节选）　发生交通事故、自然灾害、公共卫生事件以及其他突发事件时，旗县级以上人民政府或者有关部门可以依法征用道路运输经营者的车辆，道路运输经营者应当服从统一调度、指挥。
并列分句核对可选行为与义务
-/
def check_71cb0ec0684f_16 : Rule :=
  ⟨⟨"发生交通事故、自然灾害、公共卫生事件以及其他突发事件时，旗县级以上人民政府或者有关部门", .option, "依法征用道路运输经营者的车辆"⟩, ⟨"道路运输经营者", .duty, "服从统一调度、指挥"⟩⟩
theorem rule_71cb0ec0684f_16 (a b : Evidence) :
    review check_71cb0ec0684f_16 a b =
      (interpret check_71cb0ec0684f_16.first.mode .yes, interpret check_71cb0ec0684f_16.second.mode .yes) ↔
      (a.applies check_71cb0ec0684f_16.first = .yes ∧ a.occurrence check_71cb0ec0684f_16.first = .yes) ∧
      (b.applies check_71cb0ec0684f_16.second = .yes ∧ b.occurrence check_71cb0ec0684f_16.second = .yes) :=
  review_iff check_71cb0ec0684f_16 a b
example : tests check_71cb0ec0684f_16 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
