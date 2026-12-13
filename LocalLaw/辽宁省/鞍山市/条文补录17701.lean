import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十四条（节选）　有关部门应当对社会反响强烈、群众反映集中的不文明行为重点监管，对情节严重、影响恶劣的不文明行为，采取适当方式在适当范围和时限内依法予以曝光，必要时可以向行为人所在单位或者上级主管部门通报。
相邻行为分别核对义务与可选行为
-/
def check_b1296230f444_44 : Rule :=
  ⟨⟨"有关部门", .duty, "对社会反响强烈、群众反映集中的不文明行为重点监管，对情节严重、影响恶劣的不文明行为，采取适当方式在适当范围和时限内依法予以曝光"⟩, ⟨"必要时", .option, "向行为人所在单位或者上级主管部门通报"⟩⟩
theorem rule_b1296230f444_44 (a b : Evidence) :
    review check_b1296230f444_44 a b =
      (interpret check_b1296230f444_44.first.mode .yes, interpret check_b1296230f444_44.second.mode .yes) ↔
      (a.applies check_b1296230f444_44.first = .yes ∧ a.occurrence check_b1296230f444_44.first = .yes) ∧
      (b.applies check_b1296230f444_44.second = .yes ∧ b.occurrence check_b1296230f444_44.second = .yes) :=
  review_iff check_b1296230f444_44 a b
example : tests check_b1296230f444_44 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
