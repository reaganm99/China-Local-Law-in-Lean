import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第六条（节选）　石化产业基地拓展区以及柘汪临港产业区化工园区应当围绕石化产业基地确定发展定位，发展特色石化产业，承接石化产业基地相关产业转移，实现区域协同发展。
义务限定核对·所涉对象
-/
def check_b1fcfe8310a3_6 : Rule :=
  ⟨"石化产业基地拓展区以及柘汪临港产业区化工园区应当", .target, "围绕石化产业基地确定发展定位，发展特色石化产业，承接石化产业基地相关产业转移，实现区域协同发展"⟩
theorem rule_b1fcfe8310a3_6 (e : Evidence) :
    (review check_b1fcfe8310a3_6 e = .matched ↔
      e.scope check_b1fcfe8310a3_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1fcfe8310a3_6.conduct = .yes ∧ e.qualification check_b1fcfe8310a3_6.aspect check_b1fcfe8310a3_6.conduct = .yes) ∧
    (review check_b1fcfe8310a3_6 e = .wrongQualification ↔
      e.scope check_b1fcfe8310a3_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1fcfe8310a3_6.conduct = .yes ∧ e.qualification check_b1fcfe8310a3_6.aspect check_b1fcfe8310a3_6.conduct = .no) :=
  outcomes check_b1fcfe8310a3_6 e
example : tests check_b1fcfe8310a3_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
