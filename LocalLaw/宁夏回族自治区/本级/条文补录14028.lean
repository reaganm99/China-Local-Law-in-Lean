import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十五条（节选）　在国家提倡一对夫妻生育一个子女期间，领取《独生子女父母光荣证》的家庭，独生子女父母双方都是职工的，其独生子女保健费由父母所在单位各负担百分之五十；一方为职工，另一方为城镇无业居民、失业人员、个体经营者或者农村居民的，独生子女保健费由职工一方所在单位和财政部门各负担百分之五十。
两处明示条件及对应事项核对
-/
def check_d5e54530b5b8_45 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，领取《独生子女父母光荣证》的家庭，独生子女父母双方都是职工的", "其独生子女保健费由父母所在单位各负担百分之五十", "一方为职工，另一方为城镇无业居民、失业人员、个体经营者或者农村居民的", "独生子女保健费由职工一方所在单位和财政部门各负担百分之五十", .independent⟩
theorem rule_d5e54530b5b8_45 (e : Evidence) :
    ((review check_d5e54530b5b8_45 e).1 = .refer check_d5e54530b5b8_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d5e54530b5b8_45.first = .yes) ∧
    ((review check_d5e54530b5b8_45 e).2 = .refer check_d5e54530b5b8_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d5e54530b5b8_45.second = .yes ∧ additional check_d5e54530b5b8_45 e = .yes) :=
  review_iff check_d5e54530b5b8_45 e
set_option maxRecDepth 4096 in
example : tests check_d5e54530b5b8_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十一条（节选）　决定批准的，发给许可证；需要延期批准或者不批准的，应当书面说明理由。
两处明示条件及对应事项核对
-/
def check_16809ba9a83b_11 : Rule :=
  ⟨"决定批准的", "发给许可证", "需要延期批准或者不批准的", "应当书面说明理由", .independent⟩
theorem rule_16809ba9a83b_11 (e : Evidence) :
    ((review check_16809ba9a83b_11 e).1 = .refer check_16809ba9a83b_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_16809ba9a83b_11.first = .yes) ∧
    ((review check_16809ba9a83b_11 e).2 = .refer check_16809ba9a83b_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_16809ba9a83b_11.second = .yes ∧ additional check_16809ba9a83b_11 e = .yes) :=
  review_iff check_16809ba9a83b_11 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十七条（节选）　会同办理的，交办时应当明确主办单位和协办单位；分别办理的，应当分别交有关单位办理。
两处明示条件及对应事项核对
-/
def check_8ced354526ef_17 : Rule :=
  ⟨"会同办理的", "交办时应当明确主办单位和协办单位", "分别办理的", "应当分别交有关单位办理", .independent⟩
theorem rule_8ced354526ef_17 (e : Evidence) :
    ((review check_8ced354526ef_17 e).1 = .refer check_8ced354526ef_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ced354526ef_17.first = .yes) ∧
    ((review check_8ced354526ef_17 e).2 = .refer check_8ced354526ef_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ced354526ef_17.second = .yes ∧ additional check_8ced354526ef_17 e = .yes) :=
  review_iff check_8ced354526ef_17 e
set_option maxRecDepth 4096 in
example : tests check_8ced354526ef_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十八条（节选）　属于自治区人民政府职权范围的，由政府办公厅责成承办单位重新研究办理；其他机关、组织办理的，由自治区人大常委会代表工作机构交由承办单位重新研究办理。
两处明示条件及对应事项核对
-/
def check_8ced354526ef_28 : Rule :=
  ⟨"属于自治区人民政府职权范围的", "由政府办公厅责成承办单位重新研究办理", "其他机关、组织办理的", "由自治区人大常委会代表工作机构交由承办单位重新研究办理", .independent⟩
theorem rule_8ced354526ef_28 (e : Evidence) :
    ((review check_8ced354526ef_28 e).1 = .refer check_8ced354526ef_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ced354526ef_28.first = .yes) ∧
    ((review check_8ced354526ef_28 e).2 = .refer check_8ced354526ef_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ced354526ef_28.second = .yes ∧ additional check_8ced354526ef_28 e = .yes) :=
  review_iff check_8ced354526ef_28 e
set_option maxRecDepth 4096 in
example : tests check_8ced354526ef_28 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十七条（节选）　人民调解委员会违反人民调解规定的，由设立单位给予批评教育、责令改正；情节严重的，由设立单位予以重组或者撤销。
程度条件与前段情形分开核对
-/
def check_ccf5c4647fde_37 : Rule :=
  ⟨"人民调解委员会违反人民调解规定的", "由设立单位给予批评教育、责令改正", "情节严重的", "由设立单位予以重组或者撤销", .degree⟩
theorem rule_ccf5c4647fde_37 (e : Evidence) :
    ((review check_ccf5c4647fde_37 e).1 = .refer check_ccf5c4647fde_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ccf5c4647fde_37.first = .yes) ∧
    ((review check_ccf5c4647fde_37 e).2 = .refer check_ccf5c4647fde_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ccf5c4647fde_37.second = .yes ∧ additional check_ccf5c4647fde_37 e = .yes) :=
  review_iff check_ccf5c4647fde_37 e
set_option maxRecDepth 4096 in
example : tests check_ccf5c4647fde_37 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十九条（节选）　县级以上人民政府司法行政部门及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为的，由上级人民政府或者有关部门责令改正，并予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_ccf5c4647fde_39 : Rule :=
  ⟨"县级以上人民政府司法行政部门及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为的", "由上级人民政府或者有关部门责令改正，并予以通报批评", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_ccf5c4647fde_39 (e : Evidence) :
    ((review check_ccf5c4647fde_39 e).1 = .refer check_ccf5c4647fde_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ccf5c4647fde_39.first = .yes) ∧
    ((review check_ccf5c4647fde_39 e).2 = .refer check_ccf5c4647fde_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ccf5c4647fde_39.second = .yes ∧ additional check_ccf5c4647fde_39 e = .yes) :=
  review_iff check_ccf5c4647fde_39 e
set_option maxRecDepth 4096 in
example : tests check_ccf5c4647fde_39 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十七条（节选）　职工工资集体协商过程中发生争议时，经双方协商仍不能达成一致的，一方或者双方可以向有管辖权的人力资源和社会保障行政主管部门申请协调；未提出申请的，人力资源和社会保障行政主管部门认为必要时，也可以进行协调。
两处明示条件及对应事项核对
-/
def check_aa984d44aca1_27 : Rule :=
  ⟨"职工工资集体协商过程中发生争议时，经双方协商仍不能达成一致的", "一方或者双方可以向有管辖权的人力资源和社会保障行政主管部门申请协调", "未提出申请的", "人力资源和社会保障行政主管部门认为必要时，也可以进行协调", .independent⟩
