import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十七条（节选）　市、区、镇（街道办事处）人民政府应当加强对海上休闲活动的管理，
加强工作
-/
def check_476dde04e2fc_47 : Rule := ⟨"市、区、镇（街道办事处）人民政府", .strengthen, "对海上休闲活动的管理"⟩
theorem rule_476dde04e2fc_47 (e : Evidence) :
    review check_476dde04e2fc_47 e = .missing ↔ gap check_476dde04e2fc_47 e :=
  gap_iff check_476dde04e2fc_47 e
example : tests check_476dde04e2fc_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十九条（节选）　市、区人民政府应当加强入海河流总氮、总磷排放的管控，
加强工作
-/
def check_e3ad5a99602b_19 : Rule := ⟨"市、区人民政府", .strengthen, "入海河流总氮、总磷排放的管控"⟩
theorem rule_e3ad5a99602b_19 (e : Evidence) :
    review check_e3ad5a99602b_19 e = .missing ↔ gap check_e3ad5a99602b_19 e :=
  gap_iff check_e3ad5a99602b_19 e
example : tests check_e3ad5a99602b_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十一条（节选）　市、区人民政府应当加强污水收集和集中处理设施的规划、建设，
加强工作
-/
def check_e3ad5a99602b_21 : Rule := ⟨"市、区人民政府", .strengthen, "污水收集和集中处理设施的规划、建设"⟩
theorem rule_e3ad5a99602b_21 (e : Evidence) :
    review check_e3ad5a99602b_21 e = .missing ↔ gap check_e3ad5a99602b_21 e :=
  gap_iff check_e3ad5a99602b_21 e
example : tests check_e3ad5a99602b_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十二条（节选）　市、区人民政府及其农业农村等有关部门应当加强对农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品的指导，
加强工作
-/
def check_e3ad5a99602b_22 : Rule := ⟨"市、区人民政府及其农业农村等有关部门", .strengthen, "对农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品的指导"⟩
theorem rule_e3ad5a99602b_22 (e : Evidence) :
    review check_e3ad5a99602b_22 e = .missing ↔ gap check_e3ad5a99602b_22 e :=
  gap_iff check_e3ad5a99602b_22 e
example : tests check_e3ad5a99602b_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第十八条（节选）　建设行政主管部门应当组织专职工作人员参加培训，
组织活动
-/
def check_19c266686d9d_18 : Rule := ⟨"建设行政主管部门", .organize, "专职工作人员参加培训"⟩
theorem rule_19c266686d9d_18 (e : Evidence) :
    review check_19c266686d9d_18 e = .missing ↔ gap check_19c266686d9d_18 e :=
  gap_iff check_19c266686d9d_18 e
example : tests check_19c266686d9d_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十八条（节选）　市、区人民政府应当加强湿地生态系统保护，
加强工作
-/
def check_993539fdd7ec_18 : Rule := ⟨"市、区人民政府", .strengthen, "湿地生态系统保护"⟩
theorem rule_993539fdd7ec_18 (e : Evidence) :
    review check_993539fdd7ec_18 e = .missing ↔ gap check_993539fdd7ec_18 e :=
  gap_iff check_993539fdd7ec_18 e
example : tests check_993539fdd7ec_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
