import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第三条（节选）　历史建筑保护工作应当遵循有效保护、合理利用、加强管理、社会参与的原则，
同一记录办理事项核对
-/
def check_453af2a7422d_3 : Rule :=
  ⟨"历史建筑保护工作应当", false, .actFollow, "有效保护、合理利用、加强管理、社会参与的原则"⟩
theorem rule_453af2a7422d_3 (e : Evidence) :
    review check_453af2a7422d_3 e = .matched ↔ backed check_453af2a7422d_3 e :=
  matched_iff check_453af2a7422d_3 e
example : tests check_453af2a7422d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第三条（节选）　城乡供水应当遵循城乡统筹、建管并重、节约用水、保障民生的原则，
同一记录办理事项核对
-/
def check_076c07539ec0_3 : Rule :=
  ⟨"城乡供水应当", false, .actFollow, "城乡统筹、建管并重、节约用水、保障民生的原则"⟩
theorem rule_076c07539ec0_3 (e : Evidence) :
    review check_076c07539ec0_3 e = .matched ↔ backed check_076c07539ec0_3 e :=
  matched_iff check_076c07539ec0_3 e
example : tests check_076c07539ec0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第六条（节选）　广播、电视、报刊、网络等新闻媒体，应当开展散煤污染防治公益性宣传，
同一记录办理事项核对
-/
def check_e4025a4eb01d_6 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体，应当", false, .actCarryOut, "散煤污染防治公益性宣传"⟩
theorem rule_e4025a4eb01d_6 (e : Evidence) :
    review check_e4025a4eb01d_6 e = .matched ↔ backed check_e4025a4eb01d_6 e :=
  matched_iff check_e4025a4eb01d_6 e
example : tests check_e4025a4eb01d_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第十八条（节选）　公民在涉外活动和交流交往中，应当遵守国际礼仪的基本准则，
同一记录办理事项核对
-/
def check_1c24497c05ff_18 : Rule :=
  ⟨"公民在涉外活动和交流交往中，应当", false, .actObserve, "国际礼仪的基本准则"⟩
theorem rule_1c24497c05ff_18 (e : Evidence) :
    review check_1c24497c05ff_18 e = .matched ↔ backed check_1c24497c05ff_18 e :=
  matched_iff check_1c24497c05ff_18 e
example : tests check_1c24497c05ff_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
