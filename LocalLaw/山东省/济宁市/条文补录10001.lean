import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第四条（节选）　城市绿化应当坚持以人为本、生态优先、因地制宜、统筹规划、配套建设、植护并重、突出特色的原则。
义务限定核对·原则要求
-/
def check_ff61b9dc1ac9_4 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持以人为本、生态优先、因地制宜、统筹规划、配套建设、植护并重、突出特色的原则"⟩
theorem rule_ff61b9dc1ac9_4 (e : Evidence) :
    (review check_ff61b9dc1ac9_4 e = .matched ↔
      e.scope check_ff61b9dc1ac9_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff61b9dc1ac9_4.conduct = .yes ∧ e.qualification check_ff61b9dc1ac9_4.aspect check_ff61b9dc1ac9_4.conduct = .yes) ∧
    (review check_ff61b9dc1ac9_4 e = .wrongQualification ↔
      e.scope check_ff61b9dc1ac9_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff61b9dc1ac9_4.conduct = .yes ∧ e.qualification check_ff61b9dc1ac9_4.aspect check_ff61b9dc1ac9_4.conduct = .no) :=
  outcomes check_ff61b9dc1ac9_4 e
example : tests check_ff61b9dc1ac9_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十二条（节选）　工程建设单位和参与建设的项目负责人应当在工程设计使用年限内对工程质量承担相应责任。
义务限定核对·时间地点或场合
-/
def check_ff61b9dc1ac9_22 : Rule :=
  ⟨"工程建设单位和参与建设的项目负责人应当", .occasion, "在工程设计使用年限内对工程质量承担相应责任"⟩
theorem rule_ff61b9dc1ac9_22 (e : Evidence) :
    (review check_ff61b9dc1ac9_22 e = .matched ↔
      e.scope check_ff61b9dc1ac9_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff61b9dc1ac9_22.conduct = .yes ∧ e.qualification check_ff61b9dc1ac9_22.aspect check_ff61b9dc1ac9_22.conduct = .yes) ∧
    (review check_ff61b9dc1ac9_22 e = .wrongQualification ↔
      e.scope check_ff61b9dc1ac9_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff61b9dc1ac9_22.conduct = .yes ∧ e.qualification check_ff61b9dc1ac9_22.aspect check_ff61b9dc1ac9_22.conduct = .no) :=
  outcomes check_ff61b9dc1ac9_22 e
example : tests check_ff61b9dc1ac9_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
