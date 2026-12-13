import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十三条（节选）　受地形、地质自然条件等限制的路段，经区（市）交通运输主管部门组织论证后，可以适当降低技术指标，但应当完善相关设施，确保安全和畅通。
相邻行为分别核对可选行为与义务
-/
def check_896bd4a8338d_13 : Rule :=
  ⟨⟨"受地形、地质自然条件等限制的路段，经区（市）交通运输主管部门组织论证后，", .option, "适当降低技术指标"⟩, ⟨"但", .duty, "完善相关设施，确保安全和畅通"⟩⟩
theorem rule_896bd4a8338d_13 (a b : Evidence) :
    review check_896bd4a8338d_13 a b =
      (interpret check_896bd4a8338d_13.first.mode .yes, interpret check_896bd4a8338d_13.second.mode .yes) ↔
      (a.applies check_896bd4a8338d_13.first = .yes ∧ a.occurrence check_896bd4a8338d_13.first = .yes) ∧
      (b.applies check_896bd4a8338d_13.second = .yes ∧ b.occurrence check_896bd4a8338d_13.second = .yes) :=
  review_iff check_896bd4a8338d_13 a b
example : tests check_896bd4a8338d_13 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第四十五条（节选）　因违反本条例规定造成大运河文化遗产、大运河生态环境受到损害或者存在严重损害风险，致使国家利益或者社会公共利益受到侵害的，法律规定的机关和有关组织可以依法提起公益诉讼，市、区（市）人民政府及有关部门应当予以配合、支持。
相邻行为分别核对可选行为与义务
-/
def check_fbddfb168f8a_45 : Rule :=
  ⟨⟨"因违反本条例规定造成大运河文化遗产、大运河生态环境受到损害或者存在严重损害风险，致使国家利益或者社会公共利益受到侵害的，法律规定的机关和有关组织", .option, "依法提起公益诉讼"⟩, ⟨"市、区（市）人民政府及有关部门", .duty, "予以配合、支持"⟩⟩
theorem rule_fbddfb168f8a_45 (a b : Evidence) :
    review check_fbddfb168f8a_45 a b =
      (interpret check_fbddfb168f8a_45.first.mode .yes, interpret check_fbddfb168f8a_45.second.mode .yes) ↔
      (a.applies check_fbddfb168f8a_45.first = .yes ∧ a.occurrence check_fbddfb168f8a_45.first = .yes) ∧
      (b.applies check_fbddfb168f8a_45.second = .yes ∧ b.occurrence check_fbddfb168f8a_45.second = .yes) :=
  review_iff check_fbddfb168f8a_45 a b
example : tests check_fbddfb168f8a_45 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
