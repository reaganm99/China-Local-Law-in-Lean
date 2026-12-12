import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第七条（节选）　自治州立法应当完善党委领导、人大主导、政府依托、各方参与的立法工作格局，
同一记录办理事项核对
-/
def check_5618bb46c001_7 : Rule :=
  ⟨"自治州立法应当", false, .actImprove, "党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_5618bb46c001_7 (e : Evidence) :
    review check_5618bb46c001_7 e = .matched ↔ backed check_5618bb46c001_7 e :=
  matched_iff check_5618bb46c001_7 e
example : tests check_5618bb46c001_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十七条（节选）　自治州人民代表大会，可以组织关于特定问题的调查委员会。
同一记录可选事项核对
-/
def check_6c7a4130b23d_67 : Rule :=
  ⟨"自治州人民代表大会，可以", true, .actOrganize, "关于特定问题的调查委员会"⟩
theorem rule_6c7a4130b23d_67 (e : Evidence) :
    review check_6c7a4130b23d_67 e = .matched ↔ backed check_6c7a4130b23d_67 e :=
  matched_iff check_6c7a4130b23d_67 e
example : tests check_6c7a4130b23d_67 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第四条（节选）　公益活动应当遵循自愿、平等、诚信、合法、非营利的原则。
同一记录办理事项核对
-/
def check_503b1aa3c4d5_4 : Rule :=
  ⟨"公益活动应当", false, .actFollow, "自愿、平等、诚信、合法、非营利的原则"⟩
theorem rule_503b1aa3c4d5_4 (e : Evidence) :
    review check_503b1aa3c4d5_4 e = .matched ↔ backed check_503b1aa3c4d5_4 e :=
  matched_iff check_503b1aa3c4d5_4 e
example : tests check_503b1aa3c4d5_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
