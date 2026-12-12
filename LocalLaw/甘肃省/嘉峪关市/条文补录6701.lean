import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第二十条（节选）　犬牌、犬证、电子标识遗失或者损毁的，养犬人应当申请补办。
同一记录办理事项核对
-/
def check_16ad97ea7912_20 : Rule :=
  ⟨"犬牌、犬证、电子标识遗失或者损毁的，养犬人应当", false, .actApplyFor, "补办"⟩
theorem rule_16ad97ea7912_20 (e : Evidence) :
    review check_16ad97ea7912_20 e = .matched ↔ backed check_16ad97ea7912_20 e :=
  matched_iff check_16ad97ea7912_20 e
example : tests check_16ad97ea7912_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第二十九条（节选）　城市管理执法部门应当设立犬只收容场所，
同一记录办理事项核对
-/
def check_16ad97ea7912_29 : Rule :=
  ⟨"城市管理执法部门应当", false, .actCreate, "犬只收容场所"⟩
theorem rule_16ad97ea7912_29 (e : Evidence) :
    review check_16ad97ea7912_29 e = .matched ↔ backed check_16ad97ea7912_29 e :=
  matched_iff check_16ad97ea7912_29 e
example : tests check_16ad97ea7912_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第三十二条（节选）　相关行业协会、动物保护组织等社会团体经城市管理执法部门同意，可以开展犬只的收容、领养工作，
同一记录可选事项核对
-/
def check_16ad97ea7912_32 : Rule :=
  ⟨"相关行业协会、动物保护组织等社会团体经城市管理执法部门同意，可以", true, .actCarryOut, "犬只的收容、领养工作"⟩
theorem rule_16ad97ea7912_32 (e : Evidence) :
    review check_16ad97ea7912_32 e = .matched ↔ backed check_16ad97ea7912_32 e :=
  matched_iff check_16ad97ea7912_32 e
example : tests check_16ad97ea7912_32 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第三十二条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_212ad163d4c3_32 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_212ad163d4c3_32 (e : Evidence) :
    review check_212ad163d4c3_32 e = .matched ↔ backed check_212ad163d4c3_32 e :=
  matched_iff check_212ad163d4c3_32 e
example : tests check_212ad163d4c3_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第十八条（节选）　园林绿化工程竣工验收应当通知绿化行政主管部门参与，
同一记录办理事项核对
-/
def check_8abb29f24d27_18 : Rule :=
  ⟨"园林绿化工程竣工验收应当", false, .actNotify, "绿化行政主管部门参与"⟩
theorem rule_8abb29f24d27_18 (e : Evidence) :
    review check_8abb29f24d27_18 e = .matched ↔ backed check_8abb29f24d27_18 e :=
  matched_iff check_8abb29f24d27_18 e
example : tests check_8abb29f24d27_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
