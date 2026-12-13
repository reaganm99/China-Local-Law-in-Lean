import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十七条（节选）　在历史文化名城、名镇、名村和传统村落保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物、历史建筑和传统风貌建筑，制定保护方案，并依照有关法律法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；（三）其他影响传统格局、历史风貌、不可移动文物、历史建筑或者传统风貌建筑的活动。
按项核对办理要求
-/
def check_35a9ae37604f_27 : Rule :=
  ⟨"在历史文化名城、名镇、名村和传统村落保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物、历史建筑和传统风貌建筑，制定保护方案，并依照有关法律法规的规定办理相关手续：", .duty, ["改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动", "其他影响传统格局、历史风貌、不可移动文物、历史建筑或者传统风貌建筑的活动"]⟩
theorem rule_35a9ae37604f_27 (i : Nat) (e : Evidence) :
    review check_35a9ae37604f_27 i e = positive check_35a9ae37604f_27.mode ↔
    e.scope check_35a9ae37604f_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_35a9ae37604f_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_35a9ae37604f_27 i e
example : tests check_35a9ae37604f_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十条（节选）　在城市和镇规划区内进行下列临时建设，应当经市、县（市）城乡规划主管部门批准:（一）因施工、管理等需要临时搭建工棚、库房、管理用房、围墙等设施；（二）在临时用地上建设其他建筑物、构筑物和工程设施。
按项核对办理要求
-/
def check_9bed9089730c_40 : Rule :=
  ⟨"在城市和镇规划区内进行下列临时建设，应当经市、县（市）城乡规划主管部门批准:", .duty, ["因施工、管理等需要临时搭建工棚、库房、管理用房、围墙等设施", "在临时用地上建设其他建筑物、构筑物和工程设施"]⟩
theorem rule_9bed9089730c_40 (i : Nat) (e : Evidence) :
    review check_9bed9089730c_40 i e = positive check_9bed9089730c_40.mode ↔
    e.scope check_9bed9089730c_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9bed9089730c_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9bed9089730c_40 i e
example : tests check_9bed9089730c_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十五条（节选）　城市集中供热设施按照以下规定实施维修、改造、更新和管理：（一）热源厂区的供热设施由热源单位负责；（二）热源厂出墙一米至热用户入户阀门之间的供热设施（含入户锁控阀门及计量装置），由供热单位负责，所发生的费用应当计入热费成本；（三）自居民热用户入户锁控阀门或者计量装置至室内的供热设施（不含入户锁控阀门以及计量装置），由居民热用户负责；（四）非居民热用户供热设施的管理责任，由供热用热双方在合同中约定。
按项核对办理规定
-/
def check_f0c5a083d1f8_25 : Rule :=
  ⟨"城市集中供热设施按照以下规定实施维修、改造、更新和管理：", .standard, ["热源厂区的供热设施由热源单位负责", "热源厂出墙一米至热用户入户阀门之间的供热设施（含入户锁控阀门及计量装置），由供热单位负责，所发生的费用应当计入热费成本", "自居民热用户入户锁控阀门或者计量装置至室内的供热设施（不含入户锁控阀门以及计量装置），由居民热用户负责", "非居民热用户供热设施的管理责任，由供热用热双方在合同中约定"]⟩
theorem rule_f0c5a083d1f8_25 (i : Nat) (e : Evidence) :
    review check_f0c5a083d1f8_25 i e = positive check_f0c5a083d1f8_25.mode ↔
    e.scope check_f0c5a083d1f8_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0c5a083d1f8_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0c5a083d1f8_25 i e
example : tests check_f0c5a083d1f8_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第三十三条（节选）　并遵守以下规定：（一）符合城市容貌标准；（二）内容健康，外型美观，用字规范；（三）安全牢固、完好整洁，无空置、无破损、无污迹和褪色；（四）使用低碳、环保、节能材料；（五）不得影响城市交通和驾驶安全。
按项核对办理规定
-/
def check_2b7615f24642_33 : Rule :=
  ⟨"并遵守以下规定：", .standard, ["符合城市容貌标准", "内容健康，外型美观，用字规范", "安全牢固、完好整洁，无空置、无破损、无污迹和褪色", "使用低碳、环保、节能材料", "不得影响城市交通和驾驶安全"]⟩
theorem rule_2b7615f24642_33 (i : Nat) (e : Evidence) :
    review check_2b7615f24642_33 i e = positive check_2b7615f24642_33.mode ↔
    e.scope check_2b7615f24642_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b7615f24642_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2b7615f24642_33 i e
