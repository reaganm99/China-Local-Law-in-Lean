import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十八条（节选）　对不需要作出决议、决定的重大事项，有关专门委员会或者人大常委会工作机构应当在闭会后十五日内汇总整理人大常委会会议审议提出的意见、建议，经人大常委会主任会议决定交有关国家机关研究处理。
义务限定核对·时间地点或场合
-/
def check_0944aa481ec4_18 : Rule :=
  ⟨"对不需要作出决议、决定的重大事项，有关专门委员会或者人大常委会工作机构应当", .occasion, "在闭会后十五日内汇总整理人大常委会会议审议提出的意见、建议，经人大常委会主任会议决定交有关国家机关研究处理"⟩
theorem rule_0944aa481ec4_18 (e : Evidence) :
    (review check_0944aa481ec4_18 e = .matched ↔
      e.scope check_0944aa481ec4_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_0944aa481ec4_18.conduct = .yes ∧ e.qualification check_0944aa481ec4_18.aspect check_0944aa481ec4_18.conduct = .yes) ∧
    (review check_0944aa481ec4_18 e = .wrongQualification ↔
      e.scope check_0944aa481ec4_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_0944aa481ec4_18.conduct = .yes ∧ e.qualification check_0944aa481ec4_18.aspect check_0944aa481ec4_18.conduct = .no) :=
  outcomes check_0944aa481ec4_18 e
example : tests check_0944aa481ec4_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