theorem rule_aa984d44aca1_27 (e : Evidence) :
    ((review check_aa984d44aca1_27 e).1 = .refer check_aa984d44aca1_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aa984d44aca1_27.first = .yes) ∧
    ((review check_aa984d44aca1_27 e).2 = .refer check_aa984d44aca1_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aa984d44aca1_27.second = .yes ∧ additional check_aa984d44aca1_27 e = .yes) :=
  review_iff check_aa984d44aca1_27 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十九条（节选）　决定准予退出的，应当依法办理注销手续并收回供热经营许可证，同时对供热范围内的供用热作出妥善安排；决定不准予退出或者部分退出的，应当书面说明理由。
两处明示条件及对应事项核对
-/
def check_99fc5d1f9424_19 : Rule :=
  ⟨"决定准予退出的", "应当依法办理注销手续并收回供热经营许可证，同时对供热范围内的供用热作出妥善安排", "决定不准予退出或者部分退出的", "应当书面说明理由", .independent⟩
theorem rule_99fc5d1f9424_19 (e : Evidence) :
    ((review check_99fc5d1f9424_19 e).1 = .refer check_99fc5d1f9424_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_99fc5d1f9424_19.first = .yes) ∧
    ((review check_99fc5d1f9424_19 e).2 = .refer check_99fc5d1f9424_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_99fc5d1f9424_19.second = .yes ∧ additional check_99fc5d1f9424_19 e = .yes) :=
  review_iff check_99fc5d1f9424_19 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十六条（节选）　热用户需要停止用热的，应当在供热期开始三十日前向供热单位提出申请，供热单位应当在接到申请后五个工作日内办理；对不同意停止供热的，供热单位应当书面说明理由。
两处明示条件及对应事项核对
-/
def check_99fc5d1f9424_26 : Rule :=
  ⟨"热用户需要停止用热的", "应当在供热期开始三十日前向供热单位提出申请，供热单位应当在接到申请后五个工作日内办理", "对不同意停止供热的", "供热单位应当书面说明理由", .independent⟩
theorem rule_99fc5d1f9424_26 (e : Evidence) :
    ((review check_99fc5d1f9424_26 e).1 = .refer check_99fc5d1f9424_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_99fc5d1f9424_26.first = .yes) ∧
    ((review check_99fc5d1f9424_26 e).2 = .refer check_99fc5d1f9424_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_99fc5d1f9424_26.second = .yes ∧ additional check_99fc5d1f9424_26 e = .yes) :=
  review_iff check_99fc5d1f9424_26 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第四十条（节选）　利用财政资金设立的科技项目的承担者未依照本条例规定提交科技报告、汇交科技成果和相关知识产权信息的，由组织实施项目的政府有关部门、管理机构责令改正；情节严重的，予以通报批评、记入科研诚信档案，在规定期限内不得承担利用财政资金设立的科技项目。
程度条件与前段情形分开核对
-/
def check_5b27dbb86639_40 : Rule :=
  ⟨"利用财政资金设立的科技项目的承担者未依照本条例规定提交科技报告、汇交科技成果和相关知识产权信息的", "由组织实施项目的政府有关部门、管理机构责令改正", "情节严重的", "予以通报批评、记入科研诚信档案，在规定期限内不得承担利用财政资金设立的科技项目", .degree⟩
theorem rule_5b27dbb86639_40 (e : Evidence) :
    ((review check_5b27dbb86639_40 e).1 = .refer check_5b27dbb86639_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5b27dbb86639_40.first = .yes) ∧
    ((review check_5b27dbb86639_40 e).2 = .refer check_5b27dbb86639_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5b27dbb86639_40.second = .yes ∧ additional check_5b27dbb86639_40 e = .yes) :=
  review_iff check_5b27dbb86639_40 e
set_option maxRecDepth 4096 in
example : tests check_5b27dbb86639_40 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第四十一条（节选）　高等院校、研究开发机构等事业单位未按照本条例规定对科技成果转化有关人员给予奖励和报酬的，由其主管部门责令限期改正；逾期未改正的，予以通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_5b27dbb86639_41 : Rule :=
  ⟨"高等院校、研究开发机构等事业单位未按照本条例规定对科技成果转化有关人员给予奖励和报酬的", "由其主管部门责令限期改正", "逾期未改正的", "予以通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_5b27dbb86639_41 (e : Evidence) :
    ((review check_5b27dbb86639_41 e).1 = .refer check_5b27dbb86639_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5b27dbb86639_41.first = .yes) ∧
    ((review check_5b27dbb86639_41 e).2 = .refer check_5b27dbb86639_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5b27dbb86639_41.second = .yes ∧ additional check_5b27dbb86639_41 e = .yes) :=
  review_iff check_5b27dbb86639_41 e
set_option maxRecDepth 4096 in
example : tests check_5b27dbb86639_41 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第三十一条（节选）　全民阅读公共服务设施管理单位违反本条例，未按照规定对公众开放的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
两处明示条件及对应事项核对
-/
def check_3627bc34ca93_31 : Rule :=
  ⟨"全民阅读公共服务设施管理单位违反本条例，未按照规定对公众开放的", "由其主管部门责令限期改正", "造成严重后果的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .independent⟩
theorem rule_3627bc34ca93_31 (e : Evidence) :
    ((review check_3627bc34ca93_31 e).1 = .refer check_3627bc34ca93_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3627bc34ca93_31.first = .yes) ∧
    ((review check_3627bc34ca93_31 e).2 = .refer check_3627bc34ca93_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3627bc34ca93_31.second = .yes ∧ additional check_3627bc34ca93_31 e = .yes) :=
  review_iff check_3627bc34ca93_31 e
set_option maxRecDepth 4096 in
example : tests check_3627bc34ca93_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第五十一条（节选）　违反本条例规定，各级人民政府及有关部门未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_c500cf2f13d9_51 : Rule :=
  ⟨"违反本条例规定，各级人民政府及有关部门未履行公共文化服务保障职责的", "由其上级机关或者监察机关责令限期改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_c500cf2f13d9_51 (e : Evidence) :
    ((review check_c500cf2f13d9_51 e).1 = .refer check_c500cf2f13d9_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c500cf2f13d9_51.first = .yes) ∧
    ((review check_c500cf2f13d9_51 e).2 = .refer check_c500cf2f13d9_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c500cf2f13d9_51.second = .yes ∧ additional check_c500cf2f13d9_51 e = .yes) :=
  review_iff check_c500cf2f13d9_51 e
