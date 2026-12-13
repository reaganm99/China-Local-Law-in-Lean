import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二十二条（节选）　在生产、科研等过程中发现古茶籽化石应当及时上报县级以上人民政府主管部门，化石归国家所有。
义务限定核对·时机与频次
-/
def check_6ef9ae6f3ce0_22 : Rule :=
  ⟨"在生产、科研等过程中发现古茶籽化石应当", .timing, "及时上报县级以上人民政府主管部门，化石归国家所有"⟩
theorem rule_6ef9ae6f3ce0_22 (e : Evidence) :
    (review check_6ef9ae6f3ce0_22 e = .matched ↔
      e.scope check_6ef9ae6f3ce0_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ef9ae6f3ce0_22.conduct = .yes ∧ e.qualification check_6ef9ae6f3ce0_22.aspect check_6ef9ae6f3ce0_22.conduct = .yes) ∧
    (review check_6ef9ae6f3ce0_22 e = .wrongQualification ↔
      e.scope check_6ef9ae6f3ce0_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ef9ae6f3ce0_22.conduct = .yes ∧ e.qualification check_6ef9ae6f3ce0_22.aspect check_6ef9ae6f3ce0_22.conduct = .no) :=
  outcomes check_6ef9ae6f3ce0_22 e
example : tests check_6ef9ae6f3ce0_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
