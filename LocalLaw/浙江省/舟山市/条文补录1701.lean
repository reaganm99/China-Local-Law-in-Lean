import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第五条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_771c48d5516c_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_771c48d5516c_5 (e : Evidence) :
    review check_771c48d5516c_5 e = .missing ↔ gap check_771c48d5516c_5 e :=
  gap_iff check_771c48d5516c_5 e
example : tests check_771c48d5516c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第四条（节选）　市及保护区所在地县(区)人民政府应当加强对保护区工作的领导，
加强工作
-/
def check_8ea69aa23dd1_4 : Rule := ⟨"市及保护区所在地县(区)人民政府", .strengthen, "对保护区工作的领导"⟩
theorem rule_8ea69aa23dd1_4 (e : Evidence) :
    review check_8ea69aa23dd1_4 e = .missing ↔ gap check_8ea69aa23dd1_4 e :=
  gap_iff check_8ea69aa23dd1_4 e
example : tests check_8ea69aa23dd1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第四条（节选）　市、县（区）人民政府应当加强对出租汽车行业管理工作的领导，
加强工作
-/
def check_f6201bbfb285_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对出租汽车行业管理工作的领导"⟩
theorem rule_f6201bbfb285_4 (e : Evidence) :
    review check_f6201bbfb285_4 e = .missing ↔ gap check_f6201bbfb285_4 e :=
  gap_iff check_f6201bbfb285_4 e
example : tests check_f6201bbfb285_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第二十二条（节选）　市、县（区）交通运输主管部门应当组织开展出租汽车行业文明创建活动，
组织开展活动
-/
def check_f6201bbfb285_22 : Rule := ⟨"市、县（区）交通运输主管部门", .organizeConduct, "出租汽车行业文明创建活动"⟩
theorem rule_f6201bbfb285_22 (e : Evidence) :
    review check_f6201bbfb285_22 e = .missing ↔ gap check_f6201bbfb285_22 e :=
  gap_iff check_f6201bbfb285_22 e
example : tests check_f6201bbfb285_22 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四条（节选）　市、县（区）人民政府应当加强对物业管理工作的领导，
加强工作
-/
def check_74c4a0b62f43_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对物业管理工作的领导"⟩
theorem rule_74c4a0b62f43_4 (e : Evidence) :
    review check_74c4a0b62f43_4 e = .missing ↔ gap check_74c4a0b62f43_4 e :=
  gap_iff check_74c4a0b62f43_4 e
example : tests check_74c4a0b62f43_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十九条（节选）　市、县（区）人民政府应当加强科技人才队伍建设，
加强工作
-/
def check_f721f1f9ba54_19 : Rule := ⟨"市、县（区）人民政府", .strengthen, "科技人才队伍建设"⟩
theorem rule_f721f1f9ba54_19 (e : Evidence) :
    review check_f721f1f9ba54_19 e = .missing ↔ gap check_f721f1f9ba54_19 e :=
  gap_iff check_f721f1f9ba54_19 e
example : tests check_f721f1f9ba54_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强技术交易市场等科技成果转化平台建设，
加强工作
-/
def check_f721f1f9ba54_26 : Rule := ⟨"市、县（区）人民政府", .strengthen, "技术交易市场等科技成果转化平台建设"⟩
theorem rule_f721f1f9ba54_26 (e : Evidence) :
    review check_f721f1f9ba54_26 e = .missing ↔ gap check_f721f1f9ba54_26 e :=
  gap_iff check_f721f1f9ba54_26 e
example : tests check_f721f1f9ba54_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十五条（节选）　网格化服务管理事项清单需要调整的,市、县(区)网格化工作机构应当组织评估审核,并根据评估审核的意见,对网格化服务管理事项清单进行调整,向社会公布后实施。
组织活动
-/
def check_17ccaf099dbb_25 : Rule := ⟨"网格化服务管理事项清单需要调整的,市、县(区)网格化工作机构", .organize, "评估审核,并根据评估审核的意见,对网格化服务管理事项清单进行调整,向社会公布后实施"⟩
theorem rule_17ccaf099dbb_25 (e : Evidence) :
    review check_17ccaf099dbb_25 e = .missing ↔ gap check_17ccaf099dbb_25 e :=
  gap_iff check_17ccaf099dbb_25 e
example : tests check_17ccaf099dbb_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
