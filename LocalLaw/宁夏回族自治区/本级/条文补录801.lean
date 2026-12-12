import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第五条（节选）　县级以上人民政府有关部门在各自职责范围内做好先行区建设相关工作。
职责分工事项
-/
def check_14ccc0c73646_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好先行区建设相关工作"⟩
theorem rule_14ccc0c73646_5 (x : Record) :
    assess check_14ccc0c73646_5 x = .missing ↔
      x.inScope check_14ccc0c73646_5.office check_14ccc0c73646_5.matter = .yes ∧
      allocation check_14ccc0c73646_5 x = .yes ∧ x.performed check_14ccc0c73646_5.office check_14ccc0c73646_5.matter = .no :=
  missing_iff _ _
example : tests check_14ccc0c73646_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
