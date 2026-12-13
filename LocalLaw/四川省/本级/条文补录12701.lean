import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五十二条（节选）　本实施办法所称的公路是指四川省行政区域内的高速公路、国道、省道、县道、乡道、村道，包括公路桥梁、公路隧道和公路渡口。
本法规术语与完整定义的双向比对
-/
def check_2767d51d3de0_52 : Rule :=
  ⟨"公路", "四川省行政区域内的高速公路、国道、省道、县道、乡道、村道，包括公路桥梁、公路隧道和公路渡口"⟩
theorem rule_2767d51d3de0_52 (e : Review) :
    assess check_2767d51d3de0_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2767d51d3de0_52.term = .yes ∧
      ((e.description check_2767d51d3de0_52.meaning = .yes ∧ e.usage check_2767d51d3de0_52.term = .no) ∨
       (e.description check_2767d51d3de0_52.meaning = .no ∧ e.usage check_2767d51d3de0_52.term = .yes)) :=
  conflict_iff check_2767d51d3de0_52 e
example : tests check_2767d51d3de0_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第五十一条（节选）　本实施办法所称的重度残疾人，是指持有《中华人民共和国残疾人证》的一级、二级残疾人。
本法规术语与完整定义的双向比对
-/
def check_37f5db8a9828_51 : Rule :=
  ⟨"重度残疾人", "持有《中华人民共和国残疾人证》的一级、二级残疾人"⟩
theorem rule_37f5db8a9828_51 (e : Review) :
    assess check_37f5db8a9828_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_37f5db8a9828_51.term = .yes ∧
      ((e.description check_37f5db8a9828_51.meaning = .yes ∧ e.usage check_37f5db8a9828_51.term = .no) ∨
       (e.description check_37f5db8a9828_51.meaning = .no ∧ e.usage check_37f5db8a9828_51.term = .yes)) :=
  conflict_iff check_37f5db8a9828_51 e
example : tests check_37f5db8a9828_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第四十条（节选）　本实施办法所称水土保持设施是指具有预防和治理水土流失功能的各类建筑物、构筑物和人工植被的总称，包括梯田梯土、蓄排水设施、拦挡设施、护坡护堤、人工林地草地、湿地和绿地等。
本法规术语与完整定义的双向比对
-/
def check_6442fbee8fb4_40 : Rule :=
  ⟨"水土保持设施", "具有预防和治理水土流失功能的各类建筑物、构筑物和人工植被的总称，包括梯田梯土、蓄排水设施、拦挡设施、护坡护堤、人工林地草地、湿地和绿地等"⟩
theorem rule_6442fbee8fb4_40 (e : Review) :
    assess check_6442fbee8fb4_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6442fbee8fb4_40.term = .yes ∧
      ((e.description check_6442fbee8fb4_40.meaning = .yes ∧ e.usage check_6442fbee8fb4_40.term = .no) ∨
       (e.description check_6442fbee8fb4_40.meaning = .no ∧ e.usage check_6442fbee8fb4_40.term = .yes)) :=
  conflict_iff check_6442fbee8fb4_40 e
example : tests check_6442fbee8fb4_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十七条（节选）　本实施办法所称的车辆管理人，是指接受车辆所有人的委托，依照法定或者约定，对车辆进行管理运作的自然人、法人和其他组织。
本法规术语与完整定义的双向比对
-/
def check_89eb25c392be_77 : Rule :=
  ⟨"车辆管理人", "接受车辆所有人的委托，依照法定或者约定，对车辆进行管理运作的自然人、法人和其他组织"⟩
theorem rule_89eb25c392be_77 (e : Review) :
    assess check_89eb25c392be_77 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_89eb25c392be_77.term = .yes ∧
      ((e.description check_89eb25c392be_77.meaning = .yes ∧ e.usage check_89eb25c392be_77.term = .no) ∨
       (e.description check_89eb25c392be_77.meaning = .no ∧ e.usage check_89eb25c392be_77.term = .yes)) :=
  conflict_iff check_89eb25c392be_77 e
