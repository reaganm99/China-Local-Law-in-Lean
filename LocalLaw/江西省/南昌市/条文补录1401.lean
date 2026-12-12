import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四条（节选）　农贸市场经营活动应当遵循自愿公平、诚实信用、守法经营、文明经营的原则。
并列原则核对
-/
def check_738bdd90df0a_4 : Rule := ⟨.principles, "农贸市场经营活动", "遵循", "自愿公平", ["诚实信用", "守法经营", "文明经营"]⟩
theorem rule_738bdd90df0a_4 (e : Evidence) :
    review check_738bdd90df0a_4 e = .unmet ↔ gap check_738bdd90df0a_4 e :=
  gap_iff check_738bdd90df0a_4 e
example : tests check_738bdd90df0a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第八条（节选）　公园建设应当符合公园建设发展规划，
规划方案核对
-/
def check_448c2ac7e967_8 : Rule := ⟨.planning, "公园建设", "符合", "公园建设发展规划", []⟩
theorem rule_448c2ac7e967_8 (e : Evidence) :
    review check_448c2ac7e967_8 e = .unmet ↔ gap check_448c2ac7e967_8 e :=
  gap_iff check_448c2ac7e967_8 e
example : tests check_448c2ac7e967_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第九条（节选）　新建、扩建公园，绿化用地比例应当符合国家有关规定。
规定要求核对
-/
def check_448c2ac7e967_9 : Rule := ⟨.provisions, "新建、扩建公园，绿化用地比例", "符合", "国家有关规定", []⟩
theorem rule_448c2ac7e967_9 (e : Evidence) :
    review check_448c2ac7e967_9 e = .unmet ↔ gap check_448c2ac7e967_9 e :=
  gap_iff check_448c2ac7e967_9 e
example : tests check_448c2ac7e967_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第十二条（节选）　军山湖保护范围内新建、改建、扩建建设项目，应当符合军山湖保护利用规划，
规划方案核对
-/
def check_ec0337586ab5_12 : Rule := ⟨.planning, "军山湖保护范围内新建、改建、扩建建设项目，", "符合", "军山湖保护利用规划", []⟩
theorem rule_ec0337586ab5_12 (e : Evidence) :
    review check_ec0337586ab5_12 e = .unmet ↔ gap check_ec0337586ab5_12 e :=
  gap_iff check_ec0337586ab5_12 e
example : tests check_ec0337586ab5_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三条（节选）　历史文化名城的保护应当遵循科学规划、分类管理、严格保护、合理利用的原则，
并列原则核对
-/
def check_1b54e1fab548_3 : Rule := ⟨.principles, "历史文化名城的保护", "遵循", "科学规划", ["分类管理", "严格保护", "合理利用"]⟩
theorem rule_1b54e1fab548_3 (e : Evidence) :
    review check_1b54e1fab548_3 e = .unmet ↔ gap check_1b54e1fab548_3 e :=
  gap_iff check_1b54e1fab548_3 e
example : tests check_1b54e1fab548_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十六条（节选）　历史文化名镇、名村因保护需要在保护范围内另行择地新建村民居住区的，其新村建设规划方案应当符合保护规划的要求。
规划方案核对
-/
def check_1b54e1fab548_36 : Rule := ⟨.planning, "历史文化名镇、名村因保护需要在保护范围内另行择地新建村民居住区的，其新村建设规划方案", "符合", "保护规划的要求", []⟩
theorem rule_1b54e1fab548_36 (e : Evidence) :
    review check_1b54e1fab548_36 e = .unmet ↔ gap check_1b54e1fab548_36 e :=
  gap_iff check_1b54e1fab548_36 e
example : tests check_1b54e1fab548_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二条（节选）　本市行政区域内城乡规划的制定、修改、实施和监督检查以及规划区内的建设活动，应当遵守《中华人民共和国城乡规划法》《江西省城乡规划条例》和本规定。
规定要求核对
-/
def check_452da1ed019b_2 : Rule := ⟨.provisions, "本市行政区域内城乡规划的制定、修改、实施和监督检查以及规划区内的建设活动，", "遵守", "《中华人民共和国城乡规划法》《江西省城乡规划条例》和本规定", []⟩
theorem rule_452da1ed019b_2 (e : Evidence) :
    review check_452da1ed019b_2 e = .unmet ↔ gap check_452da1ed019b_2 e :=
  gap_iff check_452da1ed019b_2 e
