import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第八条（节选）　市人民政府、桥西区人民政府应当将张家口堡保护和利用工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_31bb5a12b321_8 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、桥西区人民政府", "张家口堡保护和利用工作"⟩
theorem rule_31bb5a12b321_8 (e : Evidence) :
    review check_31bb5a12b321_8 e = .missing ↔ gap check_31bb5a12b321_8 e :=
  gap_iff check_31bb5a12b321_8 e
example : tests check_31bb5a12b321_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第五条（节选）　市、县级人民政府应当将控制吸烟工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f76cb9b8cb10_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "控制吸烟工作"⟩
theorem rule_f76cb9b8cb10_5 (e : Evidence) :
    review check_f76cb9b8cb10_5 e = .missing ↔ gap check_f76cb9b8cb10_5 e :=
  gap_iff check_f76cb9b8cb10_5 e
example : tests check_f76cb9b8cb10_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第五条（节选）　市、县级人民政府应当健全地下水管理和保护奖励机制。
健全或完善事项
-/
def check_cbef9b900c60_5 : Rule := ⟨.improve, "市、县级人民政府", "地下水管理和保护奖励机制"⟩
theorem rule_cbef9b900c60_5 (e : Evidence) :
    review check_cbef9b900c60_5 e = .missing ↔ gap check_cbef9b900c60_5 e :=
  gap_iff check_cbef9b900c60_5 e
example : tests check_cbef9b900c60_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第四条（节选）　市、县级人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_7241e41a0088_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "城市市容和环境卫生事业"⟩
theorem rule_7241e41a0088_4 (e : Evidence) :
    review check_7241e41a0088_4 e = .missing ↔ gap check_7241e41a0088_4 e :=
  gap_iff check_7241e41a0088_4 e
example : tests check_7241e41a0088_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第五条（节选）　市、县级人民政府应当将城市绿化工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_61063d1d4b35_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城市绿化工作"⟩
theorem rule_61063d1d4b35_5 (e : Evidence) :
    review check_61063d1d4b35_5 e = .missing ↔ gap check_61063d1d4b35_5 e :=
  gap_iff check_61063d1d4b35_5 e
example : tests check_61063d1d4b35_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第五条（节选）　市、县级人民政府应当将安全生产纳入本地区国民经济和社会发展规划，
纳入或列入事项
-/
def check_6bddf5aebdfd_5 : Rule := ⟨.includeIn "本地区国民经济和社会发展规划", "市、县级人民政府", "安全生产"⟩
theorem rule_6bddf5aebdfd_5 (e : Evidence) :
    review check_6bddf5aebdfd_5 e = .missing ↔ gap check_6bddf5aebdfd_5 e :=
  gap_iff check_6bddf5aebdfd_5 e
example : tests check_6bddf5aebdfd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第八条（节选）　市、县级人民政府应当将快递业发展纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_8b7e3df0e11c_8 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县级人民政府", "快递业发展"⟩
theorem rule_8b7e3df0e11c_8 (e : Evidence) :
    review check_8b7e3df0e11c_8 e = .missing ↔ gap check_8b7e3df0e11c_8 e :=
  gap_iff check_8b7e3df0e11c_8 e
example : tests check_8b7e3df0e11c_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十六条（节选）　市、县（区）精神文明建设委员会办事机构应当建立新时代文明实践活动体系，
建立或设立事项
-/
def check_29ecb65061d1_16 : Rule := ⟨.establish, "市、县（区）精神文明建设委员会办事机构", "新时代文明实践活动体系"⟩
theorem rule_29ecb65061d1_16 (e : Evidence) :
    review check_29ecb65061d1_16 e = .missing ↔ gap check_29ecb65061d1_16 e :=
  gap_iff check_29ecb65061d1_16 e
example : tests check_29ecb65061d1_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门、精神文明建设委员会及其办事机构应当建立健全精神文明建设先进典型表彰奖励和礼遇帮扶制度，
建立与健全事项
-/
def check_29ecb65061d1_18 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门、精神文明建设委员会及其办事机构", "精神文明建设先进典型表彰奖励和礼遇帮扶制度"⟩
theorem rule_29ecb65061d1_18 (e : Evidence) :
    review check_29ecb65061d1_18 e = .missing ↔ gap check_29ecb65061d1_18 e :=
  gap_iff check_29ecb65061d1_18 e
example : tests check_29ecb65061d1_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第四条（节选）　市、县级人民政府应当将无障碍设施建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_6d97ed1f1c34_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "无障碍设施建设"⟩
theorem rule_6d97ed1f1c34_4 (e : Evidence) :
    review check_6d97ed1f1c34_4 e = .missing ↔ gap check_6d97ed1f1c34_4 e :=
  gap_iff check_6d97ed1f1c34_4 e
