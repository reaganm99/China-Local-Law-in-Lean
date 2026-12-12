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

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十条（节选）　任何单位和个人不得违法占用和改变规划预留的变电站、配电房、电力线路等供电设施用地。
普遍禁止
-/
def check_29dd1a75d8ad_10 : Rule := ⟨.publicActors, "任何单位和个人", "违法占用和改变规划预留的变电站、配电房、电力线路等供电设施用地", true⟩
theorem rule_29dd1a75d8ad_10 (xs : List Entry) :
    review check_29dd1a75d8ad_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29dd1a75d8ad_10 x :=
  witness _ _
example : tests check_29dd1a75d8ad_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十六条（节选）　任何单位和个人不得擅自拆除、迁移或者损毁通信网、广播电视网、互联网等公共信息基础设施。
普遍禁止
-/
def check_ee33a9bef93f_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移或者损毁通信网、广播电视网、互联网等公共信息基础设施", true⟩
theorem rule_ee33a9bef93f_16 (xs : List Entry) :
    review check_ee33a9bef93f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee33a9bef93f_16 x :=
  witness _ _
example : tests check_ee33a9bef93f_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第六条（节选）　各级人民政府以及体育、教育等有关部门应当加强全民健身宣传，普及全民健身知识，推广科学的健身方法，支持全民健身科学研究。
各级职责
-/
def check_f8e710213dd4_6 : Rule := ⟨.localLevels, "各级人民政府以及体育、教育等有关部门", "加强全民健身宣传，普及全民健身知识，推广科学的健身方法，支持全民健身科学研究", false⟩
theorem rule_f8e710213dd4_6 (xs : List Entry) :
    review check_f8e710213dd4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8e710213dd4_6 x :=
  witness _ _
example : tests check_f8e710213dd4_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第八条（节选）　各级人民政府应当按照《国家体育锻炼标准》和《普通人群体育锻炼标准》，推动全民健身活动的开展。
各级职责
-/
def check_f8e710213dd4_8 : Rule := ⟨.localLevels, "各级人民政府", "按照《国家体育锻炼标准》和《普通人群体育锻炼标准》，推动全民健身活动的开展", false⟩
theorem rule_f8e710213dd4_8 (xs : List Entry) :
    review check_f8e710213dd4_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8e710213dd4_8 x :=
  witness _ _
example : tests check_f8e710213dd4_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十六条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
普遍禁止
-/
def check_f9130055c8cc_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志", true⟩
theorem rule_f9130055c8cc_26 (xs : List Entry) :
    review check_f9130055c8cc_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9130055c8cc_26 x :=
  witness _ _
example : tests check_f9130055c8cc_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第七条（节选）　居民委员会、村民委员会应当将反餐饮浪费纳入社区居民公约、村规民约，协助做好反餐饮浪费工作。
村居委员会职责
-/
def check_dda2d2695802_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "将反餐饮浪费纳入社区居民公约、村规民约，协助做好反餐饮浪费工作", false⟩
theorem rule_dda2d2695802_7 (xs : List Entry) :
    review check_dda2d2695802_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dda2d2695802_7 x :=
  witness _ _
example : tests check_dda2d2695802_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三条（节选）　任何单位和个人都应当遵守国土空间规划，服从规划管理。
普遍义务
-/
def check_394abda6a156_3 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守国土空间规划，服从规划管理", false⟩
theorem rule_394abda6a156_3 (xs : List Entry) :
    review check_394abda6a156_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_394abda6a156_3 x :=
  witness _ _
example : tests check_394abda6a156_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十七条（节选）　各级人民政府应当积极推广城市公共艺术。
各级职责
-/
def check_394abda6a156_27 : Rule := ⟨.localLevels, "各级人民政府", "积极推广城市公共艺术", false⟩
theorem rule_394abda6a156_27 (xs : List Entry) :
    review check_394abda6a156_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_394abda6a156_27 x :=
  witness _ _
example : tests check_394abda6a156_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十一条（节选）　任何单位和个人不得违法侵占储备土地。
普遍禁止
-/
def check_394abda6a156_31 : Rule := ⟨.publicActors, "任何单位和个人", "违法侵占储备土地", true⟩
theorem rule_394abda6a156_31 (xs : List Entry) :
    review check_394abda6a156_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_394abda6a156_31 x :=
  witness _ _
