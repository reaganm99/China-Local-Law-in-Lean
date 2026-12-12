import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十七条（节选）　城市建成区内河道及河流沿线、道路沿线、建设工地中的裸露地面及其他裸露地面，有关部门应当按照规划制定防治方案，采取绿化、铺装、遮盖等措施防治扬尘污染。
依明示要求办理
-/
def check_65fbfef5b1cd_27 : Rule := ⟨"城市建成区内河道及河流沿线、道路沿线、建设工地中的裸露地面及其他裸露地面，有关部门", .instruction, "按照规划制定防治方案", "采取绿化、铺装、遮盖等措施防治扬尘污染"⟩
theorem rule_65fbfef5b1cd_27 (e : Evidence) :
    review check_65fbfef5b1cd_27 e = .missing ↔ gap check_65fbfef5b1cd_27 e :=
  gap_iff check_65fbfef5b1cd_27 e
example : tests check_65fbfef5b1cd_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三十四条（节选）　加油加气站、储油储气库和油罐车、气罐车等，应当按照有关规定，安装油气回收装置并保持正常使用。
依明示要求办理
-/
def check_65fbfef5b1cd_34 : Rule := ⟨"加油加气站、储油储气库和油罐车、气罐车等，", .instruction, "按照有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_65fbfef5b1cd_34 (e : Evidence) :
    review check_65fbfef5b1cd_34 e = .missing ↔ gap check_65fbfef5b1cd_34 e :=
  gap_iff check_65fbfef5b1cd_34 e
example : tests check_65fbfef5b1cd_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
