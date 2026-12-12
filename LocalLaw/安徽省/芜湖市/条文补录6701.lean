import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十三条（节选）　重点管理区内饲养犬只应当办理养犬登记。
同一记录办理事项核对
-/
def check_4442d830991b_13 : Rule :=
  ⟨"重点管理区内饲养犬只应当", false, .actProcess, "养犬登记"⟩
theorem rule_4442d830991b_13 (e : Evidence) :
    review check_4442d830991b_13 e = .matched ↔ backed check_4442d830991b_13 e :=
  matched_iff check_4442d830991b_13 e
example : tests check_4442d830991b_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十九条（节选）　市、县（市）区精神文明建设指导委员会办事机构应当建立不文明行为治理评估制度，
同一记录办理事项核对
-/
def check_aa450d498e0e_19 : Rule :=
  ⟨"市、县（市）区精神文明建设指导委员会办事机构应当", false, .actBuild, "不文明行为治理评估制度"⟩
theorem rule_aa450d498e0e_19 (e : Evidence) :
    review check_aa450d498e0e_19 e = .matched ↔ backed check_aa450d498e0e_19 e :=
  matched_iff check_aa450d498e0e_19 e
example : tests check_aa450d498e0e_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第七条（节选）　编制或者修编详细规划，应当落实海绵城市建设内容和要求，
同一记录办理事项核对
-/
def check_20a3838f59d5_7 : Rule :=
  ⟨"编制或者修编详细规划，应当", false, .actImplement, "海绵城市建设内容和要求"⟩
theorem rule_20a3838f59d5_7 (e : Evidence) :
    review check_20a3838f59d5_7 e = .matched ↔ backed check_20a3838f59d5_7 e :=
  matched_iff check_20a3838f59d5_7 e
example : tests check_20a3838f59d5_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第十五条（节选）　对于允许继续使用的电梯，应当采取加强检验、检测和维护保养等措施，
同一记录办理事项核对
-/
def check_6ff06faa899d_15 : Rule :=
  ⟨"对于允许继续使用的电梯，应当", false, .actTake, "加强检验、检测和维护保养等措施"⟩
theorem rule_6ff06faa899d_15 (e : Evidence) :
    review check_6ff06faa899d_15 e = .matched ↔ backed check_6ff06faa899d_15 e :=
  matched_iff check_6ff06faa899d_15 e
example : tests check_6ff06faa899d_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
