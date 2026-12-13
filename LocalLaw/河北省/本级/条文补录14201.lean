import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十五条（节选）　县乡两级人民代表大会代表选出后的两个月内，应当召开该级新一届人民代表大会第一次会议。
同一记录办理事项核对
-/
def check_8cc259167bfe_45 : Rule :=
  ⟨"县乡两级人民代表大会代表选出后的两个月内，应当", false, .actConvene, "该级新一届人民代表大会第一次会议"⟩
theorem rule_8cc259167bfe_45 (e : Evidence) :
    review check_8cc259167bfe_45 e = .matched ↔ backed check_8cc259167bfe_45 e :=
  matched_iff check_8cc259167bfe_45 e
example : tests check_8cc259167bfe_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第三十八条（节选）　县级以上人民政府应当建立国土保护和治理信息共享平台，
同一记录办理事项核对
-/
def check_205d0eab00a0_38 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "国土保护和治理信息共享平台"⟩
theorem rule_205d0eab00a0_38 (e : Evidence) :
    review check_205d0eab00a0_38 e = .matched ↔ backed check_205d0eab00a0_38 e :=
  matched_iff check_205d0eab00a0_38 e
example : tests check_205d0eab00a0_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
