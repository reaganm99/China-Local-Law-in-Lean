import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十六条（节选）　设置道路停车泊位，应当遵循严格控制和中心城区减量化的原则，
同一记录办理事项核对
-/
def check_709e18a77cb9_26 : Rule :=
  ⟨"设置道路停车泊位，应当", false, .actFollow, "严格控制和中心城区减量化的原则"⟩
theorem rule_709e18a77cb9_26 (e : Evidence) :
    review check_709e18a77cb9_26 e = .matched ↔ backed check_709e18a77cb9_26 e :=
  matched_iff check_709e18a77cb9_26 e
example : tests check_709e18a77cb9_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十五条（节选）　农村集体经济组织直接经营农村集体资产的,应当明确经营责任,提出经营目标和措施,保证农村集体资产保值增值。
同一记录办理事项核对
-/
def check_1673aa77b109_15 : Rule :=
  ⟨"农村集体经济组织直接经营农村集体资产的,应当", false, .actSpecify, "经营责任,提出经营目标和措施,保证农村集体资产保值增值"⟩
theorem rule_1673aa77b109_15 (e : Evidence) :
    review check_1673aa77b109_15 e = .matched ↔ backed check_1673aa77b109_15 e :=
  matched_iff check_1673aa77b109_15 e
example : tests check_1673aa77b109_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十六条（节选）　农村集体资产经营实行所有权和经营权分离的,所有者和经营者应当签订合同,保证农村集体资产保值增值。
同一记录办理事项核对
-/
def check_1673aa77b109_16 : Rule :=
  ⟨"农村集体资产经营实行所有权和经营权分离的,所有者和经营者应当", false, .actSign, "合同,保证农村集体资产保值增值"⟩
theorem rule_1673aa77b109_16 (e : Evidence) :
    review check_1673aa77b109_16 e = .matched ↔ backed check_1673aa77b109_16 e :=
  matched_iff check_1673aa77b109_16 e
example : tests check_1673aa77b109_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十四条（节选）　地下空间的工程建设应当遵守基本建设程序，
同一记录办理事项核对
-/
def check_6ec6308781b3_24 : Rule :=
  ⟨"地下空间的工程建设应当", false, .actObserve, "基本建设程序"⟩
theorem rule_6ec6308781b3_24 (e : Evidence) :
    review check_6ec6308781b3_24 e = .matched ↔ backed check_6ec6308781b3_24 e :=
  matched_iff check_6ec6308781b3_24 e
example : tests check_6ec6308781b3_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十九条（节选）　在城乡规划区内进行建设，应当遵循先规划后建设的原则，
同一记录办理事项核对
-/
def check_01de1bcc0d36_19 : Rule :=
  ⟨"在城乡规划区内进行建设，应当", false, .actFollow, "先规划后建设的原则"⟩
theorem rule_01de1bcc0d36_19 (e : Evidence) :
    review check_01de1bcc0d36_19 e = .matched ↔ backed check_01de1bcc0d36_19 e :=
  matched_iff check_01de1bcc0d36_19 e
example : tests check_01de1bcc0d36_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第五条（节选）　城市供水应当遵循综合利用和节约用水的原则,保障供水安全和稳定,优先保证居民生活用水和关系国计民生的重要用水单位的用水。
同一记录办理事项核对
-/
def check_4b925ffb6665_5 : Rule :=
  ⟨"城市供水应当", false, .actFollow, "综合利用和节约用水的原则,保障供水安全和稳定,优先保证居民生活用水和关系国计民生的重要用水单位的用水"⟩
theorem rule_4b925ffb6665_5 (e : Evidence) :
    review check_4b925ffb6665_5 e = .matched ↔ backed check_4b925ffb6665_5 e :=
  matched_iff check_4b925ffb6665_5 e
example : tests check_4b925ffb6665_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十三条（节选）　城市公共汽车客运停车场、车站应当划定车道标线,设置站牌、提示牌等标志,保持设施完好。
同一记录办理事项核对
-/
def check_aad1d9883f2f_33 : Rule :=
  ⟨"城市公共汽车客运停车场、车站应当", false, .actDemarcate, "车道标线,设置站牌、提示牌等标志,保持设施完好"⟩
theorem rule_aad1d9883f2f_33 (e : Evidence) :
    review check_aad1d9883f2f_33 e = .matched ↔ backed check_aad1d9883f2f_33 e :=
  matched_iff check_aad1d9883f2f_33 e
example : tests check_aad1d9883f2f_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十四条（节选）　对具有特殊风貌保护价值的海滨红礁石、崂山绿石、硅化木等的集中区域，市人民政府应当划定保护地带，
同一记录办理事项核对
-/
def check_f8e0212388ad_34 : Rule :=
  ⟨"对具有特殊风貌保护价值的海滨红礁石、崂山绿石、硅化木等的集中区域，市人民政府应当", false, .actDemarcate, "保护地带"⟩
