import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二十六条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_4c3f3d7c25e8_26 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_4c3f3d7c25e8_26 (xs : List Entry) :
    review check_4c3f3d7c25e8_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c3f3d7c25e8_26 x :=
  witness _ _
example : tests check_4c3f3d7c25e8_26 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十条（节选）　县级以上地方各级人民政府应当推动建筑垃圾综合利用产品应用。
县级以上职责
-/
def check_4c3f3d7c25e8_30 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "推动建筑垃圾综合利用产品应用", false⟩
theorem rule_4c3f3d7c25e8_30 (xs : List Entry) :
    review check_4c3f3d7c25e8_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c3f3d7c25e8_30 x :=
  witness _ _
example : tests check_4c3f3d7c25e8_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第四条（节选）　任何单位和个人不得非法干涉招标投标活动。
普遍禁止
-/
def check_14484e8f536d_4 : Rule := ⟨.publicActors, "任何单位和个人", "非法干涉招标投标活动", true⟩
theorem rule_14484e8f536d_4 (xs : List Entry) :
    review check_14484e8f536d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14484e8f536d_4 x :=
  witness _ _
example : tests check_14484e8f536d_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四十五条（节选）　任何单位和个人不得采取暴力、威胁、欺骗或者违反规定中断供水、供热、供气、供电和道路通行等方法迫使被征收人搬迁。
普遍禁止
-/
def check_22082081f069_45 : Rule := ⟨.publicActors, "任何单位和个人", "采取暴力、威胁、欺骗或者违反规定中断供水、供热、供气、供电和道路通行等方法迫使被征收人搬迁", true⟩
theorem rule_22082081f069_45 (xs : List Entry) :
    review check_22082081f069_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22082081f069_45 x :=
  witness _ _
example : tests check_22082081f069_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十四条（节选）　县级以上地方人民政府农业农村、生态环境等有关部门应当依法加强对畜禽粪污、沼渣、沼液等收集、贮存、利用、处置的监督管理，防止土壤污染。
县级以上职责
-/
def check_bc2c28dcaf05_34 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、生态环境等有关部门", "依法加强对畜禽粪污、沼渣、沼液等收集、贮存、利用、处置的监督管理，防止土壤污染", false⟩
theorem rule_bc2c28dcaf05_34 (xs : List Entry) :
    review check_bc2c28dcaf05_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc2c28dcaf05_34 x :=
  witness _ _
example : tests check_bc2c28dcaf05_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十条（节选）　县级以上地方人民政府科技、自然资源、应急管理等有关主管部门应当加强地质灾害风险隐患识别、监测预警、综合治理、应急处置等科研工作，加大对地质灾害防治科研项目的支持力度，推动地质灾害防治科研成果的转化利用，推广地质灾害防治先进技术、装备。
县级以上职责
-/
def check_8e7ec063d542_10 : Rule := ⟨.countyUp, "县级以上地方人民政府科技、自然资源、应急管理等有关主管部门", "加强地质灾害风险隐患识别、监测预警、综合治理、应急处置等科研工作，加大对地质灾害防治科研项目的支持力度，推动地质灾害防治科研成果的转化利用，推广地质灾害防治先进技术、装备", false⟩
theorem rule_8e7ec063d542_10 (xs : List Entry) :
    review check_8e7ec063d542_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_10 x :=
  witness _ _
example : tests check_8e7ec063d542_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十二条（节选）　任何单位和个人不得妨碍或者阻挠地质灾害防治工作。
普遍禁止
-/
def check_8e7ec063d542_12 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍或者阻挠地质灾害防治工作", true⟩
theorem rule_8e7ec063d542_12 (xs : List Entry) :
    review check_8e7ec063d542_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_12 x :=
  witness _ _
example : tests check_8e7ec063d542_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十六条（节选）　县级以上地方人民政府应当将地质灾害重点防治区中的城镇、乡村、部队营区、学校、医院、景区、大中型工矿企业所在地等人口密集区域和交通干线、重点水利、电力、能源管道、通信工程、广播电视等重要基础设施作为防护重点。
县级以上职责
-/
def check_8e7ec063d542_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将地质灾害重点防治区中的城镇、乡村、部队营区、学校、医院、景区、大中型工矿企业所在地等人口密集区域和交通干线、重点水利、电力、能源管道、通信工程、广播电视等重要基础设施作为防护重点", false⟩
theorem rule_8e7ec063d542_16 (xs : List Entry) :
    review check_8e7ec063d542_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_16 x :=
  witness _ _
example : tests check_8e7ec063d542_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十八条（节选）　县级以上地方人民政府应当组织有关部门、单位建立完善本地区地质灾害监测网络，建立健全地质灾害预报会商和预警联动机制，并充分应用大数据、遥感遥测、人工智能等技术，通过地质灾害监测预警信息管理系统实现数据采集、传输、分析、共享和预警发布等全过程智能化管理，增强地质灾害监测预警信息的精准性和时效性。
县级以上职责
-/
def check_8e7ec063d542_18 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织有关部门、单位建立完善本地区地质灾害监测网络，建立健全地质灾害预报会商和预警联动机制，并充分应用大数据、遥感遥测、人工智能等技术，通过地质灾害监测预警信息管理系统实现数据采集、传输、分析、共享和预警发布等全过程智能化管理，增强地质灾害监测预警信息的精准性和时效性", false⟩
theorem rule_8e7ec063d542_18 (xs : List Entry) :
    review check_8e7ec063d542_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_18 x :=
  witness _ _
example : tests check_8e7ec063d542_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十二条（节选）　任何单位和个人不得侵占、损毁、损坏、擅自移动地质灾害监测设施设备和标识标牌。
普遍禁止
-/
def check_8e7ec063d542_22 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、损坏、擅自移动地质灾害监测设施设备和标识标牌", true⟩
theorem rule_8e7ec063d542_22 (xs : List Entry) :
    review check_8e7ec063d542_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_22 x :=
  witness _ _
example : tests check_8e7ec063d542_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十二条（节选）　县级以上地方人民政府自然资源、住房城乡建设、水行政、交通运输、铁路、能源等有关主管部门应当按照各自职责，在地质灾害易发区内对工程建设领域地质灾害防灾责任落实、企地联防联控、隐患排查整治、监测预警、避险转移、应急预案、培训演练、危险性评估、治理工程、应急准备等事项监督检查。
县级以上职责
-/
def check_8e7ec063d542_32 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源、住房城乡建设、水行政、交通运输、铁路、能源等有关主管部门", "按照各自职责，在地质灾害易发区内对工程建设领域地质灾害防灾责任落实、企地联防联控、隐患排查整治、监测预警、避险转移、应急预案、培训演练、危险性评估、治理工程、应急准备等事项监督检查", false⟩
theorem rule_8e7ec063d542_32 (xs : List Entry) :
    review check_8e7ec063d542_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_32 x :=
  witness _ _
example : tests check_8e7ec063d542_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十四条（节选）　县级以上地方人民政府自然资源、水行政、住房城乡建设、交通运输、铁路、能源等有关主管部门应当加强技术指导和监督检查。
县级以上职责
-/
def check_8e7ec063d542_34 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源、水行政、住房城乡建设、交通运输、铁路、能源等有关主管部门", "加强技术指导和监督检查", false⟩
theorem rule_8e7ec063d542_34 (xs : List Entry) :
    review check_8e7ec063d542_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e7ec063d542_34 x :=
  witness _ _
example : tests check_8e7ec063d542_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十六条（节选）　县级以上地方人民政府应当建立科学合理的城乡环境综合治理绩效考核体系，将城乡环境综合治理工作纳入年度考核内容。
县级以上职责
-/
def check_3b3cf57934b0_56 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立科学合理的城乡环境综合治理绩效考核体系，将城乡环境综合治理工作纳入年度考核内容", false⟩
theorem rule_3b3cf57934b0_56 (xs : List Entry) :
    review check_3b3cf57934b0_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b3cf57934b0_56 x :=
  witness _ _
example : tests check_3b3cf57934b0_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六条（节选）　县级以上地方各级人民政府应当根据城乡规划管理的需要，建立健全城乡规划管理机构。
县级以上职责
-/
def check_8797dac80494_6 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据城乡规划管理的需要，建立健全城乡规划管理机构", false⟩
theorem rule_8797dac80494_6 (xs : List Entry) :
    review check_8797dac80494_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8797dac80494_6 x :=
  witness _ _
example : tests check_8797dac80494_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第八条（节选）　县级以上地方人民政府有关部门和镇、乡人民政府应当按照各自职责负责城乡规划管理的有关工作。
县级以上职责
-/
def check_8797dac80494_8 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门和镇、乡人民政府", "按照各自职责负责城乡规划管理的有关工作", false⟩
theorem rule_8797dac80494_8 (xs : List Entry) :
    review check_8797dac80494_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8797dac80494_8 x :=
  witness _ _
example : tests check_8797dac80494_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十五条（节选）　县级以上地方人民政府有关主管部门应当根据编制城乡规划的需要，及时提供有关基础资料。
县级以上职责
-/
def check_8797dac80494_25 : Rule := ⟨.countyUp, "县级以上地方人民政府有关主管部门", "根据编制城乡规划的需要，及时提供有关基础资料", false⟩
theorem rule_8797dac80494_25 (xs : List Entry) :
    review check_8797dac80494_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8797dac80494_25 x :=
  witness _ _
example : tests check_8797dac80494_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第七条（节选）　县级以上地方人民政府及其执法部门应当加强对城市管理综合行政执法工作的宣传，增强全社会的城市管理法制意识。
县级以上职责
-/
def check_4e3d0b87b23a_7 : Rule := ⟨.countyUp, "县级以上地方人民政府及其执法部门", "加强对城市管理综合行政执法工作的宣传，增强全社会的城市管理法制意识", false⟩
theorem rule_4e3d0b87b23a_7 (xs : List Entry) :
    review check_4e3d0b87b23a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e3d0b87b23a_7 x :=
  witness _ _
example : tests check_4e3d0b87b23a_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三条（节选）　县级以上地方人民政府应当将城镇排水与污水处理纳入国民经济和社会发展规划、国土空间规划，实行统筹规划、配套建设。
县级以上职责
-/
def check_54a1352e089c_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将城镇排水与污水处理纳入国民经济和社会发展规划、国土空间规划，实行统筹规划、配套建设", false⟩
theorem rule_54a1352e089c_3 (xs : List Entry) :
    review check_54a1352e089c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54a1352e089c_3 x :=
  witness _ _
