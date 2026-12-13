import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第十三条（节选）　建设单位被撤销或者注销的，工程档案应当向上级主管部门或者市城市建设档案管理机构移交。
义务限定核对·接收方
-/
def check_55060b2510ec_13 : Rule :=
  ⟨"建设单位被撤销或者注销的，工程档案应当", .recipient, "向上级主管部门或者市城市建设档案管理机构移交"⟩
theorem rule_55060b2510ec_13 (e : Evidence) :
    (review check_55060b2510ec_13 e = .matched ↔
      e.scope check_55060b2510ec_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_55060b2510ec_13.conduct = .yes ∧ e.qualification check_55060b2510ec_13.aspect check_55060b2510ec_13.conduct = .yes) ∧
    (review check_55060b2510ec_13 e = .wrongQualification ↔
      e.scope check_55060b2510ec_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_55060b2510ec_13.conduct = .yes ∧ e.qualification check_55060b2510ec_13.aspect check_55060b2510ec_13.conduct = .no) :=
  outcomes check_55060b2510ec_13 e
example : tests check_55060b2510ec_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第三条（节选）　城市绿化应当坚持以人为本、生态优先、科学规划、因地制宜、建管并重、共建共享的原则。
义务限定核对·原则要求
-/
def check_108a9d5d5014_3 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持以人为本、生态优先、科学规划、因地制宜、建管并重、共建共享的原则"⟩
theorem rule_108a9d5d5014_3 (e : Evidence) :
    (review check_108a9d5d5014_3 e = .matched ↔
      e.scope check_108a9d5d5014_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_108a9d5d5014_3.conduct = .yes ∧ e.qualification check_108a9d5d5014_3.aspect check_108a9d5d5014_3.conduct = .yes) ∧
    (review check_108a9d5d5014_3 e = .wrongQualification ↔
      e.scope check_108a9d5d5014_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_108a9d5d5014_3.conduct = .yes ∧ e.qualification check_108a9d5d5014_3.aspect check_108a9d5d5014_3.conduct = .no) :=
  outcomes check_108a9d5d5014_3 e
example : tests check_108a9d5d5014_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
