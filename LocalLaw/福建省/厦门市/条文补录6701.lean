import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第六条（节选）　市人大常委会应当完善代表建议、批评和意见工作信息化系统（以下简称信息化系统），
同一记录办理事项核对
-/
def check_f8b6c7fc22d6_6 : Rule :=
  ⟨"市人大常委会应当", false, .actImprove, "代表建议、批评和意见工作信息化系统（以下简称信息化系统）"⟩
theorem rule_f8b6c7fc22d6_6 (e : Evidence) :
    review check_f8b6c7fc22d6_6 e = .matched ↔ backed check_f8b6c7fc22d6_6 e :=
  matched_iff check_f8b6c7fc22d6_6 e
example : tests check_f8b6c7fc22d6_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第三条（节选）　华侨捐赠兴办公益事业，应当遵循自愿捐赠和尊重捐赠人意愿的原则。
同一记录办理事项核对
-/
def check_0d49b7259674_3 : Rule :=
  ⟨"华侨捐赠兴办公益事业，应当", false, .actFollow, "自愿捐赠和尊重捐赠人意愿的原则"⟩
theorem rule_0d49b7259674_3 (e : Evidence) :
    review check_0d49b7259674_3 e = .matched ↔ backed check_0d49b7259674_3 e :=
  matched_iff check_0d49b7259674_3 e
example : tests check_0d49b7259674_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十二条（节选）　从事市容环境卫生作业服务，应当遵循市容环境卫生作业服务规范，
同一记录办理事项核对
-/
def check_d60bbb56fa37_42 : Rule :=
  ⟨"从事市容环境卫生作业服务，应当", false, .actFollow, "市容环境卫生作业服务规范"⟩
theorem rule_d60bbb56fa37_42 (e : Evidence) :
    review check_d60bbb56fa37_42 e = .matched ↔ backed check_d60bbb56fa37_42 e :=
  matched_iff check_d60bbb56fa37_42 e
example : tests check_d60bbb56fa37_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十九条（节选）　海上休闲活动经营者、停泊休闲船舶的码头（设施）经营者应当建立安全责任制，
同一记录办理事项核对
-/
def check_476dde04e2fc_49 : Rule :=
  ⟨"海上休闲活动经营者、停泊休闲船舶的码头（设施）经营者应当", false, .actBuild, "安全责任制"⟩
theorem rule_476dde04e2fc_49 (e : Evidence) :
    review check_476dde04e2fc_49 e = .matched ↔ backed check_476dde04e2fc_49 e :=
  matched_iff check_476dde04e2fc_49 e
example : tests check_476dde04e2fc_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第二十五条（节选）　建设单位申请房屋预售许可证、房屋所有权初始登记时，应当提交物业管理用房的位置、面积等相关资料。
同一记录办理事项核对
-/
def check_19c266686d9d_25 : Rule :=
  ⟨"建设单位申请房屋预售许可证、房屋所有权初始登记时，应当", false, .actSubmit, "物业管理用房的位置、面积等相关资料"⟩
theorem rule_19c266686d9d_25 (e : Evidence) :
    review check_19c266686d9d_25 e = .matched ↔ backed check_19c266686d9d_25 e :=
  matched_iff check_19c266686d9d_25 e
example : tests check_19c266686d9d_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
