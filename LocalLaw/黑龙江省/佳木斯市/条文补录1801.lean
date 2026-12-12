import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第七条（节选）　机动车停车设施应当按照建筑配建停车为主、公共停车为辅、路内停车为补充的原则，实行分区设置、差别供给，
依明示要求办理
-/
def check_8f469c6285a3_7 : Rule := ⟨"机动车停车设施", .instruction, "按照建筑配建停车为主、公共停车为辅、路内停车为补充的原则", "实行分区设置、差别供给"⟩
theorem rule_8f469c6285a3_7 (e : Evidence) :
    review check_8f469c6285a3_7 e = .missing ↔ gap check_8f469c6285a3_7 e :=
  gap_iff check_8f469c6285a3_7 e
example : tests check_8f469c6285a3_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十六条（节选）　经营性公共停车场经营者应当依照相关法律法规，保障公共停车场规范经营。
依明示要求办理
-/
def check_8f469c6285a3_26 : Rule := ⟨"经营性公共停车场经营者", .instruction, "依照相关法律法规", "保障公共停车场规范经营"⟩
theorem rule_8f469c6285a3_26 (e : Evidence) :
    review check_8f469c6285a3_26 e = .missing ↔ gap check_8f469c6285a3_26 e :=
  gap_iff check_8f469c6285a3_26 e
example : tests check_8f469c6285a3_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十一条（节选）　县（市、区）人民政府文化行政主管部门应当根据普查、调查结果，提出红色文化资源保护名录建议名单，
根据实际情况办理
-/
def check_1215724c5a0a_11 : Rule := ⟨"县（市、区）人民政府文化行政主管部门", .circumstance, "根据普查、调查结果", "提出红色文化资源保护名录建议名单"⟩
theorem rule_1215724c5a0a_11 (e : Evidence) :
    review check_1215724c5a0a_11 e = .missing ↔ gap check_1215724c5a0a_11 e :=
  gap_iff check_1215724c5a0a_11 e
example : tests check_1215724c5a0a_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
