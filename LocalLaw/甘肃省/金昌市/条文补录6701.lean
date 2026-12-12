import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第三十七条（节选）　常务委员会会议审议法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_a7ab5fc4ae73_37 : Rule :=
  ⟨"常务委员会会议审议法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_a7ab5fc4ae73_37 (e : Evidence) :
    review check_a7ab5fc4ae73_37 e = .matched ↔ backed check_a7ab5fc4ae73_37 e :=
  matched_iff check_a7ab5fc4ae73_37 e
example : tests check_a7ab5fc4ae73_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十七条（节选）　产生城市生活垃圾的单位和个人应当缴纳城市生活垃圾处理费。
同一记录办理事项核对
-/
def check_70b5883bd33c_37 : Rule :=
  ⟨"产生城市生活垃圾的单位和个人应当", false, .actPay, "城市生活垃圾处理费"⟩
theorem rule_70b5883bd33c_37 (e : Evidence) :
    review check_70b5883bd33c_37 e = .matched ↔ backed check_70b5883bd33c_37 e :=
  matched_iff check_70b5883bd33c_37 e
example : tests check_70b5883bd33c_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十三条（节选）　市政公用设施建设工程竣工后，建设单位应当组织工程竣工验收，
同一记录办理事项核对
-/
def check_cf855e6c3864_13 : Rule :=
  ⟨"市政公用设施建设工程竣工后，建设单位应当", false, .actOrganize, "工程竣工验收"⟩
theorem rule_cf855e6c3864_13 (e : Evidence) :
    review check_cf855e6c3864_13 e = .matched ↔ backed check_cf855e6c3864_13 e :=
  matched_iff check_cf855e6c3864_13 e
example : tests check_cf855e6c3864_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第四条（节选）　文明行为促进工作应当遵循党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则，
同一记录办理事项核对
-/
def check_50a9c0b106b1_4 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则"⟩
theorem rule_50a9c0b106b1_4 (e : Evidence) :
    review check_50a9c0b106b1_4 e = .matched ↔ backed check_50a9c0b106b1_4 e :=
  matched_iff check_50a9c0b106b1_4 e
example : tests check_50a9c0b106b1_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
