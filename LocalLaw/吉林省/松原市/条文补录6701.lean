import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十四条（节选）　畜禽养殖场应当设置污染物处理设施，
同一记录办理事项核对
-/
def check_9ba7285563b9_44 : Rule :=
  ⟨"畜禽养殖场应当", false, .actSetUp, "污染物处理设施"⟩
theorem rule_9ba7285563b9_44 (e : Evidence) :
    review check_9ba7285563b9_44 e = .matched ↔ backed check_9ba7285563b9_44 e :=
  matched_iff check_9ba7285563b9_44 e
example : tests check_9ba7285563b9_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十五条（节选）　公园和广场出入口、游览道路、景点出入口及公共厕所等应当设置无障碍设施。
同一记录办理事项核对
-/
def check_eabaa9c45c24_15 : Rule :=
  ⟨"公园和广场出入口、游览道路、景点出入口及公共厕所等应当", false, .actSetUp, "无障碍设施"⟩
theorem rule_eabaa9c45c24_15 (e : Evidence) :
    review check_eabaa9c45c24_15 e = .matched ↔ backed check_eabaa9c45c24_15 e :=
  matched_iff check_eabaa9c45c24_15 e
example : tests check_eabaa9c45c24_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
