import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第十九条（节选）　本市仲裁机构应当及时向社会公开章程、登记备案、仲裁规则、仲裁员和仲裁秘书名册、服务流程、收费标准、年度业务报告和财务报告等信息以及仲裁活动相关指引，但涉及国家秘密、商业秘密和个人隐私的除外。
义务事项明示除外核对
-/
def check_30f6a0731878_19 : Rule :=
  ⟨"本市仲裁机构", .duty, "及时向社会公开章程、登记备案、仲裁规则、仲裁员和仲裁秘书名册、服务流程、收费标准、年度业务报告和财务报告等信息以及仲裁活动相关指引", "涉及国家秘密、商业秘密和个人隐私的"⟩
theorem rule_30f6a0731878_19 (e : Evidence) :
    (review check_30f6a0731878_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_30f6a0731878_19.exception = .yes) ∧
    (review check_30f6a0731878_19 e = ordinary check_30f6a0731878_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_30f6a0731878_19.exception = .no ∧ e.happened check_30f6a0731878_19.action = .yes) :=
  ⟨exception_iff check_30f6a0731878_19 e, main_iff check_30f6a0731878_19 e⟩
example : tests check_30f6a0731878_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十七条（节选）　组织或者个人可以通过空间位置检索、不动产坐落位置、不动产单元号等索引信息查询宗地代码、不动产单元号、坐落、面积、权利类型及附图等不动产地籍信息，但涉及国家秘密的除外。
可选事项明示除外核对
-/
def check_7def60b050f4_37 : Rule :=
  ⟨"组织或者个人", .option, "通过空间位置检索、不动产坐落位置、不动产单元号等索引信息查询宗地代码、不动产单元号、坐落、面积、权利类型及附图等不动产地籍信息", "涉及国家秘密的"⟩
theorem rule_7def60b050f4_37 (e : Evidence) :
    (review check_7def60b050f4_37 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7def60b050f4_37.exception = .yes) ∧
    (review check_7def60b050f4_37 e = ordinary check_7def60b050f4_37.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7def60b050f4_37.exception = .no ∧ e.happened check_7def60b050f4_37.action = .yes) :=
  ⟨exception_iff check_7def60b050f4_37 e, main_iff check_7def60b050f4_37 e⟩
example : tests check_7def60b050f4_37 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十一条（节选）　申请在知识城设立社会团体、民办非企业单位、非公募基金会的，申请人可以直接向知识城管委会民政管理机构申请登记，但法律、行政法规、国务院文件另有规定的除外。
可选事项明示除外核对
-/
def check_49c462488d24_31 : Rule :=
  ⟨"申请在知识城设立社会团体、民办非企业单位、非公募基金会的，申请人", .option, "直接向知识城管委会民政管理机构申请登记", "法律、行政法规、国务院文件另有规定的"⟩
theorem rule_49c462488d24_31 (e : Evidence) :
    (review check_49c462488d24_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_49c462488d24_31.exception = .yes) ∧
    (review check_49c462488d24_31 e = ordinary check_49c462488d24_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_49c462488d24_31.exception = .no ∧ e.happened check_49c462488d24_31.action = .yes) :=
  ⟨exception_iff check_49c462488d24_31 e, main_iff check_49c462488d24_31 e⟩
example : tests check_49c462488d24_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十六条（节选）　除作为办理行政审批条件的中介服务事项外，不得强制或者变相强制市场主体接受中介服务。
禁止事项明示除外核对
-/
def check_0b518ae15e59_16 : Rule :=
  ⟨"", .ban, "强制或者变相强制市场主体接受中介服务", "作为办理行政审批条件的中介服务事项"⟩
theorem rule_0b518ae15e59_16 (e : Evidence) :
    (review check_0b518ae15e59_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0b518ae15e59_16.exception = .yes) ∧
    (review check_0b518ae15e59_16 e = ordinary check_0b518ae15e59_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0b518ae15e59_16.exception = .no ∧ e.happened check_0b518ae15e59_16.action = .yes) :=
  ⟨exception_iff check_0b518ae15e59_16 e, main_iff check_0b518ae15e59_16 e⟩
example : tests check_0b518ae15e59_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十五条（节选）　用电计量装置出现故障、计量失准时，供电企业应当免费予以维修或者更换，但因用户自身原因造成的除外。
义务事项明示除外核对
-/
def check_29dd1a75d8ad_35 : Rule :=
  ⟨"用电计量装置出现故障、计量失准时，供电企业", .duty, "免费予以维修或者更换", "因用户自身原因造成的"⟩
