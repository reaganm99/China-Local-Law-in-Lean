import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第三十九条（节选）　本条例所称地下水，是指埋藏在地表以下的水体（含地热水、矿泉水）。
本法规术语与完整定义的双向比对
-/
def check_399ec06182be_39 : Rule :=
  ⟨"地下水", "埋藏在地表以下的水体（含地热水、矿泉水）"⟩
theorem rule_399ec06182be_39 (e : Review) :
    assess check_399ec06182be_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_399ec06182be_39.term = .yes ∧
      ((e.description check_399ec06182be_39.meaning = .yes ∧ e.usage check_399ec06182be_39.term = .no) ∨
       (e.description check_399ec06182be_39.meaning = .no ∧ e.usage check_399ec06182be_39.term = .yes)) :=
  conflict_iff check_399ec06182be_39 e
example : tests check_399ec06182be_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四十八条（节选）　本条例所称燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。
本法规术语与完整定义的双向比对
-/
def check_20b1da958355_48 : Rule :=
  ⟨"燃气设施", "人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等"⟩
theorem rule_20b1da958355_48 (e : Review) :
    assess check_20b1da958355_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_20b1da958355_48.term = .yes ∧
      ((e.description check_20b1da958355_48.meaning = .yes ∧ e.usage check_20b1da958355_48.term = .no) ∨
       (e.description check_20b1da958355_48.meaning = .no ∧ e.usage check_20b1da958355_48.term = .yes)) :=
  conflict_iff check_20b1da958355_48 e
example : tests check_20b1da958355_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
