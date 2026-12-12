import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十七条（节选）　县（区）人民政府应当健全完善农村厕所的运营维护机制，
同一记录办理事项核对
-/
def check_b3804afb5945_17 : Rule :=
  ⟨"县（区）人民政府应当", false, .actStrengthen, "完善农村厕所的运营维护机制"⟩
theorem rule_b3804afb5945_17 (e : Evidence) :
    review check_b3804afb5945_17 e = .matched ↔ backed check_b3804afb5945_17 e :=
  matched_iff check_b3804afb5945_17 e
example : tests check_b3804afb5945_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第九条（节选）　控制性详细规划应当提出不同类型用地的界线，
同一记录办理事项核对
-/
def check_d5bbabc1c327_9 : Rule :=
  ⟨"控制性详细规划应当", false, .actPropose, "不同类型用地的界线"⟩
theorem rule_d5bbabc1c327_9 (e : Evidence) :
    review check_d5bbabc1c327_9 e = .matched ↔ backed check_d5bbabc1c327_9 e :=
  matched_iff check_d5bbabc1c327_9 e
example : tests check_d5bbabc1c327_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第七条（节选）　电视、广播、报刊以及其他信息传播媒体，应当开展煤矿文化遗产保护的公益性宣传，
同一记录办理事项核对
-/
def check_734a06b70d45_7 : Rule :=
  ⟨"电视、广播、报刊以及其他信息传播媒体，应当", false, .actCarryOut, "煤矿文化遗产保护的公益性宣传"⟩
theorem rule_734a06b70d45_7 (e : Evidence) :
    review check_734a06b70d45_7 e = .matched ↔ backed check_734a06b70d45_7 e :=
  matched_iff check_734a06b70d45_7 e
example : tests check_734a06b70d45_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
