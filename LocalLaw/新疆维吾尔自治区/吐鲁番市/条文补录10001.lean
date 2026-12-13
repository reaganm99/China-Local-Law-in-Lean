import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第八条（节选）　国家公职人员、教育工作者、社会公众人物应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_830dcdfbbb1d_8 : Rule :=
  ⟨"国家公职人员、教育工作者、社会公众人物应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_830dcdfbbb1d_8 (e : Evidence) :
    (review check_830dcdfbbb1d_8 e = .matched ↔
      e.scope check_830dcdfbbb1d_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_830dcdfbbb1d_8.conduct = .yes ∧ e.qualification check_830dcdfbbb1d_8.aspect check_830dcdfbbb1d_8.conduct = .yes) ∧
    (review check_830dcdfbbb1d_8 e = .wrongQualification ↔
      e.scope check_830dcdfbbb1d_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_830dcdfbbb1d_8.conduct = .yes ∧ e.qualification check_830dcdfbbb1d_8.aspect check_830dcdfbbb1d_8.conduct = .no) :=
  outcomes check_830dcdfbbb1d_8 e
example : tests check_830dcdfbbb1d_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
