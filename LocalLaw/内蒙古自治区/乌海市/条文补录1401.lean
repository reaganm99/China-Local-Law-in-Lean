import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第三条（节选）　促进可降解材料产业发展，应当遵循市场主导、政府引导、创新驱动、统筹推进、区域协同、绿色高效的原则，
并列原则核对
-/
def check_e23b1d2ad508_3 : Rule := ⟨.principles, "促进可降解材料产业发展，", "遵循", "市场主导", ["政府引导", "创新驱动", "统筹推进", "区域协同", "绿色高效"]⟩
theorem rule_e23b1d2ad508_3 (e : Evidence) :
    review check_e23b1d2ad508_3 e = .unmet ↔ gap check_e23b1d2ad508_3 e :=
  gap_iff check_e23b1d2ad508_3 e
example : tests check_e23b1d2ad508_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第九条（节选）　公民、法人和其他组织应当遵守城市综合管理相关规定，
规定要求核对
-/
def check_86381279d0c8_9 : Rule := ⟨.provisions, "公民、法人和其他组织", "遵守", "城市综合管理相关规定", []⟩
theorem rule_86381279d0c8_9 (e : Evidence) :
    review check_86381279d0c8_9 e = .unmet ↔ gap check_86381279d0c8_9 e :=
  gap_iff check_86381279d0c8_9 e
example : tests check_86381279d0c8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十七条（节选）　将工业用地土壤环境管理要求纳入相关规划和供地管理，合理确定土地用途，土地开发利用必须符合土壤环境质量要求。
标准规范核对
-/
def check_f521d3dd0251_17 : Rule := ⟨.technical, "将工业用地土壤环境管理要求纳入相关规划和供地管理，合理确定土地用途，土地开发利用", "符合", "土壤环境质量要求", []⟩
theorem rule_f521d3dd0251_17 (e : Evidence) :
    review check_f521d3dd0251_17 e = .unmet ↔ gap check_f521d3dd0251_17 e :=
  gap_iff check_f521d3dd0251_17 e
example : tests check_f521d3dd0251_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十八条（节选）　土壤污染防治应当坚持谁污染、谁治理的原则，
并列原则核对
-/
def check_f521d3dd0251_18 : Rule := ⟨.principles, "土壤污染防治", "坚持", "谁污染", ["谁治理"]⟩
theorem rule_f521d3dd0251_18 (e : Evidence) :
    review check_f521d3dd0251_18 e = .unmet ↔ gap check_f521d3dd0251_18 e :=
  gap_iff check_f521d3dd0251_18 e
example : tests check_f521d3dd0251_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
