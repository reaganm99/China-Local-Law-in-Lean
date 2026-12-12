import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十五条（节选）　重大节日或者举办大型活动期间，市、县级人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域和时间，
同一记录可选事项核对
-/
def check_b4d157941a6c_25 : Rule :=
  ⟨"重大节日或者举办大型活动期间，市、县级人民政府或者经其授权的部门可以", true, .actDemarcate, "临时禁止携犬进入的区域和时间"⟩
theorem rule_b4d157941a6c_25 (e : Evidence) :
    review check_b4d157941a6c_25 e = .matched ↔ backed check_b4d157941a6c_25 e :=
  matched_iff check_b4d157941a6c_25 e
example : tests check_b4d157941a6c_25 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第五十八条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_fa1053320658_58 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_fa1053320658_58 (e : Evidence) :
    review check_fa1053320658_58 e = .matched ↔ backed check_fa1053320658_58 e :=
  matched_iff check_fa1053320658_58 e
example : tests check_fa1053320658_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第六十五条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_fa1053320658_65 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_fa1053320658_65 (e : Evidence) :
    review check_fa1053320658_65 e = .matched ↔ backed check_fa1053320658_65 e :=
  matched_iff check_fa1053320658_65 e
example : tests check_fa1053320658_65 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十八条（节选）　中小学校应当落实家访制度，
同一记录办理事项核对
-/
def check_bae0cf870a55_38 : Rule :=
  ⟨"中小学校应当", false, .actImplement, "家访制度"⟩
theorem rule_bae0cf870a55_38 (e : Evidence) :
    review check_bae0cf870a55_38 e = .matched ↔ backed check_bae0cf870a55_38 e :=
  matched_iff check_bae0cf870a55_38 e
example : tests check_bae0cf870a55_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第四条（节选）　工业遗产的保护与利用应当遵循政府引导、社会参与，
同一记录办理事项核对
-/
def check_fe9b8ebaac3c_4 : Rule :=
  ⟨"工业遗产的保护与利用应当", false, .actFollow, "政府引导、社会参与"⟩
theorem rule_fe9b8ebaac3c_4 (e : Evidence) :
    review check_fe9b8ebaac3c_4 e = .matched ↔ backed check_fe9b8ebaac3c_4 e :=
  matched_iff check_fe9b8ebaac3c_4 e
example : tests check_fe9b8ebaac3c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第三十条（节选）　市、县级精神文明建设工作机构应当设立不文明行为记录平台，
同一记录办理事项核对
-/
def check_21bfd8a7fbb4_30 : Rule :=
  ⟨"市、县级精神文明建设工作机构应当", false, .actCreate, "不文明行为记录平台"⟩
theorem rule_21bfd8a7fbb4_30 (e : Evidence) :
    review check_21bfd8a7fbb4_30 e = .matched ↔ backed check_21bfd8a7fbb4_30 e :=
  matched_iff check_21bfd8a7fbb4_30 e
example : tests check_21bfd8a7fbb4_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二十一条（节选）　从事河道采砂的单位和个人，应当履行相应区域的河道清障和生态恢复义务。
同一记录办理事项核对
-/
def check_f451e0e16617_21 : Rule :=
  ⟨"从事河道采砂的单位和个人，应当", false, .actFulfill, "相应区域的河道清障和生态恢复义务"⟩
theorem rule_f451e0e16617_21 (e : Evidence) :
    review check_f451e0e16617_21 e = .matched ↔ backed check_f451e0e16617_21 e :=
  matched_iff check_f451e0e16617_21 e
example : tests check_f451e0e16617_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十二条（节选）　信用信息的归集、采集、共享、查询和使用等活动，应当遵循合法、安全、及时、真实、必要的原则，
同一记录办理事项核对
-/
def check_14e16e130e0d_12 : Rule :=
  ⟨"信用信息的归集、采集、共享、查询和使用等活动，应当", false, .actFollow, "合法、安全、及时、真实、必要的原则"⟩
theorem rule_14e16e130e0d_12 (e : Evidence) :
    review check_14e16e130e0d_12 e = .matched ↔ backed check_14e16e130e0d_12 e :=
  matched_iff check_14e16e130e0d_12 e
example : tests check_14e16e130e0d_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