example : tests check_89eb25c392be_77 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第四十七条（节选）　本条例所称传统建筑，是指使用传统材料、具有传统形制、运用传统工艺建造，建成年代较早，具有一定历史、文化、科学、艺术、社会等价值，能够反映特定时期传统风貌、民族和地方特色，未公布为不可移动文物或者历史建筑的建（构）筑物。
本法规术语与完整定义的双向比对
-/
def check_2faf9ab3acd2_47 : Rule :=
  ⟨"传统建筑", "使用传统材料、具有传统形制、运用传统工艺建造，建成年代较早，具有一定历史、文化、科学、艺术、社会等价值，能够反映特定时期传统风貌、民族和地方特色，未公布为不可移动文物或者历史建筑的建（构）筑物"⟩
theorem rule_2faf9ab3acd2_47 (e : Review) :
    assess check_2faf9ab3acd2_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2faf9ab3acd2_47.term = .yes ∧
      ((e.description check_2faf9ab3acd2_47.meaning = .yes ∧ e.usage check_2faf9ab3acd2_47.term = .no) ∨
       (e.description check_2faf9ab3acd2_47.meaning = .no ∧ e.usage check_2faf9ab3acd2_47.term = .yes)) :=
  conflict_iff check_2faf9ab3acd2_47 e
example : tests check_2faf9ab3acd2_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十六条（节选）　本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化体育产品、文化体育活动以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_82476df2b9e5_66 : Rule :=
  ⟨"公共文化服务", "由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化体育产品、文化体育活动以及其他相关服务"⟩
theorem rule_82476df2b9e5_66 (e : Review) :
    assess check_82476df2b9e5_66 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_82476df2b9e5_66.term = .yes ∧
      ((e.description check_82476df2b9e5_66.meaning = .yes ∧ e.usage check_82476df2b9e5_66.term = .no) ∨
       (e.description check_82476df2b9e5_66.meaning = .no ∧ e.usage check_82476df2b9e5_66.term = .yes)) :=
  conflict_iff check_82476df2b9e5_66 e
example : tests check_82476df2b9e5_66 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十六条（节选）　本条例所称房屋是指国有土地上征收范围内的房屋建筑及构筑物。
本法规术语与完整定义的双向比对
-/
def check_22082081f069_56 : Rule :=
  ⟨"房屋", "国有土地上征收范围内的房屋建筑及构筑物"⟩
theorem rule_22082081f069_56 (e : Review) :
    assess check_22082081f069_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_22082081f069_56.term = .yes ∧
      ((e.description check_22082081f069_56.meaning = .yes ∧ e.usage check_22082081f069_56.term = .no) ∨
       (e.description check_22082081f069_56.meaning = .no ∧ e.usage check_22082081f069_56.term = .yes)) :=
  conflict_iff check_22082081f069_56 e
example : tests check_22082081f069_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第三条（节选）　本条例所称地方金融组织，是指国家授权地方人民政府及其有关部门监督管理的小额贷款公司、融资担保公司、区域性股权市场、典当行、融资租赁公司、商业保理公司、地方资产管理公司、开展信用互助的农民专业合作社、从事权益类或者大宗商品类交易的交易场所（以下统称交易场所）等。
本法规术语与完整定义的双向比对
-/
def check_11fdf6b33132_3 : Rule :=
  ⟨"地方金融组织", "国家授权地方人民政府及其有关部门监督管理的小额贷款公司、融资担保公司、区域性股权市场、典当行、融资租赁公司、商业保理公司、地方资产管理公司、开展信用互助的农民专业合作社、从事权益类或者大宗商品类交易的交易场所（以下统称交易场所）等"⟩
theorem rule_11fdf6b33132_3 (e : Review) :
    assess check_11fdf6b33132_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_11fdf6b33132_3.term = .yes ∧
      ((e.description check_11fdf6b33132_3.meaning = .yes ∧ e.usage check_11fdf6b33132_3.term = .no) ∨
       (e.description check_11fdf6b33132_3.meaning = .no ∧ e.usage check_11fdf6b33132_3.term = .yes)) :=
  conflict_iff check_11fdf6b33132_3 e
example : tests check_11fdf6b33132_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三条（节选）　本条例所称建筑活动，是指新建、扩建、改建的建设工作（包括土木建筑工程，线路、管道和设备安装工程，建筑装饰装修工程等）的勘察、设计、施工、工程发包、工程承包、中介服务以及建筑构配件、商品混凝土生产等相关行为。
本法规术语与完整定义的双向比对
-/
def check_c7d575a98049_3 : Rule :=
  ⟨"建筑活动", "新建、扩建、改建的建设工作（包括土木建筑工程，线路、管道和设备安装工程，建筑装饰装修工程等）的勘察、设计、施工、工程发包、工程承包、中介服务以及建筑构配件、商品混凝土生产等相关行为"⟩
