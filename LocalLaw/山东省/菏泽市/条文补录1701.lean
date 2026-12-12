import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当加强企业家队伍培育，
加强工作
-/
def check_0a599f01b7f1_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "企业家队伍培育"⟩
theorem rule_0a599f01b7f1_29 (e : Evidence) :
    review check_0a599f01b7f1_29 e = .missing ↔ gap check_0a599f01b7f1_29 e :=
  gap_iff check_0a599f01b7f1_29 e
example : tests check_0a599f01b7f1_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十二条（节选）　市、县（区）人民政府应当实施更加开放便利的人才引进政策，
实施事项
-/
def check_0a599f01b7f1_32 : Rule := ⟨"市、县（区）人民政府", .implement, "更加开放便利的人才引进政策"⟩
theorem rule_0a599f01b7f1_32 (e : Evidence) :
    review check_0a599f01b7f1_32 e = .missing ↔ gap check_0a599f01b7f1_32 e :=
  gap_iff check_0a599f01b7f1_32 e
example : tests check_0a599f01b7f1_32 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十一条（节选）　公安机关和负责市场监管、卫生健康、文化旅游等工作的部门应当加强对涉及儿童的食品、日用品、玩具、文具、大型游乐设施、药品等的安全监督管理，
加强工作
-/
def check_6fca230784dc_21 : Rule := ⟨"公安机关和负责市场监管、卫生健康、文化旅游等工作的部门", .strengthen, "对涉及儿童的食品、日用品、玩具、文具、大型游乐设施、药品等的安全监督管理"⟩
theorem rule_6fca230784dc_21 (e : Evidence) :
    review check_6fca230784dc_21 e = .missing ↔ gap check_6fca230784dc_21 e :=
  gap_iff check_6fca230784dc_21 e
example : tests check_6fca230784dc_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十二条（节选）　学校应当加强对学生的信息技术和网络素养教育，
加强工作
-/
def check_6fca230784dc_22 : Rule := ⟨"学校", .strengthen, "对学生的信息技术和网络素养教育"⟩
theorem rule_6fca230784dc_22 (e : Evidence) :
    review check_6fca230784dc_22 e = .missing ↔ gap check_6fca230784dc_22 e :=
  gap_iff check_6fca230784dc_22 e
example : tests check_6fca230784dc_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第三十一条（节选）　市人民政府自然资源和规划主管部门、县（区）人民政府确定的部门应当组织开展地下管线普查并建立地下管线综合管理信息系统，
组织开展活动
-/
def check_8097b877f607_31 : Rule := ⟨"市人民政府自然资源和规划主管部门、县（区）人民政府确定的部门", .organizeConduct, "地下管线普查并建立地下管线综合管理信息系统"⟩
theorem rule_8097b877f607_31 (e : Evidence) :
    review check_8097b877f607_31 e = .missing ↔ gap check_8097b877f607_31 e :=
  gap_iff check_8097b877f607_31 e
example : tests check_8097b877f607_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十三条（节选）　幼儿园、中小学等教育机构应当加强对文明行为的教育和引导。
加强工作
-/
def check_a34fb5399ec2_13 : Rule := ⟨"幼儿园、中小学等教育机构", .strengthen, "对文明行为的教育和引导"⟩
theorem rule_a34fb5399ec2_13 (e : Evidence) :
    review check_a34fb5399ec2_13 e = .missing ↔ gap check_a34fb5399ec2_13 e :=
  gap_iff check_a34fb5399ec2_13 e
example : tests check_a34fb5399ec2_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十五条（节选）　市、县（区）人民政府应当加强社会信用体系建设，
加强工作
-/
def check_a34fb5399ec2_15 : Rule := ⟨"市、县（区）人民政府", .strengthen, "社会信用体系建设"⟩
theorem rule_a34fb5399ec2_15 (e : Evidence) :
    review check_a34fb5399ec2_15 e = .missing ↔ gap check_a34fb5399ec2_15 e :=
  gap_iff check_a34fb5399ec2_15 e
