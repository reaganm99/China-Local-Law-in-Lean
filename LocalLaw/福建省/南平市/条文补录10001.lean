import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第二十一条（节选）　历史城区的建筑应当采用或者借鉴传统色彩、材质及样式，保持传统风貌。
义务限定核对·行为方式
-/
def check_9db674fea313_21 : Rule :=
  ⟨"历史城区的建筑应当", .means, "采用或者借鉴传统色彩、材质及样式，保持传统风貌"⟩
theorem rule_9db674fea313_21 (e : Evidence) :
    (review check_9db674fea313_21 e = .matched ↔
      e.scope check_9db674fea313_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_9db674fea313_21.conduct = .yes ∧ e.qualification check_9db674fea313_21.aspect check_9db674fea313_21.conduct = .yes) ∧
    (review check_9db674fea313_21 e = .wrongQualification ↔
      e.scope check_9db674fea313_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_9db674fea313_21.conduct = .yes ∧ e.qualification check_9db674fea313_21.aspect check_9db674fea313_21.conduct = .no) :=
  outcomes check_9db674fea313_21 e
example : tests check_9db674fea313_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
