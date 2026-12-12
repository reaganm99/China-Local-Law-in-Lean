import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第十一条（节选）　涉及非国有不可移动文物的，核定公布或者登记公布前应当征求所有权人意见。
同一记录办理事项核对
-/
def check_0b76e1a64b9a_11 : Rule :=
  ⟨"涉及非国有不可移动文物的，核定公布或者登记公布前应当", false, .actSeek, "所有权人意见"⟩
theorem rule_0b76e1a64b9a_11 (e : Evidence) :
    review check_0b76e1a64b9a_11 e = .matched ↔ backed check_0b76e1a64b9a_11 e :=
  matched_iff check_0b76e1a64b9a_11 e
example : tests check_0b76e1a64b9a_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第三十一条（节选）　中小学校、幼儿园门前及周围道路应当设置规范的警告、限速、禁鸣、让行等交通标志、标线。
同一记录办理事项核对
-/
def check_bc5d833a08e2_31 : Rule :=
  ⟨"中小学校、幼儿园门前及周围道路应当", false, .actSetUp, "规范的警告、限速、禁鸣、让行等交通标志、标线"⟩
theorem rule_bc5d833a08e2_31 (e : Evidence) :
    review check_bc5d833a08e2_31 e = .matched ↔ backed check_bc5d833a08e2_31 e :=
  matched_iff check_bc5d833a08e2_31 e
example : tests check_bc5d833a08e2_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第三条（节选）　北部矿山生态保护与修复应当遵循自然恢复为主、自然恢复与人工修复相结合的方针，
同一记录办理事项核对
-/
def check_01f1c77c94f8_3 : Rule :=
  ⟨"北部矿山生态保护与修复应当", false, .actFollow, "自然恢复为主、自然恢复与人工修复相结合的方针"⟩
theorem rule_01f1c77c94f8_3 (e : Evidence) :
    review check_01f1c77c94f8_3 e = .matched ↔ backed check_01f1c77c94f8_3 e :=
  matched_iff check_01f1c77c94f8_3 e
example : tests check_01f1c77c94f8_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第二十六条（节选）　市、县（市）、区人民政府应当建立健全政务服务管理部门牵头、政务服务部门配合的帮办代办服务体系，
同一记录办理事项核对
-/
def check_2ddb49be5c22_26 : Rule :=
  ⟨"市、县（市）、区人民政府应当", false, .actBuildAndImprove, "政务服务管理部门牵头、政务服务部门配合的帮办代办服务体系"⟩
theorem rule_2ddb49be5c22_26 (e : Evidence) :
    review check_2ddb49be5c22_26 e = .matched ↔ backed check_2ddb49be5c22_26 e :=
  matched_iff check_2ddb49be5c22_26 e
example : tests check_2ddb49be5c22_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十六条（节选）　河道应当划定管理范围。
同一记录办理事项核对
-/
def check_1804721f0bae_16 : Rule :=
  ⟨"河道应当", false, .actDemarcate, "管理范围"⟩
theorem rule_1804721f0bae_16 (e : Evidence) :
    review check_1804721f0bae_16 e = .matched ↔ backed check_1804721f0bae_16 e :=
  matched_iff check_1804721f0bae_16 e
example : tests check_1804721f0bae_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
