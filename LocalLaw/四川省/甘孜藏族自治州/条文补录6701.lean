import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十六条（节选）　运输河道砂石的单位和个人应当提供有关文件、证照等合法来源证明，
同一记录办理事项核对
-/
def check_6a4b5f84a57c_16 : Rule :=
  ⟨"运输河道砂石的单位和个人应当", false, .actSupply, "有关文件、证照等合法来源证明"⟩
theorem rule_6a4b5f84a57c_16 (e : Evidence) :
    review check_6a4b5f84a57c_16 e = .matched ↔ backed check_6a4b5f84a57c_16 e :=
  matched_iff check_6a4b5f84a57c_16 e
example : tests check_6a4b5f84a57c_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
