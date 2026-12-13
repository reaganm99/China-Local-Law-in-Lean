import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第五条（节选）　城市绿化应当坚持政府主导、社会参与，以人为本、生态优先，因地制宜、科学规划，共建共享、建管并重的原则。
义务限定核对·原则要求
-/
def check_669c880f94e6_5 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持政府主导、社会参与，以人为本、生态优先，因地制宜、科学规划，共建共享、建管并重的原则"⟩
theorem rule_669c880f94e6_5 (e : Evidence) :
    (review check_669c880f94e6_5 e = .matched ↔
      e.scope check_669c880f94e6_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_669c880f94e6_5.conduct = .yes ∧ e.qualification check_669c880f94e6_5.aspect check_669c880f94e6_5.conduct = .yes) ∧
    (review check_669c880f94e6_5 e = .wrongQualification ↔
      e.scope check_669c880f94e6_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_669c880f94e6_5.conduct = .yes ∧ e.qualification check_669c880f94e6_5.aspect check_669c880f94e6_5.conduct = .no) :=
  outcomes check_669c880f94e6_5 e
example : tests check_669c880f94e6_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第二十二条（节选）　物业管理用房应当由建设单位按照规定配置，其产权属于业主共有。
义务限定核对·实施方
-/
def check_4a578a5cf8b0_22 : Rule :=
  ⟨"物业管理用房应当", .executor, "由建设单位按照规定配置，其产权属于业主共有"⟩
theorem rule_4a578a5cf8b0_22 (e : Evidence) :
    (review check_4a578a5cf8b0_22 e = .matched ↔
      e.scope check_4a578a5cf8b0_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a578a5cf8b0_22.conduct = .yes ∧ e.qualification check_4a578a5cf8b0_22.aspect check_4a578a5cf8b0_22.conduct = .yes) ∧
    (review check_4a578a5cf8b0_22 e = .wrongQualification ↔
      e.scope check_4a578a5cf8b0_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a578a5cf8b0_22.conduct = .yes ∧ e.qualification check_4a578a5cf8b0_22.aspect check_4a578a5cf8b0_22.conduct = .no) :=
  outcomes check_4a578a5cf8b0_22 e
example : tests check_4a578a5cf8b0_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
