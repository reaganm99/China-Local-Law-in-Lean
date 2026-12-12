import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在表决前应当报请省人民代表大会常务委员会法制工作委员会指导。
报告报送要求
-/
def check_97552dd6ac9a_45 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在表决前", none, "", none, .report, "报请", "省人民代表大会常务委员会法制工作委员会指导"⟩
theorem rule_97552dd6ac9a_45 (e : Evidence) :
    review check_97552dd6ac9a_45 e = .missing ↔ gap check_97552dd6ac9a_45 e :=
  gap_iff check_97552dd6ac9a_45 e
example : tests check_97552dd6ac9a_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十八条（节选）　负有扬尘污染防治监督管理职责的部门，应当依法公开扬尘污染防治信息，
公示公开要求
-/
def check_9cc4ad6b4b80_28 : Rule := ⟨"负有扬尘污染防治监督管理职责的部门，", some "依法", "", none, .publish, "公开", "扬尘污染防治信息"⟩
theorem rule_9cc4ad6b4b80_28 (e : Evidence) :
    review check_9cc4ad6b4b80_28 e = .missing ↔ gap check_9cc4ad6b4b80_28 e :=
  gap_iff check_9cc4ad6b4b80_28 e
example : tests check_9cc4ad6b4b80_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
