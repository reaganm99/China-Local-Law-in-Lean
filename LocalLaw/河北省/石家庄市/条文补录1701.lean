import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十三条（节选）　市、县级人民政府应当加强科技企业孵化器建设；
加强工作
-/
def check_39923fbda589_13 : Rule := ⟨"市、县级人民政府", .strengthen, "科技企业孵化器建设"⟩
theorem rule_39923fbda589_13 (e : Evidence) :
    review check_39923fbda589_13 e = .missing ↔ gap check_39923fbda589_13 e :=
  gap_iff check_39923fbda589_13 e
example : tests check_39923fbda589_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十一条（节选）　知识产权部门应当组织建设知识产权公共服务平台，
组织活动
-/
def check_cc0a9c3d7703_21 : Rule := ⟨"知识产权部门", .organize, "建设知识产权公共服务平台"⟩
theorem rule_cc0a9c3d7703_21 (e : Evidence) :
    review check_cc0a9c3d7703_21 e = .missing ↔ gap check_cc0a9c3d7703_21 e :=
  gap_iff check_cc0a9c3d7703_21 e
example : tests check_cc0a9c3d7703_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十条（节选）　市、县(市、区)人民政府及其有关部门应当加强企业家队伍培育，
加强工作
-/
def check_cc0a9c3d7703_40 : Rule := ⟨"市、县(市、区)人民政府及其有关部门", .strengthen, "企业家队伍培育"⟩
theorem rule_cc0a9c3d7703_40 (e : Evidence) :
    review check_cc0a9c3d7703_40 e = .missing ↔ gap check_cc0a9c3d7703_40 e :=
  gap_iff check_cc0a9c3d7703_40 e
example : tests check_cc0a9c3d7703_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十六条（节选）　市、县（市、区）人民政府及其有关部门应当加强法治宣传教育，
加强工作
-/
def check_cc0a9c3d7703_56 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "法治宣传教育"⟩
theorem rule_cc0a9c3d7703_56 (e : Evidence) :
    review check_cc0a9c3d7703_56 e = .missing ↔ gap check_cc0a9c3d7703_56 e :=
  gap_iff check_cc0a9c3d7703_56 e
example : tests check_cc0a9c3d7703_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十三条（节选）　国家机关、企业事业单位和其他组织应当组织开展工间（前）操等多种形式的健身活动。
组织开展活动
-/
def check_538ab0144956_23 : Rule := ⟨"国家机关、企业事业单位和其他组织", .organizeConduct, "工间（前）操等多种形式的健身活动"⟩
theorem rule_538ab0144956_23 (e : Evidence) :
    review check_538ab0144956_23 e = .missing ↔ gap check_538ab0144956_23 e :=
  gap_iff check_538ab0144956_23 e
example : tests check_538ab0144956_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强养犬管理工作，
加强工作
-/
def check_f99258281e6d_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "养犬管理工作"⟩
theorem rule_f99258281e6d_8 (e : Evidence) :
    review check_f99258281e6d_8 e = .missing ↔ gap check_f99258281e6d_8 e :=
  gap_iff check_f99258281e6d_8 e
example : tests check_f99258281e6d_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第三十三条（节选）　园林部门应当组织对古树名木和古树后备资源进行普查鉴定，
组织活动
-/
def check_0e413a032353_33 : Rule := ⟨"园林部门", .organize, "对古树名木和古树后备资源进行普查鉴定"⟩
theorem rule_0e413a032353_33 (e : Evidence) :
    review check_0e413a032353_33 e = .missing ↔ gap check_0e413a032353_33 e :=
  gap_iff check_0e413a032353_33 e
example : tests check_0e413a032353_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市更新工作的领导，
加强工作
-/
def check_f15c3b689913_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市更新工作的领导"⟩
theorem rule_f15c3b689913_4 (e : Evidence) :
    review check_f15c3b689913_4 e = .missing ↔ gap check_f15c3b689913_4 e :=
  gap_iff check_f15c3b689913_4 e
example : tests check_f15c3b689913_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当加强对本行政区域内城市更新活动的监督；
加强工作
-/
def check_f15c3b689913_39 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内城市更新活动的监督"⟩
theorem rule_f15c3b689913_39 (e : Evidence) :
    review check_f15c3b689913_39 e = .missing ↔ gap check_f15c3b689913_39 e :=
  gap_iff check_f15c3b689913_39 e
example : tests check_f15c3b689913_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第十三条（节选）　市、县级人民政府应当加强市花文化宣传、科普教育和品牌推广。
加强工作
-/
def check_c1e68a807069_13 : Rule := ⟨"市、县级人民政府", .strengthen, "市花文化宣传、科普教育和品牌推广"⟩
theorem rule_c1e68a807069_13 (e : Evidence) :
    review check_c1e68a807069_13 e = .missing ↔ gap check_c1e68a807069_13 e :=
  gap_iff check_c1e68a807069_13 e
example : tests check_c1e68a807069_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对数字经济促进工作的领导，
加强工作
-/
def check_fc1a52ed38b8_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对数字经济促进工作的领导"⟩
theorem rule_fc1a52ed38b8_4 (e : Evidence) :
    review check_fc1a52ed38b8_4 e = .missing ↔ gap check_fc1a52ed38b8_4 e :=
  gap_iff check_fc1a52ed38b8_4 e
example : tests check_fc1a52ed38b8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十八条（节选）　市、县（市、区）人民政府行政执法部门应当加强执法监督管理平台与其他相关业务系统对接融合；
加强工作
-/
def check_fc1a52ed38b8_38 : Rule := ⟨"市、县（市、区）人民政府行政执法部门", .strengthen, "执法监督管理平台与其他相关业务系统对接融合"⟩
theorem rule_fc1a52ed38b8_38 (e : Evidence) :
    review check_fc1a52ed38b8_38 e = .missing ↔ gap check_fc1a52ed38b8_38 e :=
  gap_iff check_fc1a52ed38b8_38 e
