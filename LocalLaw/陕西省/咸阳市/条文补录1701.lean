import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_5ba6611f49a4_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_5ba6611f49a4_4 (e : Evidence) :
    review check_5ba6611f49a4_4 e = .missing ↔ gap check_5ba6611f49a4_4 e :=
  gap_iff check_5ba6611f49a4_4 e
example : tests check_5ba6611f49a4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第八条（节选）　市、县（市、区）人民政府及有关部门应当加强对优化营商环境的法律、法规、规章、规范性文件和政策措施的宣传解读，
加强工作
-/
def check_5ba6611f49a4_8 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "对优化营商环境的法律、法规、规章、规范性文件和政策措施的宣传解读"⟩
theorem rule_5ba6611f49a4_8 (e : Evidence) :
    review check_5ba6611f49a4_8 e = .missing ↔ gap check_5ba6611f49a4_8 e :=
  gap_iff check_5ba6611f49a4_8 e
example : tests check_5ba6611f49a4_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对科技成果转化工作的领导，
加强工作
-/
def check_736701d5a470_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对科技成果转化工作的领导"⟩
theorem rule_736701d5a470_4 (e : Evidence) :
    review check_736701d5a470_4 e = .missing ↔ gap check_736701d5a470_4 e :=
  gap_iff check_736701d5a470_4 e
example : tests check_736701d5a470_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十九条（节选）　市、县（市、区）人民政府科技成果转化有关部门应当加强知识产权服务，
加强工作
-/
def check_736701d5a470_29 : Rule := ⟨"市、县（市、区）人民政府科技成果转化有关部门", .strengthen, "知识产权服务"⟩
theorem rule_736701d5a470_29 (e : Evidence) :
    review check_736701d5a470_29 e = .missing ↔ gap check_736701d5a470_29 e :=
  gap_iff check_736701d5a470_29 e
example : tests check_736701d5a470_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当加强科技成果转化技术人才队伍的培养，
加强工作
-/
def check_736701d5a470_39 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "科技成果转化技术人才队伍的培养"⟩
theorem rule_736701d5a470_39 (e : Evidence) :
    review check_736701d5a470_39 e = .missing ↔ gap check_736701d5a470_39 e :=
  gap_iff check_736701d5a470_39 e
example : tests check_736701d5a470_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织文化主管部门及其他有关部门进行非物质文化遗产调查，
组织活动
-/
def check_f014826b5d4c_7 : Rule := ⟨"市、县（市、区）人民政府", .organize, "文化主管部门及其他有关部门进行非物质文化遗产调查"⟩
theorem rule_f014826b5d4c_7 (e : Evidence) :
    review check_f014826b5d4c_7 e = .missing ↔ gap check_f014826b5d4c_7 e :=
  gap_iff check_f014826b5d4c_7 e
example : tests check_f014826b5d4c_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
