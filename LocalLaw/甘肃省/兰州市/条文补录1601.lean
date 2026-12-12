import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第五条（节选）　市、县（区）人民政府教育督导机构应当将学校安全工作列入教育督导评估的重要内容，
纳入或列入事项
-/
def check_96a78d067c72_5 : Rule := ⟨.includeIn "教育督导评估的重要内容", "市、县（区）人民政府教育督导机构", "学校安全工作"⟩
theorem rule_96a78d067c72_5 (e : Evidence) :
    review check_96a78d067c72_5 e = .missing ↔ gap check_96a78d067c72_5 e :=
  gap_iff check_96a78d067c72_5 e
example : tests check_96a78d067c72_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第五条（节选）　市、县人民政府应当将古梨树保护纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_452a65d7b3fd_5 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县人民政府", "古梨树保护"⟩
theorem rule_452a65d7b3fd_5 (e : Evidence) :
    review check_452a65d7b3fd_5 e = .missing ↔ gap check_452a65d7b3fd_5 e :=
  gap_iff check_452a65d7b3fd_5 e
example : tests check_452a65d7b3fd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第六条（节选）　市、县人民政府应当设立古梨树保护专项资金，
建立或设立事项
-/
def check_452a65d7b3fd_6 : Rule := ⟨.establish, "市、县人民政府", "古梨树保护专项资金"⟩
theorem rule_452a65d7b3fd_6 (e : Evidence) :
    review check_452a65d7b3fd_6 e = .missing ↔ gap check_452a65d7b3fd_6 e :=
  gap_iff check_452a65d7b3fd_6 e
example : tests check_452a65d7b3fd_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第二十三条（节选）　市、县人民政府应当建立古梨树保护管理补偿机制，
建立或设立事项
-/
def check_452a65d7b3fd_23 : Rule := ⟨.establish, "市、县人民政府", "古梨树保护管理补偿机制"⟩
theorem rule_452a65d7b3fd_23 (e : Evidence) :
    review check_452a65d7b3fd_23 e = .missing ↔ gap check_452a65d7b3fd_23 e :=
  gap_iff check_452a65d7b3fd_23 e
example : tests check_452a65d7b3fd_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第二十五条（节选）　供水企业、二次供水单位以及其他供水设施管护单位应当建立健全供水设施设备管理制度，
建立与健全事项
-/
def check_e6bc8387b3b0_25 : Rule := ⟨.both, "供水企业、二次供水单位以及其他供水设施管护单位", "供水设施设备管理制度"⟩
theorem rule_e6bc8387b3b0_25 (e : Evidence) :
    review check_e6bc8387b3b0_25 e = .missing ↔ gap check_e6bc8387b3b0_25 e :=
  gap_iff check_e6bc8387b3b0_25 e
example : tests check_e6bc8387b3b0_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三十六条（节选）　价格主管部门应当建立水价动态调整机制。
建立或设立事项
-/
def check_e6bc8387b3b0_36 : Rule := ⟨.establish, "价格主管部门", "水价动态调整机制"⟩
theorem rule_e6bc8387b3b0_36 (e : Evidence) :
    review check_e6bc8387b3b0_36 e = .missing ↔ gap check_e6bc8387b3b0_36 e :=
  gap_iff check_e6bc8387b3b0_36 e
example : tests check_e6bc8387b3b0_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第四条（节选）　市、县（区）人民政府应当将供热纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_196f303b1151_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "供热"⟩
theorem rule_196f303b1151_4 (e : Evidence) :
    review check_196f303b1151_4 e = .missing ↔ gap check_196f303b1151_4 e :=
  gap_iff check_196f303b1151_4 e
example : tests check_196f303b1151_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第六条（节选）　市、县（区）人民政府应当建立供热应急预案，
建立或设立事项
-/
def check_196f303b1151_6 : Rule := ⟨.establish, "市、县（区）人民政府", "供热应急预案"⟩
theorem rule_196f303b1151_6 (e : Evidence) :
    review check_196f303b1151_6 e = .missing ↔ gap check_196f303b1151_6 e :=
  gap_iff check_196f303b1151_6 e
example : tests check_196f303b1151_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第三条（节选）　市、县（区）绿化委员会应当制定义务植树规划，
制定文件
-/
def check_dfee331216e8_3 : Rule := ⟨.formulate, "市、县（区）绿化委员会", "义务植树规划"⟩
theorem rule_dfee331216e8_3 (e : Evidence) :
    review check_dfee331216e8_3 e = .missing ↔ gap check_dfee331216e8_3 e :=
  gap_iff check_dfee331216e8_3 e
example : tests check_dfee331216e8_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四条（节选）　市、县（区）人民政府应当将养老服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e0f019f0edb5_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "养老服务事业"⟩
theorem rule_e0f019f0edb5_4 (e : Evidence) :
    review check_e0f019f0edb5_4 e = .missing ↔ gap check_e0f019f0edb5_4 e :=
  gap_iff check_e0f019f0edb5_4 e
