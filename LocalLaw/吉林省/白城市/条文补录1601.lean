import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立健全乡村旅游专业人才引进、培养与激励长效机制。
建立与健全事项
-/
def check_35e5170346a1_20 : Rule := ⟨.both, "市、县（市、区）人民政府", "乡村旅游专业人才引进、培养与激励长效机制"⟩
theorem rule_35e5170346a1_20 (e : Evidence) :
    review check_35e5170346a1_20 e = .missing ↔ gap check_35e5170346a1_20 e :=
  gap_iff check_35e5170346a1_20 e
example : tests check_35e5170346a1_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第八条（节选）　教育主管部门应当把农村人居环境治理有关知识纳入学校教育和社会实践内容，
纳入或列入事项
-/
def check_b649b4c03e2e_8 : Rule := ⟨.includeIn "学校教育和社会实践内容", "教育主管部门", "农村人居环境治理有关知识"⟩
theorem rule_b649b4c03e2e_8 (e : Evidence) :
    review check_b649b4c03e2e_8 e = .missing ↔ gap check_b649b4c03e2e_8 e :=
  gap_iff check_b649b4c03e2e_8 e
example : tests check_b649b4c03e2e_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十七条（节选）　市、县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处应当建立监督举报机制，
建立或设立事项
-/
def check_b649b4c03e2e_17 : Rule := ⟨.establish, "市、县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处", "监督举报机制"⟩
theorem rule_b649b4c03e2e_17 (e : Evidence) :
    review check_b649b4c03e2e_17 e = .missing ↔ gap check_b649b4c03e2e_17 e :=
  gap_iff check_b649b4c03e2e_17 e
example : tests check_b649b4c03e2e_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第八条（节选）　学校、幼儿园应当将厉行节约、反对浪费纳入学生、幼儿思想品德教育内容，
纳入或列入事项
-/
def check_771c1fab33d0_8 : Rule := ⟨.includeIn "学生、幼儿思想品德教育内容", "学校、幼儿园", "厉行节约、反对浪费"⟩
theorem rule_771c1fab33d0_8 (e : Evidence) :
    review check_771c1fab33d0_8 e = .missing ↔ gap check_771c1fab33d0_8 e :=
  gap_iff check_771c1fab33d0_8 e
example : tests check_771c1fab33d0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第四条（节选）　城市管理行政执法部门应当建立养犬管理信息系统和养犬管理电子档案，
建立或设立事项
-/
def check_811d9e33df94_4 : Rule := ⟨.establish, "城市管理行政执法部门", "养犬管理信息系统和养犬管理电子档案"⟩
theorem rule_811d9e33df94_4 (e : Evidence) :
    review check_811d9e33df94_4 e = .missing ↔ gap check_811d9e33df94_4 e :=
  gap_iff check_811d9e33df94_4 e
example : tests check_811d9e33df94_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第二十五条（节选）　犬只收容留检场所应当建立犬只领养制度。
建立或设立事项
-/
def check_811d9e33df94_25 : Rule := ⟨.establish, "犬只收容留检场所", "犬只领养制度"⟩
theorem rule_811d9e33df94_25 (e : Evidence) :
    review check_811d9e33df94_25 e = .missing ↔ gap check_811d9e33df94_25 e :=
  gap_iff check_811d9e33df94_25 e
example : tests check_811d9e33df94_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第五条（节选）　城市管理应当建立政府统一领导、部门分工协作、公众参与、社会监督的工作机制。
建立或设立事项
-/
def check_3bc1c66bd82d_5 : Rule := ⟨.establish, "城市管理", "政府统一领导、部门分工协作、公众参与、社会监督的工作机制"⟩
theorem rule_3bc1c66bd82d_5 (e : Evidence) :
    review check_3bc1c66bd82d_5 e = .missing ↔ gap check_3bc1c66bd82d_5 e :=
  gap_iff check_3bc1c66bd82d_5 e
example : tests check_3bc1c66bd82d_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第六条（节选）　市、区人民政府应当将城市管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3bc1c66bd82d_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市管理工作"⟩
theorem rule_3bc1c66bd82d_6 (e : Evidence) :
    review check_3bc1c66bd82d_6 e = .missing ↔ gap check_3bc1c66bd82d_6 e :=
  gap_iff check_3bc1c66bd82d_6 e
example : tests check_3bc1c66bd82d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第五条（节选）　市、县（市、区）人民政府应当将城市绿化的建设和维护纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_4759872cec30_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市绿化的建设和维护"⟩
theorem rule_4759872cec30_5 (e : Evidence) :
    review check_4759872cec30_5 e = .missing ↔ gap check_4759872cec30_5 e :=
  gap_iff check_4759872cec30_5 e
example : tests check_4759872cec30_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第五条（节选）　市、县（市、区）人民政府应当将市容、环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_0a0afbdea6a5_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "市容、环境卫生事业"⟩
theorem rule_0a0afbdea6a5_5 (e : Evidence) :
    review check_0a0afbdea6a5_5 e = .missing ↔ gap check_0a0afbdea6a5_5 e :=
  gap_iff check_0a0afbdea6a5_5 e
example : tests check_0a0afbdea6a5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_54c40e0d3ebe_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_54c40e0d3ebe_5 (e : Evidence) :
    review check_54c40e0d3ebe_5 e = .missing ↔ gap check_54c40e0d3ebe_5 e :=
  gap_iff check_54c40e0d3ebe_5 e
example : tests check_54c40e0d3ebe_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十五条（节选）　公安、城管、卫生、交通运输等行政执法部门应当健全联合执法机制，
健全或完善事项
-/
def check_54c40e0d3ebe_25 : Rule := ⟨.improve, "公安、城管、卫生、交通运输等行政执法部门", "联合执法机制"⟩
theorem rule_54c40e0d3ebe_25 (e : Evidence) :
    review check_54c40e0d3ebe_25 e = .missing ↔ gap check_54c40e0d3ebe_25 e :=
  gap_iff check_54c40e0d3ebe_25 e
example : tests check_54c40e0d3ebe_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十八条（节选）　市、县（市、区）人民政府、开发区（园区）管委会、市新区办及有关部门应当建立和完善检查监督、投诉举报、教育指导、诚信激励、失信惩戒等文明行为促进工作机制。
建立与健全事项
-/
def check_54c40e0d3ebe_28 : Rule := ⟨.both, "市、县（市、区）人民政府、开发区（园区）管委会、市新区办及有关部门", "检查监督、投诉举报、教育指导、诚信激励、失信惩戒等文明行为促进工作机制"⟩
theorem rule_54c40e0d3ebe_28 (e : Evidence) :
    review check_54c40e0d3ebe_28 e = .missing ↔ gap check_54c40e0d3ebe_28 e :=
  gap_iff check_54c40e0d3ebe_28 e
example : tests check_54c40e0d3ebe_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第五条（节选）　市、县（市、区）人民政府是草原生态保护和建设的责任主体，应当将草原生态保护、建设纳入林（草）长制管理。
纳入或列入事项
-/
def check_d2b66277f2e8_5 : Rule := ⟨.includeIn "林（草）长制管理", "市、县（市、区）人民政府是草原生态保护和建设的责任主体，", "草原生态保护、建设"⟩
theorem rule_d2b66277f2e8_5 (e : Evidence) :
    review check_d2b66277f2e8_5 e = .missing ↔ gap check_d2b66277f2e8_5 e :=
  gap_iff check_d2b66277f2e8_5 e
example : tests check_d2b66277f2e8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
