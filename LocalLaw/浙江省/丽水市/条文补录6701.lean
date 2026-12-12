import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第四条（节选）　市、县（市、区）应当建立人才科技融合发展协调工作机制，
同一记录办理事项核对
-/
def check_c473d4a755b9_4 : Rule :=
  ⟨"市、县（市、区）应当", false, .actBuild, "人才科技融合发展协调工作机制"⟩
theorem rule_c473d4a755b9_4 (e : Evidence) :
    review check_c473d4a755b9_4 e = .matched ↔ backed check_c473d4a755b9_4 e :=
  matched_iff check_c473d4a755b9_4 e
example : tests check_c473d4a755b9_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的基本原则，
同一记录办理事项核对
-/
def check_e412f7978218_4 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》确定的基本原则"⟩
theorem rule_e412f7978218_4 (e : Evidence) :
    review check_e412f7978218_4 e = .matched ↔ backed check_e412f7978218_4 e :=
  matched_iff check_e412f7978218_4 e
example : tests check_e412f7978218_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第五十二条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_e412f7978218_52 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_e412f7978218_52 (e : Evidence) :
    review check_e412f7978218_52 e = .matched ↔ backed check_e412f7978218_52 e :=
  matched_iff check_e412f7978218_52 e
example : tests check_e412f7978218_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第六条（节选）　学校、幼儿园应当开展市容和环境卫生知识的教学活动。
同一记录办理事项核对
-/
def check_a584eab4605a_6 : Rule :=
  ⟨"学校、幼儿园应当", false, .actCarryOut, "市容和环境卫生知识的教学活动"⟩
theorem rule_a584eab4605a_6 (e : Evidence) :
    review check_a584eab4605a_6 e = .matched ↔ backed check_a584eab4605a_6 e :=
  matched_iff check_a584eab4605a_6 e
example : tests check_a584eab4605a_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第三十一条（节选）　在公园、广场、街道、住宅小区等公共场所进行歌舞、体育锻炼等活动，应当遵守公共场所管理相关规定，
同一记录办理事项核对
-/
def check_a584eab4605a_31 : Rule :=
  ⟨"在公园、广场、街道、住宅小区等公共场所进行歌舞、体育锻炼等活动，应当", false, .actObserve, "公共场所管理相关规定"⟩
theorem rule_a584eab4605a_31 (e : Evidence) :
    review check_a584eab4605a_31 e = .matched ↔ backed check_a584eab4605a_31 e :=
  matched_iff check_a584eab4605a_31 e
example : tests check_a584eab4605a_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第三条（节选）　青田稻鱼共生系统保护利用应当遵循在发掘中保护、在利用中传承的方针，
同一记录办理事项核对
-/
def check_5fe519a4b377_3 : Rule :=
  ⟨"青田稻鱼共生系统保护利用应当", false, .actFollow, "在发掘中保护、在利用中传承的方针"⟩
theorem rule_5fe519a4b377_3 (e : Evidence) :
    review check_5fe519a4b377_3 e = .matched ↔ backed check_5fe519a4b377_3 e :=
  matched_iff check_5fe519a4b377_3 e
example : tests check_5fe519a4b377_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
