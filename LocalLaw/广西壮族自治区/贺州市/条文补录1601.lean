import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第五条（节选）　市、县（区）人民政府应当制定农贸市场建设和管理的规范化标准，
制定文件
-/
def check_70c63090629f_5 : Rule := ⟨.formulate, "市、县（区）人民政府", "农贸市场建设和管理的规范化标准"⟩
theorem rule_70c63090629f_5 (e : Evidence) :
    review check_70c63090629f_5 e = .missing ↔ gap check_70c63090629f_5 e :=
  gap_iff check_70c63090629f_5 e
example : tests check_70c63090629f_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立农贸市场联动执法工作机制，
建立或设立事项
-/
def check_70c63090629f_21 : Rule := ⟨.establish, "市、县（区）人民政府", "农贸市场联动执法工作机制"⟩
theorem rule_70c63090629f_21 (e : Evidence) :
    review check_70c63090629f_21 e = .missing ↔ gap check_70c63090629f_21 e :=
  gap_iff check_70c63090629f_21 e
example : tests check_70c63090629f_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第四条（节选）　市、县（区）人民政府应当将碳酸钙产业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_611785c54e3e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "碳酸钙产业发展"⟩
theorem rule_611785c54e3e_4 (e : Evidence) :
    review check_611785c54e3e_4 e = .missing ↔ gap check_611785c54e3e_4 e :=
  gap_iff check_611785c54e3e_4 e
example : tests check_611785c54e3e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第二十条（节选）　市、县（区）人民政府应当建立健全碳酸钙产业人才引进和培养机制，
建立与健全事项
-/
def check_611785c54e3e_20 : Rule := ⟨.both, "市、县（区）人民政府", "碳酸钙产业人才引进和培养机制"⟩
theorem rule_611785c54e3e_20 (e : Evidence) :
    review check_611785c54e3e_20 e = .missing ↔ gap check_611785c54e3e_20 e :=
  gap_iff check_611785c54e3e_20 e
example : tests check_611785c54e3e_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第四条（节选）　市、县（区）人民政府应当将秸秆综合利用纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_40c11a770837_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "秸秆综合利用"⟩
theorem rule_40c11a770837_4 (e : Evidence) :
    review check_40c11a770837_4 e = .missing ↔ gap check_40c11a770837_4 e :=
  gap_iff check_40c11a770837_4 e
example : tests check_40c11a770837_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第九条（节选）　市、县（区）人民政府生态环境主管部门和乡镇人民政府、街道办事处应当建立露天焚烧秸秆举报制度，
建立或设立事项
-/
def check_40c11a770837_9 : Rule := ⟨.establish, "市、县（区）人民政府生态环境主管部门和乡镇人民政府、街道办事处", "露天焚烧秸秆举报制度"⟩
theorem rule_40c11a770837_9 (e : Evidence) :
    review check_40c11a770837_9 e = .missing ↔ gap check_40c11a770837_9 e :=
  gap_iff check_40c11a770837_9 e
example : tests check_40c11a770837_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第四条（节选）　市、县（区）人民政府应当将防控和查处违法建设工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_feb7e2f8412a_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "防控和查处违法建设工作经费"⟩
theorem rule_feb7e2f8412a_4 (e : Evidence) :
    review check_feb7e2f8412a_4 e = .missing ↔ gap check_feb7e2f8412a_4 e :=
  gap_iff check_feb7e2f8412a_4 e
example : tests check_feb7e2f8412a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第七条（节选）　市人民政府应当建立龟石水库饮用水水源保护生态补偿机制，
建立或设立事项
-/
def check_9547c38a30c2_7 : Rule := ⟨.establish, "市人民政府", "龟石水库饮用水水源保护生态补偿机制"⟩
theorem rule_9547c38a30c2_7 (e : Evidence) :
    review check_9547c38a30c2_7 e = .missing ↔ gap check_9547c38a30c2_7 e :=
  gap_iff check_9547c38a30c2_7 e
example : tests check_9547c38a30c2_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
