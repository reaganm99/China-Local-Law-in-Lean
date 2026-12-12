import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二十六条（节选）　经营性质的停车设施应当执行三十分钟内停车免收费规定。
同一记录办理事项核对
-/
def check_c0ab153d938a_26 : Rule :=
  ⟨"经营性质的停车设施应当", false, .actExecute, "三十分钟内停车免收费规定"⟩
theorem rule_c0ab153d938a_26 (e : Evidence) :
    review check_c0ab153d938a_26 e = .matched ↔ backed check_c0ab153d938a_26 e :=
  matched_iff check_c0ab153d938a_26 e
example : tests check_c0ab153d938a_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十一条（节选）　相关政府部门或者机构在通水、通电、通路、通讯、通气、平整土地之前应当编制水土保持区域评估报告，
同一记录办理事项核对
-/
def check_c433522ff25f_21 : Rule :=
  ⟨"相关政府部门或者机构在通水、通电、通路、通讯、通气、平整土地之前应当", false, .actPrepare, "水土保持区域评估报告"⟩
theorem rule_c433522ff25f_21 (e : Evidence) :
    review check_c433522ff25f_21 e = .matched ↔ backed check_c433522ff25f_21 e :=
  matched_iff check_c433522ff25f_21 e
example : tests check_c433522ff25f_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十四条（节选）　牲畜所有者应当履行禁牧休牧和草畜平衡义务，
同一记录办理事项核对
-/
def check_8d38ffc76a67_14 : Rule :=
  ⟨"牲畜所有者应当", false, .actFulfill, "禁牧休牧和草畜平衡义务"⟩
theorem rule_8d38ffc76a67_14 (e : Evidence) :
    review check_8d38ffc76a67_14 e = .matched ↔ backed check_8d38ffc76a67_14 e :=
  matched_iff check_8d38ffc76a67_14 e
example : tests check_8d38ffc76a67_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十五条（节选）　住宅小区配套建设的二次加压设施应当移交供热单位统一运营管理，
同一记录办理事项核对
-/
def check_a3c4bd92e616_15 : Rule :=
  ⟨"住宅小区配套建设的二次加压设施应当", false, .actTransfer, "供热单位统一运营管理"⟩
theorem rule_a3c4bd92e616_15 (e : Evidence) :
    review check_a3c4bd92e616_15 e = .matched ↔ backed check_a3c4bd92e616_15 e :=
  matched_iff check_a3c4bd92e616_15 e
example : tests check_a3c4bd92e616_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第四条（节选）　非物质文化遗产保护应当遵循政府主导、社会参与、保护为主、抢救第一、传承发展、合理利用的原则，
同一记录办理事项核对
-/
def check_ee9e0fdf7f8b_4 : Rule :=
  ⟨"非物质文化遗产保护应当", false, .actFollow, "政府主导、社会参与、保护为主、抢救第一、传承发展、合理利用的原则"⟩
theorem rule_ee9e0fdf7f8b_4 (e : Evidence) :
    review check_ee9e0fdf7f8b_4 e = .matched ↔ backed check_ee9e0fdf7f8b_4 e :=
  matched_iff check_ee9e0fdf7f8b_4 e
example : tests check_ee9e0fdf7f8b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