example : tests check_e0f019f0edb5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十三条（节选）　市、县（区）自然资源、住建、民政、卫生健康等部门应当建立养老服务设施配建联合督查机制，
建立或设立事项
-/
def check_e0f019f0edb5_13 : Rule := ⟨.establish, "市、县（区）自然资源、住建、民政、卫生健康等部门", "养老服务设施配建联合督查机制"⟩
theorem rule_e0f019f0edb5_13 (e : Evidence) :
    review check_e0f019f0edb5_13 e = .missing ↔ gap check_e0f019f0edb5_13 e :=
  gap_iff check_e0f019f0edb5_13 e
example : tests check_e0f019f0edb5_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十三条（节选）　市、县（区）人民政府应当建立健全医养结合机制，
建立与健全事项
-/
def check_e0f019f0edb5_33 : Rule := ⟨.both, "市、县（区）人民政府", "医养结合机制"⟩
theorem rule_e0f019f0edb5_33 (e : Evidence) :
    review check_e0f019f0edb5_33 e = .missing ↔ gap check_e0f019f0edb5_33 e :=
  gap_iff check_e0f019f0edb5_33 e
example : tests check_e0f019f0edb5_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十七条（节选）　市、县（区）人民政府应当将养老服务纳入政府购买服务指导性目录，
纳入或列入事项
-/
def check_e0f019f0edb5_47 : Rule := ⟨.includeIn "政府购买服务指导性目录", "市、县（区）人民政府", "养老服务"⟩
theorem rule_e0f019f0edb5_47 (e : Evidence) :
    review check_e0f019f0edb5_47 e = .missing ↔ gap check_e0f019f0edb5_47 e :=
  gap_iff check_e0f019f0edb5_47 e
example : tests check_e0f019f0edb5_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十一条（节选）　市、县（区）人民政府相关部门应当建立居家应急服务机制，
建立或设立事项
-/
def check_e0f019f0edb5_51 : Rule := ⟨.establish, "市、县（区）人民政府相关部门", "居家应急服务机制"⟩
theorem rule_e0f019f0edb5_51 (e : Evidence) :
    review check_e0f019f0edb5_51 e = .missing ↔ gap check_e0f019f0edb5_51 e :=
  gap_iff check_e0f019f0edb5_51 e
example : tests check_e0f019f0edb5_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十条（节选）　市、县（区）人民政府应当建立健全养老服务协同监管机制，
建立与健全事项
-/
def check_e0f019f0edb5_60 : Rule := ⟨.both, "市、县（区）人民政府", "养老服务协同监管机制"⟩
theorem rule_e0f019f0edb5_60 (e : Evidence) :
    review check_e0f019f0edb5_60 e = .missing ↔ gap check_e0f019f0edb5_60 e :=
  gap_iff check_e0f019f0edb5_60 e
example : tests check_e0f019f0edb5_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十三条（节选）　市、县（区）民政部门应当制定老年人突发公共卫生事件应急处置预案，
制定文件
-/
def check_e0f019f0edb5_63 : Rule := ⟨.formulate, "市、县（区）民政部门", "老年人突发公共卫生事件应急处置预案"⟩
theorem rule_e0f019f0edb5_63 (e : Evidence) :
    review check_e0f019f0edb5_63 e = .missing ↔ gap check_e0f019f0edb5_63 e :=
  gap_iff check_e0f019f0edb5_63 e
example : tests check_e0f019f0edb5_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七条（节选）　市、县人民政府应当设立城乡规划委员会。
建立或设立事项
-/
def check_63e4f5ba690c_7 : Rule := ⟨.establish, "市、县人民政府", "城乡规划委员会"⟩
theorem rule_63e4f5ba690c_7 (e : Evidence) :
    review check_63e4f5ba690c_7 e = .missing ↔ gap check_63e4f5ba690c_7 e :=
  gap_iff check_63e4f5ba690c_7 e
example : tests check_63e4f5ba690c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第八条（节选）　市、县人民政府应当将城乡规划的编制和管理经费纳入本级财政预算，
纳入或列入事项
-/
def check_63e4f5ba690c_8 : Rule := ⟨.includeIn "本级财政预算", "市、县人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_63e4f5ba690c_8 (e : Evidence) :
    review check_63e4f5ba690c_8 e = .missing ↔ gap check_63e4f5ba690c_8 e :=
  gap_iff check_63e4f5ba690c_8 e
example : tests check_63e4f5ba690c_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第五条（节选）　市、县（区）人民政府应当将公共汽车客运服务纳入本级国民经济和社会发展规划。
纳入或列入事项
-/
def check_22902c37acd9_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "公共汽车客运服务"⟩
theorem rule_22902c37acd9_5 (e : Evidence) :
    review check_22902c37acd9_5 e = .missing ↔ gap check_22902c37acd9_5 e :=
  gap_iff check_22902c37acd9_5 e
