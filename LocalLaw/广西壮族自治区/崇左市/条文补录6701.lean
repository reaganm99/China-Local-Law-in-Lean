import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十条（节选）　中小学校应当设置心理辅导室，
同一记录办理事项核对
-/
def check_7e40c4a6a930_20 : Rule :=
  ⟨"中小学校应当", false, .actSetUp, "心理辅导室"⟩
theorem rule_7e40c4a6a930_20 (e : Evidence) :
    review check_7e40c4a6a930_20 e = .matched ↔ backed check_7e40c4a6a930_20 e :=
  matched_iff check_7e40c4a6a930_20 e
example : tests check_7e40c4a6a930_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十一条（节选）　中小学校、幼儿园应当开展反欺凌、交通安全、防溺水、应急避险自救、防范针对农村留守儿童的犯罪行为等安全教育，
同一记录办理事项核对
-/
def check_7e40c4a6a930_21 : Rule :=
  ⟨"中小学校、幼儿园应当", false, .actCarryOut, "反欺凌、交通安全、防溺水、应急避险自救、防范针对农村留守儿童的犯罪行为等安全教育"⟩
theorem rule_7e40c4a6a930_21 (e : Evidence) :
    review check_7e40c4a6a930_21 e = .matched ↔ backed check_7e40c4a6a930_21 e :=
  matched_iff check_7e40c4a6a930_21 e
example : tests check_7e40c4a6a930_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十七条（节选）　自然保护区管理机构、县级林业主管部门应当设置白头叶猴及其栖息地的保护、科研、监测和宣传教育等设施。
同一记录办理事项核对
-/
def check_719c4c6a3d9c_17 : Rule :=
  ⟨"自然保护区管理机构、县级林业主管部门应当", false, .actSetUp, "白头叶猴及其栖息地的保护、科研、监测和宣传教育等设施"⟩
theorem rule_719c4c6a3d9c_17 (e : Evidence) :
    review check_719c4c6a3d9c_17 e = .matched ↔ backed check_719c4c6a3d9c_17 e :=
  matched_iff check_719c4c6a3d9c_17 e
example : tests check_719c4c6a3d9c_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第十条（节选）　编制立法规划和立法计划应当遵循突出重点、急需先立、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_95b01c94bf01_10 : Rule :=
  ⟨"编制立法规划和立法计划应当", false, .actFollow, "突出重点、急需先立、量力而行、积极而为的原则"⟩
theorem rule_95b01c94bf01_10 (e : Evidence) :
    review check_95b01c94bf01_10 e = .matched ↔ backed check_95b01c94bf01_10 e :=
  matched_iff check_95b01c94bf01_10 e
example : tests check_95b01c94bf01_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第十四条（节选）　对涉及重大利益调整的法规草案，起草单位应当采取召开由公民、法人和其他组织参加的座谈会、听证会等形式听取意见。
同一记录办理事项核对
-/
def check_95b01c94bf01_14 : Rule :=
  ⟨"对涉及重大利益调整的法规草案，起草单位应当", false, .actTake, "召开由公民、法人和其他组织参加的座谈会、听证会等形式听取意见"⟩
theorem rule_95b01c94bf01_14 (e : Evidence) :
    review check_95b01c94bf01_14 e = .matched ↔ backed check_95b01c94bf01_14 e :=
  matched_iff check_95b01c94bf01_14 e
example : tests check_95b01c94bf01_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
