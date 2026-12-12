import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第六条（节选）　村民应当履行法律、法规规定的义务，
同一记录办理事项核对
-/
def check_93011bd100b7_6 : Rule :=
  ⟨"村民应当", false, .actFulfill, "法律、法规规定的义务"⟩
theorem rule_93011bd100b7_6 (e : Evidence) :
    review check_93011bd100b7_6 e = .matched ↔ backed check_93011bd100b7_6 e :=
  matched_iff check_93011bd100b7_6 e
example : tests check_93011bd100b7_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二十一条（节选）　市政公用设施养护、维修施工现场应当设置标准化警示围挡、安全标识，
同一记录办理事项核对
-/
def check_bdbdb847ecdf_21 : Rule :=
  ⟨"市政公用设施养护、维修施工现场应当", false, .actSetUp, "标准化警示围挡、安全标识"⟩
theorem rule_bdbdb847ecdf_21 (e : Evidence) :
    review check_bdbdb847ecdf_21 e = .matched ↔ backed check_bdbdb847ecdf_21 e :=
  matched_iff check_bdbdb847ecdf_21 e
example : tests check_bdbdb847ecdf_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