example : tests check_22902c37acd9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第三十六条（节选）　市、县（区）人民政府应当完善政府购买公共汽车客运服务机制，
健全或完善事项
-/
def check_22902c37acd9_36 : Rule := ⟨.improve, "市、县（区）人民政府", "政府购买公共汽车客运服务机制"⟩
theorem rule_22902c37acd9_36 (e : Evidence) :
    review check_22902c37acd9_36 e = .missing ↔ gap check_22902c37acd9_36 e :=
  gap_iff check_22902c37acd9_36 e
example : tests check_22902c37acd9_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当将安全技术改造作为重要内容纳入工业企业技术改造支持范围，
纳入或列入事项
-/
def check_8329ec8dcfcf_20 : Rule := ⟨.includeIn "工业企业技术改造支持范围", "市、县（区）人民政府及其有关部门", "安全技术改造作为重要内容"⟩
theorem rule_8329ec8dcfcf_20 (e : Evidence) :
    review check_8329ec8dcfcf_20 e = .missing ↔ gap check_8329ec8dcfcf_20 e :=
  gap_iff check_8329ec8dcfcf_20 e
example : tests check_8329ec8dcfcf_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当建立健全安全风险会商研判机制，
建立与健全事项
-/
def check_8329ec8dcfcf_25 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "安全风险会商研判机制"⟩
theorem rule_8329ec8dcfcf_25 (e : Evidence) :
    review check_8329ec8dcfcf_25 e = .missing ↔ gap check_8329ec8dcfcf_25 e :=
  gap_iff check_8329ec8dcfcf_25 e
example : tests check_8329ec8dcfcf_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立市、县（区）联动、部门协同、社会动员、区域衔接的重大安全风险联防联控机制，
建立或设立事项
-/
def check_8329ec8dcfcf_28 : Rule := ⟨.establish, "市、县（区）人民政府", "市、县（区）联动、部门协同、社会动员、区域衔接的重大安全风险联防联控机制"⟩
theorem rule_8329ec8dcfcf_28 (e : Evidence) :
    review check_8329ec8dcfcf_28 e = .missing ↔ gap check_8329ec8dcfcf_28 e :=
  gap_iff check_8329ec8dcfcf_28 e
example : tests check_8329ec8dcfcf_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当建立健全地质灾害防治体系，
建立与健全事项
-/
def check_8329ec8dcfcf_30 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "地质灾害防治体系"⟩
theorem rule_8329ec8dcfcf_30 (e : Evidence) :
    review check_8329ec8dcfcf_30 e = .missing ↔ gap check_8329ec8dcfcf_30 e :=
  gap_iff check_8329ec8dcfcf_30 e
example : tests check_8329ec8dcfcf_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十九条（节选）　场站、地铁、商贸市场、娱乐场所、旅游景点、学校、医院、养老院等人员密集场所的管理单位应当建立大客流监测预警和应急处置机制，
建立或设立事项
-/
def check_8329ec8dcfcf_39 : Rule := ⟨.establish, "场站、地铁、商贸市场、娱乐场所、旅游景点、学校、医院、养老院等人员密集场所的管理单位", "大客流监测预警和应急处置机制"⟩
theorem rule_8329ec8dcfcf_39 (e : Evidence) :
    review check_8329ec8dcfcf_39 e = .missing ↔ gap check_8329ec8dcfcf_39 e :=
  gap_iff check_8329ec8dcfcf_39 e
example : tests check_8329ec8dcfcf_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十条（节选）　市、县（区）人民政府公安机关应当建立健全大型群众性活动临时搭建的设施、建筑物等相关安全管理制度，
建立与健全事项
-/
def check_8329ec8dcfcf_40 : Rule := ⟨.both, "市、县（区）人民政府公安机关", "大型群众性活动临时搭建的设施、建筑物等相关安全管理制度"⟩
theorem rule_8329ec8dcfcf_40 (e : Evidence) :
    review check_8329ec8dcfcf_40 e = .missing ↔ gap check_8329ec8dcfcf_40 e :=
  gap_iff check_8329ec8dcfcf_40 e
example : tests check_8329ec8dcfcf_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十七条（节选）　市、县（区）人民政府应当完善突发事件应急指挥机构，
健全或完善事项
-/
def check_8329ec8dcfcf_57 : Rule := ⟨.improve, "市、县（区）人民政府", "突发事件应急指挥机构"⟩
theorem rule_8329ec8dcfcf_57 (e : Evidence) :
    review check_8329ec8dcfcf_57 e = .missing ↔ gap check_8329ec8dcfcf_57 e :=
  gap_iff check_8329ec8dcfcf_57 e