example : tests check_394abda6a156_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三条（节选）　居民委员会、村民委员会应当协助各级人民政府、街道办事处做好妇女权益保障工作。
村居委员会职责
-/
def check_9b8b8c0ce158_3 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助各级人民政府、街道办事处做好妇女权益保障工作", false⟩
theorem rule_9b8b8c0ce158_3 (xs : List Entry) :
    review check_9b8b8c0ce158_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b8b8c0ce158_3 x :=
  witness _ _
example : tests check_9b8b8c0ce158_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三条（节选）　居民委员会、村民委员会应当依法协助开展学校安全工作。
村居委员会职责
-/
def check_ae4730b3c2da_3 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法协助开展学校安全工作", false⟩
theorem rule_ae4730b3c2da_3 (xs : List Entry) :
    review check_ae4730b3c2da_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae4730b3c2da_3 x :=
  witness _ _
example : tests check_ae4730b3c2da_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三条（节选）　任何组织和个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康、妨碍国家教育制度以及其他损害国家利益、社会公共利益和公民合法权益等违法活动。
普遍禁止
-/
def check_e73e734fcea9_3 : Rule := ⟨.publicActors, "任何组织和个人", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康、妨碍国家教育制度以及其他损害国家利益、社会公共利益和公民合法权益等违法活动", true⟩
theorem rule_e73e734fcea9_3 (xs : List Entry) :
    review check_e73e734fcea9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e73e734fcea9_3 x :=
  witness _ _
example : tests check_e73e734fcea9_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第六条（节选）　村民委员会、居民委员会应当依法协助人民政府管理宗教事务，开展法律法规和宗教政策宣传，协助处理与宗教活动场所、信教公民有关的矛盾纠纷，及时向当地人民政府、宗教事务部门或者有关部门报告非法宗教组织、非法传教人员、非法宗教活动以及利用宗教干预基层公共事务等情况，协助有关部门查处涉及宗教事务的违法行为。
村居委员会职责
-/
def check_e73e734fcea9_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助人民政府管理宗教事务，开展法律法规和宗教政策宣传，协助处理与宗教活动场所、信教公民有关的矛盾纠纷，及时向当地人民政府、宗教事务部门或者有关部门报告非法宗教组织、非法传教人员、非法宗教活动以及利用宗教干预基层公共事务等情况，协助有关部门查处涉及宗教事务的违法行为", false⟩
theorem rule_e73e734fcea9_6 (xs : List Entry) :
    review check_e73e734fcea9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e73e734fcea9_6 x :=
  witness _ _
example : tests check_e73e734fcea9_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_74b8b6e1b7e0_2 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_74b8b6e1b7e0_2 (xs : List Entry) :
    review check_74b8b6e1b7e0_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74b8b6e1b7e0_2 x :=
  witness _ _
example : tests check_74b8b6e1b7e0_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十二条（节选）　任何单位和个人不得将垃圾扫入下水道或者堆积在人行道、马路、花坛、绿化带。
普遍禁止
-/
def check_96bfb17d468d_32 : Rule := ⟨.publicActors, "任何单位和个人", "将垃圾扫入下水道或者堆积在人行道、马路、花坛、绿化带", true⟩
theorem rule_96bfb17d468d_32 (xs : List Entry) :
    review check_96bfb17d468d_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96bfb17d468d_32 x :=
  witness _ _
example : tests check_96bfb17d468d_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十三条（节选）　村民委员会、居民委员会应当建立健全本村、本社区平安建设联防联控等工作制度，将平安建设相关要求纳入村规民约或者社区公约，引导村民、居民参与平安建设活动。
村居委员会职责
-/
def check_139a36455d9b_43 : Rule := ⟨.committees, "村民委员会、居民委员会", "建立健全本村、本社区平安建设联防联控等工作制度，将平安建设相关要求纳入村规民约或者社区公约，引导村民、居民参与平安建设活动", false⟩
theorem rule_139a36455d9b_43 (xs : List Entry) :
    review check_139a36455d9b_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_139a36455d9b_43 x :=
  witness _ _