example : tests check_a34fb5399ec2_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十一条（节选）　市、县（区）人民政府应当加强黄河流域生态保护，
加强工作
-/
def check_309a301c4f9c_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "黄河流域生态保护"⟩
theorem rule_309a301c4f9c_11 (e : Evidence) :
    review check_309a301c4f9c_11 e = .missing ↔ gap check_309a301c4f9c_11 e :=
  gap_iff check_309a301c4f9c_11 e
example : tests check_309a301c4f9c_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十七条（节选）　市、县（区）人民政府应当加强城市休闲街区、城镇公园、休闲广场、体育公园、滨水空间、慢行系统、城市绿道、旅游综合体等城市休闲项目建设，
加强工作
-/
def check_309a301c4f9c_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市休闲街区、城镇公园、休闲广场、体育公园、滨水空间、慢行系统、城市绿道、旅游综合体等城市休闲项目建设"⟩
theorem rule_309a301c4f9c_17 (e : Evidence) :
    review check_309a301c4f9c_17 e = .missing ↔ gap check_309a301c4f9c_17 e :=
  gap_iff check_309a301c4f9c_17 e
example : tests check_309a301c4f9c_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当加强牡丹种植区灌溉与排水、田间道路、输配电等基础设施的建设、管理与维护。
加强工作
-/
def check_9b63ffe859fa_10 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "牡丹种植区灌溉与排水、田间道路、输配电等基础设施的建设、管理与维护"⟩
theorem rule_9b63ffe859fa_10 (e : Evidence) :
    review check_9b63ffe859fa_10 e = .missing ↔ gap check_9b63ffe859fa_10 e :=
  gap_iff check_9b63ffe859fa_10 e
example : tests check_9b63ffe859fa_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第四十四条（节选）　牡丹产业有关行业协会应当加强行业自律，
加强工作
-/
def check_9b63ffe859fa_44 : Rule := ⟨"牡丹产业有关行业协会", .strengthen, "行业自律"⟩
theorem rule_9b63ffe859fa_44 (e : Evidence) :
    review check_9b63ffe859fa_44 e = .missing ↔ gap check_9b63ffe859fa_44 e :=
  gap_iff check_9b63ffe859fa_44 e
example : tests check_9b63ffe859fa_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第五条（节选）　市、县区人民政府应当组织编制非物质文化遗产保护规划，
组织活动
-/
def check_051a3892848a_5 : Rule := ⟨"市、县区人民政府", .organize, "编制非物质文化遗产保护规划"⟩
theorem rule_051a3892848a_5 (e : Evidence) :
    review check_051a3892848a_5 e = .missing ↔ gap check_051a3892848a_5 e :=
  gap_iff check_051a3892848a_5 e
example : tests check_051a3892848a_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十六条（节选）　文化主管部门应当组织有关单位对列入记忆名录的非物质文化遗产项目开展调查，
组织活动
-/
def check_051a3892848a_16 : Rule := ⟨"文化主管部门", .organize, "有关单位对列入记忆名录的非物质文化遗产项目开展调查"⟩
theorem rule_051a3892848a_16 (e : Evidence) :
    review check_051a3892848a_16 e = .missing ↔ gap check_051a3892848a_16 e :=
  gap_iff check_051a3892848a_16 e
example : tests check_051a3892848a_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十八条（节选）　市、县（区）人民政府和有关部门应当组织开展黄河水资源节约集约利用的宣传教育。
组织开展活动
-/
def check_dcde4a77fc55_18 : Rule := ⟨"市、县（区）人民政府和有关部门", .organizeConduct, "黄河水资源节约集约利用的宣传教育"⟩
theorem rule_dcde4a77fc55_18 (e : Evidence) :
    review check_dcde4a77fc55_18 e = .missing ↔ gap check_dcde4a77fc55_18 e :=
  gap_iff check_dcde4a77fc55_18 e
example : tests check_dcde4a77fc55_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