theorem rule_c7d575a98049_3 (e : Review) :
    assess check_c7d575a98049_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7d575a98049_3.term = .yes ∧
      ((e.description check_c7d575a98049_3.meaning = .yes ∧ e.usage check_c7d575a98049_3.term = .no) ∨
       (e.description check_c7d575a98049_3.meaning = .no ∧ e.usage check_c7d575a98049_3.term = .yes)) :=
  conflict_iff check_c7d575a98049_3 e
example : tests check_c7d575a98049_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第三条（节选）　本条例所称政务服务是指四川省县级以上地方人民政府及其部门、机构、法律法规授权的组织（以下统称政务服务部门），在政务服务中心为公民、法人和其他组织（以下统称申请人）依法受理和办理行政许可、非行政许可审批和公共服务等行政管理事项的活动。
本法规术语与完整定义的双向比对
-/
def check_30b9508c6962_3 : Rule :=
  ⟨"政务服务", "四川省县级以上地方人民政府及其部门、机构、法律法规授权的组织（以下统称政务服务部门），在政务服务中心为公民、法人和其他组织（以下统称申请人）依法受理和办理行政许可、非行政许可审批和公共服务等行政管理事项的活动"⟩
theorem rule_30b9508c6962_3 (e : Review) :
    assess check_30b9508c6962_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_30b9508c6962_3.term = .yes ∧
      ((e.description check_30b9508c6962_3.meaning = .yes ∧ e.usage check_30b9508c6962_3.term = .no) ∨
       (e.description check_30b9508c6962_3.meaning = .no ∧ e.usage check_30b9508c6962_3.term = .yes)) :=
  conflict_iff check_30b9508c6962_3 e
example : tests check_30b9508c6962_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第一百零六条（节选）　本条例所称学校，是指普通中小学、特殊教育学校、中等职业学校、专门学校。
本法规术语与完整定义的双向比对
-/
def check_fc14fff78fca_106 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校、专门学校"⟩
theorem rule_fc14fff78fca_106 (e : Review) :
    assess check_fc14fff78fca_106 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fc14fff78fca_106.term = .yes ∧
      ((e.description check_fc14fff78fca_106.meaning = .yes ∧ e.usage check_fc14fff78fca_106.term = .no) ∨
       (e.description check_fc14fff78fca_106.meaning = .no ∧ e.usage check_fc14fff78fca_106.term = .yes)) :=
  conflict_iff check_fc14fff78fca_106 e
example : tests check_fc14fff78fca_106 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第五十九条（节选）　本条例所称水利工程，是指水库、引水输水渠（河）系、闸坝、泵站、堤防、山坪塘、石河堰、蓄水池、井、水窖、供水工程、农村水电站及各类配套设施设备等。
本法规术语与完整定义的双向比对
-/
def check_1ef748246169_59 : Rule :=
  ⟨"水利工程", "水库、引水输水渠（河）系、闸坝、泵站、堤防、山坪塘、石河堰、蓄水池、井、水窖、供水工程、农村水电站及各类配套设施设备等"⟩
theorem rule_1ef748246169_59 (e : Review) :
    assess check_1ef748246169_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1ef748246169_59.term = .yes ∧
      ((e.description check_1ef748246169_59.meaning = .yes ∧ e.usage check_1ef748246169_59.term = .no) ∨
       (e.description check_1ef748246169_59.meaning = .no ∧ e.usage check_1ef748246169_59.term = .yes)) :=
  conflict_iff check_1ef748246169_59 e
example : tests check_1ef748246169_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第四十二条（节选）　本条例所称河道采砂，是指在河道、湖泊、水库、人工水道、行洪区、蓄滞洪区等管理范围内开采砂、石等行为。
本法规术语与完整定义的双向比对
-/
def check_eed328498255_42 : Rule :=
  ⟨"河道采砂", "在河道、湖泊、水库、人工水道、行洪区、蓄滞洪区等管理范围内开采砂、石等行为"⟩
