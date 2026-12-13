import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十六条（节选）　法制委员会根据常务委员会组成人员、有关专门委员会、常务委员会有关工作机构和各方面提出的意见，对法规案进行统一审议，提出修改情况的汇报或者审议结果报告和法规草案修改稿，对涉及的合法性问题和重要的不同意见应当在汇报或者审议结果报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_098a6b3f1848_36 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员、有关专门委员会、常务委员会有关工作机构和各方面提出的意见，对法规案进行统一审议，提出修改情况的汇报或者审议结果报告和法规草案修改稿，对涉及的合法性问题和重要的不同意见应当", .occasion, "在汇报或者审议结果报告中予以说明"⟩
theorem rule_098a6b3f1848_36 (e : Evidence) :
    (review check_098a6b3f1848_36 e = .matched ↔
      e.scope check_098a6b3f1848_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_098a6b3f1848_36.conduct = .yes ∧ e.qualification check_098a6b3f1848_36.aspect check_098a6b3f1848_36.conduct = .yes) ∧
    (review check_098a6b3f1848_36 e = .wrongQualification ↔
      e.scope check_098a6b3f1848_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_098a6b3f1848_36.conduct = .yes ∧ e.qualification check_098a6b3f1848_36.aspect check_098a6b3f1848_36.conduct = .no) :=
  outcomes check_098a6b3f1848_36 e
example : tests check_098a6b3f1848_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
