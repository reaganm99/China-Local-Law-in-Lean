import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第十二条（节选）　政府投资的政务信息系统应当实现互联互通、数据共享和业务协同，法律、法规和国家政策另有规定的除外。
义务分支的明文例外
-/
def check_c9e07fee6bf6_12 : Rule :=
  ⟨"政府投资的政务信息系统应当实现互联互通、数据共享和业务协同，法律、法规和国家政策另有规定的除外。", "政府投资的政务信息系统应当实现互联互通、数据共享和业务协同", "法律、法规和国家政策另有规定的", .duty⟩
theorem rule_c9e07fee6bf6_12 (e : Evidence) :
    (review check_c9e07fee6bf6_12 e = .setAside ↔ e.generalCase check_c9e07fee6bf6_12.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c9e07fee6bf6_12.exception = .yes) ∧
    (e.generalCase check_c9e07fee6bf6_12.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c9e07fee6bf6_12.exception = .no → review check_c9e07fee6bf6_12 e = active check_c9e07fee6bf6_12 e) :=
  ⟨exception_iff check_c9e07fee6bf6_12 e, ordinary check_c9e07fee6bf6_12 e⟩
example : tests check_c9e07fee6bf6_12 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十五条（节选）　直接从引江济淮工程内取水的单位和个人，应当依法取得取水许可，家庭生活和零星散养、圈养畜禽饮用等少量取水的除外。
义务分支的明文例外
-/
def check_69948308459d_25 : Rule :=
  ⟨"直接从引江济淮工程内取水的单位和个人，应当依法取得取水许可，家庭生活和零星散养、圈养畜禽饮用等少量取水的除外。", "直接从引江济淮工程内取水的单位和个人，应当依法取得取水许可", "家庭生活和零星散养、圈养畜禽饮用等少量取水的", .duty⟩
theorem rule_69948308459d_25 (e : Evidence) :
    (review check_69948308459d_25 e = .setAside ↔ e.generalCase check_69948308459d_25.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_69948308459d_25.exception = .yes) ∧
    (e.generalCase check_69948308459d_25.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_69948308459d_25.exception = .no → review check_69948308459d_25 e = active check_69948308459d_25 e) :=
  ⟨exception_iff check_69948308459d_25 e, ordinary check_69948308459d_25 e⟩
example : tests check_69948308459d_25 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十二条（节选）　内河船舶生活垃圾、生活污水应当每五天或者每航次至少送交一次，因停航检修等合理理由无需送交的除外。
义务分支的明文例外
-/
def check_a0207cd7bf41_22 : Rule :=
  ⟨"内河船舶生活垃圾、生活污水应当每五天或者每航次至少送交一次，因停航检修等合理理由无需送交的除外。", "内河船舶生活垃圾、生活污水应当每五天或者每航次至少送交一次", "因停航检修等合理理由无需送交的", .duty⟩
theorem rule_a0207cd7bf41_22 (e : Evidence) :
    (review check_a0207cd7bf41_22 e = .setAside ↔ e.generalCase check_a0207cd7bf41_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a0207cd7bf41_22.exception = .yes) ∧
    (e.generalCase check_a0207cd7bf41_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a0207cd7bf41_22.exception = .no → review check_a0207cd7bf41_22 e = active check_a0207cd7bf41_22 e) :=
  ⟨exception_iff check_a0207cd7bf41_22 e, ordinary check_a0207cd7bf41_22 e⟩
example : tests check_a0207cd7bf41_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
