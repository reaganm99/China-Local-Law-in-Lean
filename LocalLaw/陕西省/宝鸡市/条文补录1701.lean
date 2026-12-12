import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第四条（节选）　市人大常委会应当加强联系指导县（区）人大常委会备案审查工作，
加强工作
-/
def check_f87f02e04862_4 : Rule := ⟨"市人大常委会", .strengthen, "联系指导县（区）人大常委会备案审查工作"⟩
theorem rule_f87f02e04862_4 (e : Evidence) :
    review check_f87f02e04862_4 e = .missing ↔ gap check_f87f02e04862_4 e :=
  gap_iff check_f87f02e04862_4 e
example : tests check_f87f02e04862_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二十五条（节选）　市、县人民政府应当组织引导支持高等院校、科研机构和专家学者开展周原遗址相关的学术研究，
组织活动
-/
def check_9abb529e6cd5_25 : Rule := ⟨"市、县人民政府", .organize, "引导支持高等院校、科研机构和专家学者开展周原遗址相关的学术研究"⟩
theorem rule_9abb529e6cd5_25 (e : Evidence) :
    review check_9abb529e6cd5_25 e = .missing ↔ gap check_9abb529e6cd5_25 e :=
  gap_iff check_9abb529e6cd5_25 e
example : tests check_9abb529e6cd5_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第二十七条（节选）　城市公共交通企业应当加强运营调度管理，
加强工作
-/
def check_9eb9a0c108b6_27 : Rule := ⟨"城市公共交通企业", .strengthen, "运营调度管理"⟩
theorem rule_9eb9a0c108b6_27 (e : Evidence) :
    review check_9eb9a0c108b6_27 e = .missing ↔ gap check_9eb9a0c108b6_27 e :=
  gap_iff check_9eb9a0c108b6_27 e
example : tests check_9eb9a0c108b6_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第七条（节选）　市、县（区）人民政府应当加强市容环卫法律法规和科学知识的宣传，
加强工作
-/
def check_17caea9dfeb5_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "市容环卫法律法规和科学知识的宣传"⟩
theorem rule_17caea9dfeb5_7 (e : Evidence) :
    review check_17caea9dfeb5_7 e = .missing ↔ gap check_17caea9dfeb5_7 e :=
  gap_iff check_17caea9dfeb5_7 e
example : tests check_17caea9dfeb5_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十八条（节选）　市、县（区）人民政府应当加强城市道路、广场、公园、停车场、车站、市场、住宅小区等公共场所清扫保洁管理，
加强工作
-/
def check_0af3265117b0_38 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市道路、广场、公园、停车场、车站、市场、住宅小区等公共场所清扫保洁管理"⟩
theorem rule_0af3265117b0_38 (e : Evidence) :
    review check_0af3265117b0_38 e = .missing ↔ gap check_0af3265117b0_38 e :=
  gap_iff check_0af3265117b0_38 e
example : tests check_0af3265117b0_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十八条（节选）　生态环境、公安、城管执法、林业、民政、宗教等行政主管部门应当加强对祭祀、殡葬等活动的日常监管，
加强工作
-/
def check_0af3265117b0_48 : Rule := ⟨"生态环境、公安、城管执法、林业、民政、宗教等行政主管部门", .strengthen, "对祭祀、殡葬等活动的日常监管"⟩
theorem rule_0af3265117b0_48 (e : Evidence) :
    review check_0af3265117b0_48 e = .missing ↔ gap check_0af3265117b0_48 e :=
  gap_iff check_0af3265117b0_48 e
example : tests check_0af3265117b0_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强对与非物质文化遗产有关的商标、字号、版权等知识产权的保护。
加强工作
-/
def check_9ccd462ab41d_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对与非物质文化遗产有关的商标、字号、版权等知识产权的保护"⟩
theorem rule_9ccd462ab41d_23 (e : Evidence) :
    review check_9ccd462ab41d_23 e = .missing ↔ gap check_9ccd462ab41d_23 e :=
  gap_iff check_9ccd462ab41d_23 e
example : tests check_9ccd462ab41d_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织文化和旅游主管部门及其他有关部门宣传、展示非物质文化遗产代表性项目。
组织活动
-/
def check_9ccd462ab41d_24 : Rule := ⟨"市、县（区）人民政府", .organize, "文化和旅游主管部门及其他有关部门宣传、展示非物质文化遗产代表性项目"⟩
theorem rule_9ccd462ab41d_24 (e : Evidence) :
    review check_9ccd462ab41d_24 e = .missing ↔ gap check_9ccd462ab41d_24 e :=
  gap_iff check_9ccd462ab41d_24 e
example : tests check_9ccd462ab41d_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第九条（节选）　市、县（区）人民政府应当组织编制饮用水水源地保护总体规划和重点饮用水水源地保护详细规划。
组织活动
-/
def check_5fac70c1f092_9 : Rule := ⟨"市、县（区）人民政府", .organize, "编制饮用水水源地保护总体规划和重点饮用水水源地保护详细规划"⟩
theorem rule_5fac70c1f092_9 (e : Evidence) :
    review check_5fac70c1f092_9 e = .missing ↔ gap check_5fac70c1f092_9 e :=
  gap_iff check_5fac70c1f092_9 e
example : tests check_5fac70c1f092_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
