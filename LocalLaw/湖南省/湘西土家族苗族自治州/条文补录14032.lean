import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十一条（节选）　公共设施建设应当符合保护规划的要求，
规划方案核对
-/
def check_b671976286e9_11 : Rule := ⟨.planning, "公共设施建设", "符合", "保护规划的要求", []⟩
theorem rule_b671976286e9_11 (e : Evidence) :
    review check_b671976286e9_11 e = .unmet ↔ gap check_b671976286e9_11 e :=
  gap_iff check_b671976286e9_11 e
example : tests check_b671976286e9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
