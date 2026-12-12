import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第二条（节选）　本市行政区域内农用地膜的生产、销售、使用和废旧农用地膜的回收利用及相关活动，适用本条例。
地域与主事项核对
-/
def check_148dcd7dba67_2 : Rule := ⟨"本市行政区域内", "农用地膜的生产、销售、使用和废旧农用地膜的回收利用及相关活动", none⟩
theorem rule_148dcd7dba67_2 (e : Evidence) :
    matched (review check_148dcd7dba67_2 e) ↔ (e check_148dcd7dba67_2).withinArea "本市行政区域内" = .yes ∧
      (e check_148dcd7dba67_2).excluded = .no ∧
      ((e check_148dcd7dba67_2).primary "农用地膜的生产、销售、使用和废旧农用地膜的回收利用及相关活动" = .yes ∨ extensionFact check_148dcd7dba67_2 (e check_148dcd7dba67_2) = .yes) :=
  review_iff check_148dcd7dba67_2 e
example : tests check_148dcd7dba67_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二条（节选）　本条例适用于本市行政区域内实行城市化管理的区域。
地域与主事项核对
-/
def check_a49dbf7bc2f6_2 : Rule := ⟨"本市行政区域内", "实行城市化管理的区域", none⟩
theorem rule_a49dbf7bc2f6_2 (e : Evidence) :
    matched (review check_a49dbf7bc2f6_2 e) ↔ (e check_a49dbf7bc2f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a49dbf7bc2f6_2).excluded = .no ∧
      ((e check_a49dbf7bc2f6_2).primary "实行城市化管理的区域" = .yes ∨ extensionFact check_a49dbf7bc2f6_2 (e check_a49dbf7bc2f6_2) = .yes) :=
  review_iff check_a49dbf7bc2f6_2 e
example : tests check_a49dbf7bc2f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文节选
第二条（节选）　本条例适用于本市行政区域内城市早夜市的建设、服务和管理活动。
地域和管理活动扩展核对
-/
def check_ca1e47de9c90_2 : Rule := ⟨"本市行政区域内", "城市早夜市的建设、服务", (some "和管理活动")⟩
theorem rule_ca1e47de9c90_2 (e : Evidence) :
    matched (review check_ca1e47de9c90_2 e) ↔ (e check_ca1e47de9c90_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ca1e47de9c90_2).excluded = .no ∧
      ((e check_ca1e47de9c90_2).primary "城市早夜市的建设、服务" = .yes ∨ extensionFact check_ca1e47de9c90_2 (e check_ca1e47de9c90_2) = .yes) :=
  review_iff check_ca1e47de9c90_2 e
example : tests check_ca1e47de9c90_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第二条（节选）　在本市行政区域内从事学生校外托管服务以及相关活动的管理，适用本条例。
地域与主事项核对
-/
def check_de3ca5baed3b_2 : Rule := ⟨"本市行政区域内", "从事学生校外托管服务以及相关活动的管理", none⟩
theorem rule_de3ca5baed3b_2 (e : Evidence) :
    matched (review check_de3ca5baed3b_2 e) ↔ (e check_de3ca5baed3b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_de3ca5baed3b_2).excluded = .no ∧
      ((e check_de3ca5baed3b_2).primary "从事学生校外托管服务以及相关活动的管理" = .yes ∨ extensionFact check_de3ca5baed3b_2 (e check_de3ca5baed3b_2) = .yes) :=
  review_iff check_de3ca5baed3b_2 e
example : tests check_de3ca5baed3b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第二条（节选）　在本市行政区域内从事沙化土地的治理和开发利用等活动，适用本条例。
地域与主事项核对
-/
def check_9fc27101db85_2 : Rule := ⟨"本市行政区域内", "从事沙化土地的治理和开发利用等活动", none⟩
theorem rule_9fc27101db85_2 (e : Evidence) :
    matched (review check_9fc27101db85_2 e) ↔ (e check_9fc27101db85_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9fc27101db85_2).excluded = .no ∧
      ((e check_9fc27101db85_2).primary "从事沙化土地的治理和开发利用等活动" = .yes ∨ extensionFact check_9fc27101db85_2 (e check_9fc27101db85_2) = .yes) :=
  review_iff check_9fc27101db85_2 e
example : tests check_9fc27101db85_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第二条（节选）　本条例适用于本市行政区域内蒙医正骨的保护、传承、发展和传播。
地域与主事项核对
-/
def check_79a6c54cd685_2 : Rule := ⟨"本市行政区域内", "蒙医正骨的保护、传承、发展和传播", none⟩
theorem rule_79a6c54cd685_2 (e : Evidence) :
    matched (review check_79a6c54cd685_2 e) ↔ (e check_79a6c54cd685_2).withinArea "本市行政区域内" = .yes ∧
      (e check_79a6c54cd685_2).excluded = .no ∧
      ((e check_79a6c54cd685_2).primary "蒙医正骨的保护、传承、发展和传播" = .yes ∨ extensionFact check_79a6c54cd685_2 (e check_79a6c54cd685_2) = .yes) :=
  review_iff check_79a6c54cd685_2 e
example : tests check_79a6c54cd685_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
