import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十六条（节选）　执法检查前，执法检查组应当召开动员会议，
同一记录办理事项核对
-/
def check_a497df2b440f_16 : Rule :=
  ⟨"执法检查前，执法检查组应当", false, .actConvene, "动员会议"⟩
theorem rule_a497df2b440f_16 (e : Evidence) :
    review check_a497df2b440f_16 e = .matched ↔ backed check_a497df2b440f_16 e :=
  matched_iff check_a497df2b440f_16 e
example : tests check_a497df2b440f_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第二十七条（节选）　建设单位或者个人自取得建设用地规划许可证之日起一年内，应当申请办理建设用地审批手续，
同一记录办理事项核对
-/
def check_0ad143170747_27 : Rule :=
  ⟨"建设单位或者个人自取得建设用地规划许可证之日起一年内，应当", false, .actApplyFor, "办理建设用地审批手续"⟩
theorem rule_0ad143170747_27 (e : Evidence) :
    review check_0ad143170747_27 e = .matched ↔ backed check_0ad143170747_27 e :=
  matched_iff check_0ad143170747_27 e
example : tests check_0ad143170747_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第五十一条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，
同一记录办理事项核对
-/
def check_0ad143170747_51 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "经依法批准并公布的城乡规划"⟩
theorem rule_0ad143170747_51 (e : Evidence) :
    review check_0ad143170747_51 e = .matched ↔ backed check_0ad143170747_51 e :=
  matched_iff check_0ad143170747_51 e
example : tests check_0ad143170747_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第四条（节选）　文明行为促进工作应当遵循党委领导、政府实施、社会共建、全民参与的原则，
同一记录办理事项核对
-/
def check_70d7f58dc077_4 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府实施、社会共建、全民参与的原则"⟩
theorem rule_70d7f58dc077_4 (e : Evidence) :
    review check_70d7f58dc077_4 e = .matched ↔ backed check_70d7f58dc077_4 e :=
  matched_iff check_70d7f58dc077_4 e
example : tests check_70d7f58dc077_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十七条（节选）　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_b6f896f333dd_27 : Rule :=
  ⟨"物业服务收费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_b6f896f333dd_27 (e : Evidence) :
    review check_b6f896f333dd_27 e = .matched ↔ backed check_b6f896f333dd_27 e :=
  matched_iff check_b6f896f333dd_27 e
example : tests check_b6f896f333dd_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第三十二条（节选）　犬只的收容应当遵循属地管理原则，
同一记录办理事项核对
-/
def check_9595ac088bfd_32 : Rule :=
  ⟨"犬只的收容应当", false, .actFollow, "属地管理原则"⟩
theorem rule_9595ac088bfd_32 (e : Evidence) :
    review check_9595ac088bfd_32 e = .matched ↔ backed check_9595ac088bfd_32 e :=
  matched_iff check_9595ac088bfd_32 e
example : tests check_9595ac088bfd_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
