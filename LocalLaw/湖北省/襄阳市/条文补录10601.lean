import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十二条（节选）　县（市、区）人民政府、开发区管委会和乡镇人民政府、街道办事处，未完成农村生活垃圾治理年度目标的，由上一级人民政府对其进行通报批评，并对其主要负责人进行约谈。
明示前提的承办核对
-/
def check_3b262f58a21a_22 : Rule :=
  ⟨"县（市、区）人民政府、开发区管委会和乡镇人民政府、街道办事处，未完成农村生活垃圾治理年度目标的", .ifCase, "上一级人民政府对其进行通报批评，并对其主要负责人进行约谈"⟩
theorem rule_3b262f58a21a_22 (e : Evidence) :
    review check_3b262f58a21a_22 e = .recorded ↔ e.scope check_3b262f58a21a_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3b262f58a21a_22 e = .yes ∧ e.office check_3b262f58a21a_22.handling = .yes ∧
      e.action check_3b262f58a21a_22.handling = .yes :=
  recorded_iff check_3b262f58a21a_22 e
example : tests check_3b262f58a21a_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十六条（节选）　按照以上规定不能确定管理责任人的，由所在地乡镇人民政府（街道办事处）确定管理责任人。
明示前提的承办核对
-/
def check_c79171b821f6_16 : Rule :=
  ⟨"按照以上规定不能确定管理责任人的", .ifCase, "所在地乡镇人民政府（街道办事处）确定管理责任人"⟩
theorem rule_c79171b821f6_16 (e : Evidence) :
    review check_c79171b821f6_16 e = .recorded ↔ e.scope check_c79171b821f6_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c79171b821f6_16 e = .yes ∧ e.office check_c79171b821f6_16.handling = .yes ∧
      e.action check_c79171b821f6_16.handling = .yes :=
  recorded_iff check_c79171b821f6_16 e
example : tests check_c79171b821f6_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第四十一条（节选）　本条例第三十五条至第四十条规定的相关行政部门的执法权限，被列入综合行政执法改革范围的，由相应的综合行政执法部门依法予以行使。
明示前提的承办核对
-/
def check_c79171b821f6_41 : Rule :=
  ⟨"本条例第三十五条至第四十条规定的相关行政部门的执法权限，被列入综合行政执法改革范围的", .ifCase, "相应的综合行政执法部门依法予以行使"⟩
theorem rule_c79171b821f6_41 (e : Evidence) :
    review check_c79171b821f6_41 e = .recorded ↔ e.scope check_c79171b821f6_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c79171b821f6_41 e = .yes ∧ e.office check_c79171b821f6_41.handling = .yes ∧
      e.action check_c79171b821f6_41.handling = .yes :=
  recorded_iff check_c79171b821f6_41 e
example : tests check_c79171b821f6_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第四十一条（节选）　本条例第三十五条至第四十条规定的相关行政部门的执法权限，被列入综合行政执法改革范围的，由相应的综合行政执法部门依法予以行使。
明示前提的承办核对
-/
def check_67eb48eeb82e_41 : Rule :=
  ⟨"本条例第三十五条至第四十条规定的相关行政部门的执法权限，被列入综合行政执法改革范围的", .ifCase, "相应的综合行政执法部门依法予以行使"⟩
theorem rule_67eb48eeb82e_41 (e : Evidence) :
    review check_67eb48eeb82e_41 e = .recorded ↔ e.scope check_67eb48eeb82e_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_67eb48eeb82e_41 e = .yes ∧ e.office check_67eb48eeb82e_41.handling = .yes ∧
      e.action check_67eb48eeb82e_41.handling = .yes :=
  recorded_iff check_67eb48eeb82e_41 e
example : tests check_67eb48eeb82e_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