example : tests check_8329ec8dcfcf_57 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十七条（节选）　企业事业单位和其他生产经营单位应当将本单位安全管理工作纳入考核系统，
纳入或列入事项
-/
def check_8329ec8dcfcf_67 : Rule := ⟨.includeIn "考核系统", "企业事业单位和其他生产经营单位", "本单位安全管理工作"⟩
theorem rule_8329ec8dcfcf_67 (e : Evidence) :
    review check_8329ec8dcfcf_67 e = .missing ↔ gap check_8329ec8dcfcf_67 e :=
  gap_iff check_8329ec8dcfcf_67 e
example : tests check_8329ec8dcfcf_67 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十九条（节选）　市、县（区）人民政府及其有关部门应当健全应急管理行政执法体系，
健全或完善事项
-/
def check_8329ec8dcfcf_69 : Rule := ⟨.improve, "市、县（区）人民政府及其有关部门", "应急管理行政执法体系"⟩
theorem rule_8329ec8dcfcf_69 (e : Evidence) :
    review check_8329ec8dcfcf_69 e = .missing ↔ gap check_8329ec8dcfcf_69 e :=
  gap_iff check_8329ec8dcfcf_69 e
example : tests check_8329ec8dcfcf_69 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十二条（节选）　市、县（区）教育部门和学校应当将大气环境保护知识纳入学校教育内容，
纳入或列入事项
-/
def check_50618bb65177_12 : Rule := ⟨.includeIn "学校教育内容", "市、县（区）教育部门和学校", "大气环境保护知识"⟩
theorem rule_50618bb65177_12 (e : Evidence) :
    review check_50618bb65177_12 e = .missing ↔ gap check_50618bb65177_12 e :=
  gap_iff check_50618bb65177_12 e
example : tests check_50618bb65177_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十四条（节选）　市、县（区）、乡镇人民政府和街道办事处应当将大气污染防治工作纳入田字型基层治理体系，
纳入或列入事项
-/
def check_50618bb65177_24 : Rule := ⟨.includeIn "田字型基层治理体系", "市、县（区）、乡镇人民政府和街道办事处", "大气污染防治工作"⟩
theorem rule_50618bb65177_24 (e : Evidence) :
    review check_50618bb65177_24 e = .missing ↔ gap check_50618bb65177_24 e :=
  gap_iff check_50618bb65177_24 e
example : tests check_50618bb65177_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十五条（节选）　市、县（区）人民政府应当建立健全长效监管机制，
建立与健全事项
-/
def check_50618bb65177_45 : Rule := ⟨.both, "市、县（区）人民政府", "长效监管机制"⟩
theorem rule_50618bb65177_45 (e : Evidence) :
    review check_50618bb65177_45 e = .missing ↔ gap check_50618bb65177_45 e :=
  gap_iff check_50618bb65177_45 e
example : tests check_50618bb65177_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十六条（节选）　各类施工工地应当建立完备规范的月度管理（电子）台账，
建立或设立事项
-/
def check_50618bb65177_56 : Rule := ⟨.establish, "各类施工工地", "完备规范的月度管理（电子）台账"⟩
theorem rule_50618bb65177_56 (e : Evidence) :
    review check_50618bb65177_56 e = .missing ↔ gap check_50618bb65177_56 e :=
  gap_iff check_50618bb65177_56 e
example : tests check_50618bb65177_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当完善市容环境管理网络，
健全或完善事项
-/
def check_24ab4220355f_14 : Rule := ⟨.improve, "市、县（区）人民政府及其有关部门", "市容环境管理网络"⟩
theorem rule_24ab4220355f_14 (e : Evidence) :
    review check_24ab4220355f_14 e = .missing ↔ gap check_24ab4220355f_14 e :=
  gap_iff check_24ab4220355f_14 e
example : tests check_24ab4220355f_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十三条（节选）　市、县（区）人民政府及其有关部门应当建立健全综合治理工作机制和协调联动机制，
建立与健全事项
-/
def check_24ab4220355f_43 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "综合治理工作机制和协调联动机制"⟩
theorem rule_24ab4220355f_43 (e : Evidence) :
    review check_24ab4220355f_43 e = .missing ↔ gap check_24ab4220355f_43 e :=
  gap_iff check_24ab4220355f_43 e
example : tests check_24ab4220355f_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十四条（节选）　市、县（区）人民政府应当将文明城市建设经费列入本级财政预算，
纳入或列入事项
-/
def check_24ab4220355f_44 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "文明城市建设经费"⟩
theorem rule_24ab4220355f_44 (e : Evidence) :
    review check_24ab4220355f_44 e = .missing ↔ gap check_24ab4220355f_44 e :=
  gap_iff check_24ab4220355f_44 e
example : tests check_24ab4220355f_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十八条（节选）　市、县（区）精神文明建设工作机构应当建立健全道德模范、身边好人等对文明城市建设促进工作做出突出贡献的先进人物的推选、管理制度。
建立与健全事项
-/
def check_24ab4220355f_48 : Rule := ⟨.both, "市、县（区）精神文明建设工作机构", "道德模范、身边好人等对文明城市建设促进工作做出突出贡献的先进人物的推选、管理制度"⟩
theorem rule_24ab4220355f_48 (e : Evidence) :
    review check_24ab4220355f_48 e = .missing ↔ gap check_24ab4220355f_48 e :=
  gap_iff check_24ab4220355f_48 e