set_option maxRecDepth 4096 in
example : tests check_c500cf2f13d9_51 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十四条（节选）　污染公路的，应当负责清除污染物或承担清理费用；损坏公路的，应当予以补偿。
两处明示条件及对应事项核对
-/
def check_1db3dfbe6d54_24 : Rule :=
  ⟨"污染公路的", "应当负责清除污染物或承担清理费用", "损坏公路的", "应当予以补偿", .independent⟩
theorem rule_1db3dfbe6d54_24 (e : Evidence) :
    ((review check_1db3dfbe6d54_24 e).1 = .refer check_1db3dfbe6d54_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1db3dfbe6d54_24.first = .yes) ∧
    ((review check_1db3dfbe6d54_24 e).2 = .refer check_1db3dfbe6d54_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1db3dfbe6d54_24.second = .yes ∧ additional check_1db3dfbe6d54_24 e = .yes) :=
  review_iff check_1db3dfbe6d54_24 e
set_option maxRecDepth 4096 in
example : tests check_1db3dfbe6d54_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十八条（节选）　对符合条件的，发给职业介绍许可证；对不符合条件的，应当书面说明理由。
两处明示条件及对应事项核对
-/
def check_5f8ced0e476d_18 : Rule :=
  ⟨"对符合条件的", "发给职业介绍许可证", "对不符合条件的", "应当书面说明理由", .independent⟩
theorem rule_5f8ced0e476d_18 (e : Evidence) :
    ((review check_5f8ced0e476d_18 e).1 = .refer check_5f8ced0e476d_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5f8ced0e476d_18.first = .yes) ∧
    ((review check_5f8ced0e476d_18 e).2 = .refer check_5f8ced0e476d_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5f8ced0e476d_18.second = .yes ∧ additional check_5f8ced0e476d_18 e = .yes) :=
  review_iff check_5f8ced0e476d_18 e
set_option maxRecDepth 4096 in
example : tests check_5f8ced0e476d_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十二条（节选）　决定受理的，应当与委托人签订司法鉴定委托书；决定不予受理的，应当向委托人书面说明理由并退还鉴定材料。
两处明示条件及对应事项核对
-/
def check_9325cd749710_22 : Rule :=
  ⟨"决定受理的", "应当与委托人签订司法鉴定委托书", "决定不予受理的", "应当向委托人书面说明理由并退还鉴定材料", .independent⟩
theorem rule_9325cd749710_22 (e : Evidence) :
    ((review check_9325cd749710_22 e).1 = .refer check_9325cd749710_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9325cd749710_22.first = .yes) ∧
    ((review check_9325cd749710_22 e).2 = .refer check_9325cd749710_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9325cd749710_22.second = .yes ∧ additional check_9325cd749710_22 e = .yes) :=
  review_iff check_9325cd749710_22 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十八条（节选）　符合国土空间规划的，设区的市、县（市、区）人民政府自然资源主管部门应当自收到申请材料之日起十日内核发乡村建设规划许可证；不符合国土空间规划的，不予核发，书面告知申请人并说明理由。
两处明示条件及对应事项核对
-/
def check_2621b1950e60_48 : Rule :=
  ⟨"符合国土空间规划的", "设区的市、县（市、区）人民政府自然资源主管部门应当自收到申请材料之日起十日内核发乡村建设规划许可证", "不符合国土空间规划的", "不予核发，书面告知申请人并说明理由", .independent⟩
theorem rule_2621b1950e60_48 (e : Evidence) :
    ((review check_2621b1950e60_48 e).1 = .refer check_2621b1950e60_48.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2621b1950e60_48.first = .yes) ∧
    ((review check_2621b1950e60_48 e).2 = .refer check_2621b1950e60_48.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2621b1950e60_48.second = .yes ∧ additional check_2621b1950e60_48 e = .yes) :=
  review_iff check_2621b1950e60_48 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_48 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七十一条（节选）　未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡镇人民政府责令停止建设、限期改正；逾期不改正的，可以拆除。
后续条件和初始情形分开核对
-/
def check_2621b1950e60_71 : Rule :=
  ⟨"未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡镇人民政府责令停止建设、限期改正", "逾期不改正的", "可以拆除", .later⟩
theorem rule_2621b1950e60_71 (e : Evidence) :
    ((review check_2621b1950e60_71 e).1 = .refer check_2621b1950e60_71.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2621b1950e60_71.first = .yes) ∧
    ((review check_2621b1950e60_71 e).2 = .refer check_2621b1950e60_71.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2621b1950e60_71.second = .yes ∧ additional check_2621b1950e60_71 e = .yes) :=
  review_iff check_2621b1950e60_71 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_71 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十三条（节选）　非农业建设经批准占用耕地的，由占用耕地的单位负责开垦与所占用耕地的数量和质量相当的耕地；没有条件开垦或者开垦的耕地不符合要求的，应当按照自治区规定缴纳耕地开垦费，专款用于开垦新的耕地。
两处明示条件及对应事项核对
-/
def check_ff1f1d0a0ad6_13 : Rule :=
  ⟨"非农业建设经批准占用耕地的", "由占用耕地的单位负责开垦与所占用耕地的数量和质量相当的耕地", "没有条件开垦或者开垦的耕地不符合要求的", "应当按照自治区规定缴纳耕地开垦费，专款用于开垦新的耕地", .independent⟩
theorem rule_ff1f1d0a0ad6_13 (e : Evidence) :
    ((review check_ff1f1d0a0ad6_13 e).1 = .refer check_ff1f1d0a0ad6_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_13.first = .yes) ∧
    ((review check_ff1f1d0a0ad6_13 e).2 = .refer check_ff1f1d0a0ad6_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_13.second = .yes ∧ additional check_ff1f1d0a0ad6_13 e = .yes) :=
  review_iff check_ff1f1d0a0ad6_13 e
set_option maxRecDepth 4096 in
example : tests check_ff1f1d0a0ad6_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十条（节选）　涉及占用农用地的，应当依法办理农用地转用审批手续；占用未利用地的，按照农用地转用审批程序办理。
两处明示条件及对应事项核对
-/
def check_ff1f1d0a0ad6_30 : Rule :=
  ⟨"涉及占用农用地的", "应当依法办理农用地转用审批手续", "占用未利用地的", "按照农用地转用审批程序办理", .independent⟩
