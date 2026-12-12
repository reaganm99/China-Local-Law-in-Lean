import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四条（节选）　市、城区人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_2f3a3e84ee96_4 : Rule := ⟨"市、城区人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_2f3a3e84ee96_4 (e : Evidence) :
    review check_2f3a3e84ee96_4 e = .missing ↔ gap check_2f3a3e84ee96_4 e :=
  gap_iff check_2f3a3e84ee96_4 e
example : tests check_2f3a3e84ee96_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强六堡茶品牌建设，
加强工作
-/
def check_679791455ea8_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "六堡茶品牌建设"⟩
theorem rule_679791455ea8_28 (e : Evidence) :
    review check_679791455ea8_28 e = .missing ↔ gap check_679791455ea8_28 e :=
  gap_iff check_679791455ea8_28 e
example : tests check_679791455ea8_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_51a243f639ad_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_51a243f639ad_4 (e : Evidence) :
    review check_51a243f639ad_4 e = .missing ↔ gap check_51a243f639ad_4 e :=
  gap_iff check_51a243f639ad_4 e
example : tests check_51a243f639ad_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生管理工作的监督检查，
加强工作
-/
def check_51a243f639ad_9 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生管理工作的监督检查"⟩
theorem rule_51a243f639ad_9 (e : Evidence) :
    review check_51a243f639ad_9 e = .missing ↔ gap check_51a243f639ad_9 e :=
  gap_iff check_51a243f639ad_9 e
example : tests check_51a243f639ad_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第四条（节选）　县（市、区）人民政府应当加强对本行政区域内宝石加工环境污染防治工作的领导，
加强工作
-/
def check_eced47e0f1b6_4 : Rule := ⟨"县（市、区）人民政府", .strengthen, "对本行政区域内宝石加工环境污染防治工作的领导"⟩
theorem rule_eced47e0f1b6_4 (e : Evidence) :
    review check_eced47e0f1b6_4 e = .missing ↔ gap check_eced47e0f1b6_4 e :=
  gap_iff check_eced47e0f1b6_4 e
example : tests check_eced47e0f1b6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十五条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当组织开展数字化和智能化建设，
组织开展活动
-/
def check_45404e6a94eb_25 : Rule := ⟨"市、县（市、区）人民政府文化和旅游主管部门", .organizeConduct, "数字化和智能化建设"⟩
theorem rule_45404e6a94eb_25 (e : Evidence) :
    review check_45404e6a94eb_25 e = .missing ↔ gap check_45404e6a94eb_25 e :=
  gap_iff check_45404e6a94eb_25 e
example : tests check_45404e6a94eb_25 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第七十六条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构应当加强立法宣传工作，
加强工作
-/
def check_611093d40eb6_76 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_611093d40eb6_76 (e : Evidence) :
    review check_611093d40eb6_76 e = .missing ↔ gap check_611093d40eb6_76 e :=
  gap_iff check_611093d40eb6_76 e
example : tests check_611093d40eb6_76 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织编制红色文化遗存专项保护规划。
组织活动
-/
def check_63389f3fca5b_10 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制红色文化遗存专项保护规划"⟩
theorem rule_63389f3fca5b_10 (e : Evidence) :
    review check_63389f3fca5b_10 e = .missing ↔ gap check_63389f3fca5b_10 e :=
  gap_iff check_63389f3fca5b_10 e
example : tests check_63389f3fca5b_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十五条（节选）　梧州市、藤县人民政府及有关部门应当加强对藤县狮舞的宣传传播，
加强工作
-/
def check_e83b47643908_15 : Rule := ⟨"梧州市、藤县人民政府及有关部门", .strengthen, "对藤县狮舞的宣传传播"⟩
theorem rule_e83b47643908_15 (e : Evidence) :
    review check_e83b47643908_15 e = .missing ↔ gap check_e83b47643908_15 e :=
  gap_iff check_e83b47643908_15 e
example : tests check_e83b47643908_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
