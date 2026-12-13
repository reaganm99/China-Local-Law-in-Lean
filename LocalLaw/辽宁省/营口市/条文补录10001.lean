import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十一条（节选）　运输煤炭、垃圾、渣土、砂石、土方、矿粉、灰浆等散装、流体物料的车辆应当采取密闭措施，按照国家有关规定安装和使用卫星定位装置，并按照规定的时间、路线行驶，防止物料扬撒、泄露，造成扬尘污染。
义务限定核对·行为方式
-/
def check_326ad5b7b7fa_41 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、矿粉、灰浆等散装、流体物料的车辆应当", .means, "采取密闭措施，按照国家有关规定安装和使用卫星定位装置，并按照规定的时间、路线行驶，防止物料扬撒、泄露，造成扬尘污染"⟩
theorem rule_326ad5b7b7fa_41 (e : Evidence) :
    (review check_326ad5b7b7fa_41 e = .matched ↔
      e.scope check_326ad5b7b7fa_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_326ad5b7b7fa_41.conduct = .yes ∧ e.qualification check_326ad5b7b7fa_41.aspect check_326ad5b7b7fa_41.conduct = .yes) ∧
    (review check_326ad5b7b7fa_41 e = .wrongQualification ↔
      e.scope check_326ad5b7b7fa_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_326ad5b7b7fa_41.conduct = .yes ∧ e.qualification check_326ad5b7b7fa_41.aspect check_326ad5b7b7fa_41.conduct = .no) :=
  outcomes check_326ad5b7b7fa_41 e
example : tests check_326ad5b7b7fa_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第十二条（节选）　业主委员会委员应当由物业管理区域内具有完全民事行为能力、遵守法律法规、热心公益、责任心强、具有一定组织能力的自然人业主或者单位业主授权的自然人代表担任。
义务限定核对·实施方
-/
def check_c3e7ee6c0924_12 : Rule :=
  ⟨"业主委员会委员应当", .executor, "由物业管理区域内具有完全民事行为能力、遵守法律法规、热心公益、责任心强、具有一定组织能力的自然人业主或者单位业主授权的自然人代表担任"⟩
theorem rule_c3e7ee6c0924_12 (e : Evidence) :
    (review check_c3e7ee6c0924_12 e = .matched ↔
      e.scope check_c3e7ee6c0924_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3e7ee6c0924_12.conduct = .yes ∧ e.qualification check_c3e7ee6c0924_12.aspect check_c3e7ee6c0924_12.conduct = .yes) ∧
    (review check_c3e7ee6c0924_12 e = .wrongQualification ↔
      e.scope check_c3e7ee6c0924_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3e7ee6c0924_12.conduct = .yes ∧ e.qualification check_c3e7ee6c0924_12.aspect check_c3e7ee6c0924_12.conduct = .no) :=
  outcomes check_c3e7ee6c0924_12 e
example : tests check_c3e7ee6c0924_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