example : tests check_452da1ed019b_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则；
并列原则核对
-/
def check_452da1ed019b_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_452da1ed019b_3 (e : Evidence) :
    review check_452da1ed019b_3 e = .unmet ↔ gap check_452da1ed019b_3 e :=
  gap_iff check_452da1ed019b_3 e
example : tests check_452da1ed019b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第八条（节选）　各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_452da1ed019b_8 : Rule := ⟨.planning, "各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_452da1ed019b_8 (e : Evidence) :
    review check_452da1ed019b_8 e = .unmet ↔ gap check_452da1ed019b_8 e :=
  gap_iff check_452da1ed019b_8 e
example : tests check_452da1ed019b_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四条（节选）　城市供水和节约用水管理工作应当遵循统一规划、统一建设、科学管理、保障供水、厉行节约、确保安全的原则。
并列原则核对
-/
def check_76fc65901529_4 : Rule := ⟨.principles, "城市供水和节约用水管理工作", "遵循", "统一规划", ["统一建设", "科学管理", "保障供水", "厉行节约", "确保安全"]⟩
theorem rule_76fc65901529_4 (e : Evidence) :
    review check_76fc65901529_4 e = .unmet ↔ gap check_76fc65901529_4 e :=
  gap_iff check_76fc65901529_4 e
example : tests check_76fc65901529_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十条（节选）　城市供水项目的设计、施工，应当符合国家有关技术标准和规范，
规定要求核对
-/
def check_76fc65901529_10 : Rule := ⟨.provisions, "城市供水项目的设计、施工，", "符合", "国家有关技术标准和规范", []⟩
theorem rule_76fc65901529_10 (e : Evidence) :
    review check_76fc65901529_10 e = .unmet ↔ gap check_76fc65901529_10 e :=
  gap_iff check_76fc65901529_10 e
example : tests check_76fc65901529_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第三条（节选）　地下管线的规划设计、建设、运行、档案信息等管理活动应当遵循规划引领、统筹建设、综合协调、数字赋能、信息共享、安全运行的原则。
并列原则核对
-/
def check_34d68d0bc6cb_3 : Rule := ⟨.principles, "地下管线的规划设计、建设、运行、档案信息等管理活动", "遵循", "规划引领", ["统筹建设", "综合协调", "数字赋能", "信息共享", "安全运行"]⟩
theorem rule_34d68d0bc6cb_3 (e : Evidence) :
    review check_34d68d0bc6cb_3 e = .unmet ↔ gap check_34d68d0bc6cb_3 e :=
  gap_iff check_34d68d0bc6cb_3 e
example : tests check_34d68d0bc6cb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十九条（节选）　申请利用地下管线相关信息数据和档案资料，应当遵守有关保密法律、法规的规定，
规定要求核对
-/
def check_34d68d0bc6cb_49 : Rule := ⟨.provisions, "申请利用地下管线相关信息数据和档案资料，", "遵守", "有关保密法律、法规的规定", []⟩
theorem rule_34d68d0bc6cb_49 (e : Evidence) :
    review check_34d68d0bc6cb_49 e = .unmet ↔ gap check_34d68d0bc6cb_49 e :=
  gap_iff check_34d68d0bc6cb_49 e
example : tests check_34d68d0bc6cb_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第九条（节选）　建筑物、构筑物和其他设施应当符合国家、本省和本市规定的城市容貌标准。
标准规范核对
-/
def check_839286ba6fc9_9 : Rule := ⟨.technical, "建筑物、构筑物和其他设施", "符合", "国家、本省和本市规定的城市容貌标准", []⟩
theorem rule_839286ba6fc9_9 (e : Evidence) :
    review check_839286ba6fc9_9 e = .unmet ↔ gap check_839286ba6fc9_9 e :=
  gap_iff check_839286ba6fc9_9 e