example : tests check_54a1352e089c_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第六条（节选）　县级以上地方人民政府应当提高本行政区域城镇污水的收集率和处理率。
县级以上职责
-/
def check_54a1352e089c_6 : Rule := ⟨.countyUp, "县级以上地方人民政府", "提高本行政区域城镇污水的收集率和处理率", false⟩
theorem rule_54a1352e089c_6 (xs : List Entry) :
    review check_54a1352e089c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54a1352e089c_6 x :=
  witness _ _
example : tests check_54a1352e089c_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当支持基层法律服务工作。
乡镇和街道职责
-/
def check_fa60f12b1b44_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "支持基层法律服务工作", false⟩
theorem rule_fa60f12b1b44_6 (xs : List Entry) :
    review check_fa60f12b1b44_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa60f12b1b44_6 x :=
  witness _ _
example : tests check_fa60f12b1b44_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当积极配合上级政府及有关部门履行移民工作职责，并指导村民委员会、居民委员会等基层群众自治组织开展移民工作。
乡镇和街道职责
-/
def check_eec87d4dc73c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "积极配合上级政府及有关部门履行移民工作职责，并指导村民委员会、居民委员会等基层群众自治组织开展移民工作", false⟩
theorem rule_eec87d4dc73c_4 (xs : List Entry) :
    review check_eec87d4dc73c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eec87d4dc73c_4 x :=
  witness _ _
example : tests check_eec87d4dc73c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五十五条（节选）　县级以上地方人民政府及其移民管理机构、相关部门应当将移民工作纳入目标考核。
县级以上职责
-/
def check_eec87d4dc73c_55 : Rule := ⟨.countyUp, "县级以上地方人民政府及其移民管理机构、相关部门", "将移民工作纳入目标考核", false⟩
theorem rule_eec87d4dc73c_55 (xs : List Entry) :
    review check_eec87d4dc73c_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eec87d4dc73c_55 x :=
  witness _ _
example : tests check_eec87d4dc73c_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三条（节选）　县级以上地方人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，建立健全政府主导、部门监管、企业尽责、公众参与、社会监督的大气污染共同防治机制。
县级以上职责
-/
def check_f8489137bad8_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，建立健全政府主导、部门监管、企业尽责、公众参与、社会监督的大气污染共同防治机制", false⟩
theorem rule_f8489137bad8_3 (xs : List Entry) :
    review check_f8489137bad8_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8489137bad8_3 x :=
  witness _ _
example : tests check_f8489137bad8_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三十八条（节选）　县级以上地方人民政府经济综合主管部门应当会同有关部门，组织企业事业单位和其他生产经营者执行国家综合性产业政策目录，淘汰落后产能。
县级以上职责
-/
def check_f8489137bad8_38 : Rule := ⟨.countyUp, "县级以上地方人民政府经济综合主管部门", "会同有关部门，组织企业事业单位和其他生产经营者执行国家综合性产业政策目录，淘汰落后产能", false⟩
theorem rule_f8489137bad8_38 (xs : List Entry) :
    review check_f8489137bad8_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8489137bad8_38 x :=
  witness _ _
example : tests check_f8489137bad8_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五十七条（节选）　地方各级人民政府有关部门应当落实国家关于促进农作物秸秆综合利用产业发展的税收、投资、用地、用电、信贷等扶持政策。
各级职责
-/
def check_f8489137bad8_57 : Rule := ⟨.localLevels, "地方各级人民政府有关部门", "落实国家关于促进农作物秸秆综合利用产业发展的税收、投资、用地、用电、信贷等扶持政策", false⟩
theorem rule_f8489137bad8_57 (xs : List Entry) :
    review check_f8489137bad8_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8489137bad8_57 x :=
  witness _ _
example : tests check_f8489137bad8_57 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第六十二条（节选）　地方各级人民政府应当鼓励、引导公民文明、绿色祭祀，减少燃放烟花爆竹和祭祀烧纸等产生的污染。
各级职责
-/
def check_f8489137bad8_62 : Rule := ⟨.localLevels, "地方各级人民政府", "鼓励、引导公民文明、绿色祭祀，减少燃放烟花爆竹和祭祀烧纸等产生的污染", false⟩
theorem rule_f8489137bad8_62 (xs : List Entry) :
    review check_f8489137bad8_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8489137bad8_62 x :=
  witness _ _
example : tests check_f8489137bad8_62 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第九条（节选）　村民委员会、居民委员会应当依法协助乡（镇）人民政府、街道办事处管理宗教事务。
村居委员会职责
-/
def check_41b71eea06fb_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助乡（镇）人民政府、街道办事处管理宗教事务", false⟩
theorem rule_41b71eea06fb_9 (xs : List Entry) :
    review check_41b71eea06fb_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41b71eea06fb_9 x :=
  witness _ _
example : tests check_41b71eea06fb_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十七条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_41b71eea06fb_57 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_41b71eea06fb_57 (xs : List Entry) :
    review check_41b71eea06fb_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41b71eea06fb_57 x :=
  witness _ _
example : tests check_41b71eea06fb_57 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十五条（节选）　任何组织和个人不得接受、参与境外组织和个人的非法传教活动。
普遍禁止
-/
def check_41b71eea06fb_65 : Rule := ⟨.publicActors, "任何组织和个人", "接受、参与境外组织和个人的非法传教活动", true⟩
theorem rule_41b71eea06fb_65 (xs : List Entry) :
    review check_41b71eea06fb_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41b71eea06fb_65 x :=
  witness _ _
example : tests check_41b71eea06fb_65 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助开展家庭农场名录相关管理服务工作。
乡镇和街道职责
-/
def check_bbe9936eb733_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助开展家庭农场名录相关管理服务工作", false⟩
theorem rule_bbe9936eb733_5 (xs : List Entry) :
    review check_bbe9936eb733_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbe9936eb733_5 x :=
  witness _ _
example : tests check_bbe9936eb733_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第二十一条（节选）　县级以上地方人民政府及其商务、农业农村、供销等主管部门应当组织开展产销对接活动，帮助家庭农场拓展农产品销售渠道。
县级以上职责
-/
def check_bbe9936eb733_21 : Rule := ⟨.countyUp, "县级以上地方人民政府及其商务、农业农村、供销等主管部门", "组织开展产销对接活动，帮助家庭农场拓展农产品销售渠道", false⟩
theorem rule_bbe9936eb733_21 (xs : List Entry) :
    review check_bbe9936eb733_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbe9936eb733_21 x :=
  witness _ _
example : tests check_bbe9936eb733_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十八条（节选）　县级以上地方人民政府住房城乡建设主管部门和交通运输、水行政等有关部门应当按照各自职责，加强对建设工程勘察、设计单位、施工图审查机构以及专业技术人员的监督管理，建立健全建设工程勘察、设计质量监督体系，依法开展建设工程勘察、设计标准执行情况等方面的质量监督、检查，并定期向社会公布检查以及处理结果。
县级以上职责
-/
def check_0173abf23bc5_28 : Rule := ⟨.countyUp, "县级以上地方人民政府住房城乡建设主管部门和交通运输、水行政等有关部门", "按照各自职责，加强对建设工程勘察、设计单位、施工图审查机构以及专业技术人员的监督管理，建立健全建设工程勘察、设计质量监督体系，依法开展建设工程勘察、设计标准执行情况等方面的质量监督、检查，并定期向社会公布检查以及处理结果", false⟩
theorem rule_0173abf23bc5_28 (xs : List Entry) :
    review check_0173abf23bc5_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0173abf23bc5_28 x :=
  witness _ _
example : tests check_0173abf23bc5_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十九条（节选）　县级以上地方人民政府住房城乡建设主管部门和交通运输、水行政等有关部门应当维护建设工程勘察、设计市场秩序，建立畅通有效的政企沟通机制，制止不正当竞争行为，规范和引导勘察、设计行业健康发展，建设开放统一、公平竞争、规范有序的建设工程勘察、设计市场。
县级以上职责
-/
def check_0173abf23bc5_29 : Rule := ⟨.countyUp, "县级以上地方人民政府住房城乡建设主管部门和交通运输、水行政等有关部门", "维护建设工程勘察、设计市场秩序，建立畅通有效的政企沟通机制，制止不正当竞争行为，规范和引导勘察、设计行业健康发展，建设开放统一、公平竞争、规范有序的建设工程勘察、设计市场", false⟩
theorem rule_0173abf23bc5_29 (xs : List Entry) :
    review check_0173abf23bc5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0173abf23bc5_29 x :=
  witness _ _
example : tests check_0173abf23bc5_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第三十七条（节选）　县级以上地方人民政府自然资源部门应当以提高亩均投资强度、产出效益为导向，组织开展开发区土地节约集约利用评价，并强化评价结果应用，督促开发区合理高效用地。
县级以上职责
-/
def check_5a1f24bec953_37 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源部门", "以提高亩均投资强度、产出效益为导向，组织开展开发区土地节约集约利用评价，并强化评价结果应用，督促开发区合理高效用地", false⟩
theorem rule_5a1f24bec953_37 (xs : List Entry) :
    review check_5a1f24bec953_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a1f24bec953_37 x :=
  witness _ _
example : tests check_5a1f24bec953_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十三条（节选）　县级以上地方人民政府应当根据财政事权和支出责任划分有关规定，将征兵工作所需经费列入本级预算予以保障。
县级以上职责
-/
def check_426e0aff018a_13 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据财政事权和支出责任划分有关规定，将征兵工作所需经费列入本级预算予以保障", false⟩
theorem rule_426e0aff018a_13 (xs : List Entry) :
    review check_426e0aff018a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_426e0aff018a_13 x :=
  witness _ _
example : tests check_426e0aff018a_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十一条（节选）　县级以上地方人民政府征兵办公室应当会同同级卫生健康部门指定符合标准条件和管理要求的医院或者体检机构设立征兵体检站。
县级以上职责
-/
def check_426e0aff018a_21 : Rule := ⟨.countyUp, "县级以上地方人民政府征兵办公室", "会同同级卫生健康部门指定符合标准条件和管理要求的医院或者体检机构设立征兵体检站", false⟩
theorem rule_426e0aff018a_21 (xs : List Entry) :
    review check_426e0aff018a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_426e0aff018a_21 x :=
  witness _ _
