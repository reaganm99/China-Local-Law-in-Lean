import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十一条（节选）　各级人民政府应当划定削坡建房风险点、地质灾害隐患点以及存在致灾风险的河道、桥梁、山塘水库等重点区域，
同一记录办理事项核对
-/
def check_6d983bd94006_31 : Rule :=
  ⟨"各级人民政府应当", false, .actDemarcate, "削坡建房风险点、地质灾害隐患点以及存在致灾风险的河道、桥梁、山塘水库等重点区域"⟩
theorem rule_6d983bd94006_31 (e : Evidence) :
    review check_6d983bd94006_31 e = .matched ↔ backed check_6d983bd94006_31 e :=
  matched_iff check_6d983bd94006_31 e
example : tests check_6d983bd94006_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