example : tests check_139a36455d9b_43 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十九条（节选）　各级人民政府、相关部门应当把平安建设成效和年度考核结果，以及市、区平安建设组织协调机构通报、约谈、挂牌督办等情况纳入领导班子和领导干部政绩考核指标。
各级职责
-/
def check_139a36455d9b_49 : Rule := ⟨.localLevels, "各级人民政府、相关部门", "把平安建设成效和年度考核结果，以及市、区平安建设组织协调机构通报、约谈、挂牌督办等情况纳入领导班子和领导干部政绩考核指标", false⟩
theorem rule_139a36455d9b_49 (xs : List Entry) :
    review check_139a36455d9b_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_139a36455d9b_49 x :=
  witness _ _
example : tests check_139a36455d9b_49 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第九条（节选）　任何单位和个人不得擅自改变幼儿园规划建设用地的使用性质。
普遍禁止
-/
def check_9d783a2744d0_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变幼儿园规划建设用地的使用性质", true⟩
theorem rule_9d783a2744d0_9 (xs : List Entry) :
    review check_9d783a2744d0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d783a2744d0_9 x :=
  witness _ _
example : tests check_9d783a2744d0_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第六条（节选）　居民委员会、村民委员会应当协助做好排水管理工作，加强依法排水宣传，督促有关单位和个人按要求配建自用排水设施并接驳至周边公共排水设施。
村居委员会职责
-/
def check_a15888d3b283_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好排水管理工作，加强依法排水宣传，督促有关单位和个人按要求配建自用排水设施并接驳至周边公共排水设施", false⟩
theorem rule_a15888d3b283_6 (xs : List Entry) :
    review check_a15888d3b283_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a15888d3b283_6 x :=
  witness _ _
example : tests check_a15888d3b283_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十三条（节选）　任何组织和个人不得克扣、侵占、挪用、贪污教育经费。
普遍禁止
-/
def check_82e2f0530a7e_23 : Rule := ⟨.publicActors, "任何组织和个人", "克扣、侵占、挪用、贪污教育经费", true⟩
theorem rule_82e2f0530a7e_23 (xs : List Entry) :
    review check_82e2f0530a7e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82e2f0530a7e_23 x :=
  witness _ _
example : tests check_82e2f0530a7e_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十三条（节选）　任何单位或者个人不得违反法律、法规的规定，向旅游经营者收费、摊派或者对其进行检查。
普遍禁止
-/
def check_f7b9a5611aae_33 : Rule := ⟨.publicActors, "任何单位或者个人", "违反法律、法规的规定，向旅游经营者收费、摊派或者对其进行检查", true⟩
theorem rule_f7b9a5611aae_33 (xs : List Entry) :
    review check_f7b9a5611aae_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7b9a5611aae_33 x :=
  witness _ _
example : tests check_f7b9a5611aae_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第十三条（节选）　任何单位和个人不得破坏或者擅自拆除、更换取水计量设施。
普遍禁止
-/
def check_ec3525720597_13 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自拆除、更换取水计量设施", true⟩
theorem rule_ec3525720597_13 (xs : List Entry) :
    review check_ec3525720597_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec3525720597_13 x :=
  witness _ _
example : tests check_ec3525720597_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三十条（节选）　各级人民政府应当组织对公共排水设施的规划和建设，加快公共排水设施的改造进程，提高城市污水集中处理能力和内涝防治能力。
各级职责
-/
def check_ec3525720597_30 : Rule := ⟨.localLevels, "各级人民政府", "组织对公共排水设施的规划和建设，加快公共排水设施的改造进程，提高城市污水集中处理能力和内涝防治能力", false⟩
theorem rule_ec3525720597_30 (xs : List Entry) :
    review check_ec3525720597_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec3525720597_30 x :=
  witness _ _
example : tests check_ec3525720597_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十九条（节选）　任何单位和个人不得在市区主要水域的市容环境卫生管理范围内经营餐饮业，具体范围由市人民政府划定并向社会公布。
普遍禁止
-/
def check_d3b001ac09d2_29 : Rule := ⟨.publicActors, "任何单位和个人", "在市区主要水域的市容环境卫生管理范围内经营餐饮业，具体范围由市人民政府划定并向社会公布", true⟩
theorem rule_d3b001ac09d2_29 (xs : List Entry) :
    review check_d3b001ac09d2_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3b001ac09d2_29 x :=
  witness _ _