theorem rule_f8e0212388ad_34 (e : Evidence) :
    review check_f8e0212388ad_34 e = .matched ↔ backed check_f8e0212388ad_34 e :=
  matched_iff check_f8e0212388ad_34 e
example : tests check_f8e0212388ad_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文节选
第十四条（节选）　学校、企事业单位和建筑工地的集体宿舍应当制定防火安全制度,配备必要的灭火器材,加强用电、用火、用气管理,保证疏散通道畅通。
同一记录办理事项核对
-/
def check_bccc837d1042_14 : Rule :=
  ⟨"学校、企事业单位和建筑工地的集体宿舍应当", false, .actMake, "防火安全制度,配备必要的灭火器材,加强用电、用火、用气管理,保证疏散通道畅通"⟩
theorem rule_bccc837d1042_14 (e : Evidence) :
    review check_bccc837d1042_14 e = .matched ↔ backed check_bccc837d1042_14 e :=
  matched_iff check_bccc837d1042_14 e
example : tests check_bccc837d1042_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文节选
第十九条（节选）　旅游景区、景点的管理单位应当落实管理区域内的消防安全措施。
同一记录办理事项核对
-/
def check_bccc837d1042_19 : Rule :=
  ⟨"旅游景区、景点的管理单位应当", false, .actImplement, "管理区域内的消防安全措施"⟩
theorem rule_bccc837d1042_19 (e : Evidence) :
    review check_bccc837d1042_19 e = .matched ↔ backed check_bccc837d1042_19 e :=
  matched_iff check_bccc837d1042_19 e
example : tests check_bccc837d1042_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十二条（节选）　依法属于审计机关审计监督对象的单位的内部审计工作，应当接受审计机关的业务指导和监督。
同一记录办理事项核对
-/
def check_f4da8b1917eb_32 : Rule :=
  ⟨"依法属于审计机关审计监督对象的单位的内部审计工作，应当", false, .actUndergo, "审计机关的业务指导和监督"⟩
theorem rule_f4da8b1917eb_32 (e : Evidence) :
    review check_f4da8b1917eb_32 e = .matched ↔ backed check_f4da8b1917eb_32 e :=
  matched_iff check_f4da8b1917eb_32 e
example : tests check_f4da8b1917eb_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第三十一条（节选）　交通运输行政执法专用车辆应当设置统一的执法标志和示警灯。
同一记录办理事项核对
-/
def check_ad6801cd932a_31 : Rule :=
  ⟨"交通运输行政执法专用车辆应当", false, .actSetUp, "统一的执法标志和示警灯"⟩
theorem rule_ad6801cd932a_31 (e : Evidence) :
    review check_ad6801cd932a_31 e = .matched ↔ backed check_ad6801cd932a_31 e :=
  matched_iff check_ad6801cd932a_31 e
example : tests check_ad6801cd932a_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第六条（节选）　市、相关区人民政府应当建立风景区生态保护补偿机制。
同一记录办理事项核对
-/
def check_2825c2053589_6 : Rule :=
  ⟨"市、相关区人民政府应当", false, .actBuild, "风景区生态保护补偿机制"⟩
theorem rule_2825c2053589_6 (e : Evidence) :
    review check_2825c2053589_6 e = .matched ↔ backed check_2825c2053589_6 e :=
  matched_iff check_2825c2053589_6 e
example : tests check_2825c2053589_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、无偿、平等、诚信的原则。
同一记录办理事项核对
-/
def check_7c01f934b1eb_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、无偿、平等、诚信的原则"⟩
theorem rule_7c01f934b1eb_4 (e : Evidence) :
    review check_7c01f934b1eb_4 e = .matched ↔ backed check_7c01f934b1eb_4 e :=
  matched_iff check_7c01f934b1eb_4 e
example : tests check_7c01f934b1eb_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三十四条（节选）　必要时，房屋行政主管部门可以采取查封、扣押等强制措施。
同一记录可选事项核对
-/
def check_967f3f687f43_34 : Rule :=
  ⟨"必要时，房屋行政主管部门可以", true, .actTake, "查封、扣押等强制措施"⟩
theorem rule_967f3f687f43_34 (e : Evidence) :
    review check_967f3f687f43_34 e = .matched ↔ backed check_967f3f687f43_34 e :=
  matched_iff check_967f3f687f43_34 e
