import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第二条（节选）　西安历史文化名城保护利用涉及文物、风景名胜区、古树名木、地名文化遗产、非物质文化遗产等的，法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_d27836e9ba4b_2 : Rule :=
  ⟨"西安历史文化名城保护利用涉及文物、风景名胜区、古树名木、地名文化遗产、非物质文化遗产等的，", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_d27836e9ba4b_2 (e : Evidence) :
    review check_d27836e9ba4b_2 e = branch check_d27836e9ba4b_2 ↔ matched check_d27836e9ba4b_2 e :=
  branch_iff check_d27836e9ba4b_2 e
example : tests check_d27836e9ba4b_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十四条（节选）　法律、行政法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_7193f0a2cdcc_34 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_7193f0a2cdcc_34 (e : Evidence) :
    review check_7193f0a2cdcc_34 e = branch check_7193f0a2cdcc_34 ↔ matched check_7193f0a2cdcc_34 e :=
  branch_iff check_7193f0a2cdcc_34 e
example : tests check_7193f0a2cdcc_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十七条（节选）　法律另有规定的，依照其规定。
另有规定援引核对
-/
def check_7193f0a2cdcc_37 : Rule :=
  ⟨"", "法律另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_7193f0a2cdcc_37 (e : Evidence) :
    review check_7193f0a2cdcc_37 e = branch check_7193f0a2cdcc_37 ↔ matched check_7193f0a2cdcc_37 e :=
  branch_iff check_7193f0a2cdcc_37 e
example : tests check_7193f0a2cdcc_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三条（节选）　法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质遗迹保护区及历史文物景区等的管理另有规定的，适用其规定。
另有规定援引核对
-/
def check_429505fb179b_3 : Rule :=
  ⟨"", "法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质遗迹保护区及历史文物景区等的管理另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_429505fb179b_3 (e : Evidence) :
    review check_429505fb179b_3 e = branch check_429505fb179b_3 ↔ matched check_429505fb179b_3 e :=
  branch_iff check_429505fb179b_3 e
example : tests check_429505fb179b_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六十一条（节选）　违反本条例的其他行为，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_429505fb179b_61 : Rule :=
  ⟨"违反本条例的其他行为，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_429505fb179b_61 (e : Evidence) :
    review check_429505fb179b_61 e = branch check_429505fb179b_61 ↔ matched check_429505fb179b_61 e :=
  branch_iff check_429505fb179b_61 e
example : tests check_429505fb179b_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七十三条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_9d9c457ca49c_73 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_9d9c457ca49c_73 (e : Evidence) :
    review check_9d9c457ca49c_73 e = branch check_9d9c457ca49c_73 ↔ matched check_9d9c457ca49c_73 e :=
  branch_iff check_9d9c457ca49c_73 e
example : tests check_9d9c457ca49c_73 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三条（节选）　法律、法规对房屋行政管理部门直接管理的国有公房的住宅房屋的租赁、单位自管公房的住宅房屋的租赁以及对房屋租赁另有其他规定的，从其规定。
另有规定援引核对
-/
def check_43c3ff0b4ddb_3 : Rule :=
  ⟨"", "法律、法规对房屋行政管理部门直接管理的国有公房的住宅房屋的租赁、单位自管公房的住宅房屋的租赁以及对房屋租赁另有其他规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_43c3ff0b4ddb_3 (e : Evidence) :
    review check_43c3ff0b4ddb_3 e = branch check_43c3ff0b4ddb_3 ↔ matched check_43c3ff0b4ddb_3 e :=
  branch_iff check_43c3ff0b4ddb_3 e
example : tests check_43c3ff0b4ddb_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十五条（节选）　法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_9d14d03d1de7_25 : Rule :=
  ⟨"", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_9d14d03d1de7_25 (e : Evidence) :
    review check_9d14d03d1de7_25 e = branch check_9d14d03d1de7_25 ↔ matched check_9d14d03d1de7_25 e :=
  branch_iff check_9d14d03d1de7_25 e
example : tests check_9d14d03d1de7_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第七十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_bd90f033091b_78 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_bd90f033091b_78 (e : Evidence) :
    review check_bd90f033091b_78 e = branch check_bd90f033091b_78 ↔ matched check_bd90f033091b_78 e :=
  branch_iff check_bd90f033091b_78 e
example : tests check_bd90f033091b_78 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第七十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_e4c0864c3966_78 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_e4c0864c3966_78 (e : Evidence) :
    review check_e4c0864c3966_78 e = branch check_e4c0864c3966_78 ↔ matched check_e4c0864c3966_78 e :=
  branch_iff check_e4c0864c3966_78 e
example : tests check_e4c0864c3966_78 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
