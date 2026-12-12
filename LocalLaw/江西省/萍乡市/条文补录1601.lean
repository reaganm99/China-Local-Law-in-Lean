import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第八条（节选）　市、县（区）人民政府应当将科技创新投入纳入本级财政预算，
纳入或列入事项
-/
def check_4d6c492a59f3_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "科技创新投入"⟩
theorem rule_4d6c492a59f3_8 (e : Evidence) :
    review check_4d6c492a59f3_8 e = .missing ↔ gap check_4d6c492a59f3_8 e :=
  gap_iff check_4d6c492a59f3_8 e
example : tests check_4d6c492a59f3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立健全科技项目立项、执行、验收等制度，
建立与健全事项
-/
def check_4d6c492a59f3_23 : Rule := ⟨.both, "市、县（区）人民政府", "科技项目立项、执行、验收等制度"⟩
theorem rule_4d6c492a59f3_23 (e : Evidence) :
    review check_4d6c492a59f3_23 e = .missing ↔ gap check_4d6c492a59f3_23 e :=
  gap_iff check_4d6c492a59f3_23 e
example : tests check_4d6c492a59f3_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第八条（节选）　芦溪县人民政府、萍乡武功山风景名胜区管委会应当建立饮用水水源保护联动执法机制，
建立或设立事项
-/
def check_14375d131758_8 : Rule := ⟨.establish, "芦溪县人民政府、萍乡武功山风景名胜区管委会", "饮用水水源保护联动执法机制"⟩
theorem rule_14375d131758_8 (e : Evidence) :
    review check_14375d131758_8 e = .missing ↔ gap check_14375d131758_8 e :=
  gap_iff check_14375d131758_8 e
example : tests check_14375d131758_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第十五条（节选）　机关、企业事业单位和其他组织应当建立病媒生物预防控制制度，
建立或设立事项
-/
def check_76e8e76704ba_15 : Rule := ⟨.establish, "机关、企业事业单位和其他组织", "病媒生物预防控制制度"⟩
theorem rule_76e8e76704ba_15 (e : Evidence) :
    review check_76e8e76704ba_15 e = .missing ↔ gap check_76e8e76704ba_15 e :=
  gap_iff check_76e8e76704ba_15 e
example : tests check_76e8e76704ba_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第四条（节选）　学校应当将电动车道路交通安全和消防安全教育纳入法治教育内容。
纳入或列入事项
-/
def check_4128eb28702e_4 : Rule := ⟨.includeIn "法治教育内容", "学校", "电动车道路交通安全和消防安全教育"⟩
theorem rule_4128eb28702e_4 (e : Evidence) :
    review check_4128eb28702e_4 e = .missing ↔ gap check_4128eb28702e_4 e :=
  gap_iff check_4128eb28702e_4 e
example : tests check_4128eb28702e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
