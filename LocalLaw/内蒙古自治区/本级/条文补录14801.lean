import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十三条（节选）　防火期内，经自治区人民政府批准，可以设立临时森林草原防火检查站。
同一记录可选事项核对
-/
def check_462d6246078b_33 : Rule :=
  ⟨"防火期内，经自治区人民政府批准，可以", true, .actCreate, "临时森林草原防火检查站"⟩
theorem rule_462d6246078b_33 (e : Evidence) :
    review check_462d6246078b_33 e = .matched ↔ backed check_462d6246078b_33 e :=
  matched_iff check_462d6246078b_33 e
example : tests check_462d6246078b_33 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