example : tests check_839286ba6fc9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三十条（节选）　环境卫生设施应当符合国家、本省和本市规定的城市环境卫生设施设置标准。
标准规范核对
-/
def check_839286ba6fc9_30 : Rule := ⟨.technical, "环境卫生设施", "符合", "国家、本省和本市规定的城市环境卫生设施设置标准", []⟩
theorem rule_839286ba6fc9_30 (e : Evidence) :
    review check_839286ba6fc9_30 e = .unmet ↔ gap check_839286ba6fc9_30 e :=
  gap_iff check_839286ba6fc9_30 e
example : tests check_839286ba6fc9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第四条（节选）　房屋租赁，应当遵循自愿、公平、互利、信用的原则，
并列原则核对
-/
def check_b73e223be60e_4 : Rule := ⟨.principles, "房屋租赁，", "遵循", "自愿", ["公平", "互利", "信用"]⟩
theorem rule_b73e223be60e_4 (e : Evidence) :
    review check_b73e223be60e_4 e = .unmet ↔ gap check_b73e223be60e_4 e :=
  gap_iff check_b73e223be60e_4 e
example : tests check_b73e223be60e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十条（节选）　单位和个人应当遵守城市管理法律、法规、规章，
规定要求核对
-/
def check_9618c25b6bd6_20 : Rule := ⟨.provisions, "单位和个人", "遵守", "城市管理法律、法规、规章", []⟩
theorem rule_9618c25b6bd6_20 (e : Evidence) :
    review check_9618c25b6bd6_20 e = .unmet ↔ gap check_9618c25b6bd6_20 e :=
  gap_iff check_9618c25b6bd6_20 e
example : tests check_9618c25b6bd6_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十六条（节选）　设置门店招牌应当符合城市容貌标准和有关技术规范。
标准规范核对
-/
def check_9618c25b6bd6_26 : Rule := ⟨.technical, "设置门店招牌", "符合", "城市容貌标准和有关技术规范", []⟩
theorem rule_9618c25b6bd6_26 (e : Evidence) :
    review check_9618c25b6bd6_26 e = .unmet ↔ gap check_9618c25b6bd6_26 e :=
  gap_iff check_9618c25b6bd6_26 e
example : tests check_9618c25b6bd6_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十五条（节选）　公共汽车、电车以及其他固定线路的客运车辆站点的设置应当符合国家有关城市道路技术规范。
标准规范核对
-/
def check_40c423ded152_35 : Rule := ⟨.technical, "公共汽车、电车以及其他固定线路的客运车辆站点的设置", "符合", "国家有关城市道路技术规范", []⟩
theorem rule_40c423ded152_35 (e : Evidence) :
    review check_40c423ded152_35 e = .unmet ↔ gap check_40c423ded152_35 e :=
  gap_iff check_40c423ded152_35 e
example : tests check_40c423ded152_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第二条（节选）　在本市行政区域内举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》《江西省实施〈中华人民共和国集会游行示威法〉办法》和本规定。
规定要求核对
-/
def check_372f3d8903c5_2 : Rule := ⟨.provisions, "在本市行政区域内举行集会、游行、示威，", "遵守", "《中华人民共和国集会游行示威法》《江西省实施〈中华人民共和国集会游行示威法〉办法》和本规定", []⟩
theorem rule_372f3d8903c5_2 (e : Evidence) :
    review check_372f3d8903c5_2 e = .unmet ↔ gap check_372f3d8903c5_2 e :=
  gap_iff check_372f3d8903c5_2 e
example : tests check_372f3d8903c5_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十八条（节选）　新建、改建、扩建住宅区应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_4883b5fc2504_18 : Rule := ⟨.technical, "新建、改建、扩建住宅区", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_4883b5fc2504_18 (e : Evidence) :
    review check_4883b5fc2504_18 e = .unmet ↔ gap check_4883b5fc2504_18 e :=
  gap_iff check_4883b5fc2504_18 e