theorem rule_ff1f1d0a0ad6_30 (e : Evidence) :
    ((review check_ff1f1d0a0ad6_30 e).1 = .refer check_ff1f1d0a0ad6_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_30.first = .yes) ∧
    ((review check_ff1f1d0a0ad6_30 e).2 = .refer check_ff1f1d0a0ad6_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_30.second = .yes ∧ additional check_ff1f1d0a0ad6_30 e = .yes) :=
  review_iff check_ff1f1d0a0ad6_30 e
set_option maxRecDepth 4096 in
example : tests check_ff1f1d0a0ad6_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十一条（节选）　建设单位使用国有土地的，应当按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地；确需改变该幅土地建设用途的，应当经有关人民政府自然资源主管部门同意，报原批准用地的人民政府批准。
两处明示条件及对应事项核对
-/
def check_ff1f1d0a0ad6_51 : Rule :=
  ⟨"建设单位使用国有土地的", "应当按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地", "确需改变该幅土地建设用途的", "应当经有关人民政府自然资源主管部门同意，报原批准用地的人民政府批准", .independent⟩
theorem rule_ff1f1d0a0ad6_51 (e : Evidence) :
    ((review check_ff1f1d0a0ad6_51 e).1 = .refer check_ff1f1d0a0ad6_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_51.first = .yes) ∧
    ((review check_ff1f1d0a0ad6_51 e).2 = .refer check_ff1f1d0a0ad6_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_51.second = .yes ∧ additional check_ff1f1d0a0ad6_51 e = .yes) :=
  review_iff check_ff1f1d0a0ad6_51 e
set_option maxRecDepth 4096 in
example : tests check_ff1f1d0a0ad6_51 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十四条（节选）　农村集体经济组织使用国土空间规划确定的村庄、集镇建设用地兴办企业或者与其他单位、个人以土地使用权入股、联营等形式共同举办企业的，应当持有关批准文件，向土地所在地自然资源主管部门提出申请，由县（市、区）人民政府批准；乡（镇）村公共设施、公益事业建设，需要使用土地的，经乡（镇）人民政府审核，向土地所在地自然资源主管部门提出申请，由县（市、区）人民政府批准。
两处明示条件及对应事项核对
-/
def check_ff1f1d0a0ad6_54 : Rule :=
  ⟨"农村集体经济组织使用国土空间规划确定的村庄、集镇建设用地兴办企业或者与其他单位、个人以土地使用权入股、联营等形式共同举办企业的", "应当持有关批准文件，向土地所在地自然资源主管部门提出申请，由县（市、区）人民政府批准", "乡（镇）村公共设施、公益事业建设，需要使用土地的", "经乡（镇）人民政府审核，向土地所在地自然资源主管部门提出申请，由县（市、区）人民政府批准", .independent⟩
theorem rule_ff1f1d0a0ad6_54 (e : Evidence) :
    ((review check_ff1f1d0a0ad6_54 e).1 = .refer check_ff1f1d0a0ad6_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_54.first = .yes) ∧
    ((review check_ff1f1d0a0ad6_54 e).2 = .refer check_ff1f1d0a0ad6_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ff1f1d0a0ad6_54.second = .yes ∧ additional check_ff1f1d0a0ad6_54 e = .yes) :=
  review_iff check_ff1f1d0a0ad6_54 e
set_option maxRecDepth 4096 in
example : tests check_ff1f1d0a0ad6_54 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十五条（节选）　生态环境主管部门对有关部门及其工作人员不履行大气污染防治监督管理职责的，可以提出履职建议书；接到履职建议书后仍未采取监督管理措施的，应当向其任免机关或者监察机关提出处分建议。
两处明示条件及对应事项核对
-/
def check_693667c12bda_45 : Rule :=
  ⟨"生态环境主管部门对有关部门及其工作人员不履行大气污染防治监督管理职责的", "可以提出履职建议书", "接到履职建议书后仍未采取监督管理措施的", "应当向其任免机关或者监察机关提出处分建议", .independent⟩
theorem rule_693667c12bda_45 (e : Evidence) :
    ((review check_693667c12bda_45 e).1 = .refer check_693667c12bda_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_693667c12bda_45.first = .yes) ∧
    ((review check_693667c12bda_45 e).2 = .refer check_693667c12bda_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_693667c12bda_45.second = .yes ∧ additional check_693667c12bda_45 e = .yes) :=
  review_iff check_693667c12bda_45 e
set_option maxRecDepth 4096 in
example : tests check_693667c12bda_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十六条（节选）　违反本条例第二十二条规定的，由县级以上人民政府教育部门或者上级主管部门责令限期改正；情节严重的，对直接责任的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_16696bd43dac_56 : Rule :=
  ⟨"违反本条例第二十二条规定的", "由县级以上人民政府教育部门或者上级主管部门责令限期改正", "情节严重的", "对直接责任的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_16696bd43dac_56 (e : Evidence) :
    ((review check_16696bd43dac_56 e).1 = .refer check_16696bd43dac_56.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_16696bd43dac_56.first = .yes) ∧
    ((review check_16696bd43dac_56 e).2 = .refer check_16696bd43dac_56.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_16696bd43dac_56.second = .yes ∧ additional check_16696bd43dac_56 e = .yes) :=
  review_iff check_16696bd43dac_56 e
set_option maxRecDepth 4096 in
example : tests check_16696bd43dac_56 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十六条（节选）　本自治区宗教教职人员在自治区内跨设区的市担任宗教活动场所主要教职或者从事讲经、说法、布道等宗教教务活动的，应当经离开地和前往地的设区的市宗教团体同意后，报离开地和前往地的设区的市人民政府宗教事务部门备案；设区的市无相应宗教团体的，应当取得自治区宗教团体同意。
两处明示条件及对应事项核对
-/
def check_cb084507879e_36 : Rule :=
  ⟨"本自治区宗教教职人员在自治区内跨设区的市担任宗教活动场所主要教职或者从事讲经、说法、布道等宗教教务活动的", "应当经离开地和前往地的设区的市宗教团体同意后，报离开地和前往地的设区的市人民政府宗教事务部门备案", "设区的市无相应宗教团体的", "应当取得自治区宗教团体同意", .independent⟩
theorem rule_cb084507879e_36 (e : Evidence) :
    ((review check_cb084507879e_36 e).1 = .refer check_cb084507879e_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cb084507879e_36.first = .yes) ∧
    ((review check_cb084507879e_36 e).2 = .refer check_cb084507879e_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cb084507879e_36.second = .yes ∧ additional check_cb084507879e_36 e = .yes) :=
  review_iff check_cb084507879e_36 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第九条（节选）　用人单位基层工会委员会有女会员十人以上的，应当建立工会女职工委员会，在本级工会领导下开展工作；不足十人的，可以在工会委员会中设女职工委员，代表和依法维护女职工合法权益，监督用人单位遵守国家和自治区女职工劳动保护的有关规定。
