import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十条（节选）　五台山风景名胜区内，禁止建设破坏视线走廊、景观、妨碍游览的建筑物、构筑物及其他设施。
直接禁止行为
-/
def check_0862ef7bf1b2_10 : Rule := ⟨.direct, "五台山风景名胜区内，", "", "建设破坏视线走廊、景观、妨碍游览的建筑物、构筑物及其他设施"⟩
theorem rule_0862ef7bf1b2_10 (e : Evidence) :
    review check_0862ef7bf1b2_10 e = .conflict ↔ conflictFacts check_0862ef7bf1b2_10 e :=
  conflict_iff check_0862ef7bf1b2_10 e
example : tests check_0862ef7bf1b2_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十九条（节选）　禁止假冒宗教教职人员从事宗教活动或者骗取钱财等违法活动。
直接禁止行为
-/
def check_0862ef7bf1b2_19 : Rule := ⟨.direct, "", "", "假冒宗教教职人员从事宗教活动或者骗取钱财等违法活动"⟩
theorem rule_0862ef7bf1b2_19 (e : Evidence) :
    review check_0862ef7bf1b2_19 e = .conflict ↔ conflictFacts check_0862ef7bf1b2_19 e :=
  conflict_iff check_0862ef7bf1b2_19 e
example : tests check_0862ef7bf1b2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十九条（节选）　禁止机动车辆在草甸上行驶。
直接禁止行为
-/
def check_a749ce24d6e2_19 : Rule := ⟨.direct, "", "", "机动车辆在草甸上行驶"⟩
theorem rule_a749ce24d6e2_19 (e : Evidence) :
    review check_a749ce24d6e2_19 e = .conflict ↔ conflictFacts check_a749ce24d6e2_19 e :=
  conflict_iff check_a749ce24d6e2_19 e
example : tests check_a749ce24d6e2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第二十二条（节选）　未通过竣工验收的农村自建房屋不得用于从事经营活动。
直接禁止行为
-/
def check_43854c23a3e5_22 : Rule := ⟨.direct, "未通过竣工验收的农村自建房屋", "", "用于从事经营活动"⟩
theorem rule_43854c23a3e5_22 (e : Evidence) :
    review check_43854c23a3e5_22 e = .conflict ↔ conflictFacts check_43854c23a3e5_22 e :=
  conflict_iff check_43854c23a3e5_22 e
example : tests check_43854c23a3e5_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十三条（节选）　在地热水资源开采达到控制总量的区域内，禁止新增地热水开采井。
直接禁止行为
-/
def check_dd9d1d476297_13 : Rule := ⟨.direct, "在地热水资源开采达到控制总量的区域内，", "", "新增地热水开采井"⟩
theorem rule_dd9d1d476297_13 (e : Evidence) :
    review check_dd9d1d476297_13 e = .conflict ↔ conflictFacts check_dd9d1d476297_13 e :=
  conflict_iff check_dd9d1d476297_13 e
example : tests check_dd9d1d476297_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十六条（节选）　禁止私接地热水管网窃取地热水资源。
直接禁止行为
-/
def check_dd9d1d476297_26 : Rule := ⟨.direct, "", "", "私接地热水管网窃取地热水资源"⟩
theorem rule_dd9d1d476297_26 (e : Evidence) :
    review check_dd9d1d476297_26 e = .conflict ↔ conflictFacts check_dd9d1d476297_26 e :=
  conflict_iff check_dd9d1d476297_26 e
example : tests check_dd9d1d476297_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十九条（节选）　任何单位和个人不得擅自设置机动车停车场、变更机动车停车场项目、改变公共停车场的用途；
擅自行为限制
-/
def check_e15bc0ea569d_19 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "设置机动车停车场、变更机动车停车场项目、改变公共停车场的用途"⟩
theorem rule_e15bc0ea569d_19 (e : Evidence) :
    review check_e15bc0ea569d_19 e = .conflict ↔ conflictFacts check_e15bc0ea569d_19 e :=
  conflict_iff check_e15bc0ea569d_19 e
example : tests check_e15bc0ea569d_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十五条（节选）　与城市道路相邻的单位和个人不得将门前责任区内设置的道路停车泊位据为专用。
直接禁止行为
-/
def check_e15bc0ea569d_25 : Rule := ⟨.direct, "与城市道路相邻的单位和个人", "", "将门前责任区内设置的道路停车泊位据为专用"⟩
theorem rule_e15bc0ea569d_25 (e : Evidence) :
    review check_e15bc0ea569d_25 e = .conflict ↔ conflictFacts check_e15bc0ea569d_25 e :=
  conflict_iff check_e15bc0ea569d_25 e
example : tests check_e15bc0ea569d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第七条（节选）　不得生产、销售不符合国家标准的电动车。
直接禁止行为
-/
def check_b9a31a5a3abc_7 : Rule := ⟨.direct, "", "", "生产、销售不符合国家标准的电动车"⟩
theorem rule_b9a31a5a3abc_7 (e : Evidence) :
    review check_b9a31a5a3abc_7 e = .conflict ↔ conflictFacts check_b9a31a5a3abc_7 e :=
  conflict_iff check_b9a31a5a3abc_7 e
example : tests check_b9a31a5a3abc_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第二十三条（节选）　禁止使用其他电动车的号牌、行驶证。
直接禁止行为
-/
def check_b9a31a5a3abc_23 : Rule := ⟨.direct, "", "", "使用其他电动车的号牌、行驶证"⟩
theorem rule_b9a31a5a3abc_23 (e : Evidence) :
    review check_b9a31a5a3abc_23 e = .conflict ↔ conflictFacts check_b9a31a5a3abc_23 e :=
  conflict_iff check_b9a31a5a3abc_23 e
example : tests check_b9a31a5a3abc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第十六条（节选）　已建成的节水设施不得擅自停止使用。
擅自行为限制
-/
def check_7661bf7ace8c_16 : Rule := ⟨.unilateral, "已建成的节水设施", "擅自", "停止使用"⟩
theorem rule_7661bf7ace8c_16 (e : Evidence) :
    review check_7661bf7ace8c_16 e = .conflict ↔ conflictFacts check_7661bf7ace8c_16 e :=
  conflict_iff check_7661bf7ace8c_16 e
example : tests check_7661bf7ace8c_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第十九条（节选）　禁止在湿地公园范围内开垦种植农作物。
直接禁止行为
-/
def check_f2c6e0804ee0_19 : Rule := ⟨.direct, "", "", "在湿地公园范围内开垦种植农作物"⟩
theorem rule_f2c6e0804ee0_19 (e : Evidence) :
    review check_f2c6e0804ee0_19 e = .conflict ↔ conflictFacts check_f2c6e0804ee0_19 e :=
  conflict_iff check_f2c6e0804ee0_19 e
example : tests check_f2c6e0804ee0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
