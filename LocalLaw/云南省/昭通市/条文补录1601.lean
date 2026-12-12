import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第五条（节选）　市、县（市、区）人民政府应当将乡村清洁工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_27e85ef42534_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "乡村清洁工作所需经费"⟩
theorem rule_27e85ef42534_5 (e : Evidence) :
    review check_27e85ef42534_5 e = .missing ↔ gap check_27e85ef42534_5 e :=
  gap_iff check_27e85ef42534_5 e
example : tests check_27e85ef42534_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四条（节选）　市、县（市、区）人民政府应当将养老服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0acd04453aeb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "养老服务工作"⟩
theorem rule_0acd04453aeb_4 (e : Evidence) :
    review check_0acd04453aeb_4 e = .missing ↔ gap check_0acd04453aeb_4 e :=
  gap_iff check_0acd04453aeb_4 e
example : tests check_0acd04453aeb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第五十二条（节选）　公安、民政、市场监管、金融监管等部门应当建立养老服务领域非法集资、诈骗等违法行为的监测预警、信息共享、线索移交和联合查处机制，
建立或设立事项
-/
def check_0acd04453aeb_52 : Rule := ⟨.establish, "公安、民政、市场监管、金融监管等部门", "养老服务领域非法集资、诈骗等违法行为的监测预警、信息共享、线索移交和联合查处机制"⟩
theorem rule_0acd04453aeb_52 (e : Evidence) :
    review check_0acd04453aeb_52 e = .missing ↔ gap check_0acd04453aeb_52 e :=
  gap_iff check_0acd04453aeb_52 e
example : tests check_0acd04453aeb_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立扬尘污染防治工作监督管理信息平台，
建立或设立事项
-/
def check_fa9499f38c15_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "扬尘污染防治工作监督管理信息平台"⟩
theorem rule_fa9499f38c15_22 (e : Evidence) :
    review check_fa9499f38c15_22 e = .missing ↔ gap check_fa9499f38c15_22 e :=
  gap_iff check_fa9499f38c15_22 e
example : tests check_fa9499f38c15_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_dadf61f4a22f_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_dadf61f4a22f_6 (e : Evidence) :
    review check_dadf61f4a22f_6 e = .missing ↔ gap check_dadf61f4a22f_6 e :=
  gap_iff check_dadf61f4a22f_6 e
example : tests check_dadf61f4a22f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