两处明示条件及对应事项核对
-/
def check_14a8966173ab_9 : Rule :=
  ⟨"用人单位基层工会委员会有女会员十人以上的", "应当建立工会女职工委员会，在本级工会领导下开展工作", "不足十人的", "可以在工会委员会中设女职工委员，代表和依法维护女职工合法权益，监督用人单位遵守国家和自治区女职工劳动保护的有关规定", .independent⟩
theorem rule_14a8966173ab_9 (e : Evidence) :
    ((review check_14a8966173ab_9 e).1 = .refer check_14a8966173ab_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_14a8966173ab_9.first = .yes) ∧
    ((review check_14a8966173ab_9 e).2 = .refer check_14a8966173ab_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_14a8966173ab_9.second = .yes ∧ additional check_14a8966173ab_9 e = .yes) :=
  review_iff check_14a8966173ab_9 e
set_option maxRecDepth 4096 in
example : tests check_14a8966173ab_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十九条（节选）　残疾人参加会议、文艺演出、体育比赛等活动，有工作单位的，其所在单位应当给予支持，不得因此扣减其工资、奖金和其他福利待遇；对没有工作单位的，活动组织者应当发给补贴和交通费。
两处明示条件及对应事项核对
-/
def check_fba39083c630_29 : Rule :=
  ⟨"残疾人参加会议、文艺演出、体育比赛等活动，有工作单位的", "其所在单位应当给予支持，不得因此扣减其工资、奖金和其他福利待遇", "对没有工作单位的", "活动组织者应当发给补贴和交通费", .independent⟩
theorem rule_fba39083c630_29 (e : Evidence) :
    ((review check_fba39083c630_29 e).1 = .refer check_fba39083c630_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fba39083c630_29.first = .yes) ∧
    ((review check_fba39083c630_29 e).2 = .refer check_fba39083c630_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fba39083c630_29.second = .yes ∧ additional check_fba39083c630_29 e = .yes) :=
  review_iff check_fba39083c630_29 e
set_option maxRecDepth 4096 in
example : tests check_fba39083c630_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十四条（节选）　违反本办法规定，用人单位既不按比例安置残疾人就业，又不缴纳残疾人就业保障金的，由相关部门责令限期缴纳；逾期不缴纳的，自欠缴之日起按日加收千分之五的滞纳金。
后续条件和初始情形分开核对
-/
def check_fba39083c630_44 : Rule :=
  ⟨"违反本办法规定，用人单位既不按比例安置残疾人就业，又不缴纳残疾人就业保障金的", "由相关部门责令限期缴纳", "逾期不缴纳的", "自欠缴之日起按日加收千分之五的滞纳金", .later⟩
theorem rule_fba39083c630_44 (e : Evidence) :
    ((review check_fba39083c630_44 e).1 = .refer check_fba39083c630_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fba39083c630_44.first = .yes) ∧
    ((review check_fba39083c630_44 e).2 = .refer check_fba39083c630_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fba39083c630_44.second = .yes ∧ additional check_fba39083c630_44 e = .yes) :=
  review_iff check_fba39083c630_44 e
set_option maxRecDepth 4096 in
example : tests check_fba39083c630_44 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十五条（节选）　机关、事业单位及其工作人员违反规定，不履行本办法规定职责的，由监察机关或者所在单位责令改正；情节严重的，由监察机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_fba39083c630_45 : Rule :=
  ⟨"机关、事业单位及其工作人员违反规定，不履行本办法规定职责的", "由监察机关或者所在单位责令改正", "情节严重的", "由监察机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_fba39083c630_45 (e : Evidence) :
    ((review check_fba39083c630_45 e).1 = .refer check_fba39083c630_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fba39083c630_45.first = .yes) ∧
    ((review check_fba39083c630_45 e).2 = .refer check_fba39083c630_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fba39083c630_45.second = .yes ∧ additional check_fba39083c630_45 e = .yes) :=
  review_iff check_fba39083c630_45 e
set_option maxRecDepth 4096 in
example : tests check_fba39083c630_45 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十四条（节选）　岩画所在地有自然村的，文物主管部门或者其所属的文物管理机构应当与村民小组签订岩画协助保护协议；有采矿企业的，应当与采矿企业签订岩画协助保护协议。
两处明示条件及对应事项核对
-/
def check_67b64eb1b442_14 : Rule :=
  ⟨"岩画所在地有自然村的", "文物主管部门或者其所属的文物管理机构应当与村民小组签订岩画协助保护协议", "有采矿企业的", "应当与采矿企业签订岩画协助保护协议", .independent⟩
theorem rule_67b64eb1b442_14 (e : Evidence) :
    ((review check_67b64eb1b442_14 e).1 = .refer check_67b64eb1b442_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67b64eb1b442_14.first = .yes) ∧
    ((review check_67b64eb1b442_14 e).2 = .refer check_67b64eb1b442_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67b64eb1b442_14.second = .yes ∧ additional check_67b64eb1b442_14 e = .yes) :=
  review_iff check_67b64eb1b442_14 e
set_option maxRecDepth 4096 in
example : tests check_67b64eb1b442_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十七条（节选）　县级以上人民政府有关部门及其相关工作人员对开发区管理机构上报的事项未依法及时处理，或者干扰开发区管理机构正常履行职责的，由上级行政机关或者有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_85dc92405fb4_37 : Rule :=
  ⟨"县级以上人民政府有关部门及其相关工作人员对开发区管理机构上报的事项未依法及时处理，或者干扰开发区管理机构正常履行职责的", "由上级行政机关或者有关机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_85dc92405fb4_37 (e : Evidence) :
    ((review check_85dc92405fb4_37 e).1 = .refer check_85dc92405fb4_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_85dc92405fb4_37.first = .yes) ∧
    ((review check_85dc92405fb4_37 e).2 = .refer check_85dc92405fb4_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_85dc92405fb4_37.second = .yes ∧ additional check_85dc92405fb4_37 e = .yes) :=
  review_iff check_85dc92405fb4_37 e
set_option maxRecDepth 4096 in
example : tests check_85dc92405fb4_37 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第八条（节选）　公共管理和公共服务机构向自然人、法人和非法人组织因依法履行职责和提供公共服务需要收集数据的，应当限于实现处理目的的最小范围，不得过度收集数据；通过共享获取数据能够满足履行职责或者提供公共服务需要的，不得向自然人、法人和非法人组织重复收集。
两处明示条件及对应事项核对
-/
def check_a517d136b85e_8 : Rule :=
  ⟨"公共管理和公共服务机构向自然人、法人和非法人组织因依法履行职责和提供公共服务需要收集数据的", "应当限于实现处理目的的最小范围，不得过度收集数据", "通过共享获取数据能够满足履行职责或者提供公共服务需要的", "不得向自然人、法人和非法人组织重复收集", .independent⟩
