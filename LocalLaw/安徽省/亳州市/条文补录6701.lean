import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十六条（节选）　在古地道及已探明但尚未发掘的遗址保护范围内进行其他建设工程的，应当报请有权机关批准，
同一记录办理事项核对
-/
def check_58af7047817d_26 : Rule :=
  ⟨"在古地道及已探明但尚未发掘的遗址保护范围内进行其他建设工程的，应当", false, .actRequest, "有权机关批准"⟩
theorem rule_58af7047817d_26 (e : Evidence) :
    review check_58af7047817d_26 e = .matched ↔ backed check_58af7047817d_26 e :=
  matched_iff check_58af7047817d_26 e
example : tests check_58af7047817d_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第三十二条（节选）　旅游者在旅游活动中应当遵守法律法规、社会公共秩序和社会公德，
同一记录办理事项核对
-/
def check_a488190405c7_32 : Rule :=
  ⟨"旅游者在旅游活动中应当", false, .actObserve, "法律法规、社会公共秩序和社会公德"⟩
theorem rule_a488190405c7_32 (e : Evidence) :
    review check_a488190405c7_32 e = .matched ↔ backed check_a488190405c7_32 e :=
  matched_iff check_a488190405c7_32 e
example : tests check_a488190405c7_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