example : tests check_426e0aff018a_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第五条（节选）　县级以上地方各级人民政府应当将志愿服务事业纳入国民经济和社会发展规划，促进和保障志愿服务事业的发展。
县级以上职责
-/
def check_1daca8618902_5 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将志愿服务事业纳入国民经济和社会发展规划，促进和保障志愿服务事业的发展", false⟩
theorem rule_1daca8618902_5 (xs : List Entry) :
    review check_1daca8618902_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1daca8618902_5 x :=
  witness _ _
example : tests check_1daca8618902_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十六条（节选）　县级以上地方各级人民政府应当根据实际情况安排必要资金，支持志愿者和志愿服务的组织者开展志愿服务活动。
县级以上职责
-/
def check_1daca8618902_26 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据实际情况安排必要资金，支持志愿者和志愿服务的组织者开展志愿服务活动", false⟩
theorem rule_1daca8618902_26 (xs : List Entry) :
    review check_1daca8618902_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1daca8618902_26 x :=
  witness _ _
example : tests check_1daca8618902_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第四条（节选）　县级以上地方人民政府应当建设政务服务中心，集中开展政务服务工作。
县级以上职责
-/
def check_30b9508c6962_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建设政务服务中心，集中开展政务服务工作", false⟩
theorem rule_30b9508c6962_4 (xs : List Entry) :
    review check_30b9508c6962_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30b9508c6962_4 x :=
  witness _ _
example : tests check_30b9508c6962_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第三十四条（节选）　县级以上地方人民政府或者有关主管部门应当将教育督导和评估监测结果作为被督导单位及其主要负责人考核、奖惩等的重要依据。
县级以上职责
-/
def check_caffaa55116a_34 : Rule := ⟨.countyUp, "县级以上地方人民政府或者有关主管部门", "将教育督导和评估监测结果作为被督导单位及其主要负责人考核、奖惩等的重要依据", false⟩
theorem rule_caffaa55116a_34 (xs : List Entry) :
    review check_caffaa55116a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_caffaa55116a_34 x :=
  witness _ _
example : tests check_caffaa55116a_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第六条（节选）　任何单位和个人不得限制预拌混凝土和预拌砂浆生产企业经营活动的市场竞争。
普遍禁止
-/
def check_94f90ffcbcdb_6 : Rule := ⟨.publicActors, "任何单位和个人", "限制预拌混凝土和预拌砂浆生产企业经营活动的市场竞争", true⟩
theorem rule_94f90ffcbcdb_6 (xs : List Entry) :
    review check_94f90ffcbcdb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94f90ffcbcdb_6 x :=
  witness _ _
example : tests check_94f90ffcbcdb_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二十三条（节选）　县级以上地方人民政府住房城乡建设行政主管部门、城市管理行政执法部门应当建立建设工程项目违法使用袋装水泥、现场搅拌混凝土和砂浆的监督管理制度，查处违法行为。
县级以上职责
-/
def check_94f90ffcbcdb_23 : Rule := ⟨.countyUp, "县级以上地方人民政府住房城乡建设行政主管部门、城市管理行政执法部门", "建立建设工程项目违法使用袋装水泥、现场搅拌混凝土和砂浆的监督管理制度，查处违法行为", false⟩
theorem rule_94f90ffcbcdb_23 (xs : List Entry) :
    review check_94f90ffcbcdb_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94f90ffcbcdb_23 x :=
  witness _ _
example : tests check_94f90ffcbcdb_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四条（节选）　县级以上地方各级人民政府应当明确数据管理机构负责本行政区域数据统筹管理、开发利用和监督检查，以及推进数据资源体系建设和数据要素市场培育等工作。
县级以上职责
-/
def check_183c35c39f87_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "明确数据管理机构负责本行政区域数据统筹管理、开发利用和监督检查，以及推进数据资源体系建设和数据要素市场培育等工作", false⟩
theorem rule_183c35c39f87_4 (xs : List Entry) :
    review check_183c35c39f87_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_4 x :=
  witness _ _
example : tests check_183c35c39f87_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六条（节选）　县级以上地方各级人民政府应当加强数字基础设施建设的统筹协调，将数字基础设施的建设和布局纳入国土空间规划，结合实际编制和实施数字基础设施建设规划，并与交通运输、能源、水利、市政等基础设施专项规划相衔接。
县级以上职责
-/
def check_183c35c39f87_6 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强数字基础设施建设的统筹协调，将数字基础设施的建设和布局纳入国土空间规划，结合实际编制和实施数字基础设施建设规划，并与交通运输、能源、水利、市政等基础设施专项规划相衔接", false⟩
theorem rule_183c35c39f87_6 (xs : List Entry) :
    review check_183c35c39f87_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_6 x :=
  witness _ _
example : tests check_183c35c39f87_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十条（节选）　县级以上地方各级人民政府应当强化创新服务，激活数据要素潜能，推动数据有效应用。
县级以上职责
-/
def check_183c35c39f87_40 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "强化创新服务，激活数据要素潜能，推动数据有效应用", false⟩
theorem rule_183c35c39f87_40 (xs : List Entry) :
    review check_183c35c39f87_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_40 x :=
  witness _ _
example : tests check_183c35c39f87_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十一条（节选）　县级以上地方各级人民政府及其有关部门应当加快推进数字政府建设，将数字技术广泛应用于经济调节、市场监管、社会管理、公共服务、生态环境保护等方面，提高决策科学化水平和管理服务效率。
县级以上职责
-/
def check_183c35c39f87_41 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "加快推进数字政府建设，将数字技术广泛应用于经济调节、市场监管、社会管理、公共服务、生态环境保护等方面，提高决策科学化水平和管理服务效率", false⟩
theorem rule_183c35c39f87_41 (xs : List Entry) :
    review check_183c35c39f87_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_41 x :=
  witness _ _
example : tests check_183c35c39f87_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十三条（节选）　县级以上地方各级人民政府及其有关部门应当促进数字技术与实体经济深度融合，推动传统产业数字化、网络化、智能化发展。
县级以上职责
-/
def check_183c35c39f87_43 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "促进数字技术与实体经济深度融合，推动传统产业数字化、网络化、智能化发展", false⟩
theorem rule_183c35c39f87_43 (xs : List Entry) :
    review check_183c35c39f87_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_43 x :=
  witness _ _
example : tests check_183c35c39f87_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十四条（节选）　县级以上地方各级人民政府及其有关部门应当规范发展共享经济、平台经济、在线文娱、数字文创、智慧文旅等新业态，提高公共卫生、医疗、教育、养老、就业等基本民生领域和商业、文娱、体育、旅游等民生领域的数字化水平。
县级以上职责
-/
def check_183c35c39f87_44 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "规范发展共享经济、平台经济、在线文娱、数字文创、智慧文旅等新业态，提高公共卫生、医疗、教育、养老、就业等基本民生领域和商业、文娱、体育、旅游等民生领域的数字化水平", false⟩
theorem rule_183c35c39f87_44 (xs : List Entry) :
    review check_183c35c39f87_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_44 x :=
  witness _ _
example : tests check_183c35c39f87_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十五条（节选）　县级以上地方各级人民政府及其有关部门应当应用数据赋能城市治理，统筹建设城市大脑，提升智能感知、数据处理、分析研判、协同指挥和科学治理水平，推动城市管理和服务数字化、网络化、智能化。
县级以上职责
-/
def check_183c35c39f87_45 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "应用数据赋能城市治理，统筹建设城市大脑，提升智能感知、数据处理、分析研判、协同指挥和科学治理水平，推动城市管理和服务数字化、网络化、智能化", false⟩
theorem rule_183c35c39f87_45 (xs : List Entry) :
    review check_183c35c39f87_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_45 x :=
  witness _ _
example : tests check_183c35c39f87_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十六条（节选）　县级以上地方各级人民政府应当结合实际统筹安排产业发展等相关资金支持数据领域发展和建设，重点支持数据领域核心关键技术攻关、产业链构建、基础设施建设、市场主体培育等。
县级以上职责
-/
def check_183c35c39f87_46 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "结合实际统筹安排产业发展等相关资金支持数据领域发展和建设，重点支持数据领域核心关键技术攻关、产业链构建、基础设施建设、市场主体培育等", false⟩
theorem rule_183c35c39f87_46 (xs : List Entry) :
    review check_183c35c39f87_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_46 x :=
  witness _ _
example : tests check_183c35c39f87_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十七条（节选）　县级以上地方各级人民政府及其有关部门应当完善政策措施，在土地、电力、能耗指标等生产要素方面优先保障数据领域发展。
县级以上职责
-/
def check_183c35c39f87_47 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "完善政策措施，在土地、电力、能耗指标等生产要素方面优先保障数据领域发展", false⟩
theorem rule_183c35c39f87_47 (xs : List Entry) :
    review check_183c35c39f87_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_47 x :=
  witness _ _
example : tests check_183c35c39f87_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十八条（节选）　县级以上地方各级人民政府及其有关部门应当推动数据领域科技创新平台建设，积极引进高水平数据科研机构和企业在本省设立分支机构或者研发中心，支持企业与高校、科研院所等单位合作开展数据领域关键技术攻关，构建多元参与的创新生态体系。
县级以上职责
-/
def check_183c35c39f87_48 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "推动数据领域科技创新平台建设，积极引进高水平数据科研机构和企业在本省设立分支机构或者研发中心，支持企业与高校、科研院所等单位合作开展数据领域关键技术攻关，构建多元参与的创新生态体系", false⟩
theorem rule_183c35c39f87_48 (xs : List Entry) :
    review check_183c35c39f87_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_48 x :=
  witness _ _
example : tests check_183c35c39f87_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第四十九条（节选）　县级以上地方各级人民政府及其有关部门应当将数字化能力培养纳入教育培训体系，培养和引进高素质科技人才和技能人才。
县级以上职责
-/
def check_183c35c39f87_49 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "将数字化能力培养纳入教育培训体系，培养和引进高素质科技人才和技能人才", false⟩
theorem rule_183c35c39f87_49 (xs : List Entry) :
    review check_183c35c39f87_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_183c35c39f87_49 x :=
  witness _ _
example : tests check_183c35c39f87_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门应当按照各自职责，做好促进旅游业发展和相关监督管理工作。
县级以上职责
-/
def check_c49cfdfca5ba_5 : Rule := ⟨.countyUp, "县级以上地方人民政府其他有关部门", "按照各自职责，做好促进旅游业发展和相关监督管理工作", false⟩
theorem rule_c49cfdfca5ba_5 (xs : List Entry) :
    review check_c49cfdfca5ba_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c49cfdfca5ba_5 x :=
  witness _ _