example : tests check_4883b5fc2504_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第六条（节选）　工业园区环境保护管理应当遵循科学规划、合理布局、总量控制、集中治理、统一监管的原则。
并列原则核对
-/
def check_6c695ef1562d_6 : Rule := ⟨.principles, "工业园区环境保护管理", "遵循", "科学规划", ["合理布局", "总量控制", "集中治理", "统一监管"]⟩
theorem rule_6c695ef1562d_6 (e : Evidence) :
    review check_6c695ef1562d_6 e = .unmet ↔ gap check_6c695ef1562d_6 e :=
  gap_iff check_6c695ef1562d_6 e
example : tests check_6c695ef1562d_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第三条（节选）　建筑市场活动应当遵循统一开放、诚信守法、有序竞争的原则。
并列原则核对
-/
def check_dd59a274bea0_3 : Rule := ⟨.principles, "建筑市场活动", "遵循", "统一开放", ["诚信守法", "有序竞争"]⟩
theorem rule_dd59a274bea0_3 (e : Evidence) :
    review check_dd59a274bea0_3 e = .unmet ↔ gap check_dd59a274bea0_3 e :=
  gap_iff check_dd59a274bea0_3 e
example : tests check_dd59a274bea0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十二条（节选）　散装水泥、预拌混凝土和预拌砂浆生产、运输和使用以及现场搅拌混凝土和砂浆，应当符合环境保护和市容卫生管理规定。
规定要求核对
-/
def check_1f655f44a267_12 : Rule := ⟨.provisions, "散装水泥、预拌混凝土和预拌砂浆生产、运输和使用以及现场搅拌混凝土和砂浆，", "符合", "环境保护和市容卫生管理规定", []⟩
theorem rule_1f655f44a267_12 (e : Evidence) :
    review check_1f655f44a267_12 e = .unmet ↔ gap check_1f655f44a267_12 e :=
  gap_iff check_1f655f44a267_12 e
example : tests check_1f655f44a267_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十一条（节选）　消火栓的建设、维修应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_41fd782ea5b0_11 : Rule := ⟨.provisions, "消火栓的建设、维修", "符合", "消防技术标准和管理规定", []⟩
theorem rule_41fd782ea5b0_11 (e : Evidence) :
    review check_41fd782ea5b0_11 e = .unmet ↔ gap check_41fd782ea5b0_11 e :=
  gap_iff check_41fd782ea5b0_11 e
example : tests check_41fd782ea5b0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十八条（节选）　新建农村居民自建房屋应当符合消防技术标准，
标准规范核对
-/
def check_41fd782ea5b0_18 : Rule := ⟨.technical, "新建农村居民自建房屋", "符合", "消防技术标准", []⟩
theorem rule_41fd782ea5b0_18 (e : Evidence) :
    review check_41fd782ea5b0_18 e = .unmet ↔ gap check_41fd782ea5b0_18 e :=
  gap_iff check_41fd782ea5b0_18 e
example : tests check_41fd782ea5b0_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十四条（节选）　燃气线路的设计、敷设，应当符合国家消防安全技术规定和燃气发展规划。
规划方案核对
-/
def check_41fd782ea5b0_24 : Rule := ⟨.planning, "燃气线路的设计、敷设，", "符合", "国家消防安全技术规定和燃气发展规划", []⟩
theorem rule_41fd782ea5b0_24 (e : Evidence) :
    review check_41fd782ea5b0_24 e = .unmet ↔ gap check_41fd782ea5b0_24 e :=
  gap_iff check_41fd782ea5b0_24 e
example : tests check_41fd782ea5b0_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第五条（节选）　燃气工作应当遵循安全第一、统一规划、配套建设、保障供应、节约用气、规范服务的原则。
并列原则核对
-/
def check_dfc427545f59_5 : Rule := ⟨.principles, "燃气工作", "遵循", "安全第一", ["统一规划", "配套建设", "保障供应", "节约用气", "规范服务"]⟩
theorem rule_dfc427545f59_5 (e : Evidence) :
    review check_dfc427545f59_5 e = .unmet ↔ gap check_dfc427545f59_5 e :=
  gap_iff check_dfc427545f59_5 e
