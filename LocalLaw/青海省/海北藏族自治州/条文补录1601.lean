import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第七条（节选）　州、县人民政府应当建立健全多元化生态环境保护与修复投融资机制，
建立与健全事项
-/
def check_5f7d6001e15f_7 : Rule := ⟨.both, "州、县人民政府", "多元化生态环境保护与修复投融资机制"⟩
theorem rule_5f7d6001e15f_7 (e : Evidence) :
    review check_5f7d6001e15f_7 e = .missing ↔ gap check_5f7d6001e15f_7 e :=
  gap_iff check_5f7d6001e15f_7 e
example : tests check_5f7d6001e15f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十四条（节选）　州、县人民政府应当制定气象灾害应急预案，
制定文件
-/
def check_5f7d6001e15f_34 : Rule := ⟨.formulate, "州、县人民政府", "气象灾害应急预案"⟩
theorem rule_5f7d6001e15f_34 (e : Evidence) :
    review check_5f7d6001e15f_34 e = .missing ↔ gap check_5f7d6001e15f_34 e :=
  gap_iff check_5f7d6001e15f_34 e
example : tests check_5f7d6001e15f_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第四条（节选）　自治州、县人民政府应当将社会治理促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_70dc30a3bc9b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "自治州、县人民政府", "社会治理促进工作"⟩
theorem rule_70dc30a3bc9b_4 (e : Evidence) :
    review check_70dc30a3bc9b_4 e = .missing ↔ gap check_70dc30a3bc9b_4 e :=
  gap_iff check_70dc30a3bc9b_4 e
example : tests check_70dc30a3bc9b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三十九条（节选）　自治州、县人民政府应当将物业服务纳入社会治理体系，
纳入或列入事项
-/
def check_70dc30a3bc9b_39 : Rule := ⟨.includeIn "社会治理体系", "自治州、县人民政府", "物业服务"⟩
theorem rule_70dc30a3bc9b_39 (e : Evidence) :
    review check_70dc30a3bc9b_39 e = .missing ↔ gap check_70dc30a3bc9b_39 e :=
  gap_iff check_70dc30a3bc9b_39 e
example : tests check_70dc30a3bc9b_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第四十条（节选）　自治州、县、乡（镇）人民政府应当建立社会治理考核评价指标体系。
建立或设立事项
-/
def check_70dc30a3bc9b_40 : Rule := ⟨.establish, "自治州、县、乡（镇）人民政府", "社会治理考核评价指标体系"⟩
theorem rule_70dc30a3bc9b_40 (e : Evidence) :
    review check_70dc30a3bc9b_40 e = .missing ↔ gap check_70dc30a3bc9b_40 e :=
  gap_iff check_70dc30a3bc9b_40 e
example : tests check_70dc30a3bc9b_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第四十三条（节选）　自治州、县、乡（镇）人民政府应当将社会心理服务纳入城乡基本公共服务体系，
纳入或列入事项
-/
def check_70dc30a3bc9b_43 : Rule := ⟨.includeIn "城乡基本公共服务体系", "自治州、县、乡（镇）人民政府", "社会心理服务"⟩
theorem rule_70dc30a3bc9b_43 (e : Evidence) :
    review check_70dc30a3bc9b_43 e = .missing ↔ gap check_70dc30a3bc9b_43 e :=
  gap_iff check_70dc30a3bc9b_43 e
example : tests check_70dc30a3bc9b_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
