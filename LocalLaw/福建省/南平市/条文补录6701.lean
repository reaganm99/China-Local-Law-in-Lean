import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第八条（节选）　新闻媒体应当开展市容和环境卫生方面的公益性宣传，
同一记录办理事项核对
-/
def check_0d5594b6f57e_8 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "市容和环境卫生方面的公益性宣传"⟩
theorem rule_0d5594b6f57e_8 (e : Evidence) :
    review check_0d5594b6f57e_8 e = .matched ↔ backed check_0d5594b6f57e_8 e :=
  matched_iff check_0d5594b6f57e_8 e
example : tests check_0d5594b6f57e_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第三条（节选）　海绵城市建设应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_fe51e9f285c0_3 : Rule :=
  ⟨"海绵城市建设应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_fe51e9f285c0_3 (e : Evidence) :
    review check_fe51e9f285c0_3 e = .matched ↔ backed check_fe51e9f285c0_3 e :=
  matched_iff check_fe51e9f285c0_3 e
example : tests check_fe51e9f285c0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十条（节选）　革命旧址已经全部毁坏的，应当实施遗址保护，
同一记录办理事项核对
-/
def check_d39b0398f916_20 : Rule :=
  ⟨"革命旧址已经全部毁坏的，应当", false, .actApply, "遗址保护"⟩
theorem rule_d39b0398f916_20 (e : Evidence) :
    review check_d39b0398f916_20 e = .matched ↔ backed check_d39b0398f916_20 e :=
  matched_iff check_d39b0398f916_20 e
example : tests check_d39b0398f916_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
