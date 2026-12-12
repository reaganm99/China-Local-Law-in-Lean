import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十四条（节选）　老年人的子女以及其他负有赡养、扶养义务的人员，应当履行对老年人经济供养、生活照料、精神慰藉等义务。
同一记录办理事项核对
-/
def check_2fd93f15a258_14 : Rule :=
  ⟨"老年人的子女以及其他负有赡养、扶养义务的人员，应当", false, .actFulfill, "对老年人经济供养、生活照料、精神慰藉等义务"⟩
theorem rule_2fd93f15a258_14 (e : Evidence) :
    review check_2fd93f15a258_14 e = .matched ↔ backed check_2fd93f15a258_14 e :=
  matched_iff check_2fd93f15a258_14 e
example : tests check_2fd93f15a258_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第十三条（节选）　对已经列入保护名录的革命遗址遗迹，市、县（市、区）人民政府应当划定保护范围、设置保护标志并予以公示，
同一记录办理事项核对
-/
def check_4b8fcd4debff_13 : Rule :=
  ⟨"对已经列入保护名录的革命遗址遗迹，市、县（市、区）人民政府应当", false, .actDemarcate, "保护范围、设置保护标志并予以公示"⟩
theorem rule_4b8fcd4debff_13 (e : Evidence) :
    review check_4b8fcd4debff_13 e = .matched ↔ backed check_4b8fcd4debff_13 e :=
  matched_iff check_4b8fcd4debff_13 e
example : tests check_4b8fcd4debff_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
