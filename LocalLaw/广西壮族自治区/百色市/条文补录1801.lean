import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第三十二条（节选）　市、流域内县（市、区）人民政府应当根据国家、自治区有关右江流域岸线保护与开发利用规划的要求，加强水域岸线管理，
依明示要求办理
-/
def check_61ffad8d2e7d_32 : Rule := ⟨"市、流域内县（市、区）人民政府", .instruction, "根据国家、自治区有关右江流域岸线保护与开发利用规划的要求", "加强水域岸线管理"⟩
theorem rule_61ffad8d2e7d_32 (e : Evidence) :
    review check_61ffad8d2e7d_32 e = .missing ↔ gap check_61ffad8d2e7d_32 e :=
  gap_iff check_61ffad8d2e7d_32 e
example : tests check_61ffad8d2e7d_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十三条（节选）　市、县（市、区）人民政府市场监督管理、农业农村等有关部门应当依据法定职责，加强芒果产业标准的宣传贯彻，
依明示要求办理
-/
def check_ce0ed6dd129c_23 : Rule := ⟨"市、县（市、区）人民政府市场监督管理、农业农村等有关部门", .instruction, "依据法定职责", "加强芒果产业标准的宣传贯彻"⟩
theorem rule_ce0ed6dd129c_23 (e : Evidence) :
    review check_ce0ed6dd129c_23 e = .missing ↔ gap check_ce0ed6dd129c_23 e :=
  gap_iff check_ce0ed6dd129c_23 e
example : tests check_ce0ed6dd129c_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据需要，建设非物质文化遗产集中展示场馆，
根据实际情况办理
-/
def check_7c6bd195432b_14 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据需要", "建设非物质文化遗产集中展示场馆"⟩
theorem rule_7c6bd195432b_14 (e : Evidence) :
    review check_7c6bd195432b_14 e = .missing ↔ gap check_7c6bd195432b_14 e :=
  gap_iff check_7c6bd195432b_14 e
example : tests check_7c6bd195432b_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
