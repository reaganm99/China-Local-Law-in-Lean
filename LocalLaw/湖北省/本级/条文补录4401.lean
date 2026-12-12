import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第八条（节选）　省人民政府企业负担监督主管部门应当会同省财政、物价部门定期或者不定期对正在实施的涉及企业的行政事业性收费、政府性基金、集资项目及其标准进行清理审查，并将依法保留的项目列出目录，向社会公布；
会同办理义务核对
-/
def check_26ab622a738a_8 : Rule := ⟨"", "省人民政府企业负担监督主管部门", .duty, .joint, "省财政、物价部门", "定期或者不定期对正在实施的涉及企业的行政事业性收费、政府性基金、集资项目及其标准进行清理审查，并将依法保留的项目列出目录，向社会公布"⟩
theorem rule_26ab622a738a_8 (e : Evidence) :
    review check_26ab622a738a_8 e = outcome .duty (e check_26ab622a738a_8).performed ∧
      outcome .duty (e check_26ab622a738a_8).performed ≠ .pending ↔
    corresponds check_26ab622a738a_8 e ∧ outcome .duty (e check_26ab622a738a_8).performed ≠ .pending :=
  review_iff check_26ab622a738a_8 e
example : tests check_26ab622a738a_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十一条（节选）　县级以上档案主管部门应当会同同级国有资产监督管理机构，加强对国有企业档案工作的监督和指导。
会同办理义务核对
-/
def check_068a878dedaa_11 : Rule := ⟨"", "县级以上档案主管部门", .duty, .joint, "同级国有资产监督管理机构", "加强对国有企业档案工作的监督和指导"⟩
theorem rule_068a878dedaa_11 (e : Evidence) :
    review check_068a878dedaa_11 e = outcome .duty (e check_068a878dedaa_11).performed ∧
      outcome .duty (e check_068a878dedaa_11).performed ≠ .pending ↔
    corresponds check_068a878dedaa_11 e ∧ outcome .duty (e check_068a878dedaa_11).performed ≠ .pending :=
  review_iff check_068a878dedaa_11 e
example : tests check_068a878dedaa_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
