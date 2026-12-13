import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十九条（节选）　年度立法计划应当于每年1月31日前报送省人民代表大会常务委员会法制工作机构。
义务限定核对·时间地点或场合
-/
def check_d1e809aaf680_19 : Rule :=
  ⟨"年度立法计划应当", .occasion, "于每年1月31日前报送省人民代表大会常务委员会法制工作机构"⟩
theorem rule_d1e809aaf680_19 (e : Evidence) :
    (review check_d1e809aaf680_19 e = .matched ↔
      e.scope check_d1e809aaf680_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d1e809aaf680_19.conduct = .yes ∧ e.qualification check_d1e809aaf680_19.aspect check_d1e809aaf680_19.conduct = .yes) ∧
    (review check_d1e809aaf680_19 e = .wrongQualification ↔
      e.scope check_d1e809aaf680_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d1e809aaf680_19.conduct = .yes ∧ e.qualification check_d1e809aaf680_19.aspect check_d1e809aaf680_19.conduct = .no) :=
  outcomes check_d1e809aaf680_19 e
example : tests check_d1e809aaf680_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十七条（节选）　提请常务委员会会议审议的议案，提案人应当在会议召开十五日前向常务委员会提交议案文本、说明和其他有关材料。
义务限定核对·时间地点或场合
-/
def check_b1cd00625b3f_17 : Rule :=
  ⟨"提请常务委员会会议审议的议案，提案人应当", .occasion, "在会议召开十五日前向常务委员会提交议案文本、说明和其他有关材料"⟩
theorem rule_b1cd00625b3f_17 (e : Evidence) :
    (review check_b1cd00625b3f_17 e = .matched ↔
      e.scope check_b1cd00625b3f_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1cd00625b3f_17.conduct = .yes ∧ e.qualification check_b1cd00625b3f_17.aspect check_b1cd00625b3f_17.conduct = .yes) ∧
    (review check_b1cd00625b3f_17 e = .wrongQualification ↔
      e.scope check_b1cd00625b3f_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1cd00625b3f_17.conduct = .yes ∧ e.qualification check_b1cd00625b3f_17.aspect check_b1cd00625b3f_17.conduct = .no) :=
  outcomes check_b1cd00625b3f_17 e
example : tests check_b1cd00625b3f_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