example : tests check_24ab4220355f_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十条（节选）　市人民政府应当制定鼓励使用节能环保和新能源机动车的优惠政策，
制定文件
-/
def check_cb1297de6897_10 : Rule := ⟨.formulate, "市人民政府", "鼓励使用节能环保和新能源机动车的优惠政策"⟩
theorem rule_cb1297de6897_10 (e : Evidence) :
    review check_cb1297de6897_10 e = .missing ↔ gap check_cb1297de6897_10 e :=
  gap_iff check_cb1297de6897_10 e
example : tests check_cb1297de6897_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十五条（节选）　市、县（区）人民政府及有关部门应当建立健全气象灾害预警信息传播机制，
建立与健全事项
-/
def check_dd3e8bf2a08b_25 : Rule := ⟨.both, "市、县（区）人民政府及有关部门", "气象灾害预警信息传播机制"⟩
theorem rule_dd3e8bf2a08b_25 (e : Evidence) :
    review check_dd3e8bf2a08b_25 e = .missing ↔ gap check_dd3e8bf2a08b_25 e :=
  gap_iff check_dd3e8bf2a08b_25 e
example : tests check_dd3e8bf2a08b_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十条（节选）　市、县（区）人民政府水行政主管部门应当建立和完善河道管理档案，
建立与健全事项
-/
def check_f772148ff8c2_10 : Rule := ⟨.both, "市、县（区）人民政府水行政主管部门", "河道管理档案"⟩
theorem rule_f772148ff8c2_10 (e : Evidence) :
    review check_f772148ff8c2_10 e = .missing ↔ gap check_f772148ff8c2_10 e :=
  gap_iff check_f772148ff8c2_10 e
example : tests check_f772148ff8c2_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十八条（节选）　市、县（区）人民政府水行政主管部门应当建立河道巡查制度，
建立或设立事项
-/
def check_f772148ff8c2_18 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门", "河道巡查制度"⟩
theorem rule_f772148ff8c2_18 (e : Evidence) :
    review check_f772148ff8c2_18 e = .missing ↔ gap check_f772148ff8c2_18 e :=
  gap_iff check_f772148ff8c2_18 e
example : tests check_f772148ff8c2_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十七条（节选）　因吹填固基、整治疏浚河道、航道和涉水工程进行河道采砂的，应当编制采砂可行性论证报告，
编制文件
-/
def check_f772148ff8c2_37 : Rule := ⟨.compile, "因吹填固基、整治疏浚河道、航道和涉水工程进行河道采砂的，", "采砂可行性论证报告"⟩
theorem rule_f772148ff8c2_37 (e : Evidence) :
    review check_f772148ff8c2_37 e = .missing ↔ gap check_f772148ff8c2_37 e :=
  gap_iff check_f772148ff8c2_37 e
example : tests check_f772148ff8c2_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第二十七条（节选）　市、县（区）人民政府应当制定燃气安全事故预防应急预案，
制定文件
-/
def check_5e104a6dae02_27 : Rule := ⟨.formulate, "市、县（区）人民政府", "燃气安全事故预防应急预案"⟩
theorem rule_5e104a6dae02_27 (e : Evidence) :
    review check_5e104a6dae02_27 e = .missing ↔ gap check_5e104a6dae02_27 e :=
  gap_iff check_5e104a6dae02_27 e
example : tests check_5e104a6dae02_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三十五条（节选）　燃气经营者改动市政燃气设施，应当制定改动方案，
制定文件
-/
def check_5e104a6dae02_35 : Rule := ⟨.formulate, "燃气经营者改动市政燃气设施，", "改动方案"⟩
theorem rule_5e104a6dae02_35 (e : Evidence) :
    review check_5e104a6dae02_35 e = .missing ↔ gap check_5e104a6dae02_35 e :=
  gap_iff check_5e104a6dae02_35 e
example : tests check_5e104a6dae02_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十一条（节选）　市、县（区）爱卫会应当建立委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度，
建立或设立事项
-/
def check_8633607682b5_11 : Rule := ⟨.establish, "市、县（区）爱卫会", "委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度"⟩
theorem rule_8633607682b5_11 (e : Evidence) :
    review check_8633607682b5_11 e = .missing ↔ gap check_8633607682b5_11 e :=
  gap_iff check_8633607682b5_11 e
example : tests check_8633607682b5_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十九条（节选）　市、县（区）人民政府应当将健康教育与健康促进工作纳入目标管理责任内容，
纳入或列入事项
-/
def check_8633607682b5_29 : Rule := ⟨.includeIn "目标管理责任内容", "市、县（区）人民政府", "健康教育与健康促进工作"⟩
theorem rule_8633607682b5_29 (e : Evidence) :
    review check_8633607682b5_29 e = .missing ↔ gap check_8633607682b5_29 e :=
  gap_iff check_8633607682b5_29 e
