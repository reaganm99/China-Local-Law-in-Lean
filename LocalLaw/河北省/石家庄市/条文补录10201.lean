import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十二条（节选）　违反本条例第二十五条规定的，按照道路交通安全相关法律法规的规定给予处罚。
同版引条前件
-/
def check_529e4f948d9e_32 : Rule :=
  ⟨⟨"529e4f948d9e", 25, 0, 0⟩, "按照道路交通安全相关法律法规的规定给予处罚"⟩
theorem rule_529e4f948d9e_32 (e : Evidence) :
    review check_529e4f948d9e_32 e = .triggerMatched ↔
      e.basis = check_529e4f948d9e_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_529e4f948d9e_32.remainder = .yes :=
  trigger_iff check_529e4f948d9e_32 e
example : tests check_529e4f948d9e_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第五十五条（节选）　违反本条例第四十一条第一款规定，实施影响轨道交通公共秩序、公共场所容貌和环境卫生行为的，由轨道交通经营单位予以劝阻和制止，必要时报有关部门依法处理。
同版引款前件
-/
def check_a4c2352d23d0_55 : Rule :=
  ⟨⟨"a4c2352d23d0", 41, 1, 0⟩, "实施影响轨道交通公共秩序、公共场所容貌和环境卫生行为的，由轨道交通经营单位予以劝阻和制止，必要时报有关部门依法处理"⟩
theorem rule_a4c2352d23d0_55 (e : Evidence) :
    review check_a4c2352d23d0_55 e = .triggerMatched ↔
      e.basis = check_a4c2352d23d0_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a4c2352d23d0_55.remainder = .yes :=
  trigger_iff check_a4c2352d23d0_55 e
example : tests check_a4c2352d23d0_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
