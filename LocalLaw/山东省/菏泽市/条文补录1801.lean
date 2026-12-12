import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四条（节选）　供水、供电等专业经营单位应当按照各自职责，做好相关供热服务工作。
依明示要求办理
-/
def check_bc7809cddabc_4 : Rule := ⟨"供水、供电等专业经营单位", .instruction, "按照各自职责", "做好相关供热服务工作"⟩
theorem rule_bc7809cddabc_4 (e : Evidence) :
    review check_bc7809cddabc_4 e = .missing ↔ gap check_bc7809cddabc_4 e :=
  gap_iff check_bc7809cddabc_4 e
example : tests check_bc7809cddabc_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十四条（节选）　排放有毒有害污染物和持久性有机污染物的排污单位，应当按照国家规定，采取有利于减少污染物排放的技术方法和工艺，
依明示要求办理
-/
def check_27cc98f88101_34 : Rule := ⟨"排放有毒有害污染物和持久性有机污染物的排污单位，", .instruction, "按照国家规定", "采取有利于减少污染物排放的技术方法和工艺"⟩
theorem rule_27cc98f88101_34 (e : Evidence) :
    review check_27cc98f88101_34 e = .missing ↔ gap check_27cc98f88101_34 e :=
  gap_iff check_27cc98f88101_34 e
example : tests check_27cc98f88101_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十七条（节选）　市、县（区）、镇（乡）人民政府及其有关部门应当按照有关规定，采取控源截污、内源治理、垃圾清理、清淤疏浚、生态修复、活水保质等措施，
依明示要求办理
-/
def check_0556c9396557_27 : Rule := ⟨"市、县（区）、镇（乡）人民政府及其有关部门", .instruction, "按照有关规定", "采取控源截污、内源治理、垃圾清理、清淤疏浚、生态修复、活水保质等措施"⟩
theorem rule_0556c9396557_27 (e : Evidence) :
    review check_0556c9396557_27 e = .missing ↔ gap check_0556c9396557_27 e :=
  gap_iff check_0556c9396557_27 e
example : tests check_0556c9396557_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