example : tests check_6d97ed1f1c34_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第五条（节选）　市、县（区）人民政府应当将停车场建设管理纳入国民经济社会发展规划，
纳入或列入事项
-/
def check_7ffe1730425c_5 : Rule := ⟨.includeIn "国民经济社会发展规划", "市、县（区）人民政府", "停车场建设管理"⟩
theorem rule_7ffe1730425c_5 (e : Evidence) :
    review check_7ffe1730425c_5 e = .missing ↔ gap check_7ffe1730425c_5 e :=
  gap_iff check_7ffe1730425c_5 e
example : tests check_7ffe1730425c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第八条（节选）　市、县（区）人民政府应当将停车场建设纳入城市规划，
纳入或列入事项
-/
def check_7ffe1730425c_8 : Rule := ⟨.includeIn "城市规划", "市、县（区）人民政府", "停车场建设"⟩
theorem rule_7ffe1730425c_8 (e : Evidence) :
    review check_7ffe1730425c_8 e = .missing ↔ gap check_7ffe1730425c_8 e :=
  gap_iff check_7ffe1730425c_8 e
example : tests check_7ffe1730425c_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第四条（节选）　市、县级人民政府应当将河道和水库保护治理纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_2d43a677dec4_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县级人民政府", "河道和水库保护治理"⟩
theorem rule_2d43a677dec4_4 (e : Evidence) :
    review check_2d43a677dec4_4 e = .missing ↔ gap check_2d43a677dec4_4 e :=
  gap_iff check_2d43a677dec4_4 e
example : tests check_2d43a677dec4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第五条（节选）　市、县级河（湖）长制办公室应当建立河（湖）长会议、日常巡查、联合执法、督察督办、考核问责、奖惩激励、评估验收以及信息公开和共享等制度。
建立或设立事项
-/
def check_2d43a677dec4_5 : Rule := ⟨.establish, "市、县级河（湖）长制办公室", "河（湖）长会议、日常巡查、联合执法、督察督办、考核问责、奖惩激励、评估验收以及信息公开和共享等制度"⟩
theorem rule_2d43a677dec4_5 (e : Evidence) :
    review check_2d43a677dec4_5 e = .missing ↔ gap check_2d43a677dec4_5 e :=
  gap_iff check_2d43a677dec4_5 e
example : tests check_2d43a677dec4_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第七条（节选）　市、县级人民政府应当建立健全河道和水库生态补偿机制，
建立与健全事项
-/
def check_2d43a677dec4_7 : Rule := ⟨.both, "市、县级人民政府", "河道和水库生态补偿机制"⟩
theorem rule_2d43a677dec4_7 (e : Evidence) :
    review check_2d43a677dec4_7 e = .missing ↔ gap check_2d43a677dec4_7 e :=
  gap_iff check_2d43a677dec4_7 e
example : tests check_2d43a677dec4_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十条（节选）　市、县级人民政府应当建立生态补水长效机制，
建立或设立事项
-/
def check_2d43a677dec4_20 : Rule := ⟨.establish, "市、县级人民政府", "生态补水长效机制"⟩
theorem rule_2d43a677dec4_20 (e : Evidence) :
    review check_2d43a677dec4_20 e = .missing ↔ gap check_2d43a677dec4_20 e :=
  gap_iff check_2d43a677dec4_20 e
example : tests check_2d43a677dec4_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第四条（节选）　市、县级人民政府应当将物业管理工作纳入现代服务业发展规划、社区建设规划和社会治理体系，
纳入或列入事项
-/
def check_499e39475d2a_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设规划和社会治理体系", "市、县级人民政府", "物业管理工作"⟩
theorem rule_499e39475d2a_4 (e : Evidence) :
    review check_499e39475d2a_4 e = .missing ↔ gap check_499e39475d2a_4 e :=
  gap_iff check_499e39475d2a_4 e
example : tests check_499e39475d2a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第七条（节选）　市、县级人民政府应当将禁牧工作纳入当地经济和社会发展计划，
纳入或列入事项
-/
def check_c0ec61b188f2_7 : Rule := ⟨.includeIn "当地经济和社会发展计划", "市、县级人民政府", "禁牧工作"⟩
theorem rule_c0ec61b188f2_7 (e : Evidence) :
    review check_c0ec61b188f2_7 e = .missing ↔ gap check_c0ec61b188f2_7 e :=
  gap_iff check_c0ec61b188f2_7 e
example : tests check_c0ec61b188f2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第六条（节选）　市、蔚县人民政府应当将蔚县历史文化名城保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_87f7cfd59687_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、蔚县人民政府", "蔚县历史文化名城保护工作"⟩
theorem rule_87f7cfd59687_6 (e : Evidence) :
    review check_87f7cfd59687_6 e = .missing ↔ gap check_87f7cfd59687_6 e :=
  gap_iff check_87f7cfd59687_6 e
example : tests check_87f7cfd59687_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
