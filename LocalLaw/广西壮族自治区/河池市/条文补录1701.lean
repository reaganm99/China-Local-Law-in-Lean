import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_95c5dd905a4d_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_95c5dd905a4d_4 (e : Evidence) :
    review check_95c5dd905a4d_4 e = .missing ↔ gap check_95c5dd905a4d_4 e :=
  gap_iff check_95c5dd905a4d_4 e
example : tests check_95c5dd905a4d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第十五条（节选）　市、县（区）人民政府应当加强对天然优质饮用水资源的保护和管理工作，
加强工作
-/
def check_74554da5cc20_15 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对天然优质饮用水资源的保护和管理工作"⟩
theorem rule_74554da5cc20_15 (e : Evidence) :
    review check_74554da5cc20_15 e = .missing ↔ gap check_74554da5cc20_15 e :=
  gap_iff check_74554da5cc20_15 e
example : tests check_74554da5cc20_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第七十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_905f717b5231_74 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_905f717b5231_74 (e : Evidence) :
    review check_905f717b5231_74 e = .missing ↔ gap check_905f717b5231_74 e :=
  gap_iff check_905f717b5231_74 e
example : tests check_905f717b5231_74 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第十条（节选）　市、县（区）人民政府及其城乡规划、建设行政主管等有关部门和乡（镇）人民政府应当加强国土空间规划编制工作，
加强工作
-/
def check_1160d2022599_10 : Rule := ⟨"市、县（区）人民政府及其城乡规划、建设行政主管等有关部门和乡（镇）人民政府", .strengthen, "国土空间规划编制工作"⟩
theorem rule_1160d2022599_10 (e : Evidence) :
    review check_1160d2022599_10 e = .missing ↔ gap check_1160d2022599_10 e :=
  gap_iff check_1160d2022599_10 e
example : tests check_1160d2022599_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十二条（节选）　市、县（区）人民政府应当加强非物质文化遗产区域性整体保护，
加强工作
-/
def check_7554250bfca3_12 : Rule := ⟨"市、县（区）人民政府", .strengthen, "非物质文化遗产区域性整体保护"⟩
theorem rule_7554250bfca3_12 (e : Evidence) :
    review check_7554250bfca3_12 e = .missing ↔ gap check_7554250bfca3_12 e :=
  gap_iff check_7554250bfca3_12 e
example : tests check_7554250bfca3_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
