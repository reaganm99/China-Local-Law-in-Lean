import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十条（节选）　天山天池风景名胜区应当根据风景名胜资源、功能定位和利用强度，实行分区管理。
义务限定核对·依据或标准
-/
def check_0ca042374963_10 : Rule :=
  ⟨"天山天池风景名胜区应当", .basis, "根据风景名胜资源、功能定位和利用强度，实行分区管理"⟩
theorem rule_0ca042374963_10 (e : Evidence) :
    (review check_0ca042374963_10 e = .matched ↔
      e.scope check_0ca042374963_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ca042374963_10.conduct = .yes ∧ e.qualification check_0ca042374963_10.aspect check_0ca042374963_10.conduct = .yes) ∧
    (review check_0ca042374963_10 e = .wrongQualification ↔
      e.scope check_0ca042374963_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ca042374963_10.conduct = .yes ∧ e.qualification check_0ca042374963_10.aspect check_0ca042374963_10.conduct = .no) :=
  outcomes check_0ca042374963_10 e
example : tests check_0ca042374963_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
