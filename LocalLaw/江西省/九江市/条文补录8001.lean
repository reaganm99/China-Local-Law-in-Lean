import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_d6def982a399_24 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d6def982a399_24 (e : Evidence) :
    review check_d6def982a399_24 e = branch check_d6def982a399_24 ↔ matched check_d6def982a399_24 e :=
  branch_iff check_d6def982a399_24 e
example : tests check_d6def982a399_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b2a8e073894f_20 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b2a8e073894f_20 (e : Evidence) :
    review check_b2a8e073894f_20 e = branch check_b2a8e073894f_20 ↔ matched check_b2a8e073894f_20 e :=
  branch_iff check_b2a8e073894f_20 e
example : tests check_b2a8e073894f_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_dc5044daa8a9_32 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_dc5044daa8a9_32 (e : Evidence) :
    review check_dc5044daa8a9_32 e = branch check_dc5044daa8a9_32 ↔ matched check_dc5044daa8a9_32 e :=
  branch_iff check_dc5044daa8a9_32 e
example : tests check_dc5044daa8a9_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第二十七条（节选）　违反本条例规定的违法行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_f39c8fc309c3_27 : Rule :=
  ⟨"违反本条例规定的违法行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f39c8fc309c3_27 (e : Evidence) :
    review check_f39c8fc309c3_27 e = branch check_f39c8fc309c3_27 ↔ matched check_f39c8fc309c3_27 e :=
  branch_iff check_f39c8fc309c3_27 e
example : tests check_f39c8fc309c3_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第五十条（节选）　违反本条例规定的其他不文明行为，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_d3719e2a9378_50 : Rule :=
  ⟨"违反本条例规定的其他不文明行为，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d3719e2a9378_50 (e : Evidence) :
    review check_d3719e2a9378_50 e = branch check_d3719e2a9378_50 ↔ matched check_d3719e2a9378_50 e :=
  branch_iff check_d3719e2a9378_50 e
example : tests check_d3719e2a9378_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_5bcb7bb5ae93_52 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_5bcb7bb5ae93_52 (e : Evidence) :
    review check_5bcb7bb5ae93_52 e = branch check_5bcb7bb5ae93_52 ↔ matched check_5bcb7bb5ae93_52 e :=
  branch_iff check_5bcb7bb5ae93_52 e
example : tests check_5bcb7bb5ae93_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