example : tests check_c49cfdfca5ba_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第九条（节选）　县级以上地方人民政府科技、商务、文化和旅游、体育等部门应当建立健全协作机制，支持科技、文化、体育、旅游、会议展览等行业组织、经营者加强信息沟通和平台建设，利用有关专业会议和展览、科技交流、体育赛事、文艺演出、节庆活动等，开发和推介相关旅游产品与线路，促进旅游业发展。
县级以上职责
-/
def check_c49cfdfca5ba_9 : Rule := ⟨.countyUp, "县级以上地方人民政府科技、商务、文化和旅游、体育等部门", "建立健全协作机制，支持科技、文化、体育、旅游、会议展览等行业组织、经营者加强信息沟通和平台建设，利用有关专业会议和展览、科技交流、体育赛事、文艺演出、节庆活动等，开发和推介相关旅游产品与线路，促进旅游业发展", false⟩
theorem rule_c49cfdfca5ba_9 (xs : List Entry) :
    review check_c49cfdfca5ba_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c49cfdfca5ba_9 x :=
  witness _ _
example : tests check_c49cfdfca5ba_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十七条（节选）　县级以上地方人民政府应当对涉及旅游的道路交通、安全保障、生态保护、环境卫生、供水供电、自然和文化遗产保护等配套设施的建设给予资金支持。
县级以上职责
-/
def check_c49cfdfca5ba_37 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对涉及旅游的道路交通、安全保障、生态保护、环境卫生、供水供电、自然和文化遗产保护等配套设施的建设给予资金支持", false⟩
theorem rule_c49cfdfca5ba_37 (xs : List Entry) :
    review check_c49cfdfca5ba_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c49cfdfca5ba_37 x :=
  witness _ _
example : tests check_c49cfdfca5ba_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五十三条（节选）　县级以上地方人民政府及其民政、文化和旅游、卫生健康、中医药等部门应当支持建设中医药健康旅游示范区，开发阳光康养、森林康养、中医康养、乡村康养等康养旅游产品。
县级以上职责
-/
def check_c49cfdfca5ba_53 : Rule := ⟨.countyUp, "县级以上地方人民政府及其民政、文化和旅游、卫生健康、中医药等部门", "支持建设中医药健康旅游示范区，开发阳光康养、森林康养、中医康养、乡村康养等康养旅游产品", false⟩
theorem rule_c49cfdfca5ba_53 (xs : List Entry) :
    review check_c49cfdfca5ba_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c49cfdfca5ba_53 x :=
  witness _ _
example : tests check_c49cfdfca5ba_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十五条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规及有关救助保障政策，指导、帮助和监督未成年人父母或者其他监护人依法履行监护职责。
村居委员会职责
-/
def check_fc14fff78fca_45 : Rule := ⟨.committees, "居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规及有关救助保障政策，指导、帮助和监督未成年人父母或者其他监护人依法履行监护职责", false⟩
theorem rule_fc14fff78fca_45 (xs : List Entry) :
    review check_fc14fff78fca_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc14fff78fca_45 x :=
  witness _ _
example : tests check_fc14fff78fca_45 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十九条（节选）　任何组织或者个人不得披露未成年人的个人隐私。
普遍禁止
-/
def check_fc14fff78fca_49 : Rule := ⟨.publicActors, "任何组织或者个人", "披露未成年人的个人隐私", true⟩
theorem rule_fc14fff78fca_49 (xs : List Entry) :
    review check_fc14fff78fca_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc14fff78fca_49 x :=
  witness _ _
example : tests check_fc14fff78fca_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十一条（节选）　任何单位和个人不得组织、胁迫、诱骗、利用未成年人乞讨。
普遍禁止
-/
def check_fc14fff78fca_51 : Rule := ⟨.publicActors, "任何单位和个人", "组织、胁迫、诱骗、利用未成年人乞讨", true⟩
theorem rule_fc14fff78fca_51 (xs : List Entry) :
    review check_fc14fff78fca_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc14fff78fca_51 x :=
  witness _ _
example : tests check_fc14fff78fca_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第十条（节选）　县级以上地方人民政府应当加强对乡镇人民政府运行保障的支持。
县级以上职责
-/
def check_95d83ec817d1_10 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对乡镇人民政府运行保障的支持", false⟩
theorem rule_95d83ec817d1_10 (xs : List Entry) :
    review check_95d83ec817d1_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95d83ec817d1_10 x :=
  witness _ _
example : tests check_95d83ec817d1_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第五条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_68b2532774be_5 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_68b2532774be_5 (xs : List Entry) :
    review check_68b2532774be_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68b2532774be_5 x :=
  witness _ _
example : tests check_68b2532774be_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十六条（节选）　任何组织或者个人不得利用家族、宗族势力影响村民委员会的选举或者妨碍村民行使选举权和被选举权。
普遍禁止
-/
def check_68b2532774be_36 : Rule := ⟨.publicActors, "任何组织或者个人", "利用家族、宗族势力影响村民委员会的选举或者妨碍村民行使选举权和被选举权", true⟩
theorem rule_68b2532774be_36 (xs : List Entry) :
    review check_68b2532774be_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68b2532774be_36 x :=
  witness _ _
example : tests check_68b2532774be_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三十八条（节选）　县级以上地方人民政府水行政主管部门应当加强对村镇供水协会的监督和指导。
县级以上职责
-/
def check_1bf635de57c3_38 : Rule := ⟨.countyUp, "县级以上地方人民政府水行政主管部门", "加强对村镇供水协会的监督和指导", false⟩
theorem rule_1bf635de57c3_38 (xs : List Entry) :
    review check_1bf635de57c3_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1bf635de57c3_38 x :=
  witness _ _
example : tests check_1bf635de57c3_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当建立健全档案工作制度规范，配置适宜档案安全保管的库房和必要的设施设备，指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_0228fd29d47e_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全档案工作制度规范，配置适宜档案安全保管的库房和必要的设施设备，指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导", false⟩
theorem rule_0228fd29d47e_4 (xs : List Entry) :
    review check_0228fd29d47e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0228fd29d47e_4 x :=
  witness _ _
example : tests check_0228fd29d47e_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第六条（节选）　村（居）民委员会应当建立和落实档案管理制度，指定人员负责档案工作。
村居委员会职责
-/
def check_0228fd29d47e_6 : Rule := ⟨.committees, "村（居）民委员会", "建立和落实档案管理制度，指定人员负责档案工作", false⟩
theorem rule_0228fd29d47e_6 (xs : List Entry) :
    review check_0228fd29d47e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0228fd29d47e_6 x :=
  witness _ _
example : tests check_0228fd29d47e_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第八条（节选）　县级以上地方各级人民政府及有关部门应当推动档案工作跨区域合作，重点围绕西部大开发、成渝地区双城经济圈建设等重大战略以及红军长征、川陕苏区等红色资源，加强相关档案的收集、整理、保护和利用，推进学术交流，促进档案资源共建共享。
县级以上职责
-/
def check_0228fd29d47e_8 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及有关部门", "推动档案工作跨区域合作，重点围绕西部大开发、成渝地区双城经济圈建设等重大战略以及红军长征、川陕苏区等红色资源，加强相关档案的收集、整理、保护和利用，推进学术交流，促进档案资源共建共享", false⟩
theorem rule_0228fd29d47e_8 (xs : List Entry) :
    review check_0228fd29d47e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0228fd29d47e_8 x :=
  witness _ _
example : tests check_0228fd29d47e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十三条（节选）　县级以上地方各级人民政府应当将档案信息化建设纳入数字政府建设规划，推进档案工作数字化转型，提升档案工作智能化水平。
县级以上职责
-/
def check_0228fd29d47e_33 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将档案信息化建设纳入数字政府建设规划，推进档案工作数字化转型，提升档案工作智能化水平", false⟩
theorem rule_0228fd29d47e_33 (xs : List Entry) :
    review check_0228fd29d47e_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0228fd29d47e_33 x :=
  witness _ _
example : tests check_0228fd29d47e_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十一条（节选）　县级以上地方各级人民政府及有关部门应当加强档案宣传教育工作，普及档案知识，传播档案文化，增强全社会档案意识。
县级以上职责
-/
def check_0228fd29d47e_41 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及有关部门", "加强档案宣传教育工作，普及档案知识，传播档案文化，增强全社会档案意识", false⟩
theorem rule_0228fd29d47e_41 (xs : List Entry) :
    review check_0228fd29d47e_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0228fd29d47e_41 x :=
  witness _ _
example : tests check_0228fd29d47e_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当做好本区域内民族团结进步事业相关工作。
乡镇和街道职责
-/
def check_3442ad3a94db_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本区域内民族团结进步事业相关工作", false⟩
theorem rule_3442ad3a94db_7 (xs : List Entry) :
    review check_3442ad3a94db_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3442ad3a94db_7 x :=
  witness _ _
example : tests check_3442ad3a94db_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第十四条（节选）　任何组织和个人不得受外国势力的雇佣、指派实施破坏民族团结、危害国家统一的行为。
普遍禁止
-/
def check_3442ad3a94db_14 : Rule := ⟨.publicActors, "任何组织和个人", "受外国势力的雇佣、指派实施破坏民族团结、危害国家统一的行为", true⟩
theorem rule_3442ad3a94db_14 (xs : List Entry) :
    review check_3442ad3a94db_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3442ad3a94db_14 x :=
  witness _ _
example : tests check_3442ad3a94db_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第三十八条（节选）　村（居）民委员会应当教育和引导各民族村（居）民增进团结、互相尊重、互相帮助，组织、吸纳各民族村（居）民参与村（社区）公共事务和基层网格化治理。
村居委员会职责
-/
def check_3442ad3a94db_38 : Rule := ⟨.committees, "村（居）民委员会", "教育和引导各民族村（居）民增进团结、互相尊重、互相帮助，组织、吸纳各民族村（居）民参与村（社区）公共事务和基层网格化治理", false⟩
theorem rule_3442ad3a94db_38 (xs : List Entry) :
    review check_3442ad3a94db_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3442ad3a94db_38 x :=
  witness _ _
