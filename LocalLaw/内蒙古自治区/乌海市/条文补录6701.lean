import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第三十七条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_41f2a22450c3_37 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_41f2a22450c3_37 (e : Evidence) :
    review check_41f2a22450c3_37 e = .matched ↔ backed check_41f2a22450c3_37 e :=
  matched_iff check_41f2a22450c3_37 e
example : tests check_41f2a22450c3_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十五条（节选）　已建园区应当开展以节水为重点内容的绿色高质量转型升级和循环化改造，
同一记录办理事项核对
-/
def check_8e3948ef8961_15 : Rule :=
  ⟨"已建园区应当", false, .actCarryOut, "以节水为重点内容的绿色高质量转型升级和循环化改造"⟩
theorem rule_8e3948ef8961_15 (e : Evidence) :
    review check_8e3948ef8961_15 e = .matched ↔ backed check_8e3948ef8961_15 e :=
  matched_iff check_8e3948ef8961_15 e
example : tests check_8e3948ef8961_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第三十二条（节选）　市、区人民政府应当建立节约用水监督管理工作机制，
同一记录办理事项核对
-/
def check_8e3948ef8961_32 : Rule :=
  ⟨"市、区人民政府应当", false, .actBuild, "节约用水监督管理工作机制"⟩
theorem rule_8e3948ef8961_32 (e : Evidence) :
    review check_8e3948ef8961_32 e = .matched ↔ backed check_8e3948ef8961_32 e :=
  matched_iff check_8e3948ef8961_32 e
example : tests check_8e3948ef8961_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