example : tests check_967f3f687f43_34 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第六条（节选）　乡(镇)人民政府和城市街道办事处应当配备专(兼)职档案工作人员负责管理本机关的档案,并对所属单位和行政村的档案工作实行监督和指导。
同一记录办理事项核对
-/
def check_51c366a4ef51_6 : Rule :=
  ⟨"乡(镇)人民政府和城市街道办事处应当", false, .actEquip, "专(兼)职档案工作人员负责管理本机关的档案,并对所属单位和行政村的档案工作实行监督和指导"⟩
theorem rule_51c366a4ef51_6 (e : Evidence) :
    review check_51c366a4ef51_6 e = .matched ↔ backed check_51c366a4ef51_6 e :=
  matched_iff check_51c366a4ef51_6 e
example : tests check_51c366a4ef51_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第十五条（节选）　市、区(市)档案行政管理部门确定为重点收集和保管范围的档案,其单位应当落实人员,明确职责,做好有关文件材料的收集、整理和归档工作。
同一记录办理事项核对
-/
def check_51c366a4ef51_15 : Rule :=
  ⟨"市、区(市)档案行政管理部门确定为重点收集和保管范围的档案,其单位应当", false, .actImplement, "人员,明确职责,做好有关文件材料的收集、整理和归档工作"⟩
theorem rule_51c366a4ef51_15 (e : Evidence) :
    review check_51c366a4ef51_15 e = .matched ↔ backed check_51c366a4ef51_15 e :=
  matched_iff check_51c366a4ef51_15 e
example : tests check_51c366a4ef51_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第十六条（节选）　属于档案馆收集范围的,应当通知有关档案馆参加。
同一记录办理事项核对
-/
def check_51c366a4ef51_16 : Rule :=
  ⟨"属于档案馆收集范围的,应当", false, .actNotify, "有关档案馆参加"⟩
theorem rule_51c366a4ef51_16 (e : Evidence) :
    review check_51c366a4ef51_16 e = .matched ↔ backed check_51c366a4ef51_16 e :=
  matched_iff check_51c366a4ef51_16 e
example : tests check_51c366a4ef51_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第四十四条（节选）　行政机关依法没收的档案或者其复制件,应当移交档案行政管理部门,由档案行政管理部门按有关规定处理。
同一记录办理事项核对
-/
def check_51c366a4ef51_44 : Rule :=
  ⟨"行政机关依法没收的档案或者其复制件,应当", false, .actTransfer, "档案行政管理部门,由档案行政管理部门按有关规定处理"⟩
theorem rule_51c366a4ef51_44 (e : Evidence) :
    review check_51c366a4ef51_44 e = .matched ↔ backed check_51c366a4ef51_44 e :=
  matched_iff check_51c366a4ef51_44 e
example : tests check_51c366a4ef51_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十六条（节选）　森林火灾扑灭后，火灾现场的指挥人员应当组织对火灾现场进行全面检查，
同一记录办理事项核对
-/
def check_2dab0be2905e_26 : Rule :=
  ⟨"森林火灾扑灭后，火灾现场的指挥人员应当", false, .actOrganize, "对火灾现场进行全面检查"⟩
theorem rule_2dab0be2905e_26 (e : Evidence) :
    review check_2dab0be2905e_26 e = .matched ↔ backed check_2dab0be2905e_26 e :=
  matched_iff check_2dab0be2905e_26 e
example : tests check_2dab0be2905e_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十三条（节选）　业主应当配合节能改造工程的实施。
同一记录办理事项核对
-/
def check_f571ba7bf12b_23 : Rule :=
  ⟨"业主应当", false, .actAssist, "节能改造工程的实施"⟩
theorem rule_f571ba7bf12b_23 (e : Evidence) :
    review check_f571ba7bf12b_23 e = .matched ↔ backed check_f571ba7bf12b_23 e :=
  matched_iff check_f571ba7bf12b_23 e
example : tests check_f571ba7bf12b_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十六条（节选）　编制海岸带区域的控制性详细规划，应当落实海岸带综合保护与利用专项规划确定的管控要求。
同一记录办理事项核对
-/
def check_c4af96de9cfd_16 : Rule :=
  ⟨"编制海岸带区域的控制性详细规划，应当", false, .actImplement, "海岸带综合保护与利用专项规划确定的管控要求"⟩
theorem rule_c4af96de9cfd_16 (e : Evidence) :
    review check_c4af96de9cfd_16 e = .matched ↔ backed check_c4af96de9cfd_16 e :=
  matched_iff check_c4af96de9cfd_16 e
example : tests check_c4af96de9cfd_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十六条（节选）　市、沿海区（市）人民政府、经济功能区管理机构应当健全湾长制，
同一记录办理事项核对
-/
def check_c4af96de9cfd_46 : Rule :=
  ⟨"市、沿海区（市）人民政府、经济功能区管理机构应当", false, .actStrengthen, "湾长制"⟩