example : tests check_3442ad3a94db_38 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十条（节选）　县级以上地方人民政府及其文化、体育、新闻出版广电、通信等主管部门应当完善公共文化服务均等化体系建设，统筹推进农村牧区、高原山区文化惠民工程，开展具有时代特征和促进民族团结的文体活动，倡导健康文明生活方式，为各族群众提供更高质量、更有效率、更加公平、更可持续的公共文化服务。
县级以上职责
-/
def check_3442ad3a94db_50 : Rule := ⟨.countyUp, "县级以上地方人民政府及其文化、体育、新闻出版广电、通信等主管部门", "完善公共文化服务均等化体系建设，统筹推进农村牧区、高原山区文化惠民工程，开展具有时代特征和促进民族团结的文体活动，倡导健康文明生活方式，为各族群众提供更高质量、更有效率、更加公平、更可持续的公共文化服务", false⟩
theorem rule_3442ad3a94db_50 (xs : List Entry) :
    review check_3442ad3a94db_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3442ad3a94db_50 x :=
  witness _ _
example : tests check_3442ad3a94db_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十三条（节选）　地方各级人民政府应当建立健全民族团结进步创建工作体制机制，明确工作部门和责任，系统推进民族团结进步创建工作进机关、进企业、进社区（村）、进乡镇（街道）、进学校、进医院、进军（警）营、进宗教活动场所、进岗位、进家庭、进服务行业等。
各级职责
-/
def check_3442ad3a94db_53 : Rule := ⟨.localLevels, "地方各级人民政府", "建立健全民族团结进步创建工作体制机制，明确工作部门和责任，系统推进民族团结进步创建工作进机关、进企业、进社区（村）、进乡镇（街道）、进学校、进医院、进军（警）营、进宗教活动场所、进岗位、进家庭、进服务行业等", false⟩
theorem rule_3442ad3a94db_53 (xs : List Entry) :
    review check_3442ad3a94db_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3442ad3a94db_53 x :=
  witness _ _
example : tests check_3442ad3a94db_53 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十五条（节选）　地方各级人民政府应当开展以实现现代化同步、公共服务同质、法治保障同权、精神家园同建、社会和谐同创为目标的民族团结进步示范区示范单位建设。
各级职责
-/
def check_3442ad3a94db_55 : Rule := ⟨.localLevels, "地方各级人民政府", "开展以实现现代化同步、公共服务同质、法治保障同权、精神家园同建、社会和谐同创为目标的民族团结进步示范区示范单位建设", false⟩
theorem rule_3442ad3a94db_55 (xs : List Entry) :
    review check_3442ad3a94db_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3442ad3a94db_55 x :=
  witness _ _
example : tests check_3442ad3a94db_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第六条（节选）　县级以上人民政府应当依据民用机场净空障碍物限制图，公布本行政区域内的民用机场净空保护区域。
县级以上职责
-/
def check_1547c0c6a78f_6 : Rule := ⟨.countyUp, "县级以上人民政府", "依据民用机场净空障碍物限制图，公布本行政区域内的民用机场净空保护区域", false⟩
theorem rule_1547c0c6a78f_6 (xs : List Entry) :
    review check_1547c0c6a78f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1547c0c6a78f_6 x :=
  witness _ _
example : tests check_1547c0c6a78f_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四条（节选）　县级以上地方各级人民政府应当加强对气象灾害防御工作的组织、领导和协调，建立健全以气象灾害预警为先导的联动机制和社会响应机制，定期开展气象灾害防御水平评估，将气象灾害的防御纳入本级国民经济和社会发展规划，所需经费纳入本级预算。
县级以上职责
-/
def check_4be96bf117c6_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强对气象灾害防御工作的组织、领导和协调，建立健全以气象灾害预警为先导的联动机制和社会响应机制，定期开展气象灾害防御水平评估，将气象灾害的防御纳入本级国民经济和社会发展规划，所需经费纳入本级预算", false⟩
theorem rule_4be96bf117c6_4 (xs : List Entry) :
    review check_4be96bf117c6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_4 x :=
  witness _ _
example : tests check_4be96bf117c6_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第五条（节选）　县级以上地方各级人民政府有关部门应当按照职责分工，共同做好气象灾害防御工作。
县级以上职责
-/
def check_4be96bf117c6_5 : Rule := ⟨.countyUp, "县级以上地方各级人民政府有关部门", "按照职责分工，共同做好气象灾害防御工作", false⟩
theorem rule_4be96bf117c6_5 (xs : List Entry) :
    review check_4be96bf117c6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_5 x :=
  witness _ _
example : tests check_4be96bf117c6_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十条（节选）　地方各级人民政府、有关部门应当对负有气象灾害防御工作职责的国家机关工作人员及其他应急救援人员开展培训，提高气象灾害的应对处置能力。
各级职责
-/
def check_4be96bf117c6_10 : Rule := ⟨.localLevels, "地方各级人民政府、有关部门", "对负有气象灾害防御工作职责的国家机关工作人员及其他应急救援人员开展培训，提高气象灾害的应对处置能力", false⟩
theorem rule_4be96bf117c6_10 (xs : List Entry) :
    review check_4be96bf117c6_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_10 x :=
  witness _ _
example : tests check_4be96bf117c6_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十一条（节选）　县级以上地方各级人民政府应当在本行政区域内组织气象等有关部门开展气象灾害普查，建立气象灾害数据库，按照气象灾害的种类进行气象灾害风险评估，并根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害易发区等风险区域。
县级以上职责
-/
def check_4be96bf117c6_11 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "在本行政区域内组织气象等有关部门开展气象灾害普查，建立气象灾害数据库，按照气象灾害的种类进行气象灾害风险评估，并根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害易发区等风险区域", false⟩
theorem rule_4be96bf117c6_11 (xs : List Entry) :
    review check_4be96bf117c6_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_11 x :=
  witness _ _
example : tests check_4be96bf117c6_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十二条（节选）　县级以上地方各级人民政府应当组织有关部门，根据上一级人民政府的气象灾害防御规划，结合本地气象灾害特点和气象灾害风险评估结果，编制本行政区域的气象灾害防御规划，并将相关内容纳入国土空间规划。
县级以上职责
-/
def check_4be96bf117c6_12 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "组织有关部门，根据上一级人民政府的气象灾害防御规划，结合本地气象灾害特点和气象灾害风险评估结果，编制本行政区域的气象灾害防御规划，并将相关内容纳入国土空间规划", false⟩
theorem rule_4be96bf117c6_12 (xs : List Entry) :
    review check_4be96bf117c6_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_12 x :=
  witness _ _
example : tests check_4be96bf117c6_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十三条（节选）　县级以上地方各级人民政府应当按照气象灾害防御规划，加强气象灾害监测预警系统、预警信息传播系统和应急气象服务系统等气象灾害防御设施建设。
县级以上职责
-/
def check_4be96bf117c6_13 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照气象灾害防御规划，加强气象灾害监测预警系统、预警信息传播系统和应急气象服务系统等气象灾害防御设施建设", false⟩
theorem rule_4be96bf117c6_13 (xs : List Entry) :
    review check_4be96bf117c6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_13 x :=
  witness _ _
example : tests check_4be96bf117c6_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十六条（节选）　县级以上地方各级人民政府应当加强应急救援队伍建设，指导和支持乡镇人民政府（街道办事处）和有条件的村（居）民委员会建立基层应急救援队伍，及时、就近开展气象灾害应急救援。
县级以上职责
-/
def check_4be96bf117c6_16 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强应急救援队伍建设，指导和支持乡镇人民政府（街道办事处）和有条件的村（居）民委员会建立基层应急救援队伍，及时、就近开展气象灾害应急救援", false⟩
theorem rule_4be96bf117c6_16 (xs : List Entry) :
    review check_4be96bf117c6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_16 x :=
  witness _ _
example : tests check_4be96bf117c6_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十八条（节选）　县级以上地方各级人民政府及其有关部门应当开展气象灾害对供水、排水、供电、供气、供热、通信、交通、广播电视、地下综合管廊等市政基础设施安全运行的影响评估，加强评估结果应用，完善市政基础设施，做好日常检查与维护，及时消除气象灾害风险隐患。
县级以上职责
-/
def check_4be96bf117c6_18 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "开展气象灾害对供水、排水、供电、供气、供热、通信、交通、广播电视、地下综合管廊等市政基础设施安全运行的影响评估，加强评估结果应用，完善市政基础设施，做好日常检查与维护，及时消除气象灾害风险隐患", false⟩
theorem rule_4be96bf117c6_18 (xs : List Entry) :
    review check_4be96bf117c6_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_18 x :=
  witness _ _
example : tests check_4be96bf117c6_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十二条（节选）　地方各级人民政府、有关部门应当科学规划，优化生产、生活、生态空间布局，减轻高温热浪的影响，在高温来临前做好供电、供水和防暑医药供应的准备工作，并合理调整工作时间。
各级职责
-/
def check_4be96bf117c6_22 : Rule := ⟨.localLevels, "地方各级人民政府、有关部门", "科学规划，优化生产、生活、生态空间布局，减轻高温热浪的影响，在高温来临前做好供电、供水和防暑医药供应的准备工作，并合理调整工作时间", false⟩
theorem rule_4be96bf117c6_22 (xs : List Entry) :
    review check_4be96bf117c6_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_22 x :=
  witness _ _
example : tests check_4be96bf117c6_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十七条（节选）　县级以上地方各级人民政府应当组织有关部门加强对气象灾害防御重点单位的监督检查。
县级以上职责
-/
def check_4be96bf117c6_27 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "组织有关部门加强对气象灾害防御重点单位的监督检查", false⟩
theorem rule_4be96bf117c6_27 (xs : List Entry) :
    review check_4be96bf117c6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_27 x :=
  witness _ _
example : tests check_4be96bf117c6_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十条（节选）　县级以上地方各级人民政府应当定期更新升级老旧监测设施，保障建设和运行维护经费。
县级以上职责
-/
def check_4be96bf117c6_30 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "定期更新升级老旧监测设施，保障建设和运行维护经费", false⟩
theorem rule_4be96bf117c6_30 (xs : List Entry) :
    review check_4be96bf117c6_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_30 x :=
  witness _ _
example : tests check_4be96bf117c6_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十五条（节选）　县级以上地方各级人民政府应当建立和完善气象灾害预报预警信息发布系统。
县级以上职责
-/
def check_4be96bf117c6_35 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "建立和完善气象灾害预报预警信息发布系统", false⟩
theorem rule_4be96bf117c6_35 (xs : List Entry) :
    review check_4be96bf117c6_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_35 x :=
  witness _ _
