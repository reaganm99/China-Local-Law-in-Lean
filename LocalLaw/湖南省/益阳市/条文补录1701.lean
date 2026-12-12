import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十四条（节选）　市、有关县（区）人民政府应当组织对安化黑茶非物质文化遗产的调查，
组织活动
-/
def check_7b9782f5cf34_14 : Rule := ⟨"市、有关县（区）人民政府", .organize, "对安化黑茶非物质文化遗产的调查"⟩
theorem rule_7b9782f5cf34_14 (e : Evidence) :
    review check_7b9782f5cf34_14 e = .missing ↔ gap check_7b9782f5cf34_14 e :=
  gap_iff check_7b9782f5cf34_14 e
example : tests check_7b9782f5cf34_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第十二条（节选）　监理单位应当加强对施工单位扬尘污染防治设施设置和防治措施落实情况进行监理，
加强工作
-/
def check_729396205fcc_12 : Rule := ⟨"监理单位", .strengthen, "对施工单位扬尘污染防治设施设置和防治措施落实情况进行监理"⟩
theorem rule_729396205fcc_12 (e : Evidence) :
    review check_729396205fcc_12 e = .missing ↔ gap check_729396205fcc_12 e :=
  gap_iff check_729396205fcc_12 e
example : tests check_729396205fcc_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第十二条（节选）　市场监督管理部门应当加强对停车收费行为的监督检查，
加强工作
-/
def check_107252bc72e6_12 : Rule := ⟨"市场监督管理部门", .strengthen, "对停车收费行为的监督检查"⟩
theorem rule_107252bc72e6_12 (e : Evidence) :
    review check_107252bc72e6_12 e = .missing ↔ gap check_107252bc72e6_12 e :=
  gap_iff check_107252bc72e6_12 e
example : tests check_107252bc72e6_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第七条（节选）　学校、幼儿园等教育机构应当组织开展生活垃圾分类知识教育和生活垃圾分类投放实践活动。
组织开展活动
-/
def check_6b431ce82e03_7 : Rule := ⟨"学校、幼儿园等教育机构", .organizeConduct, "生活垃圾分类知识教育和生活垃圾分类投放实践活动"⟩
theorem rule_6b431ce82e03_7 (e : Evidence) :
    review check_6b431ce82e03_7 e = .missing ↔ gap check_6b431ce82e03_7 e :=
  gap_iff check_6b431ce82e03_7 e
example : tests check_6b431ce82e03_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第七条（节选）　畜禽、水产养殖行业协会应当加强行业自律和诚信建设，
加强工作
-/
def check_dde632f7bb66_7 : Rule := ⟨"畜禽、水产养殖行业协会", .strengthen, "行业自律和诚信建设"⟩
theorem rule_dde632f7bb66_7 (e : Evidence) :
    review check_dde632f7bb66_7 e = .missing ↔ gap check_dde632f7bb66_7 e :=
  gap_iff check_dde632f7bb66_7 e
example : tests check_dde632f7bb66_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第三十条（节选）　市、县（市、区）人民政府农业农村等主管部门应当加强对畜禽、水产养殖投入品生产、经营、使用的监督管理，
加强工作
-/
def check_dde632f7bb66_30 : Rule := ⟨"市、县（市、区）人民政府农业农村等主管部门", .strengthen, "对畜禽、水产养殖投入品生产、经营、使用的监督管理"⟩
theorem rule_dde632f7bb66_30 (e : Evidence) :
    review check_dde632f7bb66_30 e = .missing ↔ gap check_dde632f7bb66_30 e :=
  gap_iff check_dde632f7bb66_30 e
example : tests check_dde632f7bb66_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第八条（节选）　市、资江流域县（区）、乡镇人民政府、街道办事处及其有关部门应当加强资江流域生态环境保护和绿色发展的宣传教育。
加强工作
-/
def check_3903067399c5_8 : Rule := ⟨"市、资江流域县（区）、乡镇人民政府、街道办事处及其有关部门", .strengthen, "资江流域生态环境保护和绿色发展的宣传教育"⟩
theorem rule_3903067399c5_8 (e : Evidence) :
    review check_3903067399c5_8 e = .missing ↔ gap check_3903067399c5_8 e :=
  gap_iff check_3903067399c5_8 e
example : tests check_3903067399c5_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十三条（节选）　市、资江流域县（区）人民政府应当组织自然资源和规划、生态环境、水利等有关部门对砷和锑等重金属污染进行综合防治。
组织活动
-/
def check_3903067399c5_13 : Rule := ⟨"市、资江流域县（区）人民政府", .organize, "自然资源和规划、生态环境、水利等有关部门对砷和锑等重金属污染进行综合防治"⟩
theorem rule_3903067399c5_13 (e : Evidence) :
    review check_3903067399c5_13 e = .missing ↔ gap check_3903067399c5_13 e :=
  gap_iff check_3903067399c5_13 e
example : tests check_3903067399c5_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十七条（节选）　市、资江流域县（区）人民政府农业农村、生态环境、林业等有关主管部门应当加强农业面源污染防治，
加强工作
-/
def check_3903067399c5_17 : Rule := ⟨"市、资江流域县（区）人民政府农业农村、生态环境、林业等有关主管部门", .strengthen, "农业面源污染防治"⟩
theorem rule_3903067399c5_17 (e : Evidence) :
    review check_3903067399c5_17 e = .missing ↔ gap check_3903067399c5_17 e :=
  gap_iff check_3903067399c5_17 e
example : tests check_3903067399c5_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十三条（节选）　市、资江流域县（区）人民政府水利主管部门应当加强对取水口监管，
加强工作
-/
def check_3903067399c5_23 : Rule := ⟨"市、资江流域县（区）人民政府水利主管部门", .strengthen, "对取水口监管"⟩
theorem rule_3903067399c5_23 (e : Evidence) :
    review check_3903067399c5_23 e = .missing ↔ gap check_3903067399c5_23 e :=
  gap_iff check_3903067399c5_23 e
example : tests check_3903067399c5_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十四条（节选）　市、资江流域县（区）人民政府应当加强对水能资源梯级开发的控制和管理，
加强工作
-/
def check_3903067399c5_24 : Rule := ⟨"市、资江流域县（区）人民政府", .strengthen, "对水能资源梯级开发的控制和管理"⟩
theorem rule_3903067399c5_24 (e : Evidence) :
    review check_3903067399c5_24 e = .missing ↔ gap check_3903067399c5_24 e :=
  gap_iff check_3903067399c5_24 e
example : tests check_3903067399c5_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十八条（节选）　市、资江流域县（区）人民政府应当加强水土流失综合治理，
加强工作
-/
def check_3903067399c5_28 : Rule := ⟨"市、资江流域县（区）人民政府", .strengthen, "水土流失综合治理"⟩
theorem rule_3903067399c5_28 (e : Evidence) :
    review check_3903067399c5_28 e = .missing ↔ gap check_3903067399c5_28 e :=
  gap_iff check_3903067399c5_28 e
example : tests check_3903067399c5_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十七条（节选）　市、资江流域县（区）人民政府应当加强节水型城市和节水型园区建设，
加强工作
-/
def check_3903067399c5_37 : Rule := ⟨"市、资江流域县（区）人民政府", .strengthen, "节水型城市和节水型园区建设"⟩
theorem rule_3903067399c5_37 (e : Evidence) :
    review check_3903067399c5_37 e = .missing ↔ gap check_3903067399c5_37 e :=
  gap_iff check_3903067399c5_37 e
example : tests check_3903067399c5_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
