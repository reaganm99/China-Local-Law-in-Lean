import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第四条（节选）　平安建设网格应当配备网格指导员、网格长、网格员。
同一记录办理事项核对
-/
def check_7474dc42e152_4 : Rule :=
  ⟨"平安建设网格应当", false, .actEquip, "网格指导员、网格长、网格员"⟩
theorem rule_7474dc42e152_4 (e : Evidence) :
    review check_7474dc42e152_4 e = .matched ↔ backed check_7474dc42e152_4 e :=
  matched_iff check_7474dc42e152_4 e
example : tests check_7474dc42e152_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第八条（节选）　市、县（区）、乡镇（街道）应当建立河（湖）长制，
同一记录办理事项核对
-/
def check_721238442bfd_8 : Rule :=
  ⟨"市、县（区）、乡镇（街道）应当", false, .actBuild, "河（湖）长制"⟩
theorem rule_721238442bfd_8 (e : Evidence) :
    review check_721238442bfd_8 e = .matched ↔ backed check_721238442bfd_8 e :=
  matched_iff check_721238442bfd_8 e
example : tests check_721238442bfd_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