example : tests check_8633607682b5_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十七条（节选）　国家机关、企业事业单位、其他社会组织和社区居民委员会、村民委员会等单位应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_8633607682b5_37 : Rule := ⟨.establish, "国家机关、企业事业单位、其他社会组织和社区居民委员会、村民委员会等单位", "日常的病媒生物预防控制制度"⟩
theorem rule_8633607682b5_37 (e : Evidence) :
    review check_8633607682b5_37 e = .missing ↔ gap check_8633607682b5_37 e :=
  gap_iff check_8633607682b5_37 e
example : tests check_8633607682b5_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第十四条（节选）　市、县（区）人民政府、乡镇人民政府（街道办事处）应当健全网格化服务管理事项运行机制，
健全或完善事项
-/
def check_a6cc13ee45bf_14 : Rule := ⟨.improve, "市、县（区）人民政府、乡镇人民政府（街道办事处）", "网格化服务管理事项运行机制"⟩
theorem rule_a6cc13ee45bf_14 (e : Evidence) :
    review check_a6cc13ee45bf_14 e = .missing ↔ gap check_a6cc13ee45bf_14 e :=
  gap_iff check_a6cc13ee45bf_14 e
example : tests check_a6cc13ee45bf_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十七条（节选）　市、县（区）人民政府、乡镇人民政府（街道办事处）应当将物业管理工作纳入基层治理体系，
纳入或列入事项
-/
def check_a6cc13ee45bf_27 : Rule := ⟨.includeIn "基层治理体系", "市、县（区）人民政府、乡镇人民政府（街道办事处）", "物业管理工作"⟩
theorem rule_a6cc13ee45bf_27 (e : Evidence) :
    review check_a6cc13ee45bf_27 e = .missing ↔ gap check_a6cc13ee45bf_27 e :=
  gap_iff check_a6cc13ee45bf_27 e
example : tests check_a6cc13ee45bf_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门应当将社会心理服务纳入村（社区）公共服务体系，
纳入或列入事项
-/
def check_a6cc13ee45bf_31 : Rule := ⟨.includeIn "村（社区）公共服务体系", "市、县（区）人民政府及其有关部门", "社会心理服务"⟩
theorem rule_a6cc13ee45bf_31 (e : Evidence) :
    review check_a6cc13ee45bf_31 e = .missing ↔ gap check_a6cc13ee45bf_31 e :=
  gap_iff check_a6cc13ee45bf_31 e
example : tests check_a6cc13ee45bf_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立科技人才住房保障制度，
建立或设立事项
-/
def check_7e245bdd920b_31 : Rule := ⟨.establish, "市、县（区）人民政府", "科技人才住房保障制度"⟩
theorem rule_7e245bdd920b_31 (e : Evidence) :
    review check_7e245bdd920b_31 e = .missing ↔ gap check_7e245bdd920b_31 e :=
  gap_iff check_7e245bdd920b_31 e
example : tests check_7e245bdd920b_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十条（节选）　市、县（区）人民政府应当将科学技术经费列入本级财政预算。
纳入或列入事项
-/
def check_7e245bdd920b_40 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "科学技术经费"⟩
theorem rule_7e245bdd920b_40 (e : Evidence) :
    review check_7e245bdd920b_40 e = .missing ↔ gap check_7e245bdd920b_40 e :=
  gap_iff check_7e245bdd920b_40 e
example : tests check_7e245bdd920b_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十七条（节选）　市、县（区）科学技术行政主管部门应当建立并完善社会监督制度，
建立与健全事项
-/
def check_7e245bdd920b_47 : Rule := ⟨.both, "市、县（区）科学技术行政主管部门", "社会监督制度"⟩
theorem rule_7e245bdd920b_47 (e : Evidence) :
    review check_7e245bdd920b_47 e = .missing ↔ gap check_7e245bdd920b_47 e :=
  gap_iff check_7e245bdd920b_47 e
example : tests check_7e245bdd920b_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第四条（节选）　市、县（区）人民政府应当将航道建设纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_4f5ac9f18c67_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "航道建设"⟩
theorem rule_4f5ac9f18c67_4 (e : Evidence) :
    review check_4f5ac9f18c67_4 e = .missing ↔ gap check_4f5ac9f18c67_4 e :=
  gap_iff check_4f5ac9f18c67_4 e
example : tests check_4f5ac9f18c67_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三条（节选）　市、县（区）人民政府应当建立、健全药品和医疗器械流通监督管理协调机制和责任机制，
建立与健全事项
-/
def check_42fd2c4c8f83_3 : Rule := ⟨.both, "市、县（区）人民政府", "药品和医疗器械流通监督管理协调机制和责任机制"⟩
theorem rule_42fd2c4c8f83_3 (e : Evidence) :
    review check_42fd2c4c8f83_3 e = .missing ↔ gap check_42fd2c4c8f83_3 e :=
  gap_iff check_42fd2c4c8f83_3 e
