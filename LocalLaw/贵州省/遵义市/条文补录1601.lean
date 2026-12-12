import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第七条（节选）　市、县级人民政府应当将历史文化名城保护纳入经济和社会发展规划，
纳入或列入事项
-/
def check_44cd8f29d895_7 : Rule := ⟨.includeIn "经济和社会发展规划", "市、县级人民政府", "历史文化名城保护"⟩
theorem rule_44cd8f29d895_7 (e : Evidence) :
    review check_44cd8f29d895_7 e = .missing ↔ gap check_44cd8f29d895_7 e :=
  gap_iff check_44cd8f29d895_7 e
example : tests check_44cd8f29d895_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十一条（节选）　在历史城区和历史文化街区、名镇、名村保护范围内，需要根据保护规划的要求开展环境整治的，所在地县级人民政府应当制定整治方案。
制定文件
-/
def check_44cd8f29d895_31 : Rule := ⟨.formulate, "在历史城区和历史文化街区、名镇、名村保护范围内，需要根据保护规划的要求开展环境整治的，所在地县级人民政府", "整治方案"⟩
theorem rule_44cd8f29d895_31 (e : Evidence) :
    review check_44cd8f29d895_31 e = .missing ↔ gap check_44cd8f29d895_31 e :=
  gap_iff check_44cd8f29d895_31 e
example : tests check_44cd8f29d895_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第二十四条（节选）　凤凰山公园管理机构应当制定管理规范，
制定文件
-/
def check_7f17e2c29315_24 : Rule := ⟨.formulate, "凤凰山公园管理机构", "管理规范"⟩
theorem rule_7f17e2c29315_24 (e : Evidence) :
    review check_7f17e2c29315_24 e = .missing ↔ gap check_7f17e2c29315_24 e :=
  gap_iff check_7f17e2c29315_24 e
example : tests check_7f17e2c29315_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十一条（节选）　自助餐服务经营者应当建立备餐评估、供餐巡查等制度，
建立或设立事项
-/
def check_ae4a7c487d4c_11 : Rule := ⟨.establish, "自助餐服务经营者", "备餐评估、供餐巡查等制度"⟩
theorem rule_ae4a7c487d4c_11 (e : Evidence) :
    review check_ae4a7c487d4c_11 e = .missing ↔ gap check_ae4a7c487d4c_11 e :=
  gap_iff check_ae4a7c487d4c_11 e
example : tests check_ae4a7c487d4c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第四条（节选）　市、县级人民政府应当将城市文明建设工作纳入对相关部门及下级人民政府的年度目标考核内容和领导干部考核评价体系，
纳入或列入事项
-/
def check_8df35d46570e_4 : Rule := ⟨.includeIn "对相关部门及下级人民政府的年度目标考核内容和领导干部考核评价体系", "市、县级人民政府", "城市文明建设工作"⟩
theorem rule_8df35d46570e_4 (e : Evidence) :
    review check_8df35d46570e_4 e = .missing ↔ gap check_8df35d46570e_4 e :=
  gap_iff check_8df35d46570e_4 e
example : tests check_8df35d46570e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第五条（节选）　市、县级人民政府及其相关部门应当完善道德模范礼遇机制。
健全或完善事项
-/
def check_8df35d46570e_5 : Rule := ⟨.improve, "市、县级人民政府及其相关部门", "道德模范礼遇机制"⟩
theorem rule_8df35d46570e_5 (e : Evidence) :
    review check_8df35d46570e_5 e = .missing ↔ gap check_8df35d46570e_5 e :=
  gap_iff check_8df35d46570e_5 e
example : tests check_8df35d46570e_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第六条（节选）　市、县级人民政府应当将城市文明建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8df35d46570e_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城市文明建设工作"⟩
theorem rule_8df35d46570e_6 (e : Evidence) :
    review check_8df35d46570e_6 e = .missing ↔ gap check_8df35d46570e_6 e :=
  gap_iff check_8df35d46570e_6 e
example : tests check_8df35d46570e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第四条（节选）　市、县级人民政府和新蒲新区管委会应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1ee5a8e4eebe_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府和新蒲新区管委会", "城市绿化建设"⟩
theorem rule_1ee5a8e4eebe_4 (e : Evidence) :
    review check_1ee5a8e4eebe_4 e = .missing ↔ gap check_1ee5a8e4eebe_4 e :=
  gap_iff check_1ee5a8e4eebe_4 e
example : tests check_1ee5a8e4eebe_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十五条（节选）　城市绿化行政主管部门应当建立健全绿化工程质量监督管理制度和安全生产制度。
建立与健全事项
-/
def check_1ee5a8e4eebe_15 : Rule := ⟨.both, "城市绿化行政主管部门", "绿化工程质量监督管理制度和安全生产制度"⟩
theorem rule_1ee5a8e4eebe_15 (e : Evidence) :
    review check_1ee5a8e4eebe_15 e = .missing ↔ gap check_1ee5a8e4eebe_15 e :=
  gap_iff check_1ee5a8e4eebe_15 e
example : tests check_1ee5a8e4eebe_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十一条（节选）　市、县级人民政府应当将居家养老服务工作纳入智慧养老服务平台，
纳入或列入事项
-/
def check_512b1c21eed5_21 : Rule := ⟨.includeIn "智慧养老服务平台", "市、县级人民政府", "居家养老服务工作"⟩
theorem rule_512b1c21eed5_21 (e : Evidence) :
    review check_512b1c21eed5_21 e = .missing ↔ gap check_512b1c21eed5_21 e :=
  gap_iff check_512b1c21eed5_21 e
example : tests check_512b1c21eed5_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十二条（节选）　市、县级人民政府应当建立健全老年教育支持服务体系，
建立与健全事项
-/
def check_512b1c21eed5_22 : Rule := ⟨.both, "市、县级人民政府", "老年教育支持服务体系"⟩
theorem rule_512b1c21eed5_22 (e : Evidence) :
    review check_512b1c21eed5_22 e = .missing ↔ gap check_512b1c21eed5_22 e :=
  gap_iff check_512b1c21eed5_22 e
example : tests check_512b1c21eed5_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十七条（节选）　市、县级人民政府应当健全食用农产品质量安全协同监管机制，
健全或完善事项
-/
def check_6e353f3c5383_27 : Rule := ⟨.improve, "市、县级人民政府", "食用农产品质量安全协同监管机制"⟩
theorem rule_6e353f3c5383_27 (e : Evidence) :
    review check_6e353f3c5383_27 e = .missing ↔ gap check_6e353f3c5383_27 e :=
  gap_iff check_6e353f3c5383_27 e
example : tests check_6e353f3c5383_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
