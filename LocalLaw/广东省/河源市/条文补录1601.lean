import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四条（节选）　市、县（区）人民政府应当将人才工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f33efc3ecf96_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "人才工作"⟩
theorem rule_f33efc3ecf96_4 (e : Evidence) :
    review check_f33efc3ecf96_4 e = .missing ↔ gap check_f33efc3ecf96_4 e :=
  gap_iff check_f33efc3ecf96_4 e
example : tests check_f33efc3ecf96_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第八条（节选）　市、县（区）人民政府应当将人才发展专项资金纳入本级财政预算，
纳入或列入事项
-/
def check_f33efc3ecf96_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "人才发展专项资金"⟩
theorem rule_f33efc3ecf96_8 (e : Evidence) :
    review check_f33efc3ecf96_8 e = .missing ↔ gap check_f33efc3ecf96_8 e :=
  gap_iff check_f33efc3ecf96_8 e
example : tests check_f33efc3ecf96_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第十三条（节选）　市、县（区）人民政府应当完善乡村振兴人才培养体系，
健全或完善事项
-/
def check_f33efc3ecf96_13 : Rule := ⟨.improve, "市、县（区）人民政府", "乡村振兴人才培养体系"⟩
theorem rule_f33efc3ecf96_13 (e : Evidence) :
    review check_f33efc3ecf96_13 e = .missing ↔ gap check_f33efc3ecf96_13 e :=
  gap_iff check_f33efc3ecf96_13 e
example : tests check_f33efc3ecf96_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第十九条（节选）　市、县（区）人民政府应当完善青年创新人才发现、选拔、培养机制，
健全或完善事项
-/
def check_f33efc3ecf96_19 : Rule := ⟨.improve, "市、县（区）人民政府", "青年创新人才发现、选拔、培养机制"⟩
theorem rule_f33efc3ecf96_19 (e : Evidence) :
    review check_f33efc3ecf96_19 e = .missing ↔ gap check_f33efc3ecf96_19 e :=
  gap_iff check_f33efc3ecf96_19 e
example : tests check_f33efc3ecf96_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十八条（节选）　市、县（区）人民政府应当完善人才有序流动机制，
健全或完善事项
-/
def check_f33efc3ecf96_28 : Rule := ⟨.improve, "市、县（区）人民政府", "人才有序流动机制"⟩
theorem rule_f33efc3ecf96_28 (e : Evidence) :
    review check_f33efc3ecf96_28 e = .missing ↔ gap check_f33efc3ecf96_28 e :=
  gap_iff check_f33efc3ecf96_28 e
example : tests check_f33efc3ecf96_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十二条（节选）　科技、财政等主管部门应当健全科研人员专心科研的资金保障制度，
健全或完善事项
-/
def check_f33efc3ecf96_32 : Rule := ⟨.improve, "科技、财政等主管部门", "科研人员专心科研的资金保障制度"⟩
theorem rule_f33efc3ecf96_32 (e : Evidence) :
    review check_f33efc3ecf96_32 e = .missing ↔ gap check_f33efc3ecf96_32 e :=
  gap_iff check_f33efc3ecf96_32 e
example : tests check_f33efc3ecf96_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十二条（节选）　市、县（区）人民政府应当建立健全人才诉求表达机制，
建立与健全事项
-/
def check_f33efc3ecf96_42 : Rule := ⟨.both, "市、县（区）人民政府", "人才诉求表达机制"⟩
theorem rule_f33efc3ecf96_42 (e : Evidence) :
    review check_f33efc3ecf96_42 e = .missing ↔ gap check_f33efc3ecf96_42 e :=
  gap_iff check_f33efc3ecf96_42 e
example : tests check_f33efc3ecf96_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十五条（节选）　市人民政府应当建立人才失信惩戒机制，
建立或设立事项
-/
def check_f33efc3ecf96_45 : Rule := ⟨.establish, "市人民政府", "人才失信惩戒机制"⟩
theorem rule_f33efc3ecf96_45 (e : Evidence) :
    review check_f33efc3ecf96_45 e = .missing ↔ gap check_f33efc3ecf96_45 e :=
  gap_iff check_f33efc3ecf96_45 e
example : tests check_f33efc3ecf96_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十五条（节选）　市、县（区）自然资源主管部门应当将城乡生活垃圾处理专项规划中确定的生活垃圾处理设施的建设用地纳入国土空间规划。
纳入或列入事项
-/
def check_c1ef0ed3419a_25 : Rule := ⟨.includeIn "国土空间规划", "市、县（区）自然资源主管部门", "城乡生活垃圾处理专项规划中确定的生活垃圾处理设施的建设用地"⟩
theorem rule_c1ef0ed3419a_25 (e : Evidence) :
    review check_c1ef0ed3419a_25 e = .missing ↔ gap check_c1ef0ed3419a_25 e :=
  gap_iff check_c1ef0ed3419a_25 e
