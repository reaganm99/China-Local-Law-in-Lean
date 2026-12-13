import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十三条（节选）　配建的居民住宅区幼儿园建设竣工后，建设单位应当邀请自然资源、住房和城乡建设、教育行政部门共同参与验收，
同一记录办理事项核对
-/
def check_25a9e8f2d5c8_23 : Rule :=
  ⟨"配建的居民住宅区幼儿园建设竣工后，建设单位应当", false, .actInvite, "自然资源、住房和城乡建设、教育行政部门共同参与验收"⟩
theorem rule_25a9e8f2d5c8_23 (e : Evidence) :
    review check_25a9e8f2d5c8_23 e = .matched ↔ backed check_25a9e8f2d5c8_23 e :=
  matched_iff check_25a9e8f2d5c8_23 e
example : tests check_25a9e8f2d5c8_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
