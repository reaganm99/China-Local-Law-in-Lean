import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五十一条（节选）　流溪河流域河道整治应当以防洪安全为首要目标，注重水生态安全以及水环境改善和维护，保持河流自然流向和河道自然形态，采取生态护岸、保护河道洲滩和河流生态系统修复等措施，不得缩小水域面积。
并列分句核对义务与禁止
-/
def check_d74ff28c1361_51 : Rule :=
  ⟨⟨"流溪河流域河道整治", .duty, "以防洪安全为首要目标，注重水生态安全以及水环境改善和维护，保持河流自然流向和河道自然形态，采取生态护岸、保护河道洲滩和河流生态系统修复等措施"⟩, ⟨"", .ban, "缩小水域面积"⟩⟩
theorem rule_d74ff28c1361_51 (a b : Evidence) :
    review check_d74ff28c1361_51 a b =
      (interpret check_d74ff28c1361_51.first.mode .yes, interpret check_d74ff28c1361_51.second.mode .yes) ↔
      (a.applies check_d74ff28c1361_51.first = .yes ∧ a.occurrence check_d74ff28c1361_51.first = .yes) ∧
      (b.applies check_d74ff28c1361_51.second = .yes ∧ b.occurrence check_d74ff28c1361_51.second = .yes) :=
  review_iff check_d74ff28c1361_51 a b
example : tests check_d74ff28c1361_51 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十条（节选）　市公安机关应当会同市市场监督管理部门印制有关非机动车和摩托车通行、销售管理的告示，市市场监督管理部门应当向非机动车和摩托车的销售者发放告示。
并列分句核对义务与义务
-/
def check_670724c0a563_20 : Rule :=
  ⟨⟨"市公安机关", .duty, "会同市市场监督管理部门印制有关非机动车和摩托车通行、销售管理的告示"⟩, ⟨"市市场监督管理部门", .duty, "向非机动车和摩托车的销售者发放告示"⟩⟩
theorem rule_670724c0a563_20 (a b : Evidence) :
    review check_670724c0a563_20 a b =
      (interpret check_670724c0a563_20.first.mode .yes, interpret check_670724c0a563_20.second.mode .yes) ↔
      (a.applies check_670724c0a563_20.first = .yes ∧ a.occurrence check_670724c0a563_20.first = .yes) ∧
      (b.applies check_670724c0a563_20.second = .yes ∧ b.occurrence check_670724c0a563_20.second = .yes) :=
  review_iff check_670724c0a563_20 a b
example : tests check_670724c0a563_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