example : tests check_4be96bf117c6_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十八条（节选）　县级以上地方各级人民政府及其有关部门、县级以上地方各级气象主管机构应当按照气象灾害预报预警信息和气象灾害应急预案启动标准，及时作出启动相应应急预案的决定，向社会公布，并按照国家规定上报。
县级以上职责
-/
def check_4be96bf117c6_38 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门、县级以上地方各级气象主管机构", "按照气象灾害预报预警信息和气象灾害应急预案启动标准，及时作出启动相应应急预案的决定，向社会公布，并按照国家规定上报", false⟩
theorem rule_4be96bf117c6_38 (xs : List Entry) :
    review check_4be96bf117c6_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_38 x :=
  witness _ _
example : tests check_4be96bf117c6_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十四条（节选）　县级以上地方各级人民政府应当及时、准确地向社会发布与公众有关的气象灾情和应急处置信息。
县级以上职责
-/
def check_4be96bf117c6_44 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "及时、准确地向社会发布与公众有关的气象灾情和应急处置信息", false⟩
theorem rule_4be96bf117c6_44 (xs : List Entry) :
    review check_4be96bf117c6_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_44 x :=
  witness _ _
example : tests check_4be96bf117c6_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十五条（节选）　县级以上地方各级人民政府及其有关部门应当根据灾情发展情况以及气象主管机构提供的灾害性天气变化信息，按照有关规定适时调整气象灾害应急响应级别或者作出解除气象灾害应急响应的决定，同时采取或者继续实施必要措施，防止发生衍生、次生灾害，组织受影响地区尽快恢复社会秩序。
县级以上职责
-/
def check_4be96bf117c6_45 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "根据灾情发展情况以及气象主管机构提供的灾害性天气变化信息，按照有关规定适时调整气象灾害应急响应级别或者作出解除气象灾害应急响应的决定，同时采取或者继续实施必要措施，防止发生衍生、次生灾害，组织受影响地区尽快恢复社会秩序", false⟩
theorem rule_4be96bf117c6_45 (xs : List Entry) :
    review check_4be96bf117c6_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4be96bf117c6_45 x :=
  witness _ _
example : tests check_4be96bf117c6_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第十七条（节选）　任何单位和个人不得聘用无适任证书和其他适任证件的人员在船上担任船员职务。
普遍禁止
-/
def check_034771c40f9d_17 : Rule := ⟨.publicActors, "任何单位和个人", "聘用无适任证书和其他适任证件的人员在船上担任船员职务", true⟩
theorem rule_034771c40f9d_17 (xs : List Entry) :
    review check_034771c40f9d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_034771c40f9d_17 x :=
  witness _ _
example : tests check_034771c40f9d_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十四条（节选）　县级以上地方人民政府应当建立合理负担水利工程运行维护经费的机制，按照工程运行管护定额标准，落实工程运行管护资金，鼓励社会资本投入。
县级以上职责
-/
def check_1ef748246169_14 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立合理负担水利工程运行维护经费的机制，按照工程运行管护定额标准，落实工程运行管护资金，鼓励社会资本投入", false⟩
theorem rule_1ef748246169_14 (xs : List Entry) :
    review check_1ef748246169_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ef748246169_14 x :=
  witness _ _
example : tests check_1ef748246169_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十条（节选）　县级以上地方人民政府应当建立健全水利工程建设质量与安全监督体系，加强监督队伍建设。
县级以上职责
-/
def check_1ef748246169_20 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全水利工程建设质量与安全监督体系，加强监督队伍建设", false⟩
theorem rule_1ef748246169_20 (xs : List Entry) :
    review check_1ef748246169_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ef748246169_20 x :=
  witness _ _
example : tests check_1ef748246169_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十八条（节选）　任何单位和个人不得挤占、干扰或者破坏水文机构依法取得的无线电频率和有线通信线路。
普遍禁止
-/
def check_4a58e0a5b1a2_18 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、干扰或者破坏水文机构依法取得的无线电频率和有线通信线路", true⟩
theorem rule_4a58e0a5b1a2_18 (xs : List Entry) :
    review check_4a58e0a5b1a2_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a58e0a5b1a2_18 x :=
  witness _ _
example : tests check_4a58e0a5b1a2_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四条（节选）　县级以上地方各级人民政府应当将水资源配置、集约节约利用和保护纳入国民经济和社会发展规划、国土空间规划，并与水资源承载能力相协调，落实水资源刚性约束要求。
县级以上职责
-/
def check_f870708159c4_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将水资源配置、集约节约利用和保护纳入国民经济和社会发展规划、国土空间规划，并与水资源承载能力相协调，落实水资源刚性约束要求", false⟩
theorem rule_f870708159c4_4 (xs : List Entry) :
    review check_f870708159c4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_4 x :=
  witness _ _
example : tests check_f870708159c4_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第八条（节选）　县级以上地方各级人民政府应当建立健全水资源保护、生态保护补偿、节约用水、综合利用、水资源调度等水资源工作协调机制。
县级以上职责
-/
def check_f870708159c4_8 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "建立健全水资源保护、生态保护补偿、节约用水、综合利用、水资源调度等水资源工作协调机制", false⟩
theorem rule_f870708159c4_8 (xs : List Entry) :
    review check_f870708159c4_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_8 x :=
  witness _ _
example : tests check_f870708159c4_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十条（节选）　县级以上地方各级人民政府应当定期向本级人民代表大会或者其常务委员会报告水资源配置、集约节约利用和保护工作情况。
县级以上职责
-/
def check_f870708159c4_10 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "定期向本级人民代表大会或者其常务委员会报告水资源配置、集约节约利用和保护工作情况", false⟩
theorem rule_f870708159c4_10 (xs : List Entry) :
    review check_f870708159c4_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_10 x :=
  witness _ _
example : tests check_f870708159c4_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十二条（节选）　县级以上地方各级人民政府应当将水资源保护、水资源管理、节约用水、水资源信息化建设等纳入本级预算。
县级以上职责
-/
def check_f870708159c4_12 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将水资源保护、水资源管理、节约用水、水资源信息化建设等纳入本级预算", false⟩
theorem rule_f870708159c4_12 (xs : List Entry) :
    review check_f870708159c4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_12 x :=
  witness _ _
example : tests check_f870708159c4_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十四条（节选）　县级以上地方各级人民政府应当加强水资源执法能力建设，完善跨区域、跨部门联合执法机制。
县级以上职责
-/
def check_f870708159c4_14 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强水资源执法能力建设，完善跨区域、跨部门联合执法机制", false⟩
theorem rule_f870708159c4_14 (xs : List Entry) :
    review check_f870708159c4_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_14 x :=
  witness _ _
example : tests check_f870708159c4_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十条（节选）　县级以上地方各级人民政府应当按照汛限水位和旱限水位科学调度，充分发挥水库蓄水和防洪功能。
县级以上职责
-/
def check_f870708159c4_20 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照汛限水位和旱限水位科学调度，充分发挥水库蓄水和防洪功能", false⟩
theorem rule_f870708159c4_20 (xs : List Entry) :
    review check_f870708159c4_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_20 x :=
  witness _ _
example : tests check_f870708159c4_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十二条（节选）　县级以上地方各级人民政府应当制定非常规水源开发利用规划，统筹配置集蓄雨水、地下工程排水、微咸水和再生水等非常规水源。
县级以上职责
-/
def check_f870708159c4_22 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "制定非常规水源开发利用规划，统筹配置集蓄雨水、地下工程排水、微咸水和再生水等非常规水源", false⟩
theorem rule_f870708159c4_22 (xs : List Entry) :
    review check_f870708159c4_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_22 x :=
  witness _ _
example : tests check_f870708159c4_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十六条（节选）　县级以上地方各级人民政府应当统筹开展江河源头、基本草原、湖泊、水库、湿地、饮用水水源地等水源涵养和生态保护修复。
县级以上职责
-/
def check_f870708159c4_26 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "统筹开展江河源头、基本草原、湖泊、水库、湿地、饮用水水源地等水源涵养和生态保护修复", false⟩
theorem rule_f870708159c4_26 (xs : List Entry) :
    review check_f870708159c4_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_26 x :=
  witness _ _
example : tests check_f870708159c4_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十九条（节选）　县级以上地方各级人民政府生态环境主管部门应当根据河流的水文特征、水功能区水质管理目标以及水体的自然净化能力，核定水功能区的水域纳污能力，实施水污染物排放总量控制。
县级以上职责
-/
def check_f870708159c4_29 : Rule := ⟨.countyUp, "县级以上地方各级人民政府生态环境主管部门", "根据河流的水文特征、水功能区水质管理目标以及水体的自然净化能力，核定水功能区的水域纳污能力，实施水污染物排放总量控制", false⟩
theorem rule_f870708159c4_29 (xs : List Entry) :
    review check_f870708159c4_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_29 x :=
  witness _ _
example : tests check_f870708159c4_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十四条（节选）　县级以上地方各级人民政府水行政主管部门应当会同发展改革（能源）、经济和信息化、生态环境、住房城乡建设、交通运输、农业农村、气象等有关部门，建立主要江河流域水工程联合调度机制，实施流域统一调度，发挥水工程的水资源优化配置、水旱灾害防御、水生态保护等功能，提升水资源综合效益。
县级以上职责
-/
def check_f870708159c4_34 : Rule := ⟨.countyUp, "县级以上地方各级人民政府水行政主管部门", "会同发展改革（能源）、经济和信息化、生态环境、住房城乡建设、交通运输、农业农村、气象等有关部门，建立主要江河流域水工程联合调度机制，实施流域统一调度，发挥水工程的水资源优化配置、水旱灾害防御、水生态保护等功能，提升水资源综合效益", false⟩
theorem rule_f870708159c4_34 (xs : List Entry) :
    review check_f870708159c4_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_34 x :=
  witness _ _
example : tests check_f870708159c4_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十九条（节选）　县级以上地方各级人民政府发展改革、水行政、经济和信息化、住房城乡建设、市场监督管理等有关部门应当按照国家规定推行用水产品用水效率标识、节水认证管理。
县级以上职责
-/
def check_f870708159c4_49 : Rule := ⟨.countyUp, "县级以上地方各级人民政府发展改革、水行政、经济和信息化、住房城乡建设、市场监督管理等有关部门", "按照国家规定推行用水产品用水效率标识、节水认证管理", false⟩
theorem rule_f870708159c4_49 (xs : List Entry) :
    review check_f870708159c4_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_49 x :=
  witness _ _
