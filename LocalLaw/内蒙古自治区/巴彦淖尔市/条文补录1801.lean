import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四十五条（节选）　市、旗县区人民政府应当根据流域生态保护需要，依法科学划定和调整畜禽养殖禁养区，
根据实际情况办理
-/
def check_48e279dddc45_45 : Rule := ⟨"市、旗县区人民政府", .circumstance, "根据流域生态保护需要", "依法科学划定和调整畜禽养殖禁养区"⟩
theorem rule_48e279dddc45_45 (e : Evidence) :
    review check_48e279dddc45_45 e = .missing ↔ gap check_48e279dddc45_45 e :=
  gap_iff check_48e279dddc45_45 e
example : tests check_48e279dddc45_45 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四十九条（节选）　市、旗县区人民政府应当按照河湖保护和流域生态保护治理规划要求，依法划定流域河湖管理范围，
依明示要求办理
-/
def check_48e279dddc45_49 : Rule := ⟨"市、旗县区人民政府", .instruction, "按照河湖保护和流域生态保护治理规划要求", "依法划定流域河湖管理范围"⟩
theorem rule_48e279dddc45_49 (e : Evidence) :
    review check_48e279dddc45_49 e = .missing ↔ gap check_48e279dddc45_49 e :=
  gap_iff check_48e279dddc45_49 e
example : tests check_48e279dddc45_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第六条（节选）　市、旗县区人民政府应当按照有关规定，促进出租汽车客运与其他客运方式协调发展。
依明示要求办理
-/
def check_b15b544c0e05_6 : Rule := ⟨"市、旗县区人民政府", .instruction, "按照有关规定", "促进出租汽车客运与其他客运方式协调发展"⟩
theorem rule_b15b544c0e05_6 (e : Evidence) :
    review check_b15b544c0e05_6 e = .missing ↔ gap check_b15b544c0e05_6 e :=
  gap_iff check_b15b544c0e05_6 e
example : tests check_b15b544c0e05_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第三十条（节选）　原许可机关应当依据相关条件和服务质量信誉考核结果，作出是否准予延续经营的决定。
根据实际情况办理
-/
def check_b15b544c0e05_30 : Rule := ⟨"原许可机关", .circumstance, "依据相关条件和服务质量信誉考核结果", "作出是否准予延续经营的决定"⟩
theorem rule_b15b544c0e05_30 (e : Evidence) :
    review check_b15b544c0e05_30 e = .missing ↔ gap check_b15b544c0e05_30 e :=
  gap_iff check_b15b544c0e05_30 e
example : tests check_b15b544c0e05_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