theorem rule_eed328498255_42 (e : Review) :
    assess check_eed328498255_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eed328498255_42.term = .yes ∧
      ((e.description check_eed328498255_42.meaning = .yes ∧ e.usage check_eed328498255_42.term = .no) ∨
       (e.description check_eed328498255_42.meaning = .no ∧ e.usage check_eed328498255_42.term = .yes)) :=
  conflict_iff check_eed328498255_42 e
example : tests check_eed328498255_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第二十条（节选）　本条例所称社会信用信息，是指可用于识别、分析、判断信用主体社会信用状况的客观数据和资料，包括公共信用信息和非公共信用信息。
本法规术语与完整定义的双向比对
-/
def check_cce8bf4aba01_20 : Rule :=
  ⟨"社会信用信息", "可用于识别、分析、判断信用主体社会信用状况的客观数据和资料，包括公共信用信息和非公共信用信息"⟩
theorem rule_cce8bf4aba01_20 (e : Review) :
    assess check_cce8bf4aba01_20 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cce8bf4aba01_20.term = .yes ∧
      ((e.description check_cce8bf4aba01_20.meaning = .yes ∧ e.usage check_cce8bf4aba01_20.term = .no) ∨
       (e.description check_cce8bf4aba01_20.meaning = .no ∧ e.usage check_cce8bf4aba01_20.term = .yes)) :=
  conflict_iff check_cce8bf4aba01_20 e
example : tests check_cce8bf4aba01_20 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二条（节选）　本条例所称都江堰水利工程，是指渠首枢纽（含岷江关口至青城桥河段，下同）以及各级引水、输水、蓄水、提水等工程和各类配套设施。
本法规术语与完整定义的双向比对
-/
def check_5cd03b01ac95_2 : Rule :=
  ⟨"都江堰水利工程", "渠首枢纽（含岷江关口至青城桥河段，下同）以及各级引水、输水、蓄水、提水等工程和各类配套设施"⟩
theorem rule_5cd03b01ac95_2 (e : Review) :
    assess check_5cd03b01ac95_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5cd03b01ac95_2.term = .yes ∧
      ((e.description check_5cd03b01ac95_2.meaning = .yes ∧ e.usage check_5cd03b01ac95_2.term = .no) ∨
       (e.description check_5cd03b01ac95_2.meaning = .no ∧ e.usage check_5cd03b01ac95_2.term = .yes)) :=
  conflict_iff check_5cd03b01ac95_2 e
example : tests check_5cd03b01ac95_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十三条（节选）　本条例所称的四川省长江流域，是指四川省境内除红原、阿坝、若尔盖县部分区域属于黄河流域以外的区域。
本法规术语与完整定义的双向比对
-/
def check_7a3dcbde77b3_33 : Rule :=
  ⟨"四川省长江流域", "四川省境内除红原、阿坝、若尔盖县部分区域属于黄河流域以外的区域"⟩
theorem rule_7a3dcbde77b3_33 (e : Review) :
    assess check_7a3dcbde77b3_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7a3dcbde77b3_33.term = .yes ∧
      ((e.description check_7a3dcbde77b3_33.meaning = .yes ∧ e.usage check_7a3dcbde77b3_33.term = .no) ∨
       (e.description check_7a3dcbde77b3_33.meaning = .no ∧ e.usage check_7a3dcbde77b3_33.term = .yes)) :=
  conflict_iff check_7a3dcbde77b3_33 e
example : tests check_7a3dcbde77b3_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十四条（节选）　本条例所称有关部门和有关机关，是指国土、林业、水利、电力、农牧、地矿、交通、城建、环境保护等行政主管部门。
本法规术语与完整定义的双向比对
-/
def check_7a3dcbde77b3_34 : Rule :=
  ⟨"有关部门和有关机关", "国土、林业、水利、电力、农牧、地矿、交通、城建、环境保护等行政主管部门"⟩
theorem rule_7a3dcbde77b3_34 (e : Review) :
    assess check_7a3dcbde77b3_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7a3dcbde77b3_34.term = .yes ∧
      ((e.description check_7a3dcbde77b3_34.meaning = .yes ∧ e.usage check_7a3dcbde77b3_34.term = .no) ∨
       (e.description check_7a3dcbde77b3_34.meaning = .no ∧ e.usage check_7a3dcbde77b3_34.term = .yes)) :=
  conflict_iff check_7a3dcbde77b3_34 e
example : tests check_7a3dcbde77b3_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
