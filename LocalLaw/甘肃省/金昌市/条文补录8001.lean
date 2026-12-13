import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_5a0cacbf064b_30 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_5a0cacbf064b_30 (e : Evidence) :
    review check_5a0cacbf064b_30 e = branch check_5a0cacbf064b_30 ↔ matched check_5a0cacbf064b_30 e :=
  branch_iff check_5a0cacbf064b_30 e
example : tests check_5a0cacbf064b_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_70b5883bd33c_54 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_70b5883bd33c_54 (e : Evidence) :
    review check_70b5883bd33c_54 e = branch check_70b5883bd33c_54 ↔ matched check_70b5883bd33c_54 e :=
  branch_iff check_70b5883bd33c_54 e
example : tests check_70b5883bd33c_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_640436e9e365_37 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_640436e9e365_37 (e : Evidence) :
    review check_640436e9e365_37 e = branch check_640436e9e365_37 ↔ matched check_640436e9e365_37 e :=
  branch_iff check_640436e9e365_37 e
example : tests check_640436e9e365_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第四十一条（节选）　违反本条例的其他行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_50a9c0b106b1_41 : Rule :=
  ⟨"违反本条例的其他行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_50a9c0b106b1_41 (e : Evidence) :
    review check_50a9c0b106b1_41 e = branch check_50a9c0b106b1_41 ↔ matched check_50a9c0b106b1_41 e :=
  branch_iff check_50a9c0b106b1_41 e
example : tests check_50a9c0b106b1_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_376494846322_72 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_376494846322_72 (e : Evidence) :
    review check_376494846322_72 e = branch check_376494846322_72 ↔ matched check_376494846322_72 e :=
  branch_iff check_376494846322_72 e
example : tests check_376494846322_72 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