example : tests check_42fd2c4c8f83_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三十七条（节选）　市药监部门应当建立药品和医疗器械质量安全诚信等级公示制度，
建立或设立事项
-/
def check_42fd2c4c8f83_37 : Rule := ⟨.establish, "市药监部门", "药品和医疗器械质量安全诚信等级公示制度"⟩
theorem rule_42fd2c4c8f83_37 (e : Evidence) :
    review check_42fd2c4c8f83_37 e = .missing ↔ gap check_42fd2c4c8f83_37 e :=
  gap_iff check_42fd2c4c8f83_37 e
example : tests check_42fd2c4c8f83_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第六条（节选）　有关部门和轨道交通运营单位应当建立健全轨道交通执法联动机制，
建立与健全事项
-/
def check_2472ad7ec116_6 : Rule := ⟨.both, "有关部门和轨道交通运营单位", "轨道交通执法联动机制"⟩
theorem rule_2472ad7ec116_6 (e : Evidence) :
    review check_2472ad7ec116_6 e = .missing ↔ gap check_2472ad7ec116_6 e :=
  gap_iff check_2472ad7ec116_6 e
example : tests check_2472ad7ec116_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第九条（节选）　市人民政府应当建立轨道交通运营补贴机制并制定具体实施办法。
建立或设立事项
-/
def check_2472ad7ec116_9 : Rule := ⟨.establish, "市人民政府", "轨道交通运营补贴机制并制定具体实施办法"⟩
theorem rule_2472ad7ec116_9 (e : Evidence) :
    review check_2472ad7ec116_9 e = .missing ↔ gap check_2472ad7ec116_9 e :=
  gap_iff check_2472ad7ec116_9 e
example : tests check_2472ad7ec116_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十一条（节选）　轨道交通建设单位、运营单位应当建立健全安全生产预警和应急协调机制，
建立与健全事项
-/
def check_2472ad7ec116_41 : Rule := ⟨.both, "轨道交通建设单位、运营单位", "安全生产预警和应急协调机制"⟩
theorem rule_2472ad7ec116_41 (e : Evidence) :
    review check_2472ad7ec116_41 e = .missing ↔ gap check_2472ad7ec116_41 e :=
  gap_iff check_2472ad7ec116_41 e
example : tests check_2472ad7ec116_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十四条（节选）　轨道交通运营单位负责轨道交通设施的管理和维护，应当建立健全轨道交通设施的管理和维护制度，
建立与健全事项
-/
def check_2472ad7ec116_44 : Rule := ⟨.both, "轨道交通运营单位负责轨道交通设施的管理和维护，", "轨道交通设施的管理和维护制度"⟩
theorem rule_2472ad7ec116_44 (e : Evidence) :
    review check_2472ad7ec116_44 e = .missing ↔ gap check_2472ad7ec116_44 e :=
  gap_iff check_2472ad7ec116_44 e
example : tests check_2472ad7ec116_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十九条（节选）　市住房和城乡建设、交通运输、公安和应急管理等主管部门应当将轨道交通建设、运营安全纳入重点指导、监督和检查范围，
纳入或列入事项
-/
def check_2472ad7ec116_49 : Rule := ⟨.includeIn "重点指导、监督和检查范围", "市住房和城乡建设、交通运输、公安和应急管理等主管部门", "轨道交通建设、运营安全"⟩
theorem rule_2472ad7ec116_49 (e : Evidence) :
    review check_2472ad7ec116_49 e = .missing ↔ gap check_2472ad7ec116_49 e :=
  gap_iff check_2472ad7ec116_49 e
example : tests check_2472ad7ec116_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五十条（节选）　市人民政府、轨道交通沿线的区（县）人民政府、开发区管理委员会应当将轨道交通纳入政府应急管理体系，
纳入或列入事项
-/
def check_2472ad7ec116_50 : Rule := ⟨.includeIn "政府应急管理体系", "市人民政府、轨道交通沿线的区（县）人民政府、开发区管理委员会", "轨道交通"⟩
theorem rule_2472ad7ec116_50 (e : Evidence) :
    review check_2472ad7ec116_50 e = .missing ↔ gap check_2472ad7ec116_50 e :=
  gap_iff check_2472ad7ec116_50 e
example : tests check_2472ad7ec116_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当建立健全红色文化资源分级分类保护制度，
建立与健全事项
-/
def check_e5b7f3e671d2_17 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "红色文化资源分级分类保护制度"⟩
theorem rule_e5b7f3e671d2_17 (e : Evidence) :
    review check_e5b7f3e671d2_17 e = .missing ↔ gap check_e5b7f3e671d2_17 e :=
  gap_iff check_e5b7f3e671d2_17 e
