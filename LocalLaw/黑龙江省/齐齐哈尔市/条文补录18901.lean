import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十四条（节选）　常务委员会会议推进会议文件资料电子化，运用现代信息技术为常务委员会组成人员和列席人员履职提供便利和服务。
专门事项的工作原则与地方行动
-/
def check_1d64eb3027bf_14 : Rule :=
  ⟨"常务委员会会议", ["推进"], "会议文件资料电子化，运用现代信息技术为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_1d64eb3027bf_14 (e : Evidence) (f : String → Fact) :
    ((review check_1d64eb3027bf_14 e).1 = .recorded ↔
      check_1d64eb3027bf_14.verbs ≠ [] ∧ e.scope check_1d64eb3027bf_14.context = .yes ∧
      e.sameSubject check_1d64eb3027bf_14.subject = .yes ∧
      ∀ v ∈ check_1d64eb3027bf_14.verbs, e.measure v check_1d64eb3027bf_14.subject = .yes) ∧
    review check_1d64eb3027bf_14 {e with outcome := f} = ((review check_1d64eb3027bf_14 e).1, f check_1d64eb3027bf_14.subject) :=
  ⟨recorded_iff check_1d64eb3027bf_14 e, outcome_independent check_1d64eb3027bf_14 e f⟩
example : tests check_1d64eb3027bf_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