theorem rule_a517d136b85e_8 (e : Evidence) :
    ((review check_a517d136b85e_8 e).1 = .refer check_a517d136b85e_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a517d136b85e_8.first = .yes) ∧
    ((review check_a517d136b85e_8 e).2 = .refer check_a517d136b85e_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a517d136b85e_8.second = .yes ∧ additional check_a517d136b85e_8 e = .yes) :=
  review_iff check_a517d136b85e_8 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十五条（节选）　列入有条件共享类数据的，应当明确共享条件；列入不予共享类数据的，应当明确不予共享的依据。
两处明示条件及对应事项核对
-/
def check_a517d136b85e_25 : Rule :=
  ⟨"列入有条件共享类数据的", "应当明确共享条件", "列入不予共享类数据的", "应当明确不予共享的依据", .independent⟩
theorem rule_a517d136b85e_25 (e : Evidence) :
    ((review check_a517d136b85e_25 e).1 = .refer check_a517d136b85e_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a517d136b85e_25.first = .yes) ∧
    ((review check_a517d136b85e_25 e).2 = .refer check_a517d136b85e_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a517d136b85e_25.second = .yes ∧ additional check_a517d136b85e_25 e = .yes) :=
  review_iff check_a517d136b85e_25 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十四条（节选）　根据国家相关规定，国家档案馆馆藏档案符合开放条件的，经开放审核后应当及时向社会开放；需要延期向社会开放的，应当报同级档案主管部门审核。
两处明示条件及对应事项核对
-/
def check_ebb54f093d10_24 : Rule :=
  ⟨"根据国家相关规定，国家档案馆馆藏档案符合开放条件的", "经开放审核后应当及时向社会开放", "需要延期向社会开放的", "应当报同级档案主管部门审核", .independent⟩
theorem rule_ebb54f093d10_24 (e : Evidence) :
    ((review check_ebb54f093d10_24 e).1 = .refer check_ebb54f093d10_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ebb54f093d10_24.first = .yes) ∧
    ((review check_ebb54f093d10_24 e).2 = .refer check_ebb54f093d10_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ebb54f093d10_24.second = .yes ∧ additional check_ebb54f093d10_24 e = .yes) :=
  review_iff check_ebb54f093d10_24 e
set_option maxRecDepth 4096 in
example : tests check_ebb54f093d10_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十条（节选）　针对同一检查对象的多个检查事项，能够合并实施的，不得重复检查；能够跨部门联合检查的，不得多头检查。
两处明示条件及对应事项核对
-/
def check_dd13725a4479_40 : Rule :=
  ⟨"针对同一检查对象的多个检查事项，能够合并实施的", "不得重复检查", "能够跨部门联合检查的", "不得多头检查", .independent⟩
theorem rule_dd13725a4479_40 (e : Evidence) :
    ((review check_dd13725a4479_40 e).1 = .refer check_dd13725a4479_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dd13725a4479_40.first = .yes) ∧
    ((review check_dd13725a4479_40 e).2 = .refer check_dd13725a4479_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dd13725a4479_40.second = .yes ∧ additional check_dd13725a4479_40 e = .yes) :=
  review_iff check_dd13725a4479_40 e
set_option maxRecDepth 4096 in
example : tests check_dd13725a4479_40 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十九条（节选）　属于基础测绘项目的，应当汇交测绘成果副本；属于非基础测绘项目的，应当汇交测绘成果目录。
两处明示条件及对应事项核对
-/
def check_2ddb56b6a1aa_19 : Rule :=
  ⟨"属于基础测绘项目的", "应当汇交测绘成果副本", "属于非基础测绘项目的", "应当汇交测绘成果目录", .independent⟩
theorem rule_2ddb56b6a1aa_19 (e : Evidence) :
    ((review check_2ddb56b6a1aa_19 e).1 = .refer check_2ddb56b6a1aa_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2ddb56b6a1aa_19.first = .yes) ∧
    ((review check_2ddb56b6a1aa_19 e).2 = .refer check_2ddb56b6a1aa_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2ddb56b6a1aa_19.second = .yes ∧ additional check_2ddb56b6a1aa_19 e = .yes) :=
  review_iff check_2ddb56b6a1aa_19 e
set_option maxRecDepth 4096 in
example : tests check_2ddb56b6a1aa_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十九条（节选）　业主委员会成员资格终止的，应当自终止之日起三日内将所保管的档案资料、印章及其他应当移交的财物移交给业主委员会；拒不移交的，房地产行政主管部门、街道办事处或者乡（镇）人民政府应当责令移交。
后续条件和初始情形分开核对
-/
def check_165598f092ac_19 : Rule :=
  ⟨"业主委员会成员资格终止的", "应当自终止之日起三日内将所保管的档案资料、印章及其他应当移交的财物移交给业主委员会", "拒不移交的", "房地产行政主管部门、街道办事处或者乡（镇）人民政府应当责令移交", .later⟩
theorem rule_165598f092ac_19 (e : Evidence) :
    ((review check_165598f092ac_19 e).1 = .refer check_165598f092ac_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_165598f092ac_19.first = .yes) ∧
    ((review check_165598f092ac_19 e).2 = .refer check_165598f092ac_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_165598f092ac_19.second = .yes ∧ additional check_165598f092ac_19 e = .yes) :=
  review_iff check_165598f092ac_19 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_19 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十五条（节选）　违反物业服务合同约定，业主逾期不支付物业服务费用的，业主委员会应当督促其限期支付；逾期仍不支付的，物业服务企业可以向人民法院提起诉讼。
后续条件和初始情形分开核对
-/
def check_165598f092ac_55 : Rule :=
  ⟨"违反物业服务合同约定，业主逾期不支付物业服务费用的", "业主委员会应当督促其限期支付", "逾期仍不支付的", "物业服务企业可以向人民法院提起诉讼", .later⟩