example : tests check_e5b7f3e671d2_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当健全非物质文化遗产代表性项目名录体系，
健全或完善事项
-/
def check_e5b7f3e671d2_23 : Rule := ⟨.improve, "市、县（区）人民政府文化和旅游主管部门", "非物质文化遗产代表性项目名录体系"⟩
theorem rule_e5b7f3e671d2_23 (e : Evidence) :
    review check_e5b7f3e671d2_23 e = .missing ↔ gap check_e5b7f3e671d2_23 e :=
  gap_iff check_e5b7f3e671d2_23 e
example : tests check_e5b7f3e671d2_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第四十三条（节选）　大景区管理机构应当建立大景区日常游览和经营管理制度，
建立或设立事项
-/
def check_02bf2fd9aeaf_43 : Rule := ⟨.establish, "大景区管理机构", "大景区日常游览和经营管理制度"⟩
theorem rule_02bf2fd9aeaf_43 (e : Evidence) :
    review check_02bf2fd9aeaf_43 e = .missing ↔ gap check_02bf2fd9aeaf_43 e :=
  gap_iff check_02bf2fd9aeaf_43 e
example : tests check_02bf2fd9aeaf_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当建立兰州牛肉拉面宣传推介体系，
建立或设立事项
-/
def check_738d7c8bed5c_11 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "兰州牛肉拉面宣传推介体系"⟩
theorem rule_738d7c8bed5c_11 (e : Evidence) :
    review check_738d7c8bed5c_11 e = .missing ↔ gap check_738d7c8bed5c_11 e :=
  gap_iff check_738d7c8bed5c_11 e
example : tests check_738d7c8bed5c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十一条（节选）　市、县（区）人民政府市场监管、农业农村、卫生健康等有关部门应当健全食品安全风险监测、检验检测、抽查抽检、应急处置等机制，
健全或完善事项
-/
def check_738d7c8bed5c_21 : Rule := ⟨.improve, "市、县（区）人民政府市场监管、农业农村、卫生健康等有关部门", "食品安全风险监测、检验检测、抽查抽检、应急处置等机制"⟩
theorem rule_738d7c8bed5c_21 (e : Evidence) :
    review check_738d7c8bed5c_21 e = .missing ↔ gap check_738d7c8bed5c_21 e :=
  gap_iff check_738d7c8bed5c_21 e
example : tests check_738d7c8bed5c_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当建立健全兰州牛肉拉面品牌保护和培育机制，
建立与健全事项
-/
def check_738d7c8bed5c_26 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "兰州牛肉拉面品牌保护和培育机制"⟩
theorem rule_738d7c8bed5c_26 (e : Evidence) :
    review check_738d7c8bed5c_26 e = .missing ↔ gap check_738d7c8bed5c_26 e :=
  gap_iff check_738d7c8bed5c_26 e
example : tests check_738d7c8bed5c_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十三条（节选）　开发区管委会应当建立健全知识产权保护体系，
建立与健全事项
-/
def check_b0d80e4bd7f5_23 : Rule := ⟨.both, "开发区管委会", "知识产权保护体系"⟩
theorem rule_b0d80e4bd7f5_23 (e : Evidence) :
    review check_b0d80e4bd7f5_23 e = .missing ↔ gap check_b0d80e4bd7f5_23 e :=
  gap_iff check_b0d80e4bd7f5_23 e
example : tests check_b0d80e4bd7f5_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十四条（节选）　开发区管委会应当建立城乡统筹的职业介绍机构、职业培训机构和再就业服务机构，
建立或设立事项
-/
def check_b0d80e4bd7f5_24 : Rule := ⟨.establish, "开发区管委会", "城乡统筹的职业介绍机构、职业培训机构和再就业服务机构"⟩
theorem rule_b0d80e4bd7f5_24 (e : Evidence) :
    review check_b0d80e4bd7f5_24 e = .missing ↔ gap check_b0d80e4bd7f5_24 e :=
  gap_iff check_b0d80e4bd7f5_24 e
example : tests check_b0d80e4bd7f5_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十一条（节选）　高新区应当建立健全中介、信息和信用等各类服务体系，
建立与健全事项
-/
def check_946244cafcce_11 : Rule := ⟨.both, "高新区", "中介、信息和信用等各类服务体系"⟩
theorem rule_946244cafcce_11 (e : Evidence) :
    review check_946244cafcce_11 e = .missing ↔ gap check_946244cafcce_11 e :=
  gap_iff check_946244cafcce_11 e
example : tests check_946244cafcce_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十一条（节选）　高新区应当建立健全知识产权保护和服务体系，
建立与健全事项
-/
def check_946244cafcce_21 : Rule := ⟨.both, "高新区", "知识产权保护和服务体系"⟩
theorem rule_946244cafcce_21 (e : Evidence) :
    review check_946244cafcce_21 e = .missing ↔ gap check_946244cafcce_21 e :=
  gap_iff check_946244cafcce_21 e
example : tests check_946244cafcce_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
