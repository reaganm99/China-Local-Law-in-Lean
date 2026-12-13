import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十一条（节选）　对未成年人负有照护、教育、培训、监护救助职责的婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构、研学机构等应当参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
义务限定核对·依据或标准
-/
def check_061993441a02_31 : Rule :=
  ⟨"对未成年人负有照护、教育、培训、监护救助职责的婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构、研学机构等应当", .basis, "参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作"⟩
theorem rule_061993441a02_31 (e : Evidence) :
    (review check_061993441a02_31 e = .matched ↔
      e.scope check_061993441a02_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_061993441a02_31.conduct = .yes ∧ e.qualification check_061993441a02_31.aspect check_061993441a02_31.conduct = .yes) ∧
    (review check_061993441a02_31 e = .wrongQualification ↔
      e.scope check_061993441a02_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_061993441a02_31.conduct = .yes ∧ e.qualification check_061993441a02_31.aspect check_061993441a02_31.conduct = .no) :=
  outcomes check_061993441a02_31 e
example : tests check_061993441a02_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
