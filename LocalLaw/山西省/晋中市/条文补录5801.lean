import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十条（节选）　新建、改建、扩建道路，住房和城乡建设、交通运输等主管部门应当在初步设计阶段书面告知供热主管部门。
书面办理要求核对
-/
def check_68e3f826fcbd_10 : Rule :=
  ⟨"新建、改建、扩建道路，住房和城乡建设、交通运输等主管部门应当在初步设计阶段", false, .inform, "供热主管部门", false⟩
theorem rule_68e3f826fcbd_10 (e : Evidence) :
    review check_68e3f826fcbd_10 e = .met ↔ complete check_68e3f826fcbd_10 e :=
  review_iff check_68e3f826fcbd_10 e
example : tests check_68e3f826fcbd_10 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
