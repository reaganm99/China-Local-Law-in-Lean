import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第三条（节选）　地下水资源保护管理应当遵循保护优先、统筹规划、科学利用、厉行节约、防止污染的原则。
并列原则核对
-/
def check_ae5f29ab3957_3 : Rule := ⟨.principles, "地下水资源保护管理", "遵循", "保护优先", ["统筹规划", "科学利用", "厉行节约", "防止污染"]⟩
theorem rule_ae5f29ab3957_3 (e : Evidence) :
    review check_ae5f29ab3957_3 e = .unmet ↔ gap check_ae5f29ab3957_3 e :=
  gap_iff check_ae5f29ab3957_3 e
example : tests check_ae5f29ab3957_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十四条（节选）　公民在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，应当遵守祭扫制度和礼仪规范，
规定要求核对
-/
def check_830dcdfbbb1d_14 : Rule := ⟨.provisions, "公民在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，", "遵守", "祭扫制度和礼仪规范", []⟩
theorem rule_830dcdfbbb1d_14 (e : Evidence) :
    review check_830dcdfbbb1d_14 e = .unmet ↔ gap check_830dcdfbbb1d_14 e :=
  gap_iff check_830dcdfbbb1d_14 e
example : tests check_830dcdfbbb1d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
