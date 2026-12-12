import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第七条（节选）　村民委员会在乡（镇）人民政府指导下，可以制定含有农村自建房屋管理内容的村规民约，
同一记录可选事项核对
-/
def check_866070201625_7 : Rule :=
  ⟨"村民委员会在乡（镇）人民政府指导下，可以", true, .actMake, "含有农村自建房屋管理内容的村规民约"⟩
theorem rule_866070201625_7 (e : Evidence) :
    review check_866070201625_7 e = .matched ↔ backed check_866070201625_7 e :=
  matched_iff check_866070201625_7 e
example : tests check_866070201625_7 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .unused, .unused, .unused, .unused] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十八条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_f3155e3327e6_68 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_f3155e3327e6_68 (e : Evidence) :
    review check_f3155e3327e6_68 e = .matched ↔ backed check_f3155e3327e6_68 e :=
  matched_iff check_f3155e3327e6_68 e
example : tests check_f3155e3327e6_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十四条（节选）　广播、电视、电信运营商应当建立极端天气预警信息发布绿色通道，
同一记录办理事项核对
-/
def check_1c19816269e7_14 : Rule :=
  ⟨"广播、电视、电信运营商应当", false, .actBuild, "极端天气预警信息发布绿色通道"⟩
theorem rule_1c19816269e7_14 (e : Evidence) :
    review check_1c19816269e7_14 e = .matched ↔ backed check_1c19816269e7_14 e :=
  matched_iff check_1c19816269e7_14 e
example : tests check_1c19816269e7_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当开展燃煤污染防治公益性宣传，
同一记录办理事项核对
-/
def check_dd849316cd96_7 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "燃煤污染防治公益性宣传"⟩
theorem rule_dd849316cd96_7 (e : Evidence) :
    review check_dd849316cd96_7 e = .matched ↔ backed check_dd849316cd96_7 e :=
  matched_iff check_dd849316cd96_7 e
example : tests check_dd849316cd96_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
