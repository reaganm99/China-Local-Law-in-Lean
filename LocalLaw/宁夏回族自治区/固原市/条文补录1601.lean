import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第六条（节选）　固原市人民政府、原州区人民政府应当将固原北朝隋唐墓地的保护纳入社会发展规划，
纳入或列入事项
-/
def check_0562b9d3673a_6 : Rule := ⟨.includeIn "社会发展规划", "固原市人民政府、原州区人民政府", "固原北朝隋唐墓地的保护"⟩
theorem rule_0562b9d3673a_6 (e : Evidence) :
    review check_0562b9d3673a_6 e = .missing ↔ gap check_0562b9d3673a_6 e :=
  gap_iff check_0562b9d3673a_6 e
example : tests check_0562b9d3673a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第二十一条（节选）　原州区文物保护管理机构应当建立固原北朝隋唐墓地文物保护记录档案，
建立或设立事项
-/
def check_0562b9d3673a_21 : Rule := ⟨.establish, "原州区文物保护管理机构", "固原北朝隋唐墓地文物保护记录档案"⟩
theorem rule_0562b9d3673a_21 (e : Evidence) :
    review check_0562b9d3673a_21 e = .missing ↔ gap check_0562b9d3673a_21 e :=
  gap_iff check_0562b9d3673a_21 e
example : tests check_0562b9d3673a_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第四条（节选）　市、县（区）人民政府应当将城市市容管理纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_dca5e18cc380_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城市市容管理"⟩
theorem rule_dca5e18cc380_4 (e : Evidence) :
    review check_dca5e18cc380_4 e = .missing ↔ gap check_dca5e18cc380_4 e :=
  gap_iff check_dca5e18cc380_4 e
example : tests check_dca5e18cc380_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第二十三条（节选）　市、县（区）人民政府应当将城市环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e7fe43f9acce_23 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市环境卫生事业"⟩
theorem rule_e7fe43f9acce_23 (e : Evidence) :
    review check_e7fe43f9acce_23 e = .missing ↔ gap check_e7fe43f9acce_23 e :=
  gap_iff check_e7fe43f9acce_23 e
example : tests check_e7fe43f9acce_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第十六条（节选）　市、县（区）人民政府应当建立和完善志愿服务保障和激励机制，
建立与健全事项
-/
def check_17f1a77338db_16 : Rule := ⟨.both, "市、县（区）人民政府", "志愿服务保障和激励机制"⟩
theorem rule_17f1a77338db_16 (e : Evidence) :
    review check_17f1a77338db_16 e = .missing ↔ gap check_17f1a77338db_16 e :=
  gap_iff check_17f1a77338db_16 e
example : tests check_17f1a77338db_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第四条（节选）　市、县（区）人民政府是本行政区域内河道管理保护的责任主体，应当将河道管理保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ffc351d45fd7_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府是本行政区域内河道管理保护的责任主体，", "河道管理保护"⟩
theorem rule_ffc351d45fd7_4 (e : Evidence) :
    review check_ffc351d45fd7_4 e = .missing ↔ gap check_ffc351d45fd7_4 e :=
  gap_iff check_ffc351d45fd7_4 e
example : tests check_ffc351d45fd7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十二条（节选）　市、县（区）人民政府应当设立河长湖长制工作机构，
建立或设立事项
-/
def check_ffc351d45fd7_12 : Rule := ⟨.establish, "市、县（区）人民政府", "河长湖长制工作机构"⟩
theorem rule_ffc351d45fd7_12 (e : Evidence) :
    review check_ffc351d45fd7_12 e = .missing ↔ gap check_ffc351d45fd7_12 e :=
  gap_iff check_ffc351d45fd7_12 e
example : tests check_ffc351d45fd7_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十九条（节选）　市、县（区）人民政府应当建立河道日常保洁、养护管理制度和河道保洁常态化巡查机制，
建立或设立事项
-/
def check_ffc351d45fd7_19 : Rule := ⟨.establish, "市、县（区）人民政府", "河道日常保洁、养护管理制度和河道保洁常态化巡查机制"⟩
theorem rule_ffc351d45fd7_19 (e : Evidence) :
    review check_ffc351d45fd7_19 e = .missing ↔ gap check_ffc351d45fd7_19 e :=
  gap_iff check_ffc351d45fd7_19 e
example : tests check_ffc351d45fd7_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第五条（节选）　市、区人民政府应当将须弥山石窟保护管理经费列入本级财政预算。
纳入或列入事项
-/
def check_03a2da79ab3e_5 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "须弥山石窟保护管理经费"⟩
theorem rule_03a2da79ab3e_5 (e : Evidence) :
    review check_03a2da79ab3e_5 e = .missing ↔ gap check_03a2da79ab3e_5 e :=
  gap_iff check_03a2da79ab3e_5 e
example : tests check_03a2da79ab3e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
