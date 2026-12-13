import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第七条（节选）　县（市）人民政府可以划定禁止露天烧烤食品的区域并向社会公示。
同一记录可选事项核对
-/
def check_fe5cde4812da_7 : Rule :=
  ⟨"县（市）人民政府可以", true, .actDemarcate, "禁止露天烧烤食品的区域并向社会公示"⟩
theorem rule_fe5cde4812da_7 (e : Evidence) :
    review check_fe5cde4812da_7 e = .matched ↔ backed check_fe5cde4812da_7 e :=
  matched_iff check_fe5cde4812da_7 e
example : tests check_fe5cde4812da_7 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