example : tests check_c1ef0ed3419a_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十九条（节选）　市、县（区）农村环境卫生主管部门应当建立农村生活垃圾治理监督管理制度，
建立或设立事项
-/
def check_c1ef0ed3419a_29 : Rule := ⟨.establish, "市、县（区）农村环境卫生主管部门", "农村生活垃圾治理监督管理制度"⟩
theorem rule_c1ef0ed3419a_29 (e : Evidence) :
    review check_c1ef0ed3419a_29 e = .missing ↔ gap check_c1ef0ed3419a_29 e :=
  gap_iff check_c1ef0ed3419a_29 e
example : tests check_c1ef0ed3419a_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第三十条（节选）　市、县（区）农村环境卫生主管部门应当建立农村生活垃圾应急处理机制，
建立或设立事项
-/
def check_c1ef0ed3419a_30 : Rule := ⟨.establish, "市、县（区）农村环境卫生主管部门", "农村生活垃圾应急处理机制"⟩
theorem rule_c1ef0ed3419a_30 (e : Evidence) :
    review check_c1ef0ed3419a_30 e = .missing ↔ gap check_c1ef0ed3419a_30 e :=
  gap_iff check_c1ef0ed3419a_30 e
example : tests check_c1ef0ed3419a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第二十四条（节选）　其他负有扬尘污染防治监督管理职责的部门应当建立扬尘污染防治监管网络系统，
建立或设立事项
-/
def check_e5f345f5d0d8_24 : Rule := ⟨.establish, "其他负有扬尘污染防治监督管理职责的部门", "扬尘污染防治监管网络系统"⟩
theorem rule_e5f345f5d0d8_24 (e : Evidence) :
    review check_e5f345f5d0d8_24 e = .missing ↔ gap check_e5f345f5d0d8_24 e :=
  gap_iff check_e5f345f5d0d8_24 e
example : tests check_e5f345f5d0d8_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第二十五条（节选）　住房和城乡建设、城市管理和综合执法、交通运输、水行政等主管部门应当建立施工工地管理清单，
建立或设立事项
-/
def check_e5f345f5d0d8_25 : Rule := ⟨.establish, "住房和城乡建设、城市管理和综合执法、交通运输、水行政等主管部门", "施工工地管理清单"⟩
theorem rule_e5f345f5d0d8_25 (e : Evidence) :
    review check_e5f345f5d0d8_25 e = .missing ↔ gap check_e5f345f5d0d8_25 e :=
  gap_iff check_e5f345f5d0d8_25 e
example : tests check_e5f345f5d0d8_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第四条（节选）　市、相关县（区）人民政府应当将新丰江水库水质保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_55b6f8f85cc9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、相关县（区）人民政府", "新丰江水库水质保护工作"⟩
theorem rule_55b6f8f85cc9_4 (e : Evidence) :
    review check_55b6f8f85cc9_4 e = .missing ↔ gap check_55b6f8f85cc9_4 e :=
  gap_iff check_55b6f8f85cc9_4 e
example : tests check_55b6f8f85cc9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第八条（节选）　市、相关县（区）人民政府应当将新丰江水库水质保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_55b6f8f85cc9_8 : Rule := ⟨.includeIn "本级财政预算", "市、相关县（区）人民政府", "新丰江水库水质保护经费"⟩
theorem rule_55b6f8f85cc9_8 (e : Evidence) :
    review check_55b6f8f85cc9_8 e = .missing ↔ gap check_55b6f8f85cc9_8 e :=
  gap_iff check_55b6f8f85cc9_8 e
example : tests check_55b6f8f85cc9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十六条（节选）　市、相关县（区）人民政府应当建立畜禽养殖污染防治数据库，
建立或设立事项
-/
def check_55b6f8f85cc9_16 : Rule := ⟨.establish, "市、相关县（区）人民政府", "畜禽养殖污染防治数据库"⟩
theorem rule_55b6f8f85cc9_16 (e : Evidence) :
    review check_55b6f8f85cc9_16 e = .missing ↔ gap check_55b6f8f85cc9_16 e :=
  gap_iff check_55b6f8f85cc9_16 e
example : tests check_55b6f8f85cc9_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十三条（节选）　市、相关县（区）人民政府应当建立新丰江水库生态环境预防预警和应急处置联动机制，
建立或设立事项
-/
def check_55b6f8f85cc9_23 : Rule := ⟨.establish, "市、相关县（区）人民政府", "新丰江水库生态环境预防预警和应急处置联动机制"⟩
theorem rule_55b6f8f85cc9_23 (e : Evidence) :
    review check_55b6f8f85cc9_23 e = .missing ↔ gap check_55b6f8f85cc9_23 e :=
  gap_iff check_55b6f8f85cc9_23 e
example : tests check_55b6f8f85cc9_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第三十条（节选）　市、县（区）人民政府应当建立健全多部门协同及跨区域的电力应急联防联控机制，
建立与健全事项
-/
def check_b7c49c099cb0_30 : Rule := ⟨.both, "市、县（区）人民政府", "多部门协同及跨区域的电力应急联防联控机制"⟩
theorem rule_b7c49c099cb0_30 (e : Evidence) :
    review check_b7c49c099cb0_30 e = .missing ↔ gap check_b7c49c099cb0_30 e :=
  gap_iff check_b7c49c099cb0_30 e
example : tests check_b7c49c099cb0_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