example : tests check_2b7615f24642_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二十六条（节选）　建筑垃圾应当按照相关标准以及下列要求分类利用：（一）建设工程产生的渣土、泥土，用于工程回填、矿坑修复、堆山造景、低洼填平等；（二）建设工程产生的泥浆，经沉淀、晾晒、脱水干化等固化处理后用于工程回填，或者交由建筑垃圾综合利用企业利用；（三）建设、拆除工程和装饰装修产生的其他建筑垃圾，交由建筑垃圾资源化利用企业利用。
按项核对办理要求
-/
def check_72e9a35c3025_26 : Rule :=
  ⟨"建筑垃圾应当按照相关标准以及下列要求分类利用：", .duty, ["建设工程产生的渣土、泥土，用于工程回填、矿坑修复、堆山造景、低洼填平等", "建设工程产生的泥浆，经沉淀、晾晒、脱水干化等固化处理后用于工程回填，或者交由建筑垃圾综合利用企业利用", "建设、拆除工程和装饰装修产生的其他建筑垃圾，交由建筑垃圾资源化利用企业利用"]⟩
theorem rule_72e9a35c3025_26 (i : Nat) (e : Evidence) :
    review check_72e9a35c3025_26 i e = positive check_72e9a35c3025_26.mode ↔
    e.scope check_72e9a35c3025_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72e9a35c3025_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72e9a35c3025_26 i e
example : tests check_72e9a35c3025_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第三十一条（节选）　市人民政府应当就下列事项推动本市与邢台、保定、唐山、石家庄等市的沟通协调和交流合作：（一）搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设；（二）支持建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动；（三）协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆、非遗保护中心等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设；（四）推动各类学校、科研机构与企业合作开展相关人才培养、技术创新和产业化协作；（五）其他可以依法开展区域协作的事项。
按项核对办理要求
-/
def check_d3dc80683c58_31 : Rule :=
  ⟨"市人民政府应当就下列事项推动本市与邢台、保定、唐山、石家庄等市的沟通协调和交流合作：", .duty, ["搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设", "支持建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动", "协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆、非遗保护中心等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设", "推动各类学校、科研机构与企业合作开展相关人才培养、技术创新和产业化协作", "其他可以依法开展区域协作的事项"]⟩
theorem rule_d3dc80683c58_31 (i : Nat) (e : Evidence) :
    review check_d3dc80683c58_31 i e = positive check_d3dc80683c58_31.mode ↔
    e.scope check_d3dc80683c58_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3dc80683c58_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3dc80683c58_31 i e
example : tests check_d3dc80683c58_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第八条（节选）　防洪规划按照下列规定编制：（一）市和县（市）、区区域防洪规划由本级水行政主管部门会同有关部门，依据流域防洪规划和上一级区域防洪规划编制，报本级人民政府批准，并报上一级水行政主管部门备案。（二）城区防洪规划由市和县（市）、区水行政主管部门会同有关部门，依据流域防洪规划和本级区域防洪规划编制，报上一级水行政主管部门会同有关部门审核后，经本级人民政府批准，并纳入城区总体规划。（三）滏阳河、南洺河、北洺河、支漳河分洪道、魏大馆排水渠等跨县（市）、区的行洪排涝河道、渠道的防洪规划，由市水行政主管部门会同有关部门，依据流域规划编制，报市人民政府批准，并报上一级水行政主管部门备案。（四）县（市）、区管理的行洪排涝河道的防洪规划，由县级水行政主管部门会同有关部门，依据流域规划和本级区域防洪规划编制，报本级人民政府批准，并报市水行政主管部门备案。（五）大名泛区、永年洼、黄粱梦洼等蓄滞洪区及其他缓洪区的防洪规划，由市水行政主管部门依据流域规划编制，报市人民政府批准，并报上一级水行政主管部门备案。
按项核对办理规定
-/
def check_2870ed6439a8_8 : Rule :=
  ⟨"防洪规划按照下列规定编制：", .standard, ["市和县（市）、区区域防洪规划由本级水行政主管部门会同有关部门，依据流域防洪规划和上一级区域防洪规划编制，报本级人民政府批准，并报上一级水行政主管部门备案", "城区防洪规划由市和县（市）、区水行政主管部门会同有关部门，依据流域防洪规划和本级区域防洪规划编制，报上一级水行政主管部门会同有关部门审核后，经本级人民政府批准，并纳入城区总体规划", "滏阳河、南洺河、北洺河、支漳河分洪道、魏大馆排水渠等跨县（市）、区的行洪排涝河道、渠道的防洪规划，由市水行政主管部门会同有关部门，依据流域规划编制，报市人民政府批准，并报上一级水行政主管部门备案", "县（市）、区管理的行洪排涝河道的防洪规划，由县级水行政主管部门会同有关部门，依据流域规划和本级区域防洪规划编制，报本级人民政府批准，并报市水行政主管部门备案", "大名泛区、永年洼、黄粱梦洼等蓄滞洪区及其他缓洪区的防洪规划，由市水行政主管部门依据流域规划编制，报市人民政府批准，并报上一级水行政主管部门备案"]⟩
theorem rule_2870ed6439a8_8 (i : Nat) (e : Evidence) :
    review check_2870ed6439a8_8 i e = positive check_2870ed6439a8_8.mode ↔
    e.scope check_2870ed6439a8_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2870ed6439a8_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2870ed6439a8_8 i e
example : tests check_2870ed6439a8_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
