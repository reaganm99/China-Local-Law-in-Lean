import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十六条（节选）　备案审查机构应当建立健全备案审查工作协作机制，
建立与健全事项
-/
def check_f87f02e04862_26 : Rule := ⟨.both, "备案审查机构", "备案审查工作协作机制"⟩
theorem rule_f87f02e04862_26 (e : Evidence) :
    review check_f87f02e04862_26 e = .missing ↔ gap check_f87f02e04862_26 e :=
  gap_iff check_f87f02e04862_26 e
example : tests check_f87f02e04862_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十二条（节选）　市人民政府、遗址所在地的县人民政府应当将周原遗址保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9abb529e6cd5_12 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、遗址所在地的县人民政府", "周原遗址保护工作"⟩
theorem rule_9abb529e6cd5_12 (e : Evidence) :
    review check_9abb529e6cd5_12 e = .missing ↔ gap check_9abb529e6cd5_12 e :=
  gap_iff check_9abb529e6cd5_12 e
example : tests check_9abb529e6cd5_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第四条（节选）　市人民政府是发展城市公共交通的责任主体，应当将城市公共交通发展纳入本市国民经济和社会发展中长期规划，
纳入或列入事项
-/
def check_9eb9a0c108b6_4 : Rule := ⟨.includeIn "本市国民经济和社会发展中长期规划", "市人民政府是发展城市公共交通的责任主体，", "城市公共交通发展"⟩
theorem rule_9eb9a0c108b6_4 (e : Evidence) :
    review check_9eb9a0c108b6_4 e = .missing ↔ gap check_9eb9a0c108b6_4 e :=
  gap_iff check_9eb9a0c108b6_4 e
example : tests check_9eb9a0c108b6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第八条（节选）　市自然资源和规划部门应当将城市公共交通规划纳入本市国土空间总体规划，
纳入或列入事项
-/
def check_9eb9a0c108b6_8 : Rule := ⟨.includeIn "本市国土空间总体规划", "市自然资源和规划部门", "城市公共交通规划"⟩
theorem rule_9eb9a0c108b6_8 (e : Evidence) :
    review check_9eb9a0c108b6_8 e = .missing ↔ gap check_9eb9a0c108b6_8 e :=
  gap_iff check_9eb9a0c108b6_8 e
example : tests check_9eb9a0c108b6_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第三十四条（节选）　城市公共交通企业应当制定严格的从业人员管理规范，
制定文件
-/
def check_9eb9a0c108b6_34 : Rule := ⟨.formulate, "城市公共交通企业", "严格的从业人员管理规范"⟩
theorem rule_9eb9a0c108b6_34 (e : Evidence) :
    review check_9eb9a0c108b6_34 e = .missing ↔ gap check_9eb9a0c108b6_34 e :=
  gap_iff check_9eb9a0c108b6_34 e
example : tests check_9eb9a0c108b6_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第四十四条（节选）　市人民政府及交通运输主管部门和城市公共交通企业，应当建立城市公共交通企业职工工资增长机制，
建立或设立事项
-/
def check_9eb9a0c108b6_44 : Rule := ⟨.establish, "市人民政府及交通运输主管部门和城市公共交通企业，", "城市公共交通企业职工工资增长机制"⟩
theorem rule_9eb9a0c108b6_44 (e : Evidence) :
    review check_9eb9a0c108b6_44 e = .missing ↔ gap check_9eb9a0c108b6_44 e :=
  gap_iff check_9eb9a0c108b6_44 e
example : tests check_9eb9a0c108b6_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四条（节选）　市、县（区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0af3265117b0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "大气污染防治工作"⟩
theorem rule_0af3265117b0_4 (e : Evidence) :
    review check_0af3265117b0_4 e = .missing ↔ gap check_0af3265117b0_4 e :=
  gap_iff check_0af3265117b0_4 e
example : tests check_0af3265117b0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第六条（节选）　市、县（区）人民政府应当建立健全大气环境保护目标责任考核制度，
建立与健全事项
-/
def check_0af3265117b0_6 : Rule := ⟨.both, "市、县（区）人民政府", "大气环境保护目标责任考核制度"⟩
theorem rule_0af3265117b0_6 (e : Evidence) :
    review check_0af3265117b0_6 e = .missing ↔ gap check_0af3265117b0_6 e :=
  gap_iff check_0af3265117b0_6 e
example : tests check_0af3265117b0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十九条（节选）　市、县（区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_0af3265117b0_49 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（区）人民政府", "重污染天气应对"⟩
theorem rule_0af3265117b0_49 (e : Evidence) :
    review check_0af3265117b0_49 e = .missing ↔ gap check_0af3265117b0_49 e :=
  gap_iff check_0af3265117b0_49 e
example : tests check_0af3265117b0_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十二条（节选）　市、县（区）文化和旅游主管部门应当建立本级非物质文化遗产代表性传承人储备名单，
建立或设立事项
-/
def check_9ccd462ab41d_12 : Rule := ⟨.establish, "市、县（区）文化和旅游主管部门", "本级非物质文化遗产代表性传承人储备名单"⟩
theorem rule_9ccd462ab41d_12 (e : Evidence) :
    review check_9ccd462ab41d_12 e = .missing ↔ gap check_9ccd462ab41d_12 e :=
  gap_iff check_9ccd462ab41d_12 e
example : tests check_9ccd462ab41d_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立饮用水水源地保护目标责任制和考核评价制度。
建立或设立事项
-/
def check_5fac70c1f092_27 : Rule := ⟨.establish, "市、县（区）人民政府", "饮用水水源地保护目标责任制和考核评价制度"⟩
theorem rule_5fac70c1f092_27 (e : Evidence) :
    review check_5fac70c1f092_27 e = .missing ↔ gap check_5fac70c1f092_27 e :=
  gap_iff check_5fac70c1f092_27 e
example : tests check_5fac70c1f092_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
