import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第三十三条（节选）　有关的行政部门、企业事业单位应当开展山体保护宣传教育。
同一记录办理事项核对
-/
def check_f497d4000a5c_33 : Rule :=
  ⟨"有关的行政部门、企业事业单位应当", false, .actCarryOut, "山体保护宣传教育"⟩
theorem rule_f497d4000a5c_33 (e : Evidence) :
    review check_f497d4000a5c_33 e = .matched ↔ backed check_f497d4000a5c_33 e :=
  matched_iff check_f497d4000a5c_33 e
example : tests check_f497d4000a5c_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四十二条（节选）　镇人民政府、街道办事处应当建立农村房屋服务平台，
同一记录办理事项核对
-/
def check_c5fafa6f8ab2_42 : Rule :=
  ⟨"镇人民政府、街道办事处应当", false, .actBuild, "农村房屋服务平台"⟩
theorem rule_c5fafa6f8ab2_42 (e : Evidence) :
    review check_c5fafa6f8ab2_42 e = .matched ↔ backed check_c5fafa6f8ab2_42 e :=
  matched_iff check_c5fafa6f8ab2_42 e
example : tests check_c5fafa6f8ab2_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十六条（节选）　餐饮场所存放液化石油气瓶总量一百千克以上的，应当设置专用气瓶间并安装燃气浓度检测报警设备，
同一记录办理事项核对
-/
def check_5f98bc38da1f_26 : Rule :=
  ⟨"餐饮场所存放液化石油气瓶总量一百千克以上的，应当", false, .actSetUp, "专用气瓶间并安装燃气浓度检测报警设备"⟩
theorem rule_5f98bc38da1f_26 (e : Evidence) :
    review check_5f98bc38da1f_26 e = .matched ↔ backed check_5f98bc38da1f_26 e :=
  matched_iff check_5f98bc38da1f_26 e
example : tests check_5f98bc38da1f_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十九条（节选）　消防车通道和登高操作场地应当设置明显标志，
同一记录办理事项核对
-/
def check_5f98bc38da1f_29 : Rule :=
  ⟨"消防车通道和登高操作场地应当", false, .actSetUp, "明显标志"⟩
theorem rule_5f98bc38da1f_29 (e : Evidence) :
    review check_5f98bc38da1f_29 e = .matched ↔ backed check_5f98bc38da1f_29 e :=
  matched_iff check_5f98bc38da1f_29 e
example : tests check_5f98bc38da1f_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三十二条（节选）　水行政、交通运输、生态环境等主管部门应当建立日常巡查制度，
同一记录办理事项核对
-/
def check_6e25e1714a0c_32 : Rule :=
  ⟨"水行政、交通运输、生态环境等主管部门应当", false, .actBuild, "日常巡查制度"⟩
theorem rule_6e25e1714a0c_32 (e : Evidence) :
    review check_6e25e1714a0c_32 e = .matched ↔ backed check_6e25e1714a0c_32 e :=
  matched_iff check_6e25e1714a0c_32 e
example : tests check_6e25e1714a0c_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
