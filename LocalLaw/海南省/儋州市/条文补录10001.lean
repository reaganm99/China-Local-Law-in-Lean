import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十四条（节选）　法制委员会对重要的不同意见应当在审议结果报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_739ad2d3b121_24 : Rule :=
  ⟨"法制委员会对重要的不同意见应当", .occasion, "在审议结果报告中予以说明"⟩
theorem rule_739ad2d3b121_24 (e : Evidence) :
    (review check_739ad2d3b121_24 e = .matched ↔
      e.scope check_739ad2d3b121_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_739ad2d3b121_24.conduct = .yes ∧ e.qualification check_739ad2d3b121_24.aspect check_739ad2d3b121_24.conduct = .yes) ∧
    (review check_739ad2d3b121_24 e = .wrongQualification ↔
      e.scope check_739ad2d3b121_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_739ad2d3b121_24.conduct = .yes ∧ e.qualification check_739ad2d3b121_24.aspect check_739ad2d3b121_24.conduct = .no) :=
  outcomes check_739ad2d3b121_24 e
example : tests check_739ad2d3b121_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
