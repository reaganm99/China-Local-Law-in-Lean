import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三十七条（节选）　村域内公共设施、公益事业以及新庄点建设需要使用土地的，经村民会议或者村民代表会议讨论同意，乡镇人民政府审核，由建设单位或者个人向县级人民政府自然资源部门提出申请，依法办理建设项目用地预审与选址意见书。
明列事项的承办核对
-/
def check_d03d68c0bed9_37 : Rule :=
  ⟨"村域内公共设施、公益事业以及新庄点建设需要使用土地的，经村民会议或者村民代表会议讨论同意，乡镇人民政府审核", .matter, "建设单位或者个人向县级人民政府自然资源部门提出申请，依法办理建设项目用地预审与选址意见书"⟩
theorem rule_d03d68c0bed9_37 (e : Evidence) :
    review check_d03d68c0bed9_37 e = .recorded ↔ e.scope check_d03d68c0bed9_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d03d68c0bed9_37 e = .yes ∧ e.office check_d03d68c0bed9_37.handling = .yes ∧
      e.action check_d03d68c0bed9_37.handling = .yes :=
  recorded_iff check_d03d68c0bed9_37 e
example : tests check_d03d68c0bed9_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
