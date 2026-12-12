import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第四条（节选）　市人民政府、南汀河流域县（区）人民政府（以下简称市、县区人民政府）应当将南汀河流域的保护管理纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_48c4a5102875_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、南汀河流域县（区）人民政府（以下简称市、县区人民政府）", "南汀河流域的保护管理"⟩
theorem rule_48c4a5102875_4 (e : Evidence) :
    review check_48c4a5102875_4 e = .missing ↔ gap check_48c4a5102875_4 e :=
  gap_iff check_48c4a5102875_4 e
example : tests check_48c4a5102875_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三十四条（节选）　经批准利用拦河闸坝工程取用水的单位和个人，应当编制防洪应急预案和汛期调度运用方案，
编制文件
-/
def check_48c4a5102875_34 : Rule := ⟨.compile, "经批准利用拦河闸坝工程取用水的单位和个人，", "防洪应急预案和汛期调度运用方案"⟩
theorem rule_48c4a5102875_34 (e : Evidence) :
    review check_48c4a5102875_34 e = .missing ↔ gap check_48c4a5102875_34 e :=
  gap_iff check_48c4a5102875_34 e
example : tests check_48c4a5102875_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第五条（节选）　市、县（区）人民政府应当将古茶树保护纳入当地国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_b9e8f28ef4ae_5 : Rule := ⟨.includeIn "当地国民经济和社会发展总体规划", "市、县（区）人民政府", "古茶树保护"⟩
theorem rule_b9e8f28ef4ae_5 (e : Evidence) :
    review check_b9e8f28ef4ae_5 e = .missing ↔ gap check_b9e8f28ef4ae_5 e :=
  gap_iff check_b9e8f28ef4ae_5 e
example : tests check_b9e8f28ef4ae_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第八条（节选）　市、县（区）人民政府应当设立古茶树保护专项资金，
建立或设立事项
-/
def check_b9e8f28ef4ae_8 : Rule := ⟨.establish, "市、县（区）人民政府", "古茶树保护专项资金"⟩
theorem rule_b9e8f28ef4ae_8 (e : Evidence) :
    review check_b9e8f28ef4ae_8 e = .missing ↔ gap check_b9e8f28ef4ae_8 e :=
  gap_iff check_b9e8f28ef4ae_8 e
example : tests check_b9e8f28ef4ae_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第九条（节选）　市、县（区）人民政府应当建立古茶树保护管理补偿机制。
建立或设立事项
-/
def check_b9e8f28ef4ae_9 : Rule := ⟨.establish, "市、县（区）人民政府", "古茶树保护管理补偿机制"⟩
theorem rule_b9e8f28ef4ae_9 (e : Evidence) :
    review check_b9e8f28ef4ae_9 e = .missing ↔ gap check_b9e8f28ef4ae_9 e :=
  gap_iff check_b9e8f28ef4ae_9 e
example : tests check_b9e8f28ef4ae_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第四条（节选）　市、县（区）人民政府应当将城乡清洁纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8ddda9670c42_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城乡清洁"⟩
theorem rule_8ddda9670c42_4 (e : Evidence) :
    review check_8ddda9670c42_4 e = .missing ↔ gap check_8ddda9670c42_4 e :=
  gap_iff check_8ddda9670c42_4 e
example : tests check_8ddda9670c42_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十条（节选）　市、县（区）人民政府及其有关行政主管部门，乡（镇）人民政府、街道办事处、农场管理委员会应当建立和完善城乡清洁巡查制度，
建立与健全事项
-/
def check_8ddda9670c42_10 : Rule := ⟨.both, "市、县（区）人民政府及其有关行政主管部门，乡（镇）人民政府、街道办事处、农场管理委员会", "城乡清洁巡查制度"⟩
theorem rule_8ddda9670c42_10 (e : Evidence) :
    review check_8ddda9670c42_10 e = .missing ↔ gap check_8ddda9670c42_10 e :=
  gap_iff check_8ddda9670c42_10 e
