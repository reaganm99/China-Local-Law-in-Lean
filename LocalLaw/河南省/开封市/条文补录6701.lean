import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第九条（节选）　编制停车专项规划，应当遵循节约集约利用土地的原则，
同一记录办理事项核对
-/
def check_222aa06450e5_9 : Rule :=
  ⟨"编制停车专项规划，应当", false, .actFollow, "节约集约利用土地的原则"⟩
theorem rule_222aa06450e5_9 (e : Evidence) :
    review check_222aa06450e5_9 e = .matched ↔ backed check_222aa06450e5_9 e :=
  matched_iff check_222aa06450e5_9 e
example : tests check_222aa06450e5_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第三十二条（节选）　专用停车场停车共享应当办理共享信息登记，
同一记录办理事项核对
-/
def check_222aa06450e5_32 : Rule :=
  ⟨"专用停车场停车共享应当", false, .actProcess, "共享信息登记"⟩
theorem rule_222aa06450e5_32 (e : Evidence) :
    review check_222aa06450e5_32 e = .matched ↔ backed check_222aa06450e5_32 e :=
  matched_iff check_222aa06450e5_32 e
example : tests check_222aa06450e5_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十五条（节选）　机动车、非机动车停车场地应当设置明显标志，
同一记录办理事项核对
-/
def check_9c5f62fb3172_15 : Rule :=
  ⟨"机动车、非机动车停车场地应当", false, .actSetUp, "明显标志"⟩
theorem rule_9c5f62fb3172_15 (e : Evidence) :
    review check_9c5f62fb3172_15 e = .matched ↔ backed check_9c5f62fb3172_15 e :=
  matched_iff check_9c5f62fb3172_15 e
example : tests check_9c5f62fb3172_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第四十条（节选）　逾期未缴纳的，处应当缴纳城市生活垃圾处理费金额一至三倍罚款，
同一记录办理事项核对
-/
def check_9c5f62fb3172_40 : Rule :=
  ⟨"逾期未缴纳的，处应当", false, .actPay, "城市生活垃圾处理费金额一至三倍罚款"⟩
theorem rule_9c5f62fb3172_40 (e : Evidence) :
    review check_9c5f62fb3172_40 e = .matched ↔ backed check_9c5f62fb3172_40 e :=
  matched_iff check_9c5f62fb3172_40 e
example : tests check_9c5f62fb3172_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第十一条（节选）　城市饮用水水源应当划定保护区。
同一记录办理事项核对
-/
def check_bf13622f74fc_11 : Rule :=
  ⟨"城市饮用水水源应当", false, .actDemarcate, "保护区"⟩
theorem rule_bf13622f74fc_11 (e : Evidence) :
    review check_bf13622f74fc_11 e = .matched ↔ backed check_bf13622f74fc_11 e :=
  matched_iff check_bf13622f74fc_11 e
example : tests check_bf13622f74fc_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十一条（节选）　公路、乡镇主要街道应当实施机械化吸尘式清扫、洒水、冲洗等防尘措施。
同一记录办理事项核对
-/
def check_c89daa6b24a1_21 : Rule :=
  ⟨"公路、乡镇主要街道应当", false, .actApply, "机械化吸尘式清扫、洒水、冲洗等防尘措施"⟩
theorem rule_c89daa6b24a1_21 (e : Evidence) :
    review check_c89daa6b24a1_21 e = .matched ↔ backed check_c89daa6b24a1_21 e :=
  matched_iff check_c89daa6b24a1_21 e
example : tests check_c89daa6b24a1_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十八条（节选）　石材、木料加工等易产生扬尘的作业，生产加工区域应当设置封闭罩棚，
同一记录办理事项核对
-/
def check_c89daa6b24a1_28 : Rule :=
  ⟨"石材、木料加工等易产生扬尘的作业，生产加工区域应当", false, .actSetUp, "封闭罩棚"⟩
theorem rule_c89daa6b24a1_28 (e : Evidence) :
    review check_c89daa6b24a1_28 e = .matched ↔ backed check_c89daa6b24a1_28 e :=
  matched_iff check_c89daa6b24a1_28 e
example : tests check_c89daa6b24a1_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第三十三条（节选）　被检查的单位或者个人应当配合检查工作，
同一记录办理事项核对
-/
def check_c89daa6b24a1_33 : Rule :=
  ⟨"被检查的单位或者个人应当", false, .actAssist, "检查工作"⟩
theorem rule_c89daa6b24a1_33 (e : Evidence) :
    review check_c89daa6b24a1_33 e = .matched ↔ backed check_c89daa6b24a1_33 e :=
  matched_iff check_c89daa6b24a1_33 e
example : tests check_c89daa6b24a1_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
