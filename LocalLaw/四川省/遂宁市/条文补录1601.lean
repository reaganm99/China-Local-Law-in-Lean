import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第二十一条（节选）　市、县（市、区）人民政府民政主管部门应当完善养老机构等级评定制度，
健全或完善事项
-/
def check_5c7da169b3a0_21 : Rule := ⟨.improve, "市、县（市、区）人民政府民政主管部门", "养老机构等级评定制度"⟩
theorem rule_5c7da169b3a0_21 (e : Evidence) :
    review check_5c7da169b3a0_21 e = .missing ↔ gap check_5c7da169b3a0_21 e :=
  gap_iff check_5c7da169b3a0_21 e
example : tests check_5c7da169b3a0_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第五条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b6a3b6533ec8_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_b6a3b6533ec8_5 (e : Evidence) :
    review check_b6a3b6533ec8_5 e = .missing ↔ gap check_b6a3b6533ec8_5 e :=
  gap_iff check_b6a3b6533ec8_5 e
example : tests check_b6a3b6533ec8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十九条（节选）　街道办事处、乡镇人民政府应当建立生活垃圾分类督导员（以下简称督导员）制度。
建立或设立事项
-/
def check_b6a3b6533ec8_29 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "生活垃圾分类督导员（以下简称督导员）制度"⟩
theorem rule_b6a3b6533ec8_29 (e : Evidence) :
    review check_b6a3b6533ec8_29 e = .missing ↔ gap check_b6a3b6533ec8_29 e :=
  gap_iff check_b6a3b6533ec8_29 e
example : tests check_b6a3b6533ec8_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理工作纳入年度考核体系。
纳入或列入事项
-/
def check_b6a3b6533ec8_31 : Rule := ⟨.includeIn "年度考核体系", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_b6a3b6533ec8_31 (e : Evidence) :
    review check_b6a3b6533ec8_31 e = .missing ↔ gap check_b6a3b6533ec8_31 e :=
  gap_iff check_b6a3b6533ec8_31 e
example : tests check_b6a3b6533ec8_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第三十二条（节选）　县（市、区）人民政府、市直园区管委会应当建立生活垃圾分类管理工作的经费保障机制，
建立或设立事项
-/
def check_b6a3b6533ec8_32 : Rule := ⟨.establish, "县（市、区）人民政府、市直园区管委会", "生活垃圾分类管理工作的经费保障机制"⟩
theorem rule_b6a3b6533ec8_32 (e : Evidence) :
    review check_b6a3b6533ec8_32 e = .missing ↔ gap check_b6a3b6533ec8_32 e :=
  gap_iff check_b6a3b6533ec8_32 e
example : tests check_b6a3b6533ec8_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四条（节选）　市、县（区）人民政府应当建立健全协调机制，
建立与健全事项
-/
def check_7a4e2b8569ae_4 : Rule := ⟨.both, "市、县（区）人民政府", "协调机制"⟩
theorem rule_7a4e2b8569ae_4 (e : Evidence) :
    review check_7a4e2b8569ae_4 e = .missing ↔ gap check_7a4e2b8569ae_4 e :=
  gap_iff check_7a4e2b8569ae_4 e
example : tests check_7a4e2b8569ae_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十二条（节选）　市、县（区）人民政府应当编制城市绿地系统规划，
编制文件
-/
def check_7a4e2b8569ae_22 : Rule := ⟨.compile, "市、县（区）人民政府", "城市绿地系统规划"⟩
theorem rule_7a4e2b8569ae_22 (e : Evidence) :
    review check_7a4e2b8569ae_22 e = .missing ↔ gap check_7a4e2b8569ae_22 e :=
  gap_iff check_7a4e2b8569ae_22 e
example : tests check_7a4e2b8569ae_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十六条（节选）　市、县（区）人民政府和市人民政府派出机构应当建立健全道路交通安全工作协调机制，
建立与健全事项
-/
def check_7a4e2b8569ae_56 : Rule := ⟨.both, "市、县（区）人民政府和市人民政府派出机构", "道路交通安全工作协调机制"⟩
theorem rule_7a4e2b8569ae_56 (e : Evidence) :
    review check_7a4e2b8569ae_56 e = .missing ↔ gap check_7a4e2b8569ae_56 e :=
  gap_iff check_7a4e2b8569ae_56 e
example : tests check_7a4e2b8569ae_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十七条（节选）　市、县（区）人民政府和市人民政府派出机构应当建立完善城市管理应急响应机制，
建立与健全事项
-/
def check_7a4e2b8569ae_57 : Rule := ⟨.both, "市、县（区）人民政府和市人民政府派出机构", "城市管理应急响应机制"⟩
theorem rule_7a4e2b8569ae_57 (e : Evidence) :
    review check_7a4e2b8569ae_57 e = .missing ↔ gap check_7a4e2b8569ae_57 e :=
  gap_iff check_7a4e2b8569ae_57 e
example : tests check_7a4e2b8569ae_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5414b83900be_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_5414b83900be_6 (e : Evidence) :
    review check_5414b83900be_6 e = .missing ↔ gap check_5414b83900be_6 e :=
  gap_iff check_5414b83900be_6 e
example : tests check_5414b83900be_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十九条（节选）　市、县（市、区）人民政府相关部门，应当建立查处协调联动机制，
建立或设立事项
-/
def check_5414b83900be_19 : Rule := ⟨.establish, "市、县（市、区）人民政府相关部门，", "查处协调联动机制"⟩
theorem rule_5414b83900be_19 (e : Evidence) :
    review check_5414b83900be_19 e = .missing ↔ gap check_5414b83900be_19 e :=
  gap_iff check_5414b83900be_19 e
example : tests check_5414b83900be_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十四条（节选）　行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业零售等窗口服务行业应当制定优质服务标准和行业规范，
制定文件
-/
def check_5414b83900be_24 : Rule := ⟨.formulate, "行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业零售等窗口服务行业", "优质服务标准和行业规范"⟩
theorem rule_5414b83900be_24 (e : Evidence) :
    review check_5414b83900be_24 e = .missing ↔ gap check_5414b83900be_24 e :=
  gap_iff check_5414b83900be_24 e
example : tests check_5414b83900be_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第五条（节选）　市、县（市、区）人民政府应当将海绵城市建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e854c666f069_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "海绵城市建设管理工作"⟩
theorem rule_e854c666f069_5 (e : Evidence) :
    review check_e854c666f069_5 e = .missing ↔ gap check_e854c666f069_5 e :=
  gap_iff check_e854c666f069_5 e
example : tests check_e854c666f069_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第七条（节选）　市人民政府、船山区人民政府应当将观音湖保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9e0923b58264_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、船山区人民政府", "观音湖保护"⟩
theorem rule_9e0923b58264_7 (e : Evidence) :
    review check_9e0923b58264_7 e = .missing ↔ gap check_9e0923b58264_7 e :=
  gap_iff check_9e0923b58264_7 e
example : tests check_9e0923b58264_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将集中式饮用水水源突发水污染事件纳入上下游突发水污染事件联防联控机制，
纳入或列入事项
-/
def check_8b097fe53623_28 : Rule := ⟨.includeIn "上下游突发水污染事件联防联控机制", "市、县（市、区）人民政府", "集中式饮用水水源突发水污染事件"⟩
theorem rule_8b097fe53623_28 (e : Evidence) :
    review check_8b097fe53623_28 e = .missing ↔ gap check_8b097fe53623_28 e :=
  gap_iff check_8b097fe53623_28 e
example : tests check_8b097fe53623_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
