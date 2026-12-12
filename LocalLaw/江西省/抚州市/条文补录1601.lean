import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三条（节选）　市、县（区）人民政府应当将物业管理纳入现代服务业发展规划、社区建设和社区治理体系，
纳入或列入事项
-/
def check_2b54dc849111_3 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和社区治理体系", "市、县（区）人民政府", "物业管理"⟩
theorem rule_2b54dc849111_3 (e : Evidence) :
    review check_2b54dc849111_3 e = .missing ↔ gap check_2b54dc849111_3 e :=
  gap_iff check_2b54dc849111_3 e
example : tests check_2b54dc849111_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第八条（节选）　市、县（区）精神文明建设工作机构应当将物业管理工作纳入精神文明创建和文明行为促进工作考核内容。
纳入或列入事项
-/
def check_2b54dc849111_8 : Rule := ⟨.includeIn "精神文明创建和文明行为促进工作考核内容", "市、县（区）精神文明建设工作机构", "物业管理工作"⟩
theorem rule_2b54dc849111_8 (e : Evidence) :
    review check_2b54dc849111_8 e = .missing ↔ gap check_2b54dc849111_8 e :=
  gap_iff check_2b54dc849111_8 e
example : tests check_2b54dc849111_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第十八条（节选）　市、县（区）人民政府应当建立电梯应急救援体系。
建立或设立事项
-/
def check_7de882cb0b8e_18 : Rule := ⟨.establish, "市、县（区）人民政府", "电梯应急救援体系"⟩
theorem rule_7de882cb0b8e_18 (e : Evidence) :
    review check_7de882cb0b8e_18 e = .missing ↔ gap check_7de882cb0b8e_18 e :=
  gap_iff check_7de882cb0b8e_18 e
example : tests check_7de882cb0b8e_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第十条（节选）　市、县（区）人民政府应当健全科技人才长期扶持激励机制，
健全或完善事项
-/
def check_7ff552eea3f1_10 : Rule := ⟨.improve, "市、县（区）人民政府", "科技人才长期扶持激励机制"⟩
theorem rule_7ff552eea3f1_10 (e : Evidence) :
    review check_7ff552eea3f1_10 e = .missing ↔ gap check_7ff552eea3f1_10 e :=
  gap_iff check_7ff552eea3f1_10 e
example : tests check_7ff552eea3f1_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第十一条（节选）　市、县（区）人民政府以及有关部门应当完善科技特派员准入选派考核机制和创新创业保障机制，
健全或完善事项
-/
def check_7ff552eea3f1_11 : Rule := ⟨.improve, "市、县（区）人民政府以及有关部门", "科技特派员准入选派考核机制和创新创业保障机制"⟩
theorem rule_7ff552eea3f1_11 (e : Evidence) :
    review check_7ff552eea3f1_11 e = .missing ↔ gap check_7ff552eea3f1_11 e :=
  gap_iff check_7ff552eea3f1_11 e
example : tests check_7ff552eea3f1_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十六条（节选）　市、县（区）人民政府及有关部门应当建立文明行为表彰奖励制度，
建立或设立事项
-/
def check_fa826f46ec5b_16 : Rule := ⟨.establish, "市、县（区）人民政府及有关部门", "文明行为表彰奖励制度"⟩
theorem rule_fa826f46ec5b_16 (e : Evidence) :
    review check_fa826f46ec5b_16 e = .missing ↔ gap check_fa826f46ec5b_16 e :=
  gap_iff check_fa826f46ec5b_16 e
example : tests check_fa826f46ec5b_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十条（节选）　窗口服务行业、单位应当制定相关文明行为规范引导措施，
制定文件
-/
def check_fa826f46ec5b_20 : Rule := ⟨.formulate, "窗口服务行业、单位", "相关文明行为规范引导措施"⟩
theorem rule_fa826f46ec5b_20 (e : Evidence) :
    review check_fa826f46ec5b_20 e = .missing ↔ gap check_fa826f46ec5b_20 e :=
  gap_iff check_fa826f46ec5b_20 e
example : tests check_fa826f46ec5b_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