example : tests check_f870708159c4_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第五十条（节选）　县级以上地方各级人民政府水行政主管部门应当会同统计机构及其他行业主管部门，按照用水统计调查制度要求，组织做好辖区内用水统计调查。
县级以上职责
-/
def check_f870708159c4_50 : Rule := ⟨.countyUp, "县级以上地方各级人民政府水行政主管部门", "会同统计机构及其他行业主管部门，按照用水统计调查制度要求，组织做好辖区内用水统计调查", false⟩
theorem rule_f870708159c4_50 (xs : List Entry) :
    review check_f870708159c4_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_50 x :=
  witness _ _
example : tests check_f870708159c4_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第五十一条（节选）　县级以上地方各级人民政府应当按照节约用水、保障民生、补偿成本、合理收益、优质优价、公平负担的原则，构建政府定价、政府指导价、供需双方协商定价的水价体系。
县级以上职责
-/
def check_f870708159c4_51 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照节约用水、保障民生、补偿成本、合理收益、优质优价、公平负担的原则，构建政府定价、政府指导价、供需双方协商定价的水价体系", false⟩
theorem rule_f870708159c4_51 (xs : List Entry) :
    review check_f870708159c4_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f870708159c4_51 x :=
  witness _ _
example : tests check_f870708159c4_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十九条（节选）　县级以上地方人民政府经济和信息化、生态环境、水行政、市场监管等主管部门应当推广高效节水工艺和技术，指导企业实施工业节水改造，完善用水计量设施，引导高耗水企业向水资源条件允许的工业园区集中，促进废水深度处理和再生利用。
县级以上职责
-/
def check_faf4e3e98b56_49 : Rule := ⟨.countyUp, "县级以上地方人民政府经济和信息化、生态环境、水行政、市场监管等主管部门", "推广高效节水工艺和技术，指导企业实施工业节水改造，完善用水计量设施，引导高耗水企业向水资源条件允许的工业园区集中，促进废水深度处理和再生利用", false⟩
theorem rule_faf4e3e98b56_49 (xs : List Entry) :
    review check_faf4e3e98b56_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_faf4e3e98b56_49 x :=
  witness _ _
example : tests check_faf4e3e98b56_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第五十四条（节选）　县级以上地方人民政府水行政、发展改革、生态环境、交通运输等主管部门应当采取调水、加强水利航电枢纽工程下泄流量的监管等措施保障枯水期生态基流。
县级以上职责
-/
def check_faf4e3e98b56_54 : Rule := ⟨.countyUp, "县级以上地方人民政府水行政、发展改革、生态环境、交通运输等主管部门", "采取调水、加强水利航电枢纽工程下泄流量的监管等措施保障枯水期生态基流", false⟩
theorem rule_faf4e3e98b56_54 (xs : List Entry) :
    review check_faf4e3e98b56_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_faf4e3e98b56_54 x :=
  witness _ _
example : tests check_faf4e3e98b56_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第五条（节选）　县级以上地方人民政府应当建立健全河湖长制责任单位联合执法机制，加大执法监管力度。
县级以上职责
-/
def check_f73a5d331b4b_5 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全河湖长制责任单位联合执法机制，加大执法监管力度", false⟩
theorem rule_f73a5d331b4b_5 (xs : List Entry) :
    review check_f73a5d331b4b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f73a5d331b4b_5 x :=
  witness _ _
example : tests check_f73a5d331b4b_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第四条（节选）　县级以上地方人民政府应当加强对本行政区域内河道采砂管理工作的领导，做好组织、协调工作，及时解决河道采砂管理工作中的重大问题。
县级以上职责
-/
def check_eed328498255_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对本行政区域内河道采砂管理工作的领导，做好组织、协调工作，及时解决河道采砂管理工作中的重大问题", false⟩
theorem rule_eed328498255_4 (xs : List Entry) :
    review check_eed328498255_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eed328498255_4 x :=
  witness _ _
example : tests check_eed328498255_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助和配合县级以上地方人民政府水行政主管部门做好河道采砂管理工作。
乡镇和街道职责
-/
def check_eed328498255_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助和配合县级以上地方人民政府水行政主管部门做好河道采砂管理工作", false⟩
theorem rule_eed328498255_5 (xs : List Entry) :
    review check_eed328498255_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eed328498255_5 x :=
  witness _ _
example : tests check_eed328498255_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十三条（节选）　县级以上地方人民政府及其有关部门应当采取相应风险防范措施，维持泸沽湖合理水位，保障基本生态用水，维护水体的生态功能，保障水资源安全。
县级以上职责
-/
def check_1c156a77d699_13 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "采取相应风险防范措施，维持泸沽湖合理水位，保障基本生态用水，维护水体的生态功能，保障水资源安全", false⟩
theorem rule_1c156a77d699_13 (xs : List Entry) :
    review check_1c156a77d699_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c156a77d699_13 x :=
  witness _ _
example : tests check_1c156a77d699_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十条（节选）　任何单位和个人都不得破坏或者擅自占用泸沽湖的人文景观及土地、水域、滩涂、森林、动植物等自然资源。
普遍禁止
-/
def check_1c156a77d699_30 : Rule := ⟨.publicActors, "任何单位和个人都", "破坏或者擅自占用泸沽湖的人文景观及土地、水域、滩涂、森林、动植物等自然资源", true⟩
theorem rule_1c156a77d699_30 (xs : List Entry) :
    review check_1c156a77d699_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c156a77d699_30 x :=
  witness _ _
example : tests check_1c156a77d699_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第十二条（节选）　乡（镇）人民政府和街道办事处应当做好辖区内的测量标志保护工作。
乡镇和街道职责
-/
def check_1e26ca2df728_12 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "做好辖区内的测量标志保护工作", false⟩
theorem rule_1e26ca2df728_12 (xs : List Entry) :
    review check_1e26ca2df728_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e26ca2df728_12 x :=
  witness _ _
example : tests check_1e26ca2df728_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第三十三条（节选）　县级以上地方人民政府和测绘地理信息、教育、网信等部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识。
县级以上职责
-/
def check_1e26ca2df728_33 : Rule := ⟨.countyUp, "县级以上地方人民政府和测绘地理信息、教育、网信等部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识", false⟩
theorem rule_1e26ca2df728_33 (xs : List Entry) :
    review check_1e26ca2df728_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e26ca2df728_33 x :=
  witness _ _
example : tests check_1e26ca2df728_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第三十七条（节选）　县级以上地方人民政府测绘地理信息、新闻出版、广电、网信等有关部门应当加强对地图编制、出版、展示、登载等活动及互联网地图服务的监督管理，保证地图质量。
县级以上职责
-/
def check_1e26ca2df728_37 : Rule := ⟨.countyUp, "县级以上地方人民政府测绘地理信息、新闻出版、广电、网信等有关部门", "加强对地图编制、出版、展示、登载等活动及互联网地图服务的监督管理，保证地图质量", false⟩
theorem rule_1e26ca2df728_37 (xs : List Entry) :
    review check_1e26ca2df728_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e26ca2df728_37 x :=
  witness _ _
example : tests check_1e26ca2df728_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第九条（节选）　地方各级人民政府和有关部门应当制定第一责任人、主要责任人和其他责任人消防安全重点工作任务清单。
各级职责
-/
def check_f0d06874fe7c_9 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门", "制定第一责任人、主要责任人和其他责任人消防安全重点工作任务清单", false⟩
theorem rule_f0d06874fe7c_9 (xs : List Entry) :
    review check_f0d06874fe7c_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0d06874fe7c_9 x :=
  witness _ _
example : tests check_f0d06874fe7c_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第六十五条（节选）　县级以上地方人民政府有关部门、消防救援部门应当按照规定将消防安全领域行政处罚信息纳入社会信用信息平台，依法实施守信激励、失信惩戒。
县级以上职责
-/
def check_f0d06874fe7c_65 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门、消防救援部门", "按照规定将消防安全领域行政处罚信息纳入社会信用信息平台，依法实施守信激励、失信惩戒", false⟩
theorem rule_f0d06874fe7c_65 (xs : List Entry) :
    review check_f0d06874fe7c_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0d06874fe7c_65 x :=
  witness _ _
example : tests check_f0d06874fe7c_65 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第十一条（节选）　地方各级人民政府应当落实湿地面积总量管控目标要求，采取措施保持湿地面积稳定。
各级职责
-/
def check_885e8e373a45_11 : Rule := ⟨.localLevels, "地方各级人民政府", "落实湿地面积总量管控目标要求，采取措施保持湿地面积稳定", false⟩
theorem rule_885e8e373a45_11 (xs : List Entry) :
    review check_885e8e373a45_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_885e8e373a45_11 x :=
  witness _ _
example : tests check_885e8e373a45_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第十五条（节选）　任何单位和个人不得擅自移动或者破坏湿地保护标志和设施。
普遍禁止
-/
def check_885e8e373a45_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏湿地保护标志和设施", true⟩
theorem rule_885e8e373a45_15 (xs : List Entry) :
    review check_885e8e373a45_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_885e8e373a45_15 x :=
  witness _ _
example : tests check_885e8e373a45_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第三条（节选）　县级以上地方人民政府应当加强对烟草专卖工作的领导，建立健全烟草专卖监督管理协作联动机制和部门间委托执法工作机制。
县级以上职责
-/
def check_faf0861f09f6_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对烟草专卖工作的领导，建立健全烟草专卖监督管理协作联动机制和部门间委托执法工作机制", false⟩
theorem rule_faf0861f09f6_3 (xs : List Entry) :
    review check_faf0861f09f6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_faf0861f09f6_3 x :=
  witness _ _
example : tests check_faf0861f09f6_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当按照职责对本区域内燃气安全生产进行监督检查，开展日常巡查、隐患上报，协助有关部门开展燃气宣传教育、督促整改等相关工作。
乡镇和街道职责
-/
def check_ce5c5d4d2554_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "按照职责对本区域内燃气安全生产进行监督检查，开展日常巡查、隐患上报，协助有关部门开展燃气宣传教育、督促整改等相关工作", false⟩
theorem rule_ce5c5d4d2554_4 (xs : List Entry) :
    review check_ce5c5d4d2554_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5c5d4d2554_4 x :=
  witness _ _