example : tests check_dfc427545f59_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三条（节选）　电动自行车管理应当遵循科学规划、保障安全、源头管理、协同共治、方便群众的原则。
并列原则核对
-/
def check_fc47150c1b83_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "科学规划", ["保障安全", "源头管理", "协同共治", "方便群众"]⟩
theorem rule_fc47150c1b83_3 (e : Evidence) :
    review check_fc47150c1b83_3 e = .unmet ↔ gap check_fc47150c1b83_3 e :=
  gap_iff check_fc47150c1b83_3 e
example : tests check_fc47150c1b83_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十二条（节选）　电动自行车停放场所、充电场所应当符合相关消防安全技术标准，
标准规范核对
-/
def check_fc47150c1b83_32 : Rule := ⟨.technical, "电动自行车停放场所、充电场所", "符合", "相关消防安全技术标准", []⟩
theorem rule_fc47150c1b83_32 (e : Evidence) :
    review check_fc47150c1b83_32 e = .unmet ↔ gap check_fc47150c1b83_32 e :=
  gap_iff check_fc47150c1b83_32 e
example : tests check_fc47150c1b83_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第十八条（节选）　既有住宅加装电梯应当遵循政府引导、业主自愿、保障安全的原则。
并列原则核对
-/
def check_0b990ed5de5e_18 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "政府引导", ["业主自愿", "保障安全"]⟩
theorem rule_0b990ed5de5e_18 (e : Evidence) :
    review check_0b990ed5de5e_18 e = .unmet ↔ gap check_0b990ed5de5e_18 e :=
  gap_iff check_0b990ed5de5e_18 e
example : tests check_0b990ed5de5e_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三条（节选）　轨道交通应当遵循统一规划、安全运营、规范服务的原则。
并列原则核对
-/
def check_28c96519ed73_3 : Rule := ⟨.principles, "轨道交通", "遵循", "统一规划", ["安全运营", "规范服务"]⟩
theorem rule_28c96519ed73_3 (e : Evidence) :
    review check_28c96519ed73_3 e = .unmet ↔ gap check_28c96519ed73_3 e :=
  gap_iff check_28c96519ed73_3 e
example : tests check_28c96519ed73_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十七条（节选）　轨道交通工程建设项目的勘察、设计、施工、监理等活动应当符合有关法律、法规和技术标准的规定。
规定要求核对
-/
def check_28c96519ed73_17 : Rule := ⟨.provisions, "轨道交通工程建设项目的勘察、设计、施工、监理等活动", "符合", "有关法律、法规和技术标准的规定", []⟩
theorem rule_28c96519ed73_17 (e : Evidence) :
    review check_28c96519ed73_17 e = .unmet ↔ gap check_28c96519ed73_17 e :=
  gap_iff check_28c96519ed73_17 e
example : tests check_28c96519ed73_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第二十五条（节选）　利用地下水作为饮用水水源的，应当遵守法律、法规有关地下水资源保护和开采的规定，
规定要求核对
-/
def check_acf80030145a_25 : Rule := ⟨.provisions, "利用地下水作为饮用水水源的，", "遵守", "法律、法规有关地下水资源保护和开采的规定", []⟩
theorem rule_acf80030145a_25 (e : Evidence) :
    review check_acf80030145a_25 e = .unmet ↔ gap check_acf80030145a_25 e :=
  gap_iff check_acf80030145a_25 e
example : tests check_acf80030145a_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十一条（节选）　高新区内的各类管线建设，必须符合南昌市城市总体规划、高新区规划和专项规划，
规划方案核对
-/
def check_047e107cf487_51 : Rule := ⟨.planning, "高新区内的各类管线建设，", "符合", "南昌市城市总体规划、高新区规划和专项规划", []⟩
theorem rule_047e107cf487_51 (e : Evidence) :
    review check_047e107cf487_51 e = .unmet ↔ gap check_047e107cf487_51 e :=
  gap_iff check_047e107cf487_51 e
example : tests check_047e107cf487_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
