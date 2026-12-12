import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第六条（节选）　市、县级人民政府应当完善优化营商环境工作激励机制，
健全或完善事项
-/
def check_0d0b2a2cfba9_6 : Rule := ⟨.improve, "市、县级人民政府", "优化营商环境工作激励机制"⟩
theorem rule_0d0b2a2cfba9_6 (e : Evidence) :
    review check_0d0b2a2cfba9_6 e = .missing ↔ gap check_0d0b2a2cfba9_6 e :=
  gap_iff check_0d0b2a2cfba9_6 e
example : tests check_0d0b2a2cfba9_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十一条（节选）　市、县级人民政府应当健全中小微企业梯度培育体系，
健全或完善事项
-/
def check_0d0b2a2cfba9_21 : Rule := ⟨.improve, "市、县级人民政府", "中小微企业梯度培育体系"⟩
theorem rule_0d0b2a2cfba9_21 (e : Evidence) :
    review check_0d0b2a2cfba9_21 e = .missing ↔ gap check_0d0b2a2cfba9_21 e :=
  gap_iff check_0d0b2a2cfba9_21 e
example : tests check_0d0b2a2cfba9_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十四条（节选）　市、县级人民政府应当将农村生活垃圾管理经费纳入本级政府财政预算，
纳入或列入事项
-/
def check_cf4c0f4f1741_24 : Rule := ⟨.includeIn "本级政府财政预算", "市、县级人民政府", "农村生活垃圾管理经费"⟩
theorem rule_cf4c0f4f1741_24 (e : Evidence) :
    review check_cf4c0f4f1741_24 e = .missing ↔ gap check_cf4c0f4f1741_24 e :=
  gap_iff check_cf4c0f4f1741_24 e
example : tests check_cf4c0f4f1741_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第七条（节选）　市、县级人民政府市容和环境卫生行政主管部门应当建立和完善城市市容和环境卫生网络管理信息平台，
建立与健全事项
-/
def check_e4f9fb83b21e_7 : Rule := ⟨.both, "市、县级人民政府市容和环境卫生行政主管部门", "城市市容和环境卫生网络管理信息平台"⟩
theorem rule_e4f9fb83b21e_7 (e : Evidence) :
    review check_e4f9fb83b21e_7 e = .missing ↔ gap check_e4f9fb83b21e_7 e :=
  gap_iff check_e4f9fb83b21e_7 e
example : tests check_e4f9fb83b21e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第三条（节选）　市、县级人民政府应当将客家菜的传承发展与产业促进工作纳入国民经济和社会发展相关规划，
纳入或列入事项
-/
def check_825d5d748cb5_3 : Rule := ⟨.includeIn "国民经济和社会发展相关规划", "市、县级人民政府", "客家菜的传承发展与产业促进工作"⟩
theorem rule_825d5d748cb5_3 (e : Evidence) :
    review check_825d5d748cb5_3 e = .missing ↔ gap check_825d5d748cb5_3 e :=
  gap_iff check_825d5d748cb5_3 e
example : tests check_825d5d748cb5_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第五条（节选）　市、县级人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_33f646c2e048_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "文明行为促进工作"⟩
theorem rule_33f646c2e048_5 (e : Evidence) :
    review check_33f646c2e048_5 e = .missing ↔ gap check_33f646c2e048_5 e :=
  gap_iff check_33f646c2e048_5 e
example : tests check_33f646c2e048_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第三十条（节选）　对于列入重点治理清单的不文明行为，市、县级人民政府以及有关部门应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_33f646c2e048_30 : Rule := ⟨.both, "对于列入重点治理清单的不文明行为，市、县级人民政府以及有关部门", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_33f646c2e048_30 (e : Evidence) :
    review check_33f646c2e048_30 e = .missing ↔ gap check_33f646c2e048_30 e :=
  gap_iff check_33f646c2e048_30 e
example : tests check_33f646c2e048_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第八条（节选）　市、县级人民政府应当将森林防火基础设施建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5a80f99b64eb_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "森林防火基础设施建设"⟩
theorem rule_5a80f99b64eb_8 (e : Evidence) :
    review check_5a80f99b64eb_8 e = .missing ↔ gap check_5a80f99b64eb_8 e :=
  gap_iff check_5a80f99b64eb_8 e
example : tests check_5a80f99b64eb_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第二十二条（节选）　在森林特别防护期内，市、县级人民政府森林防灭火指挥部和有森林防火任务的镇人民政府、街道办事处和自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构应当建立森林防火值班制度，
建立或设立事项
-/
def check_5a80f99b64eb_22 : Rule := ⟨.establish, "在森林特别防护期内，市、县级人民政府森林防灭火指挥部和有森林防火任务的镇人民政府、街道办事处和自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构", "森林防火值班制度"⟩
theorem rule_5a80f99b64eb_22 (e : Evidence) :
    review check_5a80f99b64eb_22 e = .missing ↔ gap check_5a80f99b64eb_22 e :=
  gap_iff check_5a80f99b64eb_22 e
example : tests check_5a80f99b64eb_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三条（节选）　市、县级人民政府应当建立完善青少年足球体教融合联席会议制度。
建立与健全事项
-/
def check_3a98f472df22_3 : Rule := ⟨.both, "市、县级人民政府", "青少年足球体教融合联席会议制度"⟩
theorem rule_3a98f472df22_3 (e : Evidence) :
    review check_3a98f472df22_3 e = .missing ↔ gap check_3a98f472df22_3 e :=
  gap_iff check_3a98f472df22_3 e
example : tests check_3a98f472df22_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第七条（节选）　体育、教育行政部门应当建立和完善青少年足球运动大数据管理系统和信息公开平台，
建立与健全事项
-/
def check_3a98f472df22_7 : Rule := ⟨.both, "体育、教育行政部门", "青少年足球运动大数据管理系统和信息公开平台"⟩
theorem rule_3a98f472df22_7 (e : Evidence) :
    review check_3a98f472df22_7 e = .missing ↔ gap check_3a98f472df22_7 e :=
  gap_iff check_3a98f472df22_7 e
example : tests check_3a98f472df22_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