theorem rule_c4af96de9cfd_46 (e : Evidence) :
    review check_c4af96de9cfd_46 e = .matched ↔ backed check_c4af96de9cfd_46 e :=
  matched_iff check_c4af96de9cfd_46 e
example : tests check_c4af96de9cfd_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十三条（节选）　水产品生产基地应当设立水产品质量安全检测机构,对其生产的水产品进行质量安全检测。
同一记录办理事项核对
-/
def check_0072a0012f50_33 : Rule :=
  ⟨"水产品生产基地应当", false, .actCreate, "水产品质量安全检测机构,对其生产的水产品进行质量安全检测"⟩
theorem rule_0072a0012f50_33 (e : Evidence) :
    review check_0072a0012f50_33 e = .matched ↔ backed check_0072a0012f50_33 e :=
  matched_iff check_0072a0012f50_33 e
example : tests check_0072a0012f50_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十八条（节选）　渔业船舶应当配备符合船舶安全作业要求的合格船员。
同一记录办理事项核对
-/
def check_0072a0012f50_38 : Rule :=
  ⟨"渔业船舶应当", false, .actEquip, "符合船舶安全作业要求的合格船员"⟩
theorem rule_0072a0012f50_38 (e : Evidence) :
    review check_0072a0012f50_38 e = .matched ↔ backed check_0072a0012f50_38 e :=
  matched_iff check_0072a0012f50_38 e
example : tests check_0072a0012f50_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第二十四条（节选）　海洋牧场应当配备水下在线监测系统，
同一记录办理事项核对
-/
def check_639bd327ba7c_24 : Rule :=
  ⟨"海洋牧场应当", false, .actEquip, "水下在线监测系统"⟩
theorem rule_639bd327ba7c_24 (e : Evidence) :
    review check_639bd327ba7c_24 e = .matched ↔ backed check_639bd327ba7c_24 e :=
  matched_iff check_639bd327ba7c_24 e
example : tests check_639bd327ba7c_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第五条（节选）　广播、电视、报刊、网络等新闻媒体，应当开展禁止焚烧、抛撒丧葬祭奠物品的宣传和舆论监督。
同一记录办理事项核对
-/
def check_c6e3c9b6baa3_5 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体，应当", false, .actCarryOut, "禁止焚烧、抛撒丧葬祭奠物品的宣传和舆论监督"⟩
theorem rule_c6e3c9b6baa3_5 (e : Evidence) :
    review check_c6e3c9b6baa3_5 e = .matched ↔ backed check_c6e3c9b6baa3_5 e :=
  matched_iff check_c6e3c9b6baa3_5 e
example : tests check_c6e3c9b6baa3_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第六条（节选）　市、区（市）人民政府应当组织有关部门加强种质资源保护，
同一记录办理事项核对
-/
def check_1136f1144e33_6 : Rule :=
  ⟨"市、区（市）人民政府应当", false, .actOrganize, "有关部门加强种质资源保护"⟩
theorem rule_1136f1144e33_6 (e : Evidence) :
    review check_1136f1144e33_6 e = .matched ↔ backed check_1136f1144e33_6 e :=
  matched_iff check_1136f1144e33_6 e
example : tests check_1136f1144e33_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第九条（节选）　任何组织和个人都应当遵守经依法批准并公布的城乡规划，
同一记录办理事项核对
-/
def check_c24146af72c0_9 : Rule :=
  ⟨"任何组织和个人都应当", false, .actObserve, "经依法批准并公布的城乡规划"⟩
theorem rule_c24146af72c0_9 (e : Evidence) :
    review check_c24146af72c0_9 e = .matched ↔ backed check_c24146af72c0_9 e :=
  matched_iff check_c24146af72c0_9 e
example : tests check_c24146af72c0_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十二条（节选）　物业服务人应当建立物业服务区域建设施工、装修改造等事项登记制度，
同一记录办理事项核对
-/
def check_c24146af72c0_12 : Rule :=
  ⟨"物业服务人应当", false, .actBuild, "物业服务区域建设施工、装修改造等事项登记制度"⟩
theorem rule_c24146af72c0_12 (e : Evidence) :
    review check_c24146af72c0_12 e = .matched ↔ backed check_c24146af72c0_12 e :=
  matched_iff check_c24146af72c0_12 e
example : tests check_c24146af72c0_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第五条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_17611a428358_5 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利的时候，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_17611a428358_5 (e : Evidence) :
    review check_17611a428358_5 e = .matched ↔ backed check_17611a428358_5 e :=
  matched_iff check_17611a428358_5 e
example : tests check_17611a428358_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
