import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第四条（节选）　市人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_fa6f03e0910b_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_fa6f03e0910b_4 (e : Evidence) :
    review check_fa6f03e0910b_4 e = .matched ↔ backed check_fa6f03e0910b_4 e :=
  matched_iff check_fa6f03e0910b_4 e
example : tests check_fa6f03e0910b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第七条（节选）　市、县（区）人民政府应当建立河道采砂违法行为举报制度，
同一记录办理事项核对
-/
def check_6d735a5fd9fc_7 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actBuild, "河道采砂违法行为举报制度"⟩
theorem rule_6d735a5fd9fc_7 (e : Evidence) :
    review check_6d735a5fd9fc_7 e = .matched ↔ backed check_6d735a5fd9fc_7 e :=
  matched_iff check_6d735a5fd9fc_7 e
example : tests check_6d735a5fd9fc_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第四条（节选）　第三方平台提供者应当设置专门的食品安全管理机构，
同一记录办理事项核对
-/
def check_15836e2851bd_4 : Rule :=
  ⟨"第三方平台提供者应当", false, .actSetUp, "专门的食品安全管理机构"⟩
theorem rule_15836e2851bd_4 (e : Evidence) :
    review check_15836e2851bd_4 e = .matched ↔ backed check_15836e2851bd_4 e :=
  matched_iff check_15836e2851bd_4 e
example : tests check_15836e2851bd_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第十二条（节选）　建设单位和个人在鲁史古镇内建设施工应当采取有效措施保护文化古迹、古树名木、水体地貌，
同一记录办理事项核对
-/
def check_eee20221e20c_12 : Rule :=
  ⟨"建设单位和个人在鲁史古镇内建设施工应当", false, .actTake, "有效措施保护文化古迹、古树名木、水体地貌"⟩
theorem rule_eee20221e20c_12 (e : Evidence) :
    review check_eee20221e20c_12 e = .matched ↔ backed check_eee20221e20c_12 e :=
  matched_iff check_eee20221e20c_12 e
example : tests check_eee20221e20c_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
