import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第二十四条（节选）　除法律、法规另有规定外，港澳同胞在本市开展文化交流合作活动及其促进保障工作，可以参照本条例执行。
另有规定例外核对
-/
def check_145441482432_24 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，港澳同胞在本市开展文化交流合作活动及其促进保障工作，可以参照本条例执行", .law, [.regulation], false⟩
theorem rule_145441482432_24 (e : Evidence) :
    review check_145441482432_24 e = branch check_145441482432_24 ↔ matched check_145441482432_24 e :=
  branch_iff check_145441482432_24 e
example : tests check_145441482432_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第五十条（节选）　对不文明行为，法律、法规已有处罚规定的，按照其规定执行。
另有规定援引核对
-/
def check_a3288ac936e8_50 : Rule :=
  ⟨"对不文明行为，", "法律、法规已有处罚规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_a3288ac936e8_50 (e : Evidence) :
    review check_a3288ac936e8_50 e = branch check_a3288ac936e8_50 ↔ matched check_a3288ac936e8_50 e :=
  branch_iff check_a3288ac936e8_50 e
example : tests check_a3288ac936e8_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第三十七条（节选）　除法律法规另有规定外，在本市行政区域内地理标志产品产地范围外陈皮的保护工作，参照本条例执行。
另有规定例外核对
-/
def check_ff05701a1763_37 : Rule :=
  ⟨"除", "法律法规另有规定", "外，在本市行政区域内地理标志产品产地范围外陈皮的保护工作，参照本条例执行", .law, [.regulation], false⟩
theorem rule_ff05701a1763_37 (e : Evidence) :
    review check_ff05701a1763_37 e = branch check_ff05701a1763_37 ↔ matched check_ff05701a1763_37 e :=
  branch_iff check_ff05701a1763_37 e
example : tests check_ff05701a1763_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
