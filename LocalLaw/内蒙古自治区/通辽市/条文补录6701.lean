import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三十一条（节选）　根据需要，也可以召开全体会议，
同一记录可选事项核对
-/
def check_a8ecf7dec67f_31 : Rule :=
  ⟨"根据需要，也可以", true, .actConvene, "全体会议"⟩
theorem rule_a8ecf7dec67f_31 (e : Evidence) :
    review check_a8ecf7dec67f_31 e = .matched ↔ backed check_a8ecf7dec67f_31 e :=
  matched_iff check_a8ecf7dec67f_31 e
example : tests check_a8ecf7dec67f_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三十七条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_a8ecf7dec67f_37 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_a8ecf7dec67f_37 (e : Evidence) :
    review check_a8ecf7dec67f_37 e = .matched ↔ backed check_a8ecf7dec67f_37 e :=
  matched_iff check_a8ecf7dec67f_37 e
example : tests check_a8ecf7dec67f_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第十一条（节选）　业主、物业使用人及访客应当遵守本条例规定和住宅小区用电安全规约，
同一记录办理事项核对
-/
def check_e446fce4b36b_11 : Rule :=
  ⟨"业主、物业使用人及访客应当", false, .actObserve, "本条例规定和住宅小区用电安全规约"⟩
theorem rule_e446fce4b36b_11 (e : Evidence) :
    review check_e446fce4b36b_11 e = .matched ↔ backed check_e446fce4b36b_11 e :=
  matched_iff check_e446fce4b36b_11 e
example : tests check_e446fce4b36b_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第十二条（节选）　业主大会、业主委员会或者物业管理委员会应当监督物业服务人履行住宅小区公共休闲场地用电安全管理职责。
同一记录办理事项核对
-/
def check_e446fce4b36b_12 : Rule :=
  ⟨"业主大会、业主委员会或者物业管理委员会应当", false, .actOversee, "物业服务人履行住宅小区公共休闲场地用电安全管理职责"⟩
theorem rule_e446fce4b36b_12 (e : Evidence) :
    review check_e446fce4b36b_12 e = .matched ↔ backed check_e446fce4b36b_12 e :=
  matched_iff check_e446fce4b36b_12 e
example : tests check_e446fce4b36b_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第五条（节选）　新闻媒体应当开展大气环境保护法律、法规和科学知识的宣传，
同一记录办理事项核对
-/
def check_85a8039595e2_5 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "大气环境保护法律、法规和科学知识的宣传"⟩
theorem rule_85a8039595e2_5 (e : Evidence) :
    review check_85a8039595e2_5 e = .matched ↔ backed check_85a8039595e2_5 e :=
  matched_iff check_85a8039595e2_5 e
example : tests check_85a8039595e2_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十六条（节选）　市、旗县级人民政府应当建立极端天气预警信号全媒体信息发布机制，
同一记录办理事项核对
-/
def check_aaaf00b61ab1_16 : Rule :=
  ⟨"市、旗县级人民政府应当", false, .actBuild, "极端天气预警信号全媒体信息发布机制"⟩
theorem rule_aaaf00b61ab1_16 (e : Evidence) :
    review check_aaaf00b61ab1_16 e = .matched ↔ backed check_aaaf00b61ab1_16 e :=
  matched_iff check_aaaf00b61ab1_16 e
example : tests check_aaaf00b61ab1_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
