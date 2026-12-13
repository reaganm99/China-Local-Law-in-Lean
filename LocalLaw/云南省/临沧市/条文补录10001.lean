import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第二十八条（节选）　拟列入常务委员会会议议程的地方性法规案，提案人一般应当在常务委员会第一次审议的4个月前提出。
义务限定核对·时间地点或场合
-/
def check_fa6f03e0910b_28 : Rule :=
  ⟨"拟列入常务委员会会议议程的地方性法规案，提案人一般应当", .occasion, "在常务委员会第一次审议的4个月前提出"⟩
theorem rule_fa6f03e0910b_28 (e : Evidence) :
    (review check_fa6f03e0910b_28 e = .matched ↔
      e.scope check_fa6f03e0910b_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_fa6f03e0910b_28.conduct = .yes ∧ e.qualification check_fa6f03e0910b_28.aspect check_fa6f03e0910b_28.conduct = .yes) ∧
    (review check_fa6f03e0910b_28 e = .wrongQualification ↔
      e.scope check_fa6f03e0910b_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_fa6f03e0910b_28.conduct = .yes ∧ e.qualification check_fa6f03e0910b_28.aspect check_fa6f03e0910b_28.conduct = .no) :=
  outcomes check_fa6f03e0910b_28 e
example : tests check_fa6f03e0910b_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十八条（节选）　自然保护区、国家公园、森林公园、城乡建设规划区、风景名胜区内的古茶树保护，适用国家、省有关法律法规，同时应当遵守本条例。
义务限定核对·依据或标准
-/
def check_b9e8f28ef4ae_28 : Rule :=
  ⟨"自然保护区、国家公园、森林公园、城乡建设规划区、风景名胜区内的古茶树保护，适用国家、省有关法律法规，同时应当", .basis, "遵守本条例"⟩
theorem rule_b9e8f28ef4ae_28 (e : Evidence) :
    (review check_b9e8f28ef4ae_28 e = .matched ↔
      e.scope check_b9e8f28ef4ae_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_b9e8f28ef4ae_28.conduct = .yes ∧ e.qualification check_b9e8f28ef4ae_28.aspect check_b9e8f28ef4ae_28.conduct = .yes) ∧
    (review check_b9e8f28ef4ae_28 e = .wrongQualification ↔
      e.scope check_b9e8f28ef4ae_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_b9e8f28ef4ae_28.conduct = .yes ∧ e.qualification check_b9e8f28ef4ae_28.aspect check_b9e8f28ef4ae_28.conduct = .no) :=
  outcomes check_b9e8f28ef4ae_28 e
example : tests check_b9e8f28ef4ae_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