theorem rule_29dd1a75d8ad_35 (e : Evidence) :
    (review check_29dd1a75d8ad_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_29dd1a75d8ad_35.exception = .yes) ∧
    (review check_29dd1a75d8ad_35 e = ordinary check_29dd1a75d8ad_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_29dd1a75d8ad_35.exception = .no ∧ e.happened check_29dd1a75d8ad_35.action = .yes) :=
  ⟨exception_iff check_29dd1a75d8ad_35 e, main_iff check_29dd1a75d8ad_35 e⟩
example : tests check_29dd1a75d8ad_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十五条（节选）　除有安全防护或者需要营造宁静游览氛围等特殊需要外，公园的边界应当采用通透式围栏（墙）或者绿化植物隔离。
义务事项明示除外核对
-/
def check_7f49e8eb3eca_15 : Rule :=
  ⟨"公园的边界", .duty, "采用通透式围栏（墙）或者绿化植物隔离", "有安全防护或者需要营造宁静游览氛围等特殊需要"⟩
theorem rule_7f49e8eb3eca_15 (e : Evidence) :
    (review check_7f49e8eb3eca_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7f49e8eb3eca_15.exception = .yes) ∧
    (review check_7f49e8eb3eca_15 e = ordinary check_7f49e8eb3eca_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7f49e8eb3eca_15.exception = .no ∧ e.happened check_7f49e8eb3eca_15.action = .yes) :=
  ⟨exception_iff check_7f49e8eb3eca_15 e, main_iff check_7f49e8eb3eca_15 e⟩
example : tests check_7f49e8eb3eca_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十九条（节选）　除符合流溪河流域综合规划和河道岸线保护与利用规划的防洪、抗旱、供水、水环境综合治理、水域环卫保洁等公益性建设项目外，禁止在流溪河流域河道管理范围内新建、扩建住宅、商业用房、办公用房、厂房、宾馆酒店等其他建构筑物。
禁止事项明示除外核对
-/
def check_d74ff28c1361_49 : Rule :=
  ⟨"", .ban, "在流溪河流域河道管理范围内新建、扩建住宅、商业用房、办公用房、厂房、宾馆酒店等其他建构筑物", "符合流溪河流域综合规划和河道岸线保护与利用规划的防洪、抗旱、供水、水环境综合治理、水域环卫保洁等公益性建设项目"⟩
theorem rule_d74ff28c1361_49 (e : Evidence) :
    (review check_d74ff28c1361_49 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d74ff28c1361_49.exception = .yes) ∧
    (review check_d74ff28c1361_49 e = ordinary check_d74ff28c1361_49.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d74ff28c1361_49.exception = .no ∧ e.happened check_d74ff28c1361_49.action = .yes) :=
  ⟨exception_iff check_d74ff28c1361_49 e, main_iff check_d74ff28c1361_49 e⟩
example : tests check_d74ff28c1361_49 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十条（节选）　越秀区、海珠区、荔湾区、天河区行政区域内以及白云区、黄埔区行政街辖区内禁止人力三轮车上道路行驶，但市政、环卫等单位作业需要和专业批发市场范围内运输、配送需要的除外。
禁止事项明示除外核对
-/
def check_670724c0a563_10 : Rule :=
  ⟨"越秀区、海珠区、荔湾区、天河区行政区域内以及白云区、黄埔区行政街辖区内", .ban, "人力三轮车上道路行驶", "市政、环卫等单位作业需要和专业批发市场范围内运输、配送需要的"⟩
theorem rule_670724c0a563_10 (e : Evidence) :
    (review check_670724c0a563_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_670724c0a563_10.exception = .yes) ∧
    (review check_670724c0a563_10 e = ordinary check_670724c0a563_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_670724c0a563_10.exception = .no ∧ e.happened check_670724c0a563_10.action = .yes) :=
  ⟨exception_iff check_670724c0a563_10 e, main_iff check_670724c0a563_10 e⟩
example : tests check_670724c0a563_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十八条（节选）　本市禁止生产、销售不符合国家标准的非机动车以及未列入国家《道路机动车辆生产企业及产品公告》的摩托车，但国家另有规定的除外。
禁止事项明示除外核对
-/
def check_670724c0a563_18 : Rule :=
  ⟨"本市", .ban, "生产、销售不符合国家标准的非机动车以及未列入国家《道路机动车辆生产企业及产品公告》的摩托车", "国家另有规定的"⟩
theorem rule_670724c0a563_18 (e : Evidence) :
    (review check_670724c0a563_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_670724c0a563_18.exception = .yes) ∧
    (review check_670724c0a563_18 e = ordinary check_670724c0a563_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_670724c0a563_18.exception = .no ∧ e.happened check_670724c0a563_18.action = .yes) :=
  ⟨exception_iff check_670724c0a563_18 e, main_iff check_670724c0a563_18 e⟩
example : tests check_670724c0a563_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
