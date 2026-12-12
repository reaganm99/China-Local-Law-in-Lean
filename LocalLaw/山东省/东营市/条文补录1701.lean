import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十三条（节选）　市、县（区）人民政府应当加强对地方金融工作的组织领导，
加强工作
-/
def check_23826127f011_13 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对地方金融工作的组织领导"⟩
theorem rule_23826127f011_13 (e : Evidence) :
    review check_23826127f011_13 e = .missing ↔ gap check_23826127f011_13 e :=
  gap_iff check_23826127f011_13 e
example : tests check_23826127f011_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当加强全民健身宣传，
加强工作
-/
def check_0bd4a23a317b_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "全民健身宣传"⟩
theorem rule_0bd4a23a317b_8 (e : Evidence) :
    review check_0bd4a23a317b_8 e = .missing ↔ gap check_0bd4a23a317b_8 e :=
  gap_iff check_0bd4a23a317b_8 e
example : tests check_0bd4a23a317b_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第十条（节选）　市、县（区）人民政府应当组织生态环境、发展改革、工业和信息化、公安、住房和城乡建设管理、交通运输、农业农村、卫生健康等部门，
组织活动
-/
def check_5c5dc70739f4_10 : Rule := ⟨"市、县（区）人民政府", .organize, "生态环境、发展改革、工业和信息化、公安、住房和城乡建设管理、交通运输、农业农村、卫生健康等部门"⟩
theorem rule_5c5dc70739f4_10 (e : Evidence) :
    review check_5c5dc70739f4_10 e = .missing ↔ gap check_5c5dc70739f4_10 e :=
  gap_iff check_5c5dc70739f4_10 e
example : tests check_5c5dc70739f4_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第四十一条（节选）　市、县（区）人民政府应当加强对城镇容貌和环境卫生工作的统筹协调，
加强工作
-/
def check_3d281de1720f_41 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城镇容貌和环境卫生工作的统筹协调"⟩
theorem rule_3d281de1720f_41 (e : Evidence) :
    review check_3d281de1720f_41 e = .missing ↔ gap check_3d281de1720f_41 e :=
  gap_iff check_3d281de1720f_41 e
example : tests check_3d281de1720f_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第十条（节选）　市、县（区）人民政府应当加强科技信息技术在海上交通安全工作中的应用，
加强工作
-/
def check_2e3bed6c48d0_10 : Rule := ⟨"市、县（区）人民政府", .strengthen, "科技信息技术在海上交通安全工作中的应用"⟩
theorem rule_2e3bed6c48d0_10 (e : Evidence) :
    review check_2e3bed6c48d0_10 e = .missing ↔ gap check_2e3bed6c48d0_10 e :=
  gap_iff check_2e3bed6c48d0_10 e
example : tests check_2e3bed6c48d0_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十条（节选）　市、沿海县（区）人民政府及有关部门应当加强海岸带沿海防潮堤、护岸等防灾减灾设施建设，
加强工作
-/
def check_1613ce2759a8_30 : Rule := ⟨"市、沿海县（区）人民政府及有关部门", .strengthen, "海岸带沿海防潮堤、护岸等防灾减灾设施建设"⟩
theorem rule_1613ce2759a8_30 (e : Evidence) :
    review check_1613ce2759a8_30 e = .missing ↔ gap check_1613ce2759a8_30 e :=
  gap_iff check_1613ce2759a8_30 e
example : tests check_1613ce2759a8_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第五条（节选）　市、县（区）人民政府应当组织开展卫生城市、卫生县、卫生乡（镇）、卫生村等创建和健康城镇建设。
组织开展活动
-/
def check_43baf589ed49_5 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "卫生城市、卫生县、卫生乡（镇）、卫生村等创建和健康城镇建设"⟩
theorem rule_43baf589ed49_5 (e : Evidence) :
    review check_43baf589ed49_5 e = .missing ↔ gap check_43baf589ed49_5 e :=
  gap_iff check_43baf589ed49_5 e
example : tests check_43baf589ed49_5 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十二条（节选）　市、县（区）商务、市场监督管理、文化和旅游等部门应当加强监督管理。
加强工作
-/
def check_6c99f1471f73_12 : Rule := ⟨"市、县（区）商务、市场监督管理、文化和旅游等部门", .strengthen, "监督管理"⟩
theorem rule_6c99f1471f73_12 (e : Evidence) :
    review check_6c99f1471f73_12 e = .missing ↔ gap check_6c99f1471f73_12 e :=
  gap_iff check_6c99f1471f73_12 e
example : tests check_6c99f1471f73_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十三条（节选）　市、县（区）人民政府应当组织开展节水型城市、企业、社区、公共机构等节水载体建设，
组织开展活动
-/
def check_106482520aac_23 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "节水型城市、企业、社区、公共机构等节水载体建设"⟩
theorem rule_106482520aac_23 (e : Evidence) :
    review check_106482520aac_23 e = .missing ↔ gap check_106482520aac_23 e :=
  gap_iff check_106482520aac_23 e
example : tests check_106482520aac_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十五条（节选）　市、县（区）人民政府应当加强节水控水资金保障，
加强工作
-/
def check_106482520aac_25 : Rule := ⟨"市、县（区）人民政府", .strengthen, "节水控水资金保障"⟩
theorem rule_106482520aac_25 (e : Evidence) :
    review check_106482520aac_25 e = .missing ↔ gap check_106482520aac_25 e :=
  gap_iff check_106482520aac_25 e
example : tests check_106482520aac_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强基本水情和节约用水宣传教育，
加强工作
-/
def check_106482520aac_26 : Rule := ⟨"市、县（区）人民政府", .strengthen, "基本水情和节约用水宣传教育"⟩
theorem rule_106482520aac_26 (e : Evidence) :
    review check_106482520aac_26 e = .missing ↔ gap check_106482520aac_26 e :=
  gap_iff check_106482520aac_26 e
example : tests check_106482520aac_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强宣传教育，
加强工作
-/
def check_5658314f30bb_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "宣传教育"⟩
theorem rule_5658314f30bb_7 (e : Evidence) :
    review check_5658314f30bb_7 e = .missing ↔ gap check_5658314f30bb_7 e :=
  gap_iff check_5658314f30bb_7 e
example : tests check_5658314f30bb_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第九条（节选）　自然资源和规划部门应当组织开展自然资源调查和监测，
组织开展活动
-/
def check_5658314f30bb_9 : Rule := ⟨"自然资源和规划部门", .organizeConduct, "自然资源调查和监测"⟩
theorem rule_5658314f30bb_9 (e : Evidence) :
    review check_5658314f30bb_9 e = .missing ↔ gap check_5658314f30bb_9 e :=
  gap_iff check_5658314f30bb_9 e
example : tests check_5658314f30bb_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强对沿黄生态带和滨海生态带的保护。
加强工作
-/
def check_5658314f30bb_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对沿黄生态带和滨海生态带的保护"⟩
theorem rule_5658314f30bb_22 (e : Evidence) :
    review check_5658314f30bb_22 e = .missing ↔ gap check_5658314f30bb_22 e :=
  gap_iff check_5658314f30bb_22 e
example : tests check_5658314f30bb_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强黄河流域生物多样性保护管理，
加强工作
-/
def check_5658314f30bb_28 : Rule := ⟨"市、县（区）人民政府", .strengthen, "黄河流域生物多样性保护管理"⟩
theorem rule_5658314f30bb_28 (e : Evidence) :
    review check_5658314f30bb_28 e = .missing ↔ gap check_5658314f30bb_28 e :=
  gap_iff check_5658314f30bb_28 e
example : tests check_5658314f30bb_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
