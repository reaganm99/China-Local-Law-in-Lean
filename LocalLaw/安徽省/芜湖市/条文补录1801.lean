import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_abaac634bcf3_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_abaac634bcf3_11 (e : Evidence) :
    review check_abaac634bcf3_11 e = .missing ↔ gap check_abaac634bcf3_11 e :=
  gap_iff check_abaac634bcf3_11 e
example : tests check_abaac634bcf3_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第六条（节选）　市、县（市）区人民政府应当按照长三角区域一体化发展有关规划的要求，落实长三角法治营商环境建设区域协同机制和等高对接机制，
依明示要求办理
-/
def check_8ab36ce845a7_6 : Rule := ⟨"市、县（市）区人民政府", .instruction, "按照长三角区域一体化发展有关规划的要求", "落实长三角法治营商环境建设区域协同机制和等高对接机制"⟩
theorem rule_8ab36ce845a7_6 (e : Evidence) :
    review check_8ab36ce845a7_6 e = .missing ↔ gap check_8ab36ce845a7_6 e :=
  gap_iff check_8ab36ce845a7_6 e
example : tests check_8ab36ce845a7_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十五条（节选）　市、县（市）区人民政府及有关部门应当按照构建亲清新型政商关系的要求，建立畅通有效的政企沟通机制和常态高效的市场主体意见征集机制，
依明示要求办理
-/
def check_8ab36ce845a7_25 : Rule := ⟨"市、县（市）区人民政府及有关部门", .instruction, "按照构建亲清新型政商关系的要求", "建立畅通有效的政企沟通机制和常态高效的市场主体意见征集机制"⟩
theorem rule_8ab36ce845a7_25 (e : Evidence) :
    review check_8ab36ce845a7_25 e = .missing ↔ gap check_8ab36ce845a7_25 e :=
  gap_iff check_8ab36ce845a7_25 e
example : tests check_8ab36ce845a7_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
