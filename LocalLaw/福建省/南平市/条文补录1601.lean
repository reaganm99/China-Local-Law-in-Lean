import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十七条（节选）　市、县（市、区）人民政府应当设立科技特派员工作专项资金，
建立或设立事项
-/
def check_1337f75b0e61_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科技特派员工作专项资金"⟩
theorem rule_1337f75b0e61_17 (e : Evidence) :
    review check_1337f75b0e61_17 e = .missing ↔ gap check_1337f75b0e61_17 e :=
  gap_iff check_1337f75b0e61_17 e
example : tests check_1337f75b0e61_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第五条（节选）　市、县级人民政府应当将政府投资和扶持社会力量建设公共停车场所需经费纳入同级财政预算，
纳入或列入事项
-/
def check_c885bab9d078_5 : Rule := ⟨.includeIn "同级财政预算", "市、县级人民政府", "政府投资和扶持社会力量建设公共停车场所需经费"⟩
theorem rule_c885bab9d078_5 (e : Evidence) :
    review check_c885bab9d078_5 e = .missing ↔ gap check_c885bab9d078_5 e :=
  gap_iff check_c885bab9d078_5 e
example : tests check_c885bab9d078_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市防洪排涝工程设施建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_1d6a08926a99_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市防洪排涝工程设施建设"⟩
theorem rule_1d6a08926a99_4 (e : Evidence) :
    review check_1d6a08926a99_4 e = .missing ↔ gap check_1d6a08926a99_4 e :=
  gap_iff check_1d6a08926a99_4 e
example : tests check_1d6a08926a99_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第二十七条（节选）　历史城区应当建立防灾减灾、安全管理和应急保障机制，
建立或设立事项
-/
def check_9db674fea313_27 : Rule := ⟨.establish, "历史城区", "防灾减灾、安全管理和应急保障机制"⟩
theorem rule_9db674fea313_27 (e : Evidence) :
    review check_9db674fea313_27 e = .missing ↔ gap check_9db674fea313_27 e :=
  gap_iff check_9db674fea313_27 e
example : tests check_9db674fea313_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第七条（节选）　市、县两级人民政府应当将朱子文化遗存保护工作经费列入本级财政预算，
纳入或列入事项
-/
def check_e2baa7a7ae66_7 : Rule := ⟨.includeIn "本级财政预算", "市、县两级人民政府", "朱子文化遗存保护工作经费"⟩
theorem rule_e2baa7a7ae66_7 (e : Evidence) :
    review check_e2baa7a7ae66_7 e = .missing ↔ gap check_e2baa7a7ae66_7 e :=
  gap_iff check_e2baa7a7ae66_7 e
example : tests check_e2baa7a7ae66_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十九条（节选）　住房和城乡建设行政主管部门和交通运输、水利等相关部门应当将海绵城市设施建设纳入建设项目主体工程质量管理范围，
纳入或列入事项
-/
def check_fe51e9f285c0_19 : Rule := ⟨.includeIn "建设项目主体工程质量管理范围", "住房和城乡建设行政主管部门和交通运输、水利等相关部门", "海绵城市设施建设"⟩
theorem rule_fe51e9f285c0_19 (e : Evidence) :
    review check_fe51e9f285c0_19 e = .missing ↔ gap check_fe51e9f285c0_19 e :=
  gap_iff check_fe51e9f285c0_19 e
example : tests check_fe51e9f285c0_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第七条（节选）　市、县级人民政府应当建立革命旧址保护利用专家委员会，
建立或设立事项
-/
def check_d39b0398f916_7 : Rule := ⟨.establish, "市、县级人民政府", "革命旧址保护利用专家委员会"⟩
theorem rule_d39b0398f916_7 (e : Evidence) :
    review check_d39b0398f916_7 e = .missing ↔ gap check_d39b0398f916_7 e :=
  gap_iff check_d39b0398f916_7 e
example : tests check_d39b0398f916_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第四条（节选）　市、县级人民政府应当建立健全饮用水水源保护的部门联动和重大事项会商机制，
建立与健全事项
-/
def check_a11bec652210_4 : Rule := ⟨.both, "市、县级人民政府", "饮用水水源保护的部门联动和重大事项会商机制"⟩
theorem rule_a11bec652210_4 (e : Evidence) :
    review check_a11bec652210_4 e = .missing ↔ gap check_a11bec652210_4 e :=
  gap_iff check_a11bec652210_4 e
example : tests check_a11bec652210_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十八条（节选）　市、县级人民政府应当建立健全饮用水水源生态补偿机制，
建立与健全事项
-/
def check_a11bec652210_18 : Rule := ⟨.both, "市、县级人民政府", "饮用水水源生态补偿机制"⟩
theorem rule_a11bec652210_18 (e : Evidence) :
    review check_a11bec652210_18 e = .missing ↔ gap check_a11bec652210_18 e :=
  gap_iff check_a11bec652210_18 e
example : tests check_a11bec652210_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
