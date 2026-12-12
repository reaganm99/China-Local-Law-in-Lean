import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养老服务工作的组织领导，
加强工作
-/
def check_a71f237d9f2d_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养老服务工作的组织领导"⟩
theorem rule_a71f237d9f2d_4 (e : Evidence) :
    review check_a71f237d9f2d_4 e = .missing ↔ gap check_a71f237d9f2d_4 e :=
  gap_iff check_a71f237d9f2d_4 e
example : tests check_a71f237d9f2d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当加强智慧养老建设，
加强工作
-/
def check_a71f237d9f2d_37 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "智慧养老建设"⟩
theorem rule_a71f237d9f2d_37 (e : Evidence) :
    review check_a71f237d9f2d_37 e = .missing ↔ gap check_a71f237d9f2d_37 e :=
  gap_iff check_a71f237d9f2d_37 e
example : tests check_a71f237d9f2d_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市环境卫生管理工作的领导，
加强工作
-/
def check_d7c4982696b7_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市环境卫生管理工作的领导"⟩
theorem rule_d7c4982696b7_4 (e : Evidence) :
    review check_d7c4982696b7_4 e = .missing ↔ gap check_d7c4982696b7_4 e :=
  gap_iff check_d7c4982696b7_4 e
example : tests check_d7c4982696b7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第九条（节选）　城市环境卫生行政主管部门和城市管理综合行政执法部门应当加强城市环境卫生法律、法规、科学知识的宣传教育工作，
加强工作
-/
def check_d7c4982696b7_9 : Rule := ⟨"城市环境卫生行政主管部门和城市管理综合行政执法部门", .strengthen, "城市环境卫生法律、法规、科学知识的宣传教育工作"⟩
theorem rule_d7c4982696b7_9 (e : Evidence) :
    review check_d7c4982696b7_9 e = .missing ↔ gap check_d7c4982696b7_9 e :=
  gap_iff check_d7c4982696b7_9 e
example : tests check_d7c4982696b7_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十一条（节选）　田园镇、漭水镇人民政府应当组织编制保护区内的村庄规划。
组织活动
-/
def check_d7ca7bd1ef78_11 : Rule := ⟨"田园镇、漭水镇人民政府", .organize, "编制保护区内的村庄规划"⟩
theorem rule_d7ca7bd1ef78_11 (e : Evidence) :
    review check_d7ca7bd1ef78_11 e = .missing ↔ gap check_d7ca7bd1ef78_11 e :=
  gap_iff check_d7ca7bd1ef78_11 e
example : tests check_d7ca7bd1ef78_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强集中式饮用水水源地以及周边环境综合整治，
加强工作
-/
def check_98ccfe2faed2_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "集中式饮用水水源地以及周边环境综合整治"⟩
theorem rule_98ccfe2faed2_22 (e : Evidence) :
    review check_98ccfe2faed2_22 e = .missing ↔ gap check_98ccfe2faed2_22 e :=
  gap_iff check_98ccfe2faed2_22 e
example : tests check_98ccfe2faed2_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当组织生态环境、住房城乡建设、卫生健康等有关部门监测、评估本行政区域内集中式饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，
组织活动
-/
def check_98ccfe2faed2_25 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境、住房城乡建设、卫生健康等有关部门监测、评估本行政区域内集中式饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况"⟩
theorem rule_98ccfe2faed2_25 (e : Evidence) :
    review check_98ccfe2faed2_25 e = .missing ↔ gap check_98ccfe2faed2_25 e :=
  gap_iff check_98ccfe2faed2_25 e
example : tests check_98ccfe2faed2_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