example : tests check_fc1a52ed38b8_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第十七条（节选）　正定县人民政府应当加强历史风貌保护区建（构）筑物的保护整治，
加强工作
-/
def check_705e708effef_17 : Rule := ⟨"正定县人民政府", .strengthen, "历史风貌保护区建（构）筑物的保护整治"⟩
theorem rule_705e708effef_17 (e : Evidence) :
    review check_705e708effef_17 e = .missing ↔ gap check_705e708effef_17 e :=
  gap_iff check_705e708effef_17 e
example : tests check_705e708effef_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十六条（节选）　市、县级人民政府及其有关部门应当加强沿河及河流上游截污导污工程建设，
加强工作
-/
def check_9f9076951686_16 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "沿河及河流上游截污导污工程建设"⟩
theorem rule_9f9076951686_16 (e : Evidence) :
    review check_9f9076951686_16 e = .missing ↔ gap check_9f9076951686_16 e :=
  gap_iff check_9f9076951686_16 e
example : tests check_9f9076951686_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十四条（节选）　市、县级水行政主管部门应当加强对采砂许可的开采地点、范围、深度、开采总量、作业方式、河道整治等事项和行为的监管。
加强工作
-/
def check_9f9076951686_34 : Rule := ⟨"市、县级水行政主管部门", .strengthen, "对采砂许可的开采地点、范围、深度、开采总量、作业方式、河道整治等事项和行为的监管"⟩
theorem rule_9f9076951686_34 (e : Evidence) :
    review check_9f9076951686_34 e = .missing ↔ gap check_9f9076951686_34 e :=
  gap_iff check_9f9076951686_34 e
example : tests check_9f9076951686_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三十八条（节选）　市、沿河县（市、区）人民政府应当加强对滹沱河历史文化的保护，
加强工作
-/
def check_63307f983d56_38 : Rule := ⟨"市、沿河县（市、区）人民政府", .strengthen, "对滹沱河历史文化的保护"⟩
theorem rule_63307f983d56_38 (e : Evidence) :
    review check_63307f983d56_38 e = .missing ↔ gap check_63307f983d56_38 e :=
  gap_iff check_63307f983d56_38 e
example : tests check_63307f983d56_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四十条（节选）　市、沿河县（市、区）人民政府及其有关部门应当加强滹沱河保护信息化建设，
加强工作
-/
def check_63307f983d56_40 : Rule := ⟨"市、沿河县（市、区）人民政府及其有关部门", .strengthen, "滹沱河保护信息化建设"⟩
theorem rule_63307f983d56_40 (e : Evidence) :
    review check_63307f983d56_40 e = .missing ↔ gap check_63307f983d56_40 e :=
  gap_iff check_63307f983d56_40 e
example : tests check_63307f983d56_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十九条（节选）　相关行政主管部门应当加强农贸市场、医疗卫生机构、车站等重点公共场所厕所建设和管理,提升厕所环境卫生水平。
加强工作
-/
def check_b79d3df4ead1_29 : Rule := ⟨"相关行政主管部门", .strengthen, "农贸市场、医疗卫生机构、车站等重点公共场所厕所建设和管理,提升厕所环境卫生水平"⟩
theorem rule_b79d3df4ead1_29 (e : Evidence) :
    review check_b79d3df4ead1_29 e = .missing ↔ gap check_b79d3df4ead1_29 e :=
  gap_iff check_b79d3df4ead1_29 e
example : tests check_b79d3df4ead1_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第四条（节选）　市、县级人民政府应当加强对知识产权保护与促进工作的领导，
加强工作
-/
def check_5e48f562cb68_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对知识产权保护与促进工作的领导"⟩
theorem rule_5e48f562cb68_4 (e : Evidence) :
    review check_5e48f562cb68_4 e = .missing ↔ gap check_5e48f562cb68_4 e :=
  gap_iff check_5e48f562cb68_4 e
example : tests check_5e48f562cb68_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第五条（节选）　市、县级人民政府应当加强对绿色建筑发展的组织领导，
加强工作
-/
def check_28825b784aff_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对绿色建筑发展的组织领导"⟩
theorem rule_28825b784aff_5 (e : Evidence) :
    review check_28825b784aff_5 e = .missing ↔ gap check_28825b784aff_5 e :=
  gap_iff check_28825b784aff_5 e
example : tests check_28825b784aff_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十条（节选）　市场监督管理、商务、农业农村等部门应当加强肉品质量安全追溯体系建设，
加强工作
-/
def check_05399d7e0318_20 : Rule := ⟨"市场监督管理、商务、农业农村等部门", .strengthen, "肉品质量安全追溯体系建设"⟩
theorem rule_05399d7e0318_20 (e : Evidence) :
    review check_05399d7e0318_20 e = .missing ↔ gap check_05399d7e0318_20 e :=
  gap_iff check_05399d7e0318_20 e
example : tests check_05399d7e0318_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四十三条（节选）　轨道交通经营单位应当加强对广告设施、商业网点的安全检查。
加强工作
-/
def check_a4c2352d23d0_43 : Rule := ⟨"轨道交通经营单位", .strengthen, "对广告设施、商业网点的安全检查"⟩
theorem rule_a4c2352d23d0_43 (e : Evidence) :
    review check_a4c2352d23d0_43 e = .missing ↔ gap check_a4c2352d23d0_43 e :=
  gap_iff check_a4c2352d23d0_43 e
example : tests check_a4c2352d23d0_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