theorem rule_165598f092ac_55 (e : Evidence) :
    ((review check_165598f092ac_55 e).1 = .refer check_165598f092ac_55.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_165598f092ac_55.first = .yes) ∧
    ((review check_165598f092ac_55 e).2 = .refer check_165598f092ac_55.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_165598f092ac_55.second = .yes ∧ additional check_165598f092ac_55 e = .yes) :=
  review_iff check_165598f092ac_55 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_55 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第三十一条（节选）　违反本条例规定，相关单位拒不开展或者不依法开展生态环境教育工作的，由上级行政机关、有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_7edd445f21b1_31 : Rule :=
  ⟨"违反本条例规定，相关单位拒不开展或者不依法开展生态环境教育工作的", "由上级行政机关、有关主管部门责令改正", "拒不改正的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_7edd445f21b1_31 (e : Evidence) :
    ((review check_7edd445f21b1_31 e).1 = .refer check_7edd445f21b1_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7edd445f21b1_31.first = .yes) ∧
    ((review check_7edd445f21b1_31 e).2 = .refer check_7edd445f21b1_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7edd445f21b1_31.second = .yes ∧ additional check_7edd445f21b1_31 e = .yes) :=
  review_iff check_7edd445f21b1_31 e
set_option maxRecDepth 4096 in
example : tests check_7edd445f21b1_31 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十八条（节选）　无产权或者产权不明确的，由其实际管理单位进行管理和维护；没有实际管理单位的，由所在地县级人民政府确定责任单位进行管理和维护。
两处明示条件及对应事项核对
-/
def check_ab2880f1a728_18 : Rule :=
  ⟨"无产权或者产权不明确的", "由其实际管理单位进行管理和维护", "没有实际管理单位的", "由所在地县级人民政府确定责任单位进行管理和维护", .independent⟩
theorem rule_ab2880f1a728_18 (e : Evidence) :
    ((review check_ab2880f1a728_18 e).1 = .refer check_ab2880f1a728_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab2880f1a728_18.first = .yes) ∧
    ((review check_ab2880f1a728_18 e).2 = .refer check_ab2880f1a728_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab2880f1a728_18.second = .yes ∧ additional check_ab2880f1a728_18 e = .yes) :=
  review_iff check_ab2880f1a728_18 e
set_option maxRecDepth 4096 in
example : tests check_ab2880f1a728_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十二条（节选）　管理信用信息共享平台的机构或者公共信用信息提供单位收到异议申请后，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内进行审核并处理；需要其他单位协助核查信息的，应当自收到异议申请之日起七个工作日内进行审核并处理，相关单位应当在三个工作日内反馈核查结果。
两处明示条件及对应事项核对
-/
def check_54615066a49c_52 : Rule :=
  ⟨"管理信用信息共享平台的机构或者公共信用信息提供单位收到异议申请后，属于本单位处理范围的", "应当自收到异议申请之日起三个工作日内进行审核并处理", "需要其他单位协助核查信息的", "应当自收到异议申请之日起七个工作日内进行审核并处理，相关单位应当在三个工作日内反馈核查结果", .independent⟩
theorem rule_54615066a49c_52 (e : Evidence) :
    ((review check_54615066a49c_52 e).1 = .refer check_54615066a49c_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_54615066a49c_52.first = .yes) ∧
    ((review check_54615066a49c_52 e).2 = .refer check_54615066a49c_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_54615066a49c_52.second = .yes ∧ additional check_54615066a49c_52 e = .yes) :=
  review_iff check_54615066a49c_52 e
set_option maxRecDepth 4096 in
example : tests check_54615066a49c_52 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十七条（节选）　违反本条例规定，相关单位未依法履行科普工作职责的，由有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_01dabb1abfae_47 : Rule :=
  ⟨"违反本条例规定，相关单位未依法履行科普工作职责的", "由有关主管部门责令改正", "拒不改正的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_01dabb1abfae_47 (e : Evidence) :
    ((review check_01dabb1abfae_47 e).1 = .refer check_01dabb1abfae_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_01dabb1abfae_47.first = .yes) ∧
    ((review check_01dabb1abfae_47 e).2 = .refer check_01dabb1abfae_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_01dabb1abfae_47.second = .yes ∧ additional check_01dabb1abfae_47 e = .yes) :=
  review_iff check_01dabb1abfae_47 e
set_option maxRecDepth 4096 in
example : tests check_01dabb1abfae_47 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十二条（节选）　赋予科技成果所有权的，单位与科技成果完成人可以约定共同共有或者按份共有；赋予科技成果长期使用权的，许可使用期限不少于十年。
两处明示条件及对应事项核对
-/
def check_898d4aa30c8c_22 : Rule :=
  ⟨"赋予科技成果所有权的", "单位与科技成果完成人可以约定共同共有或者按份共有", "赋予科技成果长期使用权的", "许可使用期限不少于十年", .independent⟩
theorem rule_898d4aa30c8c_22 (e : Evidence) :
    ((review check_898d4aa30c8c_22 e).1 = .refer check_898d4aa30c8c_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_898d4aa30c8c_22.first = .yes) ∧
    ((review check_898d4aa30c8c_22 e).2 = .refer check_898d4aa30c8c_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_898d4aa30c8c_22.second = .yes ∧ additional check_898d4aa30c8c_22 e = .yes) :=
  review_iff check_898d4aa30c8c_22 e
set_option maxRecDepth 4096 in
example : tests check_898d4aa30c8c_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十五条（节选）　公民申请行政复议的，应当向行政复议机关提交身份证明；法人或者其他组织申请行政复议的，应当向行政复议机关提交有关注册登记证明、法定代表人或者主要负责人身份证明。
两处明示条件及对应事项核对
-/
def check_df8f935d28cb_15 : Rule :=
  ⟨"公民申请行政复议的", "应当向行政复议机关提交身份证明", "法人或者其他组织申请行政复议的", "应当向行政复议机关提交有关注册登记证明、法定代表人或者主要负责人身份证明", .independent⟩
theorem rule_df8f935d28cb_15 (e : Evidence) :
    ((review check_df8f935d28cb_15 e).1 = .refer check_df8f935d28cb_15.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df8f935d28cb_15.first = .yes) ∧
    ((review check_df8f935d28cb_15 e).2 = .refer check_df8f935d28cb_15.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df8f935d28cb_15.second = .yes ∧ additional check_df8f935d28cb_15 e = .yes) :=
  review_iff check_df8f935d28cb_15 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_15 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十七条（节选）　同一行政复议案件申请人人数众多的，申请人可以按照规定推选代表人参加行政复议；申请人在行政复议机构指定的期限内未能推选的，由行政复议机构在申请人中指定行政复议代表人。
两处明示条件及对应事项核对
-/
def check_df8f935d28cb_17 : Rule :=
  ⟨"同一行政复议案件申请人人数众多的", "申请人可以按照规定推选代表人参加行政复议", "申请人在行政复议机构指定的期限内未能推选的", "由行政复议机构在申请人中指定行政复议代表人", .independent⟩
