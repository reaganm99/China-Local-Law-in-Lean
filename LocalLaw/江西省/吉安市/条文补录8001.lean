import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_f1694e5fcd24_20 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f1694e5fcd24_20 (e : Evidence) :
    review check_f1694e5fcd24_20 e = branch check_f1694e5fcd24_20 ↔ matched check_f1694e5fcd24_20 e :=
  branch_iff check_f1694e5fcd24_20 e
example : tests check_f1694e5fcd24_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十八条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_eae65785ef36_28 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_eae65785ef36_28 (e : Evidence) :
    review check_eae65785ef36_28 e = branch check_eae65785ef36_28 ↔ matched check_eae65785ef36_28 e :=
  branch_iff check_eae65785ef36_28 e
example : tests check_eae65785ef36_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
