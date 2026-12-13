import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十七条（节选）　购房人退房的，房地产开发企业应当在购房人提出退房之日起三十日内，将购房人已付房价款退还给购房人，同时支付已付房价款利息。
义务限定核对·时间地点或场合
-/
def check_9e9379235293_27 : Rule :=
  ⟨"购房人退房的，房地产开发企业应当", .occasion, "在购房人提出退房之日起三十日内，将购房人已付房价款退还给购房人，同时支付已付房价款利息"⟩
theorem rule_9e9379235293_27 (e : Evidence) :
    (review check_9e9379235293_27 e = .matched ↔
      e.scope check_9e9379235293_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e9379235293_27.conduct = .yes ∧ e.qualification check_9e9379235293_27.aspect check_9e9379235293_27.conduct = .yes) ∧
    (review check_9e9379235293_27 e = .wrongQualification ↔
      e.scope check_9e9379235293_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e9379235293_27.conduct = .yes ∧ e.qualification check_9e9379235293_27.aspect check_9e9379235293_27.conduct = .no) :=
  outcomes check_9e9379235293_27 e
example : tests check_9e9379235293_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
