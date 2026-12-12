import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第五条（节选）　明中都城和明皇陵遗址保护应当遵循长期规划与分步实施、有效保护与合理利用相结合的原则，
同一记录办理事项核对
-/
def check_71b5291fa827_5 : Rule :=
  ⟨"明中都城和明皇陵遗址保护应当", false, .actFollow, "长期规划与分步实施、有效保护与合理利用相结合的原则"⟩
theorem rule_71b5291fa827_5 (e : Evidence) :
    review check_71b5291fa827_5 e = .matched ↔ backed check_71b5291fa827_5 e :=
  matched_iff check_71b5291fa827_5 e
example : tests check_71b5291fa827_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第三条（节选）　促进乡村旅游发展应当遵循社会效益、经济效益、生态效益相统一的原则，
同一记录办理事项核对
-/
def check_6aea984817b4_3 : Rule :=
  ⟨"促进乡村旅游发展应当", false, .actFollow, "社会效益、经济效益、生态效益相统一的原则"⟩
theorem rule_6aea984817b4_3 (e : Evidence) :
    review check_6aea984817b4_3 e = .matched ↔ backed check_6aea984817b4_3 e :=
  matched_iff check_6aea984817b4_3 e
example : tests check_6aea984817b4_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十九条（节选）　建立政务服务事项容缺受理工作机制，实施部门应当制定容缺受理事项及申请材料清单，
同一记录办理事项核对
-/
def check_3a4a2cfe2c46_29 : Rule :=
  ⟨"建立政务服务事项容缺受理工作机制，实施部门应当", false, .actMake, "容缺受理事项及申请材料清单"⟩
theorem rule_3a4a2cfe2c46_29 (e : Evidence) :
    review check_3a4a2cfe2c46_29 e = .matched ↔ backed check_3a4a2cfe2c46_29 e :=
  matched_iff check_3a4a2cfe2c46_29 e
example : tests check_3a4a2cfe2c46_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第六条（节选）　风景名胜区应当设立界桩，
同一记录办理事项核对
-/
def check_a247c38206bb_6 : Rule :=
  ⟨"风景名胜区应当", false, .actCreate, "界桩"⟩
theorem rule_a247c38206bb_6 (e : Evidence) :
    review check_a247c38206bb_6 e = .matched ↔ backed check_a247c38206bb_6 e :=
  matched_iff check_a247c38206bb_6 e
example : tests check_a247c38206bb_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
