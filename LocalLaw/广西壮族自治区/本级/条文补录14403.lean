import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十一条（节选）　各有关部门、各类学校应当落实预防青少年违法犯罪的工作措施，
同一记录办理事项核对
-/
def check_64d571494e35_31 : Rule :=
  ⟨"各有关部门、各类学校应当", false, .actImplement, "预防青少年违法犯罪的工作措施"⟩
theorem rule_64d571494e35_31 (e : Evidence) :
    review check_64d571494e35_31 e = .matched ↔ backed check_64d571494e35_31 e :=
  matched_iff check_64d571494e35_31 e
example : tests check_64d571494e35_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十四条（节选）　符合国家规定标准的优质农产品，可以申请使用绿色食品和有机农产品标志。
同一记录可选事项核对
-/
def check_f121466f2ac8_14 : Rule :=
  ⟨"符合国家规定标准的优质农产品，可以", true, .actApplyFor, "使用绿色食品和有机农产品标志"⟩
theorem rule_f121466f2ac8_14 (e : Evidence) :
    review check_f121466f2ac8_14 e = .matched ↔ backed check_f121466f2ac8_14 e :=
  matched_iff check_f121466f2ac8_14 e
example : tests check_f121466f2ac8_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
