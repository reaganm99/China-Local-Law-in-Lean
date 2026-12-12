import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三条（节选）　乡村旅游发展应当遵循政府引导、市场主导、创新驱动、产业融合、统筹推进、突出特色，
同一记录办理事项核对
-/
def check_3a90b009dca9_3 : Rule :=
  ⟨"乡村旅游发展应当", false, .actFollow, "政府引导、市场主导、创新驱动、产业融合、统筹推进、突出特色"⟩
theorem rule_3a90b009dca9_3 (e : Evidence) :
    review check_3a90b009dca9_3 e = .matched ↔ backed check_3a90b009dca9_3 e :=
  matched_iff check_3a90b009dca9_3 e
example : tests check_3a90b009dca9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十条（节选）　编制乡村旅游发展规划，应当遵循保护与开发并重、创意与策划在先、个性与特色兼具的原则，
同一记录办理事项核对
-/
def check_3a90b009dca9_10 : Rule :=
  ⟨"编制乡村旅游发展规划，应当", false, .actFollow, "保护与开发并重、创意与策划在先、个性与特色兼具的原则"⟩
theorem rule_3a90b009dca9_10 (e : Evidence) :
    review check_3a90b009dca9_10 e = .matched ↔ backed check_3a90b009dca9_10 e :=
  matched_iff check_3a90b009dca9_10 e
example : tests check_3a90b009dca9_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》、《河北省地方立法条例》规定的基本原则，
同一记录办理事项核对
-/
def check_76f97ed2bf2d_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》、《河北省地方立法条例》规定的基本原则"⟩
theorem rule_76f97ed2bf2d_3 (e : Evidence) :
    review check_76f97ed2bf2d_3 e = .matched ↔ backed check_76f97ed2bf2d_3 e :=
  matched_iff check_76f97ed2bf2d_3 e
example : tests check_76f97ed2bf2d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十七条（节选）　社会信用信息的记录、采集、归集、披露、查询和使用等活动，应当遵循合法、安全、及时、真实、必要的原则，
同一记录办理事项核对
-/
def check_c9bfc578c8ab_17 : Rule :=
  ⟨"社会信用信息的记录、采集、归集、披露、查询和使用等活动，应当", false, .actFollow, "合法、安全、及时、真实、必要的原则"⟩
theorem rule_c9bfc578c8ab_17 (e : Evidence) :
    review check_c9bfc578c8ab_17 e = .matched ↔ backed check_c9bfc578c8ab_17 e :=
  matched_iff check_c9bfc578c8ab_17 e
example : tests check_c9bfc578c8ab_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第四条（节选）　本市非物质文化遗产保护工作应当遵循党委领导、政府主导、部门协同、社会参与的原则，
同一记录办理事项核对
-/
def check_e1996166b936_4 : Rule :=
  ⟨"本市非物质文化遗产保护工作应当", false, .actFollow, "党委领导、政府主导、部门协同、社会参与的原则"⟩
theorem rule_e1996166b936_4 (e : Evidence) :
    review check_e1996166b936_4 e = .matched ↔ backed check_e1996166b936_4 e :=
  matched_iff check_e1996166b936_4 e
example : tests check_e1996166b936_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