theorem rule_df8f935d28cb_17 (e : Evidence) :
    ((review check_df8f935d28cb_17 e).1 = .refer check_df8f935d28cb_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df8f935d28cb_17.first = .yes) ∧
    ((review check_df8f935d28cb_17 e).2 = .refer check_df8f935d28cb_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df8f935d28cb_17.second = .yes ∧ additional check_df8f935d28cb_17 e = .yes) :=
  review_iff check_df8f935d28cb_17 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十三条（节选）　申请人依法提出对有关规范性文件的附带审查申请，行政复议机关有权处理的，应当在三十日内依法处理；无权处理的，应当在七日内转送有权处理的行政机关依法处理。
两处明示条件及对应事项核对
-/
def check_df8f935d28cb_43 : Rule :=
  ⟨"申请人依法提出对有关规范性文件的附带审查申请，行政复议机关有权处理的", "应当在三十日内依法处理", "无权处理的", "应当在七日内转送有权处理的行政机关依法处理", .independent⟩
theorem rule_df8f935d28cb_43 (e : Evidence) :
    ((review check_df8f935d28cb_43 e).1 = .refer check_df8f935d28cb_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df8f935d28cb_43.first = .yes) ∧
    ((review check_df8f935d28cb_43 e).2 = .refer check_df8f935d28cb_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df8f935d28cb_43.second = .yes ∧ additional check_df8f935d28cb_43 e = .yes) :=
  review_iff check_df8f935d28cb_43 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_43 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十五条（节选）　违反本条例规定，有关部门、单位及其工作人员未按照规定调查核实、确认见义勇为人员，或者未按照规定奖励、保护见义勇为人员的，责令改正；拒不改正或者情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_d13b2347e786_35 : Rule :=
  ⟨"违反本条例规定，有关部门、单位及其工作人员未按照规定调查核实、确认见义勇为人员，或者未按照规定奖励、保护见义勇为人员的", "责令改正", "拒不改正或者情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_d13b2347e786_35 (e : Evidence) :
    ((review check_d13b2347e786_35 e).1 = .refer check_d13b2347e786_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d13b2347e786_35.first = .yes) ∧
    ((review check_d13b2347e786_35 e).2 = .refer check_d13b2347e786_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d13b2347e786_35.second = .yes ∧ additional check_d13b2347e786_35 e = .yes) :=
  review_iff check_d13b2347e786_35 e
set_option maxRecDepth 4096 in
example : tests check_d13b2347e786_35 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第七条（节选）　从事客运经营、货运经营、客运站（场）经营的，应当办理有关登记手续后，依法取得许可；使用总质量4500千克及以下普通货运车辆从事普通货运经营的，无需按照本条规定申请取得道路运输经营许可证。
两处明示条件及对应事项核对
-/
def check_3e211e1dfab8_7 : Rule :=
  ⟨"从事客运经营、货运经营、客运站（场）经营的", "应当办理有关登记手续后，依法取得许可", "使用总质量4500千克及以下普通货运车辆从事普通货运经营的", "无需按照本条规定申请取得道路运输经营许可证", .independent⟩
theorem rule_3e211e1dfab8_7 (e : Evidence) :
    ((review check_3e211e1dfab8_7 e).1 = .refer check_3e211e1dfab8_7.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3e211e1dfab8_7.first = .yes) ∧
    ((review check_3e211e1dfab8_7 e).2 = .refer check_3e211e1dfab8_7.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3e211e1dfab8_7.second = .yes ∧ additional check_3e211e1dfab8_7 e = .yes) :=
  review_iff check_3e211e1dfab8_7 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_7 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十一条（节选）　经验收合格的，有关行政管理部门应当发给治理合格的证明；验收不合格的，应当继续治理。
两处明示条件及对应事项核对
-/
def check_e821804081ee_31 : Rule :=
  ⟨"经验收合格的", "有关行政管理部门应当发给治理合格的证明", "验收不合格的", "应当继续治理", .independent⟩
theorem rule_e821804081ee_31 (e : Evidence) :
    ((review check_e821804081ee_31 e).1 = .refer check_e821804081ee_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e821804081ee_31.first = .yes) ∧
    ((review check_e821804081ee_31 e).2 = .refer check_e821804081ee_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e821804081ee_31.second = .yes ∧ additional check_e821804081ee_31 e = .yes) :=
  review_iff check_e821804081ee_31 e
set_option maxRecDepth 4096 in
example : tests check_e821804081ee_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十六条（节选）　代表性传承人无正当理由不履行法律规定义务的，文化和旅游主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人；丧失传承能力的，文化和旅游主管部门可以重新认定该项目的代表性传承人。
两处明示条件及对应事项核对
-/
def check_a37e4e8b3cfc_26 : Rule :=
  ⟨"代表性传承人无正当理由不履行法律规定义务的", "文化和旅游主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人", "丧失传承能力的", "文化和旅游主管部门可以重新认定该项目的代表性传承人", .independent⟩
theorem rule_a37e4e8b3cfc_26 (e : Evidence) :
    ((review check_a37e4e8b3cfc_26 e).1 = .refer check_a37e4e8b3cfc_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a37e4e8b3cfc_26.first = .yes) ∧
    ((review check_a37e4e8b3cfc_26 e).2 = .refer check_a37e4e8b3cfc_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a37e4e8b3cfc_26.second = .yes ∧ additional check_a37e4e8b3cfc_26 e = .yes) :=
  review_iff check_a37e4e8b3cfc_26 e
set_option maxRecDepth 4096 in
example : tests check_a37e4e8b3cfc_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十条（节选）　经审核符合条件的，颁发食品生产经营登记证（以下简称为登记证）；对不符合条件的，应当以书面形式告知并说明理由。
两处明示条件及对应事项核对
-/
def check_a1ca83c44c25_10 : Rule :=
  ⟨"经审核符合条件的", "颁发食品生产经营登记证（以下简称为登记证）", "对不符合条件的", "应当以书面形式告知并说明理由", .independent⟩
theorem rule_a1ca83c44c25_10 (e : Evidence) :
    ((review check_a1ca83c44c25_10 e).1 = .refer check_a1ca83c44c25_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a1ca83c44c25_10.first = .yes) ∧
    ((review check_a1ca83c44c25_10 e).2 = .refer check_a1ca83c44c25_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a1ca83c44c25_10.second = .yes ∧ additional check_a1ca83c44c25_10 e = .yes) :=
  review_iff check_a1ca83c44c25_10 e
set_option maxRecDepth 4096 in
example : tests check_a1ca83c44c25_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
