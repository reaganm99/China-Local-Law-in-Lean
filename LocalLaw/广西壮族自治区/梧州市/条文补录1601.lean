import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全相关保护管理补偿机制，
建立与健全事项
-/
def check_679791455ea8_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "相关保护管理补偿机制"⟩
theorem rule_679791455ea8_19 (e : Evidence) :
    review check_679791455ea8_19 e = .missing ↔ gap check_679791455ea8_19 e :=
  gap_iff check_679791455ea8_19 e
example : tests check_679791455ea8_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三十三条（节选）　旅游主管部门应当将六堡茶文化保护和展示工作纳入旅游专项规划，
纳入或列入事项
-/
def check_679791455ea8_33 : Rule := ⟨.includeIn "旅游专项规划", "旅游主管部门", "六堡茶文化保护和展示工作"⟩
theorem rule_679791455ea8_33 (e : Evidence) :
    review check_679791455ea8_33 e = .missing ↔ gap check_679791455ea8_33 e :=
  gap_iff check_679791455ea8_33 e
example : tests check_679791455ea8_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第六条（节选）　市、县（市、区）人民政府以及有关部门、精神文明建设工作机构应当建立健全文明城市建设激励保障制度，
建立与健全事项
-/
def check_1e87e22ea954_6 : Rule := ⟨.both, "市、县（市、区）人民政府以及有关部门、精神文明建设工作机构", "文明城市建设激励保障制度"⟩
theorem rule_1e87e22ea954_6 (e : Evidence) :
    review check_1e87e22ea954_6 e = .missing ↔ gap check_1e87e22ea954_6 e :=
  gap_iff check_1e87e22ea954_6 e
example : tests check_1e87e22ea954_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立多元主体参与的宣传机制，
建立或设立事项
-/
def check_45404e6a94eb_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "多元主体参与的宣传机制"⟩
theorem rule_45404e6a94eb_6 (e : Evidence) :
    review check_45404e6a94eb_6 e = .missing ↔ gap check_45404e6a94eb_6 e :=
  gap_iff check_45404e6a94eb_6 e
example : tests check_45404e6a94eb_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第九条（节选）　电动车停放充电场所的物业服务人、管理者应当制定消防安全制度，
制定文件
-/
def check_7bceff74030e_9 : Rule := ⟨.formulate, "电动车停放充电场所的物业服务人、管理者", "消防安全制度"⟩
theorem rule_7bceff74030e_9 (e : Evidence) :
    review check_7bceff74030e_9 e = .missing ↔ gap check_7bceff74030e_9 e :=
  gap_iff check_7bceff74030e_9 e
example : tests check_7bceff74030e_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第五条（节选）　市、县（市、区）人民政府应当将红色文化遗存保护利用纳入本级国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_63389f3fca5b_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府", "红色文化遗存保护利用"⟩
theorem rule_63389f3fca5b_5 (e : Evidence) :
    review check_63389f3fca5b_5 e = .missing ↔ gap check_63389f3fca5b_5 e :=
  gap_iff check_63389f3fca5b_5 e
example : tests check_63389f3fca5b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第八条（节选）　市、县（市、区）文化和旅游部门应当建立红色文化遗存保护投诉举报制度，
建立或设立事项
-/
def check_63389f3fca5b_8 : Rule := ⟨.establish, "市、县（市、区）文化和旅游部门", "红色文化遗存保护投诉举报制度"⟩
theorem rule_63389f3fca5b_8 (e : Evidence) :
    review check_63389f3fca5b_8 e = .missing ↔ gap check_63389f3fca5b_8 e :=
  gap_iff check_63389f3fca5b_8 e
example : tests check_63389f3fca5b_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第十九条（节选）　市人民政府应当建立相关保护管理补偿机制，
建立或设立事项
-/
def check_63389f3fca5b_19 : Rule := ⟨.establish, "市人民政府", "相关保护管理补偿机制"⟩
theorem rule_63389f3fca5b_19 (e : Evidence) :
    review check_63389f3fca5b_19 e = .missing ↔ gap check_63389f3fca5b_19 e :=
  gap_iff check_63389f3fca5b_19 e
example : tests check_63389f3fca5b_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十二条（节选）　干部培训机构应当将红色文化遗存承载的革命历史、革命精神纳入教育培训内容。
纳入或列入事项
-/
def check_63389f3fca5b_22 : Rule := ⟨.includeIn "教育培训内容", "干部培训机构", "红色文化遗存承载的革命历史、革命精神"⟩
theorem rule_63389f3fca5b_22 (e : Evidence) :
    review check_63389f3fca5b_22 e = .missing ↔ gap check_63389f3fca5b_22 e :=
  gap_iff check_63389f3fca5b_22 e
example : tests check_63389f3fca5b_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
