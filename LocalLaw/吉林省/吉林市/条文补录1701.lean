import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十九条（节选）　市、区供热主管部门应当加强供热信息化建设，
加强工作
-/
def check_2e87e7ba3a0c_19 : Rule := ⟨"市、区供热主管部门", .strengthen, "供热信息化建设"⟩
theorem rule_2e87e7ba3a0c_19 (e : Evidence) :
    review check_2e87e7ba3a0c_19 e = .missing ↔ gap check_2e87e7ba3a0c_19 e :=
  gap_iff check_2e87e7ba3a0c_19 e
example : tests check_2e87e7ba3a0c_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第五十三条（节选）　市供热主管部门应当组织相关部门和热用户对供热经营企业在从事供热经营活动中履行责任和义务等情况进行总体评价，
组织活动
-/
def check_2e87e7ba3a0c_53 : Rule := ⟨"市供热主管部门", .organize, "相关部门和热用户对供热经营企业在从事供热经营活动中履行责任和义务等情况进行总体评价"⟩
theorem rule_2e87e7ba3a0c_53 (e : Evidence) :
    review check_2e87e7ba3a0c_53 e = .missing ↔ gap check_2e87e7ba3a0c_53 e :=
  gap_iff check_2e87e7ba3a0c_53 e
example : tests check_2e87e7ba3a0c_53 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对房屋安全管理工作的领导，
加强工作
-/
def check_2b4bde82e44b_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对房屋安全管理工作的领导"⟩
theorem rule_2b4bde82e44b_4 (e : Evidence) :
    review check_2b4bde82e44b_4 e = .missing ↔ gap check_2b4bde82e44b_4 e :=
  gap_iff check_2b4bde82e44b_4 e
example : tests check_2b4bde82e44b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十七条（节选）　市房屋安全行政主管部门、监察部门应当加强对县（市）区房屋安全行政主管部门的监督，
加强工作
-/
def check_2b4bde82e44b_47 : Rule := ⟨"市房屋安全行政主管部门、监察部门", .strengthen, "对县（市）区房屋安全行政主管部门的监督"⟩
theorem rule_2b4bde82e44b_47 (e : Evidence) :
    review check_2b4bde82e44b_47 e = .missing ↔ gap check_2b4bde82e44b_47 e :=
  gap_iff check_2b4bde82e44b_47 e
example : tests check_2b4bde82e44b_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强工业遗产的保护与利用工作，
加强工作
-/
def check_a215fae0fbd1_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "工业遗产的保护与利用工作"⟩
theorem rule_a215fae0fbd1_5 (e : Evidence) :
    review check_a215fae0fbd1_5 e = .missing ↔ gap check_a215fae0fbd1_5 e :=
  gap_iff check_a215fae0fbd1_5 e
example : tests check_a215fae0fbd1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第五条（节选）　市、区人民政府及其有关部门、新闻媒体及相关单位、组织应当开展宣传教育，
开展活动
-/
def check_2c90b9e5672d_5 : Rule := ⟨"市、区人民政府及其有关部门、新闻媒体及相关单位、组织", .conduct, "宣传教育"⟩
theorem rule_2c90b9e5672d_5 (e : Evidence) :
    review check_2c90b9e5672d_5 e = .missing ↔ gap check_2c90b9e5672d_5 e :=
  gap_iff check_2c90b9e5672d_5 e
example : tests check_2c90b9e5672d_5 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第五条（节选）　市、县级人民政府应当加强对档案工作的领导，
加强工作
-/
def check_b19f1ba95a1e_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对档案工作的领导"⟩
theorem rule_b19f1ba95a1e_5 (e : Evidence) :
    review check_b19f1ba95a1e_5 e = .missing ↔ gap check_b19f1ba95a1e_5 e :=
  gap_iff check_b19f1ba95a1e_5 e
example : tests check_b19f1ba95a1e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电梯安全管理工作的领导，
加强工作
-/
def check_757531087719_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内电梯安全管理工作的领导"⟩
theorem rule_757531087719_4 (e : Evidence) :
    review check_757531087719_4 e = .missing ↔ gap check_757531087719_4 e :=
  gap_iff check_757531087719_4 e
example : tests check_757531087719_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强电梯安全宣传教育，
加强工作
-/
def check_757531087719_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "电梯安全宣传教育"⟩
theorem rule_757531087719_8 (e : Evidence) :
    review check_757531087719_8 e = .missing ↔ gap check_757531087719_8 e :=
  gap_iff check_757531087719_8 e
example : tests check_757531087719_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十五条（节选）　市、县级人民政府财政部门应当加强科学技术经费的预算和决算管理，
加强工作
-/
def check_86bf61c1e355_35 : Rule := ⟨"市、县级人民政府财政部门", .strengthen, "科学技术经费的预算和决算管理"⟩
theorem rule_86bf61c1e355_35 (e : Evidence) :
    review check_86bf61c1e355_35 e = .missing ↔ gap check_86bf61c1e355_35 e :=
  gap_iff check_86bf61c1e355_35 e
example : tests check_86bf61c1e355_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