example : tests check_ce5c5d4d2554_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第十五条（节选）　县级以上地方人民政府燃气管理部门应当按照安全节约、就近就便、方便群众的原则，及时协调相关燃气经营企业，确保行政区划边界周边区域农村集中居住点的燃气供应。
县级以上职责
-/
def check_ce5c5d4d2554_15 : Rule := ⟨.countyUp, "县级以上地方人民政府燃气管理部门", "按照安全节约、就近就便、方便群众的原则，及时协调相关燃气经营企业，确保行政区划边界周边区域农村集中居住点的燃气供应", false⟩
theorem rule_ce5c5d4d2554_15 (xs : List Entry) :
    review check_ce5c5d4d2554_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5c5d4d2554_15 x :=
  witness _ _
example : tests check_ce5c5d4d2554_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第十六条（节选）　县级以上地方人民政府卫生健康、中医药、疾病预防控制等主管部门应当指导医疗卫生机构和医疗卫生人员开展健康科普，建立健全开展健康科普的激励机制。
县级以上职责
-/
def check_8e0aa98900ac_16 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康、中医药、疾病预防控制等主管部门", "指导医疗卫生机构和医疗卫生人员开展健康科普，建立健全开展健康科普的激励机制", false⟩
theorem rule_8e0aa98900ac_16 (xs : List Entry) :
    review check_8e0aa98900ac_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e0aa98900ac_16 x :=
  witness _ _
example : tests check_8e0aa98900ac_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十四条（节选）　县级以上地方人民政府体育主管部门应当会同相关部门按照规划建设公共体育场馆及健身设施。
县级以上职责
-/
def check_8e0aa98900ac_24 : Rule := ⟨.countyUp, "县级以上地方人民政府体育主管部门", "会同相关部门按照规划建设公共体育场馆及健身设施", false⟩
theorem rule_8e0aa98900ac_24 (xs : List Entry) :
    review check_8e0aa98900ac_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e0aa98900ac_24 x :=
  witness _ _
example : tests check_8e0aa98900ac_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第四十二条（节选）　县级以上地方人民政府卫生健康主管部门、疾病预防控制主管部门应当针对本地区重点慢性非传染性疾病、传染性疾病、地方病、食源性疾病和主要健康危险因素，开展监测、筛查、干预等专项防控工作。
县级以上职责
-/
def check_8e0aa98900ac_42 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康主管部门、疾病预防控制主管部门", "针对本地区重点慢性非传染性疾病、传染性疾病、地方病、食源性疾病和主要健康危险因素，开展监测、筛查、干预等专项防控工作", false⟩
theorem rule_8e0aa98900ac_42 (xs : List Entry) :
    review check_8e0aa98900ac_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e0aa98900ac_42 x :=
  witness _ _
example : tests check_8e0aa98900ac_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十三条（节选）　县级以上地方人民政府卫生健康、教育、科技、人力资源社会保障等主管部门应当加强爱国卫生与健康促进队伍建设，支持高等学校和科研机构开设相关课程，开展专业学科建设、理论研究和实践活动，完善相关专业技术职称评审制度。
县级以上职责
-/
def check_8e0aa98900ac_53 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康、教育、科技、人力资源社会保障等主管部门", "加强爱国卫生与健康促进队伍建设，支持高等学校和科研机构开设相关课程，开展专业学科建设、理论研究和实践活动，完善相关专业技术职称评审制度", false⟩
theorem rule_8e0aa98900ac_53 (xs : List Entry) :
    review check_8e0aa98900ac_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e0aa98900ac_53 x :=
  witness _ _
example : tests check_8e0aa98900ac_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十四条（节选）　任何单位和个人不得强制物业服务人代收代缴有关费用或者要求物业服务人提供无偿服务。
普遍禁止
-/
def check_c3961b007c34_84 : Rule := ⟨.publicActors, "任何单位和个人", "强制物业服务人代收代缴有关费用或者要求物业服务人提供无偿服务", true⟩
theorem rule_c3961b007c34_84 (xs : List Entry) :
    review check_c3961b007c34_84 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c3961b007c34_84 x :=
  witness _ _
example : tests check_c3961b007c34_84 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十一条（节选）　县级以上地方人民政府应当根据本区域主体功能定位，结合不同区域功能、经济社会发展和环境保护的需要确定环境功能区划，并执行相应的环境质量标准、污染物排放标准和管控规定。
县级以上职责
-/
def check_e344322d1fe5_11 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据本区域主体功能定位，结合不同区域功能、经济社会发展和环境保护的需要确定环境功能区划，并执行相应的环境质量标准、污染物排放标准和管控规定", false⟩
theorem rule_e344322d1fe5_11 (xs : List Entry) :
    review check_e344322d1fe5_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e344322d1fe5_11 x :=
  witness _ _
example : tests check_e344322d1fe5_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十四条（节选）　地方各级人民政府应当依法推行清洁生产和发展循环经济。
各级职责
-/
def check_e344322d1fe5_14 : Rule := ⟨.localLevels, "地方各级人民政府", "依法推行清洁生产和发展循环经济", false⟩
theorem rule_e344322d1fe5_14 (xs : List Entry) :
    review check_e344322d1fe5_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e344322d1fe5_14 x :=
  witness _ _
example : tests check_e344322d1fe5_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十五条（节选）　县级以上地方人民政府应当将环境保护目标完成情况纳入对本级人民政府负有环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，将相关部门环境保护履职尽责情况纳入年度部门绩效考核。
县级以上职责
-/
def check_e344322d1fe5_25 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将环境保护目标完成情况纳入对本级人民政府负有环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，将相关部门环境保护履职尽责情况纳入年度部门绩效考核", false⟩
theorem rule_e344322d1fe5_25 (xs : List Entry) :
    review check_e344322d1fe5_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e344322d1fe5_25 x :=
  witness _ _
example : tests check_e344322d1fe5_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十八条（节选）　任何单位和个人不得生产、销售或者转移、使用严重污染环境的工艺、设备和产品。
普遍禁止
-/
def check_e344322d1fe5_48 : Rule := ⟨.publicActors, "任何单位和个人", "生产、销售或者转移、使用严重污染环境的工艺、设备和产品", true⟩
theorem rule_e344322d1fe5_48 (xs : List Entry) :
    review check_e344322d1fe5_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e344322d1fe5_48 x :=
  witness _ _
example : tests check_e344322d1fe5_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第六十一条（节选）　县级以上地方人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门应当建立危险废物收集、运输、利用、处置全过程环境监督管理体系。
县级以上职责
-/
def check_e344322d1fe5_61 : Rule := ⟨.countyUp, "县级以上地方人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门", "建立危险废物收集、运输、利用、处置全过程环境监督管理体系", false⟩
theorem rule_e344322d1fe5_61 (xs : List Entry) :
    review check_e344322d1fe5_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e344322d1fe5_61 x :=
  witness _ _
example : tests check_e344322d1fe5_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十一条（节选）　任何单位和个人不得毁损、改装或者擅自移动、更换用电计量装置。
普遍禁止
-/
def check_3d0f2a230e2c_31 : Rule := ⟨.publicActors, "任何单位和个人", "毁损、改装或者擅自移动、更换用电计量装置", true⟩
theorem rule_3d0f2a230e2c_31 (xs : List Entry) :
    review check_3d0f2a230e2c_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d0f2a230e2c_31 x :=
  witness _ _
example : tests check_3d0f2a230e2c_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十八条（节选）　县级以上地方人民政府电力管理部门应当制定电力设施突发事件应急预案，报本级人民政府备案。
县级以上职责
-/
def check_3d0f2a230e2c_38 : Rule := ⟨.countyUp, "县级以上地方人民政府电力管理部门", "制定电力设施突发事件应急预案，报本级人民政府备案", false⟩
theorem rule_3d0f2a230e2c_38 (xs : List Entry) :
    review check_3d0f2a230e2c_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d0f2a230e2c_38 x :=
  witness _ _
example : tests check_3d0f2a230e2c_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第五条（节选）　县级以上地方人民政府住房城乡建设、交通运输、水行政等有关部门应当按照各自职责，负责涉及电梯的建设项目工程质量安全监督管理工作。
县级以上职责
-/
def check_435a94e3f23a_5 : Rule := ⟨.countyUp, "县级以上地方人民政府住房城乡建设、交通运输、水行政等有关部门", "按照各自职责，负责涉及电梯的建设项目工程质量安全监督管理工作", false⟩
theorem rule_435a94e3f23a_5 (xs : List Entry) :
    review check_435a94e3f23a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_435a94e3f23a_5 x :=
  witness _ _
example : tests check_435a94e3f23a_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第十条（节选）　县级以上地方人民政府教育、人力资源社会保障、市场监管等有关部门应当加强电梯相关专业技能人才培养，支持企业、高等学校、职业学校设立电梯相关产教融合实训基地、工匠人才创新工作室等技能人才培养平台。
县级以上职责
-/
def check_435a94e3f23a_10 : Rule := ⟨.countyUp, "县级以上地方人民政府教育、人力资源社会保障、市场监管等有关部门", "加强电梯相关专业技能人才培养，支持企业、高等学校、职业学校设立电梯相关产教融合实训基地、工匠人才创新工作室等技能人才培养平台", false⟩
theorem rule_435a94e3f23a_10 (xs : List Entry) :
    review check_435a94e3f23a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_435a94e3f23a_10 x :=
  witness _ _
example : tests check_435a94e3f23a_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第六条（节选）　县级以上地方人民政府盐业主管部门应当会同文化和旅游、市场监管等部门保护和合理利用盐业文化遗产，规范和指导展示传统制盐工艺的现场制售盐产品，以盐文化为载体发展地方特色旅游。
县级以上职责
-/
def check_1e9cd5f54d14_6 : Rule := ⟨.countyUp, "县级以上地方人民政府盐业主管部门", "会同文化和旅游、市场监管等部门保护和合理利用盐业文化遗产，规范和指导展示传统制盐工艺的现场制售盐产品，以盐文化为载体发展地方特色旅游", false⟩
theorem rule_1e9cd5f54d14_6 (xs : List Entry) :
    review check_1e9cd5f54d14_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e9cd5f54d14_6 x :=
  witness _ _
example : tests check_1e9cd5f54d14_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