example : tests check_8ddda9670c42_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第三十五条（节选）　市、县（区）农业农村行政主管部门应当建立农药、化肥等包装物和农用薄膜、育苗器具等农业废弃物的回收机制；
建立或设立事项
-/
def check_8ddda9670c42_35 : Rule := ⟨.establish, "市、县（区）农业农村行政主管部门", "农药、化肥等包装物和农用薄膜、育苗器具等农业废弃物的回收机制"⟩
theorem rule_8ddda9670c42_35 (e : Evidence) :
    review check_8ddda9670c42_35 e = .missing ↔ gap check_8ddda9670c42_35 e :=
  gap_iff check_8ddda9670c42_35 e
example : tests check_8ddda9670c42_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3a5fdf284e94_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_3a5fdf284e94_5 (e : Evidence) :
    review check_3a5fdf284e94_5 e = .missing ↔ gap check_3a5fdf284e94_5 e :=
  gap_iff check_3a5fdf284e94_5 e
example : tests check_3a5fdf284e94_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第十六条（节选）　河道整治、清淤疏浚、涉水工程涉及河道采砂的，应当编制采砂可行性论证报告，
编制文件
-/
def check_6d735a5fd9fc_16 : Rule := ⟨.compile, "河道整治、清淤疏浚、涉水工程涉及河道采砂的，", "采砂可行性论证报告"⟩
theorem rule_6d735a5fd9fc_16 (e : Evidence) :
    review check_6d735a5fd9fc_16 e = .missing ↔ gap check_6d735a5fd9fc_16 e :=
  gap_iff check_6d735a5fd9fc_16 e
example : tests check_6d735a5fd9fc_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第二十四条（节选）　市、县（区）人民政府应当健全社会心理服务体系和危机干预机制，
健全或完善事项
-/
def check_4811a425e0f0_24 : Rule := ⟨.improve, "市、县（区）人民政府", "社会心理服务体系和危机干预机制"⟩
theorem rule_4811a425e0f0_24 (e : Evidence) :
    review check_4811a425e0f0_24 e = .missing ↔ gap check_4811a425e0f0_24 e :=
  gap_iff check_4811a425e0f0_24 e
example : tests check_4811a425e0f0_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第五条（节选）　市、县（区）人民政府应当将集中式饮用水水源地的保护管理纳入国民经济和社会发展规划、国土空间规划、水资源保护规划，
纳入或列入事项
-/
def check_4911e91e39dc_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划、水资源保护规划", "市、县（区）人民政府", "集中式饮用水水源地的保护管理"⟩
theorem rule_4911e91e39dc_5 (e : Evidence) :
    review check_4911e91e39dc_5 e = .missing ↔ gap check_4911e91e39dc_5 e :=
  gap_iff check_4911e91e39dc_5 e
example : tests check_4911e91e39dc_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第六条（节选）　市、县（区）人民政府应当建立健全集中式饮用水水源地保护目标责任、考核评价和生态补偿等机制，
建立与健全事项
-/
def check_4911e91e39dc_6 : Rule := ⟨.both, "市、县（区）人民政府", "集中式饮用水水源地保护目标责任、考核评价和生态补偿等机制"⟩
theorem rule_4911e91e39dc_6 (e : Evidence) :
    review check_4911e91e39dc_6 e = .missing ↔ gap check_4911e91e39dc_6 e :=
  gap_iff check_4911e91e39dc_6 e
example : tests check_4911e91e39dc_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十五条（节选）　可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急方案，
制定文件
-/
def check_4911e91e39dc_25 : Rule := ⟨.formulate, "可能发生水污染事故的企业事业单位，", "有关水污染事故的应急方案"⟩
theorem rule_4911e91e39dc_25 (e : Evidence) :
    review check_4911e91e39dc_25 e = .missing ↔ gap check_4911e91e39dc_25 e :=
  gap_iff check_4911e91e39dc_25 e
example : tests check_4911e91e39dc_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第六条（节选）　市、县人民政府应当将鲁史古镇保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_eee20221e20c_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县人民政府", "鲁史古镇保护"⟩
theorem rule_eee20221e20c_6 (e : Evidence) :
    review check_eee20221e20c_6 e = .missing ↔ gap check_eee20221e20c_6 e :=
  gap_iff check_eee20221e20c_6 e
example : tests check_eee20221e20c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