example : tests check_d3b001ac09d2_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第四条（节选）　村民委员会、居民委员会应当按照规定建设微型消防站，协助做好消防安全网格化管理，开展防火安全检查，及时向镇人民政府、街道办事处报告不能立即消除的火灾隐患。
村居委员会职责
-/
def check_6ed59a425910_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "按照规定建设微型消防站，协助做好消防安全网格化管理，开展防火安全检查，及时向镇人民政府、街道办事处报告不能立即消除的火灾隐患", false⟩
theorem rule_6ed59a425910_4 (xs : List Entry) :
    review check_6ed59a425910_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ed59a425910_4 x :=
  witness _ _
example : tests check_6ed59a425910_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三条（节选）　各级人民政府应当建立健全综合协调、分部门实施的湿地保护管理体制，将湿地保护、管理所需经费列入本级财政预算，保障湿地保护建设项目和管理工作所需的资金投入。
各级职责
-/
def check_67d15eb20b3b_3 : Rule := ⟨.localLevels, "各级人民政府", "建立健全综合协调、分部门实施的湿地保护管理体制，将湿地保护、管理所需经费列入本级财政预算，保障湿地保护建设项目和管理工作所需的资金投入", false⟩
theorem rule_67d15eb20b3b_3 (xs : List Entry) :
    review check_67d15eb20b3b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67d15eb20b3b_3 x :=
  witness _ _
example : tests check_67d15eb20b3b_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第十四条（节选）　任何单位和个人不得围蔽、侵占、毁损、擅自拆除、暗埋或者移动管道燃气设施。
普遍禁止
-/
def check_bec106dd19b2_14 : Rule := ⟨.publicActors, "任何单位和个人", "围蔽、侵占、毁损、擅自拆除、暗埋或者移动管道燃气设施", true⟩
theorem rule_bec106dd19b2_14 (xs : List Entry) :
    review check_bec106dd19b2_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bec106dd19b2_14 x :=
  witness _ _
example : tests check_bec106dd19b2_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第四十六条（节选）　任何单位或者个人不得阻挠业主依法召开业主大会会议或者成立业主委员会。
普遍禁止
-/
def check_0297df22a88d_46 : Rule := ⟨.publicActors, "任何单位或者个人", "阻挠业主依法召开业主大会会议或者成立业主委员会", true⟩
theorem rule_0297df22a88d_46 (xs : List Entry) :
    review check_0297df22a88d_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0297df22a88d_46 x :=
  witness _ _
example : tests check_0297df22a88d_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十一条（节选）　任何单位和个人不得擅自改变生态公益林林地用途。
普遍禁止
-/
def check_94541b94951b_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变生态公益林林地用途", true⟩
theorem rule_94541b94951b_21 (xs : List Entry) :
    review check_94541b94951b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94541b94951b_21 x :=
  witness _ _
example : tests check_94541b94951b_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第七条（节选）　村民委员会、居民委员会应当做好生活垃圾源头减量和分类投放的宣传、指导，将生活垃圾源头减量和分类投放纳入村规民约、社区居民公约，配合镇人民政府、街道办事处组织、动员、督促村民、居民开展生活垃圾源头减量和分类投放工作。
村居委员会职责
-/
def check_b0306e9adc9d_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "做好生活垃圾源头减量和分类投放的宣传、指导，将生活垃圾源头减量和分类投放纳入村规民约、社区居民公约，配合镇人民政府、街道办事处组织、动员、督促村民、居民开展生活垃圾源头减量和分类投放工作", false⟩
theorem rule_b0306e9adc9d_7 (xs : List Entry) :
    review check_b0306e9adc9d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0306e9adc9d_7 x :=
  witness _ _
example : tests check_b0306e9adc9d_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第七条（节选）　村民委员会、居民委员会应当协助有关部门、镇人民政府、街道办事处做好基层公共服务和社会治理工作，依法调解民间纠纷。
村居委员会职责
-/
def check_ebb6bed89426_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助有关部门、镇人民政府、街道办事处做好基层公共服务和社会治理工作，依法调解民间纠纷", false⟩
theorem rule_ebb6bed89426_7 (xs : List Entry) :
    review check_ebb6bed89426_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ebb6bed89426_7 x :=
  witness _ _
example : tests check_ebb6bed89426_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
