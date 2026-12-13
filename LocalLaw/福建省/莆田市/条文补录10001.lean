import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十七条（节选）　中小学校、幼儿园闲置校舍由教育主管部门按照布局专项规划合理调整和配置，盘活资产的资金应当用于教育事业。
义务限定核对·用途限定
-/
def check_cd641ea89486_27 : Rule :=
  ⟨"中小学校、幼儿园闲置校舍由教育主管部门按照布局专项规划合理调整和配置，盘活资产的资金应当", .purpose, "用于教育事业"⟩
theorem rule_cd641ea89486_27 (e : Evidence) :
    (review check_cd641ea89486_27 e = .matched ↔
      e.scope check_cd641ea89486_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_cd641ea89486_27.conduct = .yes ∧ e.qualification check_cd641ea89486_27.aspect check_cd641ea89486_27.conduct = .yes) ∧
    (review check_cd641ea89486_27 e = .wrongQualification ↔
      e.scope check_cd641ea89486_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_cd641ea89486_27.conduct = .yes ∧ e.qualification check_cd641ea89486_27.aspect check_cd641ea89486_27.conduct = .no) :=
  outcomes check_cd641ea89486_27 e
example : tests check_cd641ea89486_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
