import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第八条（节选）　市、自治县人民政府应当组织编制城市供水水源开发利用规划，
组织活动
-/
def check_2e50890532d3_8 : Rule := ⟨"市、自治县人民政府", .organize, "编制城市供水水源开发利用规划"⟩
theorem rule_2e50890532d3_8 (e : Evidence) :
    review check_2e50890532d3_8 e = .missing ↔ gap check_2e50890532d3_8 e :=
  gap_iff check_2e50890532d3_8 e
example : tests check_2e50890532d3_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第七条（节选）　报刊、广播、电视、网站等传播媒体和公共场所广告的经营者应当开展城市市容和环境卫生方面的公益性宣传。
开展活动
-/
def check_706c2240a204_7 : Rule := ⟨"报刊、广播、电视、网站等传播媒体和公共场所广告的经营者", .conduct, "城市市容和环境卫生方面的公益性宣传"⟩
theorem rule_706c2240a204_7 (e : Evidence) :
    review check_706c2240a204_7 e = .missing ↔ gap check_706c2240a204_7 e :=
  gap_iff check_706c2240a204_7 e
example : tests check_706c2240a204_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第九条（节选）　市、自治县人民政府应当组织编制本行政区域内的城镇体系规划，
组织活动
-/
def check_2665932de1b0_9 : Rule := ⟨"市、自治县人民政府", .organize, "编制本行政区域内的城镇体系规划"⟩
theorem rule_2665932de1b0_9 (e : Evidence) :
    review check_2665932de1b0_9 e = .missing ↔ gap check_2665932de1b0_9 e :=
  gap_iff check_2665932de1b0_9 e
example : tests check_2665932de1b0_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第四条（节选）　负有安全生产监督管理职责的部门应当加强协调配合、齐抓共管，
加强工作
-/
def check_65ffe5cd980a_4 : Rule := ⟨"负有安全生产监督管理职责的部门", .strengthen, "协调配合、齐抓共管"⟩
theorem rule_65ffe5cd980a_4 (e : Evidence) :
    review check_65ffe5cd980a_4 e = .missing ↔ gap check_65ffe5cd980a_4 e :=
  gap_iff check_65ffe5cd980a_4 e
example : tests check_65ffe5cd980a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第三十五条（节选）　市、自治县、区人民政府应当加强职业能力评价体系建设，
加强工作
-/
def check_95bc22e31300_35 : Rule := ⟨"市、自治县、区人民政府", .strengthen, "职业能力评价体系建设"⟩
theorem rule_95bc22e31300_35 (e : Evidence) :
    review check_95bc22e31300_35 e = .missing ↔ gap check_95bc22e31300_35 e :=
  gap_iff check_95bc22e31300_35 e
example : tests check_95bc22e31300_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第四条（节选）　市、县（区）人民政府应当加强对气象灾害防御工作的领导，
加强工作
-/
def check_85c3ef75d930_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对气象灾害防御工作的领导"⟩
theorem rule_85c3ef75d930_4 (e : Evidence) :
    review check_85c3ef75d930_4 e = .missing ↔ gap check_85c3ef75d930_4 e :=
  gap_iff check_85c3ef75d930_4 e
example : tests check_85c3ef75d930_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十七条（节选）　工会、共青团、妇联、残联和基层自治组织应当开展生态文明宣传。
开展活动
-/
def check_bc8565d3c73d_47 : Rule := ⟨"工会、共青团、妇联、残联和基层自治组织", .conduct, "生态文明宣传"⟩
theorem rule_bc8565d3c73d_47 (e : Evidence) :
    review check_bc8565d3c73d_47 e = .missing ↔ gap check_bc8565d3c73d_47 e :=
  gap_iff check_bc8565d3c73d_47 e
example : tests check_bc8565d3c73d_47 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十九条（节选）　农业农村、商务、市场监管等部门应当加强对农产品产地、集贸市场和超市等的管理，
加强工作
-/
def check_b347e2929cd9_29 : Rule := ⟨"农业农村、商务、市场监管等部门", .strengthen, "对农产品产地、集贸市场和超市等的管理"⟩
theorem rule_b347e2929cd9_29 (e : Evidence) :
    review check_b347e2929cd9_29 e = .missing ↔ gap check_b347e2929cd9_29 e :=
  gap_iff check_b347e2929cd9_29 e
example : tests check_b347e2929cd9_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第七条（节选）　市、自治县人民政府应当组织开展电力设施保护宣传教育工作。
组织开展活动
-/
def check_fd4160b97f50_7 : Rule := ⟨"市、自治县人民政府", .organizeConduct, "电力设施保护宣传教育工作"⟩
theorem rule_fd4160b97f50_7 (e : Evidence) :
    review check_fd4160b97f50_7 e = .missing ↔ gap check_fd4160b97f50_7 e :=
  gap_iff check_fd4160b97f50_7 e
example : tests check_fd4160b97f50_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十四条（节选）　县人民政府及其有关部门、乡（镇）政府应当加强城乡环境综合整治，
加强工作
-/
def check_ddc9b75de941_14 : Rule := ⟨"县人民政府及其有关部门、乡（镇）政府", .strengthen, "城乡环境综合整治"⟩
theorem rule_ddc9b75de941_14 (e : Evidence) :
    review check_ddc9b75de941_14 e = .missing ↔ gap check_ddc9b75de941_14 e :=
  gap_iff check_ddc9b75de941_14 e
example : tests check_ddc9b75de941_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第十一条（节选）　市、自治县（区）人民政府和有关部门应当加强河道水质监管，
加强工作
-/
def check_cb6c914ff5f0_11 : Rule := ⟨"市、自治县（区）人民政府和有关部门", .strengthen, "河道水质监管"⟩
theorem rule_cb6c914ff5f0_11 (e : Evidence) :
    review check_cb6c914ff5f0_11 e = .missing ↔ gap check_cb6c914ff5f0_11 e :=
  gap_iff check_cb6c914ff5f0_11 e
example : tests check_cb6c914ff5f0_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
