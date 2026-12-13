import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第四十一条（节选）　违反本条例第二十条第二款规定，引养、放生、引种外来动植物物种的，由刘公岛管理机构依照有关法律、法规的规定予以处罚。
同版引款前件
-/
def check_c4c35e0d212c_41 : Rule :=
  ⟨⟨"c4c35e0d212c", 20, 2, 0⟩, "引养、放生、引种外来动植物物种的，由刘公岛管理机构依照有关法律、法规的规定予以处罚"⟩
theorem rule_c4c35e0d212c_41 (e : Evidence) :
    review check_c4c35e0d212c_41 e = .triggerMatched ↔
      e.basis = check_c4c35e0d212c_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c4c35e0d212c_41.remainder = .yes :=
  trigger_iff check_c4c35e0d212c_41 e
example : tests check_c4c35e0d212c_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第五十一条（节选）　违反本条例第二十七条规定，由自然资源等部门按照各自职责，依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚。
同版引条前件
-/
def check_aa6d0d64f364_51 : Rule :=
  ⟨⟨"aa6d0d64f364", 27, 0, 0⟩, "由自然资源等部门按照各自职责，依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚"⟩
theorem rule_aa6d0d64f364_51 (e : Evidence) :
    review check_aa6d0d64f364_51 e = .triggerMatched ↔
      e.basis = check_aa6d0d64f364_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_aa6d0d64f364_51.remainder = .yes :=
  trigger_iff check_aa6d0d64f364_51 e
example : tests check_aa6d0d64f364_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第五十五条（节选）　违反本条例第二十一条的规定，未按照规定取得船名船号、船籍港、船舶证书的船舶以及国家规定应当强制报废的船舶在海上航行、作业的，由交通运输、海洋发展、海事等部门、机构依照国家有关规定处理。
同版引条前件
-/
def check_8fc48d1f0467_55 : Rule :=
  ⟨⟨"8fc48d1f0467", 21, 0, 0⟩, "未按照规定取得船名船号、船籍港、船舶证书的船舶以及国家规定应当强制报废的船舶在海上航行、作业的，由交通运输、海洋发展、海事等部门、机构依照国家有关规定处理"⟩
theorem rule_8fc48d1f0467_55 (e : Evidence) :
    review check_8fc48d1f0467_55 e = .triggerMatched ↔
      e.basis = check_8fc48d1f0467_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8fc48d1f0467_55.remainder = .yes :=
  trigger_iff check_8fc48d1f0467_55 e
example : tests check_8fc48d1f0467_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第二十条（节选）　违反本规定第十七条规定的，由食品安全监督管理、环境卫生等部门依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚。
同版引条前件
-/
def check_4bcd00716b3e_20 : Rule :=
  ⟨⟨"4bcd00716b3e", 17, 0, 0⟩, "由食品安全监督管理、环境卫生等部门依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚"⟩
theorem rule_4bcd00716b3e_20 (e : Evidence) :
    review check_4bcd00716b3e_20 e = .triggerMatched ↔
      e.basis = check_4bcd00716b3e_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4bcd00716b3e_20.remainder = .yes :=
  trigger_iff check_4bcd00716b3e_20 e
example : tests check_4bcd00716b3e_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
