import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第八条（节选）　市、县（市）、区人民政府应当组织教育、卫生健康、统计等部门科学测算本行政区域内每千人口的入学入园人数，
组织活动
-/
def check_66a9bb86ca12_8 : Rule := ⟨"市、县（市）、区人民政府", .organize, "教育、卫生健康、统计等部门科学测算本行政区域内每千人口的入学入园人数"⟩
theorem rule_66a9bb86ca12_8 (e : Evidence) :
    review check_66a9bb86ca12_8 e = .missing ↔ gap check_66a9bb86ca12_8 e :=
  gap_iff check_66a9bb86ca12_8 e
example : tests check_66a9bb86ca12_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十三条（节选）　市、区人民政府应当加强对城区河道防洪工作的统一领导，
加强工作
-/
def check_dc52aa856450_13 : Rule := ⟨"市、区人民政府", .strengthen, "对城区河道防洪工作的统一领导"⟩
theorem rule_dc52aa856450_13 (e : Evidence) :
    review check_dc52aa856450_13 e = .missing ↔ gap check_dc52aa856450_13 e :=
  gap_iff check_dc52aa856450_13 e
example : tests check_dc52aa856450_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第二十四条（节选）　市、县（市）、区人大常委会应当加强本行政区域内人大代表联络站运行情况的检查指导，
加强工作
-/
def check_b7bcab7ca50f_24 : Rule := ⟨"市、县（市）、区人大常委会", .strengthen, "本行政区域内人大代表联络站运行情况的检查指导"⟩
theorem rule_b7bcab7ca50f_24 (e : Evidence) :
    review check_b7bcab7ca50f_24 e = .missing ↔ gap check_b7bcab7ca50f_24 e :=
  gap_iff check_b7bcab7ca50f_24 e
example : tests check_b7bcab7ca50f_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当加强知识产权保护，
加强工作
-/
def check_fb1d9cc573bc_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "知识产权保护"⟩
theorem rule_fb1d9cc573bc_26 (e : Evidence) :
    review check_fb1d9cc573bc_26 e = .missing ↔ gap check_fb1d9cc573bc_26 e :=
  gap_iff check_fb1d9cc573bc_26 e
example : tests check_fb1d9cc573bc_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_a6c9aa1e22f1_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_a6c9aa1e22f1_4 (e : Evidence) :
    review check_a6c9aa1e22f1_4 e = .missing ↔ gap check_a6c9aa1e22f1_4 e :=
  gap_iff check_a6c9aa1e22f1_4 e
example : tests check_a6c9aa1e22f1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第十九条（节选）　市、县（市）、区人民政府应当加强对共享交通工具的准入管理和经营服务管理。
加强工作
-/
def check_a6c9aa1e22f1_19 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对共享交通工具的准入管理和经营服务管理"⟩
theorem rule_a6c9aa1e22f1_19 (e : Evidence) :
    review check_a6c9aa1e22f1_19 e = .missing ↔ gap check_a6c9aa1e22f1_19 e :=
  gap_iff check_a6c9aa1e22f1_19 e
example : tests check_a6c9aa1e22f1_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第五条（节选）　市人民政府、市区饮用水水源所在地县（区）人民政府及其有关部门应当加强对市区饮用水水源保护的宣传教育，
加强工作
-/
def check_da10778a139f_5 : Rule := ⟨"市人民政府、市区饮用水水源所在地县（区）人民政府及其有关部门", .strengthen, "对市区饮用水水源保护的宣传教育"⟩
theorem rule_da10778a139f_5 (e : Evidence) :
    review check_da10778a139f_5 e = .missing ↔ gap check_da10778a139f_5 e :=
  gap_iff check_da10778a139f_5 e
example : tests check_da10778a139f_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十三条（节选）　市、县（市）、区人民政府应当加强农村气象灾害预报预警信息接收和传播终端设施建设。
加强工作
-/
def check_ee5e55183f5b_13 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "农村气象灾害预报预警信息接收和传播终端设施建设"⟩
theorem rule_ee5e55183f5b_13 (e : Evidence) :
    review check_ee5e55183f5b_13 e = .missing ↔ gap check_ee5e55183f5b_13 e :=
  gap_iff check_ee5e55183f5b_13 e
example : tests check_ee5e55183f5b_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第六条（节选）　市、县（区）人民政府应当加强对黄河故道湿地保护工作的领导，
加强工作
-/
def check_7594c013bc0d_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对黄河故道湿地保护工作的领导"⟩
theorem rule_7594c013bc0d_6 (e : Evidence) :
    review check_7594c013bc0d_6 e = .missing ↔ gap check_7594c013bc0d_6 e :=
  gap_iff check_7594c013bc0d_6 e
example : tests check_7594c013bc0d_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
