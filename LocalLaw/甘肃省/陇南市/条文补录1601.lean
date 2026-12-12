import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第六条（节选）　市、县（区）人民政府应当将养犬管理工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_e400bf82e349_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "养犬管理工作经费"⟩
theorem rule_e400bf82e349_6 (e : Evidence) :
    review check_e400bf82e349_6 e = .missing ↔ gap check_e400bf82e349_6 e :=
  gap_iff check_e400bf82e349_6 e
example : tests check_e400bf82e349_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第七条（节选）　市、县（区）人民政府应当将留守儿童关爱保护工作纳入督查考核工作事项。
纳入或列入事项
-/
def check_6181c52bb955_7 : Rule := ⟨.includeIn "督查考核工作事项", "市、县（区）人民政府", "留守儿童关爱保护工作"⟩
theorem rule_6181c52bb955_7 (e : Evidence) :
    review check_6181c52bb955_7 e = .missing ↔ gap check_6181c52bb955_7 e :=
  gap_iff check_6181c52bb955_7 e
example : tests check_6181c52bb955_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第二十条（节选）　市、县（区）人民政府应当将乡村文化建设纳入公共文化服务体系，
纳入或列入事项
-/
def check_a64400ca802b_20 : Rule := ⟨.includeIn "公共文化服务体系", "市、县（区）人民政府", "乡村文化建设"⟩
theorem rule_a64400ca802b_20 (e : Evidence) :
    review check_a64400ca802b_20 e = .missing ↔ gap check_a64400ca802b_20 e :=
  gap_iff check_a64400ca802b_20 e
example : tests check_a64400ca802b_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四十三条（节选）　乡镇人民政府应当完善社会监督机制，
健全或完善事项
-/
def check_a64400ca802b_43 : Rule := ⟨.improve, "乡镇人民政府", "社会监督机制"⟩
theorem rule_a64400ca802b_43 (e : Evidence) :
    review check_a64400ca802b_43 e = .missing ↔ gap check_a64400ca802b_43 e :=
  gap_iff check_a64400ca802b_43 e
example : tests check_a64400ca802b_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第七条（节选）　市人民政府、宕昌县人民政府应当将哈达铺红军长征旧址的保护、传承利用纳入本级国民经济和社会发展规划。
纳入或列入事项
-/
def check_df932d460ccb_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、宕昌县人民政府", "哈达铺红军长征旧址的保护、传承利用"⟩
theorem rule_df932d460ccb_7 (e : Evidence) :
    review check_df932d460ccb_7 e = .missing ↔ gap check_df932d460ccb_7 e :=
  gap_iff check_df932d460ccb_7 e
example : tests check_df932d460ccb_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十六条（节选）　市、县（区）教育行政主管部门、各类学校应当将红军长征精神纳入教育教学内容，
纳入或列入事项
-/
def check_df932d460ccb_26 : Rule := ⟨.includeIn "教育教学内容", "市、县（区）教育行政主管部门、各类学校", "红军长征精神"⟩
theorem rule_df932d460ccb_26 (e : Evidence) :
    review check_df932d460ccb_26 e = .missing ↔ gap check_df932d460ccb_26 e :=
  gap_iff check_df932d460ccb_26 e
example : tests check_df932d460ccb_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立科学合理的城乡环境卫生综合治理绩效考核体系，
建立或设立事项
-/
def check_f6fb202c9c35_35 : Rule := ⟨.establish, "市、县（区）人民政府", "科学合理的城乡环境卫生综合治理绩效考核体系"⟩
theorem rule_f6fb202c9c35_35 (e : Evidence) :
    review check_f6fb202c9c35_35 e = .missing ↔ gap check_f6fb202c9c35_35 e :=
  gap_iff check_f6fb202c9c35_35 e
example : tests check_f6fb202c9c35_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十一条（节选）　市、县（区）人民政府应当将公共停车场、专用停车场的建设用地纳入国土空间总体规划和控制性详细规划，
纳入或列入事项
-/
def check_0eab1c420efe_11 : Rule := ⟨.includeIn "国土空间总体规划和控制性详细规划", "市、县（区）人民政府", "公共停车场、专用停车场的建设用地"⟩
theorem rule_0eab1c420efe_11 (e : Evidence) :
    review check_0eab1c420efe_11 e = .missing ↔ gap check_0eab1c420efe_11 e :=
  gap_iff check_0eab1c420efe_11 e
example : tests check_0eab1c420efe_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第十四条（节选）　南北两山绿化应当建立健全防火体系，
建立与健全事项
-/
def check_2147d27e730c_14 : Rule := ⟨.both, "南北两山绿化", "防火体系"⟩
theorem rule_2147d27e730c_14 (e : Evidence) :
    review check_2147d27e730c_14 e = .missing ↔ gap check_2147d27e730c_14 e :=
  gap_iff check_2147d27e730c_14 e
example : tests check_2147d27e730c_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第十九条（节选）　市、武都区人民政府应当制定扶持政策，
制定文件
-/
def check_2147d27e730c_19 : Rule := ⟨.formulate, "市、武都区人民政府", "扶持政策"⟩
theorem rule_2147d27e730c_19 (e : Evidence) :
    review check_2147d27e730c_19 e = .missing ↔ gap check_2147d27e730c_19 e :=
  gap_iff check_2147d27e730c_19 e
example : tests check_2147d27e730c_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
