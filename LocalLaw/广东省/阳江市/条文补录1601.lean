import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立产业项目用地保障机制，
建立或设立事项
-/
def check_04431e27f7f3_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "产业项目用地保障机制"⟩
theorem rule_04431e27f7f3_13 (e : Evidence) :
    review check_04431e27f7f3_13 e = .missing ↔ gap check_04431e27f7f3_13 e :=
  gap_iff check_04431e27f7f3_13 e
example : tests check_04431e27f7f3_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十九条（节选）　有关部门应当建立健全本行业、本领域失信主体信用修复制度，
建立与健全事项
-/
def check_04431e27f7f3_29 : Rule := ⟨.both, "有关部门", "本行业、本领域失信主体信用修复制度"⟩
theorem rule_04431e27f7f3_29 (e : Evidence) :
    review check_04431e27f7f3_29 e = .missing ↔ gap check_04431e27f7f3_29 e :=
  gap_iff check_04431e27f7f3_29 e
example : tests check_04431e27f7f3_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立营商环境常态化检查督查、舆情收集和回应机制，
建立或设立事项
-/
def check_04431e27f7f3_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "营商环境常态化检查督查、舆情收集和回应机制"⟩
theorem rule_04431e27f7f3_35 (e : Evidence) :
    review check_04431e27f7f3_35 e = .missing ↔ gap check_04431e27f7f3_35 e :=
  gap_iff check_04431e27f7f3_35 e
example : tests check_04431e27f7f3_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第四条（节选）　镇人民政府、街道办事处应当将城市生活垃圾分类管理纳入基层治理体系，
纳入或列入事项
-/
def check_adb7afb56c52_4 : Rule := ⟨.includeIn "基层治理体系", "镇人民政府、街道办事处", "城市生活垃圾分类管理"⟩
theorem rule_adb7afb56c52_4 (e : Evidence) :
    review check_adb7afb56c52_4 e = .missing ↔ gap check_adb7afb56c52_4 e :=
  gap_iff check_adb7afb56c52_4 e
example : tests check_adb7afb56c52_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第十七条（节选）　县级以上人民政府渔业、生态环境、自然资源等主管部门和县（市、区）人民政府、镇人民政府（街道办事处）应当建立信息共享机制，
建立或设立事项
-/
def check_9c88f3b46281_17 : Rule := ⟨.establish, "县级以上人民政府渔业、生态环境、自然资源等主管部门和县（市、区）人民政府、镇人民政府（街道办事处）", "信息共享机制"⟩
theorem rule_9c88f3b46281_17 (e : Evidence) :
    review check_9c88f3b46281_17 e = .missing ↔ gap check_9c88f3b46281_17 e :=
  gap_iff check_9c88f3b46281_17 e
example : tests check_9c88f3b46281_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
