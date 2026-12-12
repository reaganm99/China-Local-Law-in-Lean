import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十九条（节选）　苏木乡镇、嘎查村口应当设置苏木乡镇、嘎查村名标识；
同一记录办理事项核对
-/
def check_23f7c63f326b_19 : Rule :=
  ⟨"苏木乡镇、嘎查村口应当", false, .actSetUp, "苏木乡镇、嘎查村名标识"⟩
theorem rule_23f7c63f326b_19 (e : Evidence) :
    review check_23f7c63f326b_19 e = .matched ↔ backed check_23f7c63f326b_19 e :=
  matched_iff check_23f7c63f326b_19 e
example : tests check_23f7c63f326b_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十八条（节选）　市、旗（市、区）、苏木乡镇人民政府应当落实河（湖）长制，
同一记录办理事项核对
-/
def check_23f7c63f326b_28 : Rule :=
  ⟨"市、旗（市、区）、苏木乡镇人民政府应当", false, .actImplement, "河（湖）长制"⟩
theorem rule_23f7c63f326b_28 (e : Evidence) :
    review check_23f7c63f326b_28 e = .matched ↔ backed check_23f7c63f326b_28 e :=
  matched_iff check_23f7c63f326b_28 e
example : tests check_23f7c63f326b_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十一条（节选）　根据需要，也可以召开全体会议，
同一记录可选事项核对
-/
def check_84393de6381b_31 : Rule :=
  ⟨"根据需要，也可以", true, .actConvene, "全体会议"⟩
theorem rule_84393de6381b_31 (e : Evidence) :
    review check_84393de6381b_31 e = .matched ↔ backed check_84393de6381b_31 e :=
  matched_iff check_84393de6381b_31 e
example : tests check_84393de6381b_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十七条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_84393de6381b_37 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_84393de6381b_37 (e : Evidence) :
    review check_84393de6381b_37 e = .matched ↔ backed check_84393de6381b_37 e :=
  matched_iff check_84393de6381b_37 e
example : tests check_84393de6381b_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第六条（节选）　采矿权人是绿色矿山建设的责任主体，应当履行绿色矿山建设义务。
同一记录办理事项核对
-/
def check_9440267c77ff_6 : Rule :=
  ⟨"采矿权人是绿色矿山建设的责任主体，应当", false, .actFulfill, "绿色矿山建设义务"⟩
theorem rule_9440267c77ff_6 (e : Evidence) :
    review check_9440267c77ff_6 e = .matched ↔ backed check_9440267c77ff_6 e :=
  matched_iff check_9440267c77ff_6 e
example : tests check_9440267c77ff_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第二十五条（节选）　市、旗（市、区）人民政府应当组织协调生态环境、水行政等主管部门，
同一记录办理事项核对
-/
def check_0e6a442b04a8_25 : Rule :=
  ⟨"市、旗（市、区）人民政府应当", false, .actOrganize, "协调生态环境、水行政等主管部门"⟩
theorem rule_0e6a442b04a8_25 (e : Evidence) :
    review check_0e6a442b04a8_25 e = .matched ↔ backed check_0e6a442b04a8_25 e :=
  matched_iff check_0e6a442b04a8_25 e
example : tests check_0e6a442b04a8_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
