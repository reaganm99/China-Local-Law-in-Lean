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

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当采取措施做好本区域的水土保持工作。
乡镇和街道职责
-/
def check_278d154d3bcf_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "采取措施做好本区域的水土保持工作", false⟩
theorem rule_278d154d3bcf_4 (xs : List Entry) :
    review check_278d154d3bcf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_278d154d3bcf_4 x :=
  witness _ _
example : tests check_278d154d3bcf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第二十三条（节选）　县级以上人民政府水行政主管部门应当建立健全日常巡查、跟踪检查和违法行为举报制度，及时制止和查处违反水土保持法律、法规行为。
县级以上职责
-/
def check_278d154d3bcf_23 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "建立健全日常巡查、跟踪检查和违法行为举报制度，及时制止和查处违反水土保持法律、法规行为", false⟩
theorem rule_278d154d3bcf_23 (xs : List Entry) :
    review check_278d154d3bcf_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_278d154d3bcf_23 x :=
  witness _ _
example : tests check_278d154d3bcf_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第七条（节选）　县级以上人民政府应当加强对水资源规划编制工作的指导、监督和协调。
县级以上职责
-/
def check_516d8b90dda1_7 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对水资源规划编制工作的指导、监督和协调", false⟩
theorem rule_516d8b90dda1_7 (xs : List Entry) :
    review check_516d8b90dda1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_516d8b90dda1_7 x :=
  witness _ _
example : tests check_516d8b90dda1_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十三条（节选）　各级人民政府应当积极开发、推广节水先进实用技术和设施，加强节水管理，修建、改造节水工程设施，加强取用水计量设施建设，严格控制高耗水产业的发展。
各级职责
-/
def check_516d8b90dda1_33 : Rule := ⟨.localLevels, "各级人民政府", "积极开发、推广节水先进实用技术和设施，加强节水管理，修建、改造节水工程设施，加强取用水计量设施建设，严格控制高耗水产业的发展", false⟩
theorem rule_516d8b90dda1_33 (xs : List Entry) :
    review check_516d8b90dda1_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_516d8b90dda1_33 x :=
  witness _ _
example : tests check_516d8b90dda1_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第五条（节选）　村（居）民委员会应当协助当地人民政府做好老年人权益保障工作，依法维护老年人合法权益，组织开展有益于老年人身心健康的活动。
村居委员会职责
-/
def check_ae7d3f2562ee_5 : Rule := ⟨.committees, "村（居）民委员会", "协助当地人民政府做好老年人权益保障工作，依法维护老年人合法权益，组织开展有益于老年人身心健康的活动", false⟩
theorem rule_ae7d3f2562ee_5 (xs : List Entry) :
    review check_ae7d3f2562ee_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae7d3f2562ee_5 x :=
  witness _ _
example : tests check_ae7d3f2562ee_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十条（节选）　各级人民政府应当培育和扶持基层老年协会等老年人组织，提高老年人组织为老年人服务、参与社会事务的能力。
各级职责
-/
def check_ae7d3f2562ee_40 : Rule := ⟨.localLevels, "各级人民政府", "培育和扶持基层老年协会等老年人组织，提高老年人组织为老年人服务、参与社会事务的能力", false⟩
theorem rule_ae7d3f2562ee_40 (xs : List Entry) :
    review check_ae7d3f2562ee_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae7d3f2562ee_40 x :=
  witness _ _
example : tests check_ae7d3f2562ee_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十一条（节选）　各级人民政府应当将老年人才开发利用纳入人才建设规划，为老年人参与社会发展搭建平台、提供便利。
各级职责
-/
def check_ae7d3f2562ee_41 : Rule := ⟨.localLevels, "各级人民政府", "将老年人才开发利用纳入人才建设规划，为老年人参与社会发展搭建平台、提供便利", false⟩
theorem rule_ae7d3f2562ee_41 (xs : List Entry) :
    review check_ae7d3f2562ee_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae7d3f2562ee_41 x :=
  witness _ _
example : tests check_ae7d3f2562ee_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第四条（节选）　各级人民政府应当将发展职业教育纳入本行政区域内经济和社会发展规划，通过多种方式统筹配置和优化职业教育资源，加大对职业教育事业的经费投入，加强对发展职业教育的宣传和舆论引导，并实行职业教育发展目标考核责任制。
各级职责
-/
def check_f1126cabf11c_4 : Rule := ⟨.localLevels, "各级人民政府", "将发展职业教育纳入本行政区域内经济和社会发展规划，通过多种方式统筹配置和优化职业教育资源，加大对职业教育事业的经费投入，加强对发展职业教育的宣传和舆论引导，并实行职业教育发展目标考核责任制", false⟩
theorem rule_f1126cabf11c_4 (xs : List Entry) :
    review check_f1126cabf11c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1126cabf11c_4 x :=
  witness _ _
example : tests check_f1126cabf11c_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第二十九条（节选）　任何单位和个人不得平调、划拨或者非法征收职业学校和职业培训机构的财产、资金。
普遍禁止
-/
def check_f1126cabf11c_29 : Rule := ⟨.publicActors, "任何单位和个人", "平调、划拨或者非法征收职业学校和职业培训机构的财产、资金", true⟩
theorem rule_f1126cabf11c_29 (xs : List Entry) :
    review check_f1126cabf11c_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1126cabf11c_29 x :=
  witness _ _
example : tests check_f1126cabf11c_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第六条（节选）　各级人民政府应当将节能指标完成情况纳入经济社会发展综合评价体系，作为行政负责人综合考核评价和企业负责人业绩考核的重要内容。
各级职责
-/
def check_60eb3371f326_6 : Rule := ⟨.localLevels, "各级人民政府", "将节能指标完成情况纳入经济社会发展综合评价体系，作为行政负责人综合考核评价和企业负责人业绩考核的重要内容", false⟩
theorem rule_60eb3371f326_6 (xs : List Entry) :
    review check_60eb3371f326_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60eb3371f326_6 x :=
  witness _ _
example : tests check_60eb3371f326_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第二十三条（节选）　县级以上人民政府应当加强对本行政区域内重点用能单位节能情况的跟踪、指导和监督，定期公布重点用能单位能源利用状况。
县级以上职责
-/
def check_60eb3371f326_23 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域内重点用能单位节能情况的跟踪、指导和监督，定期公布重点用能单位能源利用状况", false⟩
theorem rule_60eb3371f326_23 (xs : List Entry) :
    review check_60eb3371f326_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60eb3371f326_23 x :=
  witness _ _
example : tests check_60eb3371f326_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第二十八条（节选）　县级以上人民政府工业行政主管部门应当加强工业节能监督管理，建立和完善行业准入标准，加快推进钢铁、有色、化工、建材等主要耗能行业结构调整和节能技术改造，关闭落后产能。
县级以上职责
-/
def check_60eb3371f326_28 : Rule := ⟨.countyUp, "县级以上人民政府工业行政主管部门", "加强工业节能监督管理，建立和完善行业准入标准，加快推进钢铁、有色、化工、建材等主要耗能行业结构调整和节能技术改造，关闭落后产能", false⟩
theorem rule_60eb3371f326_28 (xs : List Entry) :
    review check_60eb3371f326_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60eb3371f326_28 x :=
  witness _ _
example : tests check_60eb3371f326_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第三十八条（节选）　各级人民政府应当加强节能专项资金的监督和审计，提高节能专项资金使用效益。
各级职责
-/
def check_60eb3371f326_38 : Rule := ⟨.localLevels, "各级人民政府", "加强节能专项资金的监督和审计，提高节能专项资金使用效益", false⟩
theorem rule_60eb3371f326_38 (xs : List Entry) :
    review check_60eb3371f326_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60eb3371f326_38 x :=
  witness _ _
example : tests check_60eb3371f326_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十条（节选）　县级以上人民政府应当公布本行政区域内属国家和省重点保护的野生动物名录，以及有重要生态、科学、社会价值的陆生野生动物名录。
县级以上职责
-/
def check_5354f9d80627_10 : Rule := ⟨.countyUp, "县级以上人民政府", "公布本行政区域内属国家和省重点保护的野生动物名录，以及有重要生态、科学、社会价值的陆生野生动物名录", false⟩
theorem rule_5354f9d80627_10 (xs : List Entry) :
    review check_5354f9d80627_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5354f9d80627_10 x :=
  witness _ _
example : tests check_5354f9d80627_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第二十八条（节选）　各级人民政府应当采取多种形式，开发公益性岗位。
各级职责
-/
def check_436973e351c5_28 : Rule := ⟨.localLevels, "各级人民政府", "采取多种形式，开发公益性岗位", false⟩
theorem rule_436973e351c5_28 (xs : List Entry) :
    review check_436973e351c5_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_436973e351c5_28 x :=
  witness _ _
example : tests check_436973e351c5_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第五条（节选）　任何组织或者个人不得指定、委派或者撤换居民委员会成员。
普遍禁止
-/
def check_a588f2b4c5d3_5 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换居民委员会成员", true⟩
theorem rule_a588f2b4c5d3_5 (xs : List Entry) :
    review check_a588f2b4c5d3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a588f2b4c5d3_5 x :=
  witness _ _
example : tests check_a588f2b4c5d3_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十条（节选）　各级人民政府应当统筹规划和推进社会治安综合治理中心（工作站）规范化建设，推动社会治理资源、平台和服务向基层下沉，完善矛盾纠纷一站式多元调处化解机制。
各级职责
-/
def check_1f657c3caf6d_10 : Rule := ⟨.localLevels, "各级人民政府", "统筹规划和推进社会治安综合治理中心（工作站）规范化建设，推动社会治理资源、平台和服务向基层下沉，完善矛盾纠纷一站式多元调处化解机制", false⟩
theorem rule_1f657c3caf6d_10 (xs : List Entry) :
    review check_1f657c3caf6d_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f657c3caf6d_10 x :=
  witness _ _
example : tests check_1f657c3caf6d_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十九条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当构建人民调解、行政调解、司法调解相互衔接、协调联动的大调解工作格局，促进矛盾纠纷多元调处化解。
各级职责
-/
def check_1f657c3caf6d_19 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "构建人民调解、行政调解、司法调解相互衔接、协调联动的大调解工作格局，促进矛盾纠纷多元调处化解", false⟩
theorem rule_1f657c3caf6d_19 (xs : List Entry) :
    review check_1f657c3caf6d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f657c3caf6d_19 x :=
  witness _ _
example : tests check_1f657c3caf6d_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第二十三条（节选）　县级以上人民政府及有关部门、人民法院、人民检察院应当依法建立健全社会信用体系，强化守信激励和失信惩戒，发挥信用监督在矛盾纠纷化解中的作用，及时化解重点领域失信矛盾纠纷。
县级以上职责
-/
def check_1f657c3caf6d_23 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门、人民法院、人民检察院", "依法建立健全社会信用体系，强化守信激励和失信惩戒，发挥信用监督在矛盾纠纷化解中的作用，及时化解重点领域失信矛盾纠纷", false⟩
theorem rule_1f657c3caf6d_23 (xs : List Entry) :
    review check_1f657c3caf6d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f657c3caf6d_23 x :=
  witness _ _
example : tests check_1f657c3caf6d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第二十四条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当健全法律顾问和专家咨询制度，加强公共法律服务，推动依法化解矛盾纠纷。
各级职责
-/
def check_1f657c3caf6d_24 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "健全法律顾问和专家咨询制度，加强公共法律服务，推动依法化解矛盾纠纷", false⟩
theorem rule_1f657c3caf6d_24 (xs : List Entry) :
    review check_1f657c3caf6d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f657c3caf6d_24 x :=
  witness _ _
example : tests check_1f657c3caf6d_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十条（节选）　任何单位和个人不得非法干涉招标投标活动。
普遍禁止
-/
def check_6f4ef5f0be3e_20 : Rule := ⟨.publicActors, "任何单位和个人", "非法干涉招标投标活动", true⟩
theorem rule_6f4ef5f0be3e_20 (xs : List Entry) :
    review check_6f4ef5f0be3e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f4ef5f0be3e_20 x :=
  witness _ _
example : tests check_6f4ef5f0be3e_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十三条（节选）　县级以上人民政府征兵办公室应当建立健全军地集中办公制度，加强对工作人员的业务培训，保障征兵工作顺利开展。
县级以上职责
-/
def check_968c326561c4_13 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "建立健全军地集中办公制度，加强对工作人员的业务培训，保障征兵工作顺利开展", false⟩
theorem rule_968c326561c4_13 (xs : List Entry) :
    review check_968c326561c4_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968c326561c4_13 x :=
  witness _ _
example : tests check_968c326561c4_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十三条（节选）　县级以上人民政府征兵办公室应当会同卫生健康部门，指定符合条件和管理要求的医院或者体检机构设立征兵体检站，指导、抽查征兵体检站的设立、运行，并对参与体格检查的医务人员进行业务培训。
县级以上职责
-/
def check_968c326561c4_23 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "会同卫生健康部门，指定符合条件和管理要求的医院或者体检机构设立征兵体检站，指导、抽查征兵体检站的设立、运行，并对参与体格检查的医务人员进行业务培训", false⟩
theorem rule_968c326561c4_23 (xs : List Entry) :
    review check_968c326561c4_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968c326561c4_23 x :=
  witness _ _
example : tests check_968c326561c4_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十五条（节选）　县级以上人民政府征兵办公室应当会同卫生健康、医疗保障等部门，组织对应征公民进行病史信息筛查。
县级以上职责
-/
def check_968c326561c4_25 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "会同卫生健康、医疗保障等部门，组织对应征公民进行病史信息筛查", false⟩
theorem rule_968c326561c4_25 (xs : List Entry) :
    review check_968c326561c4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968c326561c4_25 x :=
  witness _ _
example : tests check_968c326561c4_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十条（节选）　县级以上人民政府征兵办公室应当加强征兵服务站规范化、标准化建设，建立健全工作制度，提高征兵工作服务水平。
县级以上职责
-/
def check_968c326561c4_40 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "加强征兵服务站规范化、标准化建设，建立健全工作制度，提高征兵工作服务水平", false⟩
theorem rule_968c326561c4_40 (xs : List Entry) :
    review check_968c326561c4_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968c326561c4_40 x :=
  witness _ _
example : tests check_968c326561c4_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第九条（节选）　各级人民政府及其有关部门应当采取多种形式开展志愿服务公益宣传，传播志愿服务文化，弘扬志愿精神，提升志愿服务水平。
各级职责
-/
def check_2ea001829bc1_9 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "采取多种形式开展志愿服务公益宣传，传播志愿服务文化，弘扬志愿精神，提升志愿服务水平", false⟩
theorem rule_2ea001829bc1_9 (xs : List Entry) :
    review check_2ea001829bc1_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ea001829bc1_9 x :=
  witness _ _
example : tests check_2ea001829bc1_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十四条（节选）　县级以上人民政府民政部门应当简化登记手续，提供便捷服务，并向社会公告依法登记的志愿服务组织的名称、住所、服务范围以及设立、变更、注销等信息。
县级以上职责
-/
def check_2ea001829bc1_14 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "简化登记手续，提供便捷服务，并向社会公告依法登记的志愿服务组织的名称、住所、服务范围以及设立、变更、注销等信息", false⟩
theorem rule_2ea001829bc1_14 (xs : List Entry) :
    review check_2ea001829bc1_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ea001829bc1_14 x :=
  witness _ _
example : tests check_2ea001829bc1_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助民政部门以及其他有关部门做好慈善相关工作，村（居）民委员会予以协助。
乡镇和街道职责
-/
def check_43035e93b678_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助民政部门以及其他有关部门做好慈善相关工作，村（居）民委员会予以协助", false⟩
theorem rule_43035e93b678_4 (xs : List Entry) :
    review check_43035e93b678_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43035e93b678_4 x :=
  witness _ _
example : tests check_43035e93b678_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第三条（节选）　县级以上人民政府应当将干旱灾害预防和抗旱减灾工作纳入国民经济和社会发展规划，加强干旱灾害预防和抗旱减灾基础设施建设，完善抗旱工程体系、指挥调度体系和服务体系。
县级以上职责
-/
def check_1adf542f1ca6_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将干旱灾害预防和抗旱减灾工作纳入国民经济和社会发展规划，加强干旱灾害预防和抗旱减灾基础设施建设，完善抗旱工程体系、指挥调度体系和服务体系", false⟩
theorem rule_1adf542f1ca6_3 (xs : List Entry) :
    review check_1adf542f1ca6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1adf542f1ca6_3 x :=
  witness _ _
example : tests check_1adf542f1ca6_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第六条（节选）　县级以上人民政府应当根据本行政区域用水总量控制指标和行业用水定额，鼓励易旱区调整农作物种植结构和面积、渔业及畜禽养殖种类和规模，限制易旱区高耗水工业项目建设和高耗水服务业发展。
县级以上职责
-/
def check_1adf542f1ca6_6 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本行政区域用水总量控制指标和行业用水定额，鼓励易旱区调整农作物种植结构和面积、渔业及畜禽养殖种类和规模，限制易旱区高耗水工业项目建设和高耗水服务业发展", false⟩
theorem rule_1adf542f1ca6_6 (xs : List Entry) :
    review check_1adf542f1ca6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1adf542f1ca6_6 x :=
  witness _ _
example : tests check_1adf542f1ca6_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十三条（节选）　县级以上人民政府应当整合民兵、预备役人员、农机作业人员、农技推广人员、防汛机动抢险队、农民专业合作社等农村基层服务力量，培育抗旱服务组织，根据抗旱服务组织公益性服务的开展情况，从政策、资金和技术等方面给予扶持。
县级以上职责
-/
def check_1adf542f1ca6_13 : Rule := ⟨.countyUp, "县级以上人民政府", "整合民兵、预备役人员、农机作业人员、农技推广人员、防汛机动抢险队、农民专业合作社等农村基层服务力量，培育抗旱服务组织，根据抗旱服务组织公益性服务的开展情况，从政策、资金和技术等方面给予扶持", false⟩
theorem rule_1adf542f1ca6_13 (xs : List Entry) :
    review check_1adf542f1ca6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1adf542f1ca6_13 x :=
  witness _ _
example : tests check_1adf542f1ca6_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第二十四条（节选）　各级人民政府及有关部门应当在信息咨询、人才引进、技术改造和技术服务、销售渠道等方面对少数民族企业提供帮助，扶持少数民族企业发展。
各级职责
-/
def check_862d13e5b518_24 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "在信息咨询、人才引进、技术改造和技术服务、销售渠道等方面对少数民族企业提供帮助，扶持少数民族企业发展", false⟩
theorem rule_862d13e5b518_24 (xs : List Entry) :
    review check_862d13e5b518_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_862d13e5b518_24 x :=
  witness _ _
example : tests check_862d13e5b518_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第六条（节选）　县级以上人民政府数据主管部门应当鼓励自然人、法人和非法人组织对数据进行深度加工和增值开发利用，支持市场主体研发数据技术、推进数据应用，发挥数据资源效益。
县级以上职责
-/
def check_20f8718c0a5b_6 : Rule := ⟨.countyUp, "县级以上人民政府数据主管部门", "鼓励自然人、法人和非法人组织对数据进行深度加工和增值开发利用，支持市场主体研发数据技术、推进数据应用，发挥数据资源效益", false⟩
theorem rule_20f8718c0a5b_6 (xs : List Entry) :
    review check_20f8718c0a5b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20f8718c0a5b_6 x :=
  witness _ _
example : tests check_20f8718c0a5b_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第三十三条（节选）　县级以上人民政府财政主管部门应当会同数据主管部门审查相关公共管理和服务机构的采购需求，实行统筹采购、集约共享。
县级以上职责
-/
def check_20f8718c0a5b_33 : Rule := ⟨.countyUp, "县级以上人民政府财政主管部门", "会同数据主管部门审查相关公共管理和服务机构的采购需求，实行统筹采购、集约共享", false⟩
theorem rule_20f8718c0a5b_33 (xs : List Entry) :
    review check_20f8718c0a5b_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20f8718c0a5b_33 x :=
  witness _ _
example : tests check_20f8718c0a5b_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第六十三条（节选）　县级以上人民政府及数据、网信等有关部门应当建立数据工作和数据处理活动投诉举报制度，公开投诉举报渠道，依法及时处理相关投诉举报。
县级以上职责
-/
def check_20f8718c0a5b_63 : Rule := ⟨.countyUp, "县级以上人民政府及数据、网信等有关部门", "建立数据工作和数据处理活动投诉举报制度，公开投诉举报渠道，依法及时处理相关投诉举报", false⟩
theorem rule_20f8718c0a5b_63 (xs : List Entry) :
    review check_20f8718c0a5b_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20f8718c0a5b_63 x :=
  witness _ _
example : tests check_20f8718c0a5b_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第十条（节选）　各级人民政府应当对本级人民政府编制的旅游规划予以公布。
各级职责
-/
def check_f1ee77ccddae_10 : Rule := ⟨.localLevels, "各级人民政府", "对本级人民政府编制的旅游规划予以公布", false⟩
theorem rule_f1ee77ccddae_10 (xs : List Entry) :
    review check_f1ee77ccddae_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1ee77ccddae_10 x :=
  witness _ _
example : tests check_f1ee77ccddae_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三十四条（节选）　任何单位和个人不得非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密。
普遍禁止
-/
def check_f1ee77ccddae_34 : Rule := ⟨.publicActors, "任何单位和个人", "非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密", true⟩
theorem rule_f1ee77ccddae_34 (xs : List Entry) :
    review check_f1ee77ccddae_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1ee77ccddae_34 x :=
  witness _ _
example : tests check_f1ee77ccddae_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十八条（节选）　任何单位或者个人不得擅自设置、使用无线电阻断、压制、干扰设备。
普遍禁止
-/
def check_f4f7a9a06d81_28 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置、使用无线电阻断、压制、干扰设备", true⟩
theorem rule_f4f7a9a06d81_28 (xs : List Entry) :
    review check_f4f7a9a06d81_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4f7a9a06d81_28 x :=
  witness _ _
example : tests check_f4f7a9a06d81_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第五条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_1fce0984abe0_5 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_1fce0984abe0_5 (xs : List Entry) :
    review check_1fce0984abe0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fce0984abe0_5 x :=
  witness _ _
example : tests check_1fce0984abe0_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第七条（节选）　任何组织或者个人不得向村民摊派选举工作经费。
普遍禁止
-/
def check_1fce0984abe0_7 : Rule := ⟨.publicActors, "任何组织或者个人", "向村民摊派选举工作经费", true⟩
theorem rule_1fce0984abe0_7 (xs : List Entry) :
    review check_1fce0984abe0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fce0984abe0_7 x :=
  witness _ _
example : tests check_1fce0984abe0_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三条（节选）　县级以上人民政府应当把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级政府预算，确保档案事业发展与国民经济和社会发展水平相适应。
县级以上职责
-/
def check_068a878dedaa_3 : Rule := ⟨.countyUp, "县级以上人民政府", "把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级政府预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_068a878dedaa_3 (xs : List Entry) :
    review check_068a878dedaa_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_068a878dedaa_3 x :=
  witness _ _
example : tests check_068a878dedaa_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当建立健全档案工作制度规范，指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_068a878dedaa_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全档案工作制度规范，指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导", false⟩
theorem rule_068a878dedaa_10 (xs : List Entry) :
    review check_068a878dedaa_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_068a878dedaa_10 x :=
  witness _ _
example : tests check_068a878dedaa_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十三条（节选）　县级以上人民政府应当制定优惠政策，鼓励社会资金采用多种模式投资既有建筑的节能改造，提供建筑节能服务。
县级以上职责
-/
def check_eb0208c26ead_23 : Rule := ⟨.countyUp, "县级以上人民政府", "制定优惠政策，鼓励社会资金采用多种模式投资既有建筑的节能改造，提供建筑节能服务", false⟩
theorem rule_eb0208c26ead_23 (xs : List Entry) :
    review check_eb0208c26ead_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb0208c26ead_23 x :=
  witness _ _
example : tests check_eb0208c26ead_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十七条（节选）　任何单位和个人不得侵占、损毁或者擅自移动气象灾害防御设施。
普遍禁止
-/
def check_8d472559ef07_17 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁或者擅自移动气象灾害防御设施", true⟩
theorem rule_8d472559ef07_17 (xs : List Entry) :
    review check_8d472559ef07_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d472559ef07_17 x :=
  witness _ _
example : tests check_8d472559ef07_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十六条（节选）　县级以上人民政府应当组织有关部门建立高风险区域、高敏感行业、高危人群气象灾害红色预警信号应对机制，推动气象灾害预警信号及时转化为气象灾害防御工作指令。
县级以上职责
-/
def check_8d472559ef07_26 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门建立高风险区域、高敏感行业、高危人群气象灾害红色预警信号应对机制，推动气象灾害预警信号及时转化为气象灾害防御工作指令", false⟩
theorem rule_8d472559ef07_26 (xs : List Entry) :
    review check_8d472559ef07_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d472559ef07_26 x :=
  witness _ _
example : tests check_8d472559ef07_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三十四条（节选）　各级人民政府应当将气象灾害防御工作所需经费列入财政预算，保证气象灾害监测预警、信息发布、应急指挥及灾害救助等防灾减灾方面的建设、运行、管理与维护经费，并根据经济社会发展和气象灾害防御工作的需要逐步增加。
各级职责
-/
def check_8d472559ef07_34 : Rule := ⟨.localLevels, "各级人民政府", "将气象灾害防御工作所需经费列入财政预算，保证气象灾害监测预警、信息发布、应急指挥及灾害救助等防灾减灾方面的建设、运行、管理与维护经费，并根据经济社会发展和气象灾害防御工作的需要逐步增加", false⟩
theorem rule_8d472559ef07_34 (xs : List Entry) :
    review check_8d472559ef07_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d472559ef07_34 x :=
  witness _ _
example : tests check_8d472559ef07_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当依法做好本辖区水利工程管理相关工作。
乡镇和街道职责
-/
def check_8fea2cc63fca_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本辖区水利工程管理相关工作", false⟩
theorem rule_8fea2cc63fca_3 (xs : List Entry) :
    review check_8fea2cc63fca_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fea2cc63fca_3 x :=
  witness _ _
example : tests check_8fea2cc63fca_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第五条（节选）　县级以上人民政府及其有关部门应当加强水利工程管理的宣传教育和信息公开，完善公众参与程序，建立健全投诉举报和处理制度。
县级以上职责
-/
def check_8fea2cc63fca_5 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强水利工程管理的宣传教育和信息公开，完善公众参与程序，建立健全投诉举报和处理制度", false⟩
theorem rule_8fea2cc63fca_5 (xs : List Entry) :
    review check_8fea2cc63fca_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fea2cc63fca_5 x :=
  witness _ _
example : tests check_8fea2cc63fca_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第六条（节选）　县级以上人民政府应当根据水利工程规模等级、所在地区、受益地区或者受影响地区等，组织制定水利工程分级分类名录，明确所管辖水利工程的主管部门及其监督管理职责，并向社会公布。
县级以上职责
-/
def check_8fea2cc63fca_6 : Rule := ⟨.countyUp, "县级以上人民政府", "根据水利工程规模等级、所在地区、受益地区或者受影响地区等，组织制定水利工程分级分类名录，明确所管辖水利工程的主管部门及其监督管理职责，并向社会公布", false⟩
theorem rule_8fea2cc63fca_6 (xs : List Entry) :
    review check_8fea2cc63fca_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fea2cc63fca_6 x :=
  witness _ _
example : tests check_8fea2cc63fca_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第二十五条（节选）　县级以上人民政府应当组织水行政等部门，制定所管辖水利工程管理范围和保护范围的具体划定方案，并向社会公布。
县级以上职责
-/
def check_8fea2cc63fca_25 : Rule := ⟨.countyUp, "县级以上人民政府", "组织水行政等部门，制定所管辖水利工程管理范围和保护范围的具体划定方案，并向社会公布", false⟩
theorem rule_8fea2cc63fca_25 (xs : List Entry) :
    review check_8fea2cc63fca_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fea2cc63fca_25 x :=
  witness _ _
example : tests check_8fea2cc63fca_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五条（节选）　县级以上人民政府应当每年向本级人民代表大会或者其常务委员会报告本行政区域的水污染防治工作。
县级以上职责
-/
def check_11584eabb1f8_5 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向本级人民代表大会或者其常务委员会报告本行政区域的水污染防治工作", false⟩
theorem rule_11584eabb1f8_5 (xs : List Entry) :
    review check_11584eabb1f8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11584eabb1f8_5 x :=
  witness _ _
example : tests check_11584eabb1f8_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十七条（节选）　县级以上人民政府应当加强饮用水水源地隔离防护设施建设，在饮用水水源保护区的边界设立明确的地理界标、护栏围网和明显的警示标志、宣传标语。
县级以上职责
-/
def check_11584eabb1f8_27 : Rule := ⟨.countyUp, "县级以上人民政府", "加强饮用水水源地隔离防护设施建设，在饮用水水源保护区的边界设立明确的地理界标、护栏围网和明显的警示标志、宣传标语", false⟩
theorem rule_11584eabb1f8_27 (xs : List Entry) :
    review check_11584eabb1f8_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11584eabb1f8_27 x :=
  witness _ _
example : tests check_11584eabb1f8_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十七条（节选）　县级以上人民政府应当根据城镇排水与污水处理规划，按照雨污分流原则，明确排水与排污管网、泵站、污水处理厂等城镇污水集中处理设施和污泥无害化处理处置设施的规模、布局、建设时序和保障措施，并在省人民政府规定的期限内完成。
县级以上职责
-/
def check_11584eabb1f8_37 : Rule := ⟨.countyUp, "县级以上人民政府", "根据城镇排水与污水处理规划，按照雨污分流原则，明确排水与排污管网、泵站、污水处理厂等城镇污水集中处理设施和污泥无害化处理处置设施的规模、布局、建设时序和保障措施，并在省人民政府规定的期限内完成", false⟩
theorem rule_11584eabb1f8_37 (xs : List Entry) :
    review check_11584eabb1f8_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11584eabb1f8_37 x :=
  witness _ _
example : tests check_11584eabb1f8_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十一条（节选）　县级以上人民政府应当及时公布严重污染水环境的企业。
县级以上职责
-/
def check_11584eabb1f8_61 : Rule := ⟨.countyUp, "县级以上人民政府", "及时公布严重污染水环境的企业", false⟩
theorem rule_11584eabb1f8_61 (xs : List Entry) :
    review check_11584eabb1f8_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11584eabb1f8_61 x :=
  witness _ _
example : tests check_11584eabb1f8_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十四条（节选）　任何单位和个人都应当遵守水环境保护法律法规，提高水环境保护意识，养成节约用水、保护水环境的绿色环保生产生活方式。
普遍义务
-/
def check_11584eabb1f8_64 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守水环境保护法律法规，提高水环境保护意识，养成节约用水、保护水环境的绿色环保生产生活方式", false⟩
theorem rule_11584eabb1f8_64 (xs : List Entry) :
    review check_11584eabb1f8_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11584eabb1f8_64 x :=
  witness _ _
example : tests check_11584eabb1f8_64 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第四十七条（节选）　县级以上人民政府应当及时组织交通运输、农业农村、水行政等部门对无船名船号、无船舶证书、无船籍港的船舶开展认定和处置工作。
县级以上职责
-/
def check_9e49b8e8a7f1_47 : Rule := ⟨.countyUp, "县级以上人民政府", "及时组织交通运输、农业农村、水行政等部门对无船名船号、无船舶证书、无船籍港的船舶开展认定和处置工作", false⟩
theorem rule_9e49b8e8a7f1_47 (xs : List Entry) :
    review check_9e49b8e8a7f1_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e49b8e8a7f1_47 x :=
  witness _ _
example : tests check_9e49b8e8a7f1_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第十条（节选）　任何单位和个人都应当遵守水环境保护有关法律法规，提高环境保护意识，养成绿色、低碳、环保的生产生活方式。
普遍义务
-/
def check_c678db679fa1_10 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守水环境保护有关法律法规，提高环境保护意识，养成绿色、低碳、环保的生产生活方式", false⟩
theorem rule_c678db679fa1_10 (xs : List Entry) :
    review check_c678db679fa1_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c678db679fa1_10 x :=
  witness _ _
example : tests check_c678db679fa1_10 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十五条（节选）　任何单位和个人不得擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离设施。
普遍禁止
-/
def check_c678db679fa1_35 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离设施", true⟩
theorem rule_c678db679fa1_35 (xs : List Entry) :
    review check_c678db679fa1_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c678db679fa1_35 x :=
  witness _ _
example : tests check_c678db679fa1_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第四条（节选）　县级以上人民政府应当加强对本行政区域内河道采砂管理工作的领导，健全部门、区域联动协作机制，推进河道采砂管理能力建设和信息化建设，将河道采砂管理工作纳入河湖长制管理，健全河道采砂管理的督察、通报、考核、问责制度。
县级以上职责
-/
def check_4eae8bf072a2_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域内河道采砂管理工作的领导，健全部门、区域联动协作机制，推进河道采砂管理能力建设和信息化建设，将河道采砂管理工作纳入河湖长制管理，健全河道采砂管理的督察、通报、考核、问责制度", false⟩
theorem rule_4eae8bf072a2_4 (xs : List Entry) :
    review check_4eae8bf072a2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4eae8bf072a2_4 x :=
  witness _ _
example : tests check_4eae8bf072a2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十四条（节选）　县级以上人民政府河道采砂主管部门应当按照河道采砂分级管理权限实施许可。
县级以上职责
-/
def check_4eae8bf072a2_14 : Rule := ⟨.countyUp, "县级以上人民政府河道采砂主管部门", "按照河道采砂分级管理权限实施许可", false⟩
theorem rule_4eae8bf072a2_14 (xs : List Entry) :
    review check_4eae8bf072a2_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4eae8bf072a2_14 x :=
  witness _ _
example : tests check_4eae8bf072a2_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第三十一条（节选）　县级以上人民政府应当在采砂船舶集中停放点、非法采砂多发水域安装监控系统，为采砂船舶安装电子信息化监控设备，提高信息化监管水平。
县级以上职责
-/
def check_4eae8bf072a2_31 : Rule := ⟨.countyUp, "县级以上人民政府", "在采砂船舶集中停放点、非法采砂多发水域安装监控系统，为采砂船舶安装电子信息化监控设备，提高信息化监管水平", false⟩
theorem rule_4eae8bf072a2_31 (xs : List Entry) :
    review check_4eae8bf072a2_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4eae8bf072a2_31 x :=
  witness _ _
example : tests check_4eae8bf072a2_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四条（节选）　各级人民政府应当将流动人口服务和管理工作所需经费列入本级财政预算，保障流动人口服务和管理工作与经济社会发展相适应。
各级职责
-/
def check_176346ce7c47_4 : Rule := ⟨.localLevels, "各级人民政府", "将流动人口服务和管理工作所需经费列入本级财政预算，保障流动人口服务和管理工作与经济社会发展相适应", false⟩
theorem rule_176346ce7c47_4 (xs : List Entry) :
    review check_176346ce7c47_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_176346ce7c47_4 x :=
  witness _ _
example : tests check_176346ce7c47_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第二十六条（节选）　各级人民政府及其工商、税务等有关部门应当优化创业环境，落实优惠政策，简化办事程序，帮助、支持流动人口自主创业。
各级职责
-/
def check_176346ce7c47_26 : Rule := ⟨.localLevels, "各级人民政府及其工商、税务等有关部门", "优化创业环境，落实优惠政策，简化办事程序，帮助、支持流动人口自主创业", false⟩
theorem rule_176346ce7c47_26 (xs : List Entry) :
    review check_176346ce7c47_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_176346ce7c47_26 x :=
  witness _ _
example : tests check_176346ce7c47_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十二条（节选）　各级人民政府应当将流动人口基本公共服务纳入居住证制度，完善扩大居住证的使用功能。
各级职责
-/
def check_176346ce7c47_42 : Rule := ⟨.localLevels, "各级人民政府", "将流动人口基本公共服务纳入居住证制度，完善扩大居住证的使用功能", false⟩
theorem rule_176346ce7c47_42 (xs : List Entry) :
    review check_176346ce7c47_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_176346ce7c47_42 x :=
  witness _ _
example : tests check_176346ce7c47_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第五条（节选）　县级以上人民政府应当支持消费者委员会依法履行职责，确定其常设办事机构，配备必要人员。
县级以上职责
-/
def check_95bd2cc527c3_5 : Rule := ⟨.countyUp, "县级以上人民政府", "支持消费者委员会依法履行职责，确定其常设办事机构，配备必要人员", false⟩
theorem rule_95bd2cc527c3_5 (xs : List Entry) :
    review check_95bd2cc527c3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95bd2cc527c3_5 x :=
  witness _ _
example : tests check_95bd2cc527c3_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第九条（节选）　县级以上人民政府应当设立消防安全委员会，定期召开联席会议，研究、协调、解决消防工作中的重大问题，督促有关部门和单位落实消防安全责任，组织开展消防安全专项治理。
县级以上职责
-/
def check_0292a1a33743_9 : Rule := ⟨.countyUp, "县级以上人民政府", "设立消防安全委员会，定期召开联席会议，研究、协调、解决消防工作中的重大问题，督促有关部门和单位落实消防安全责任，组织开展消防安全专项治理", false⟩
theorem rule_0292a1a33743_9 (xs : List Entry) :
    review check_0292a1a33743_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0292a1a33743_9 x :=
  witness _ _
example : tests check_0292a1a33743_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当建立健全消防工作制度，明确消防安全责任，落实消防安全措施，开展消防宣传教育、火灾隐患排查治理和灭火演练。
乡镇和街道职责
-/
def check_0292a1a33743_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全消防工作制度，明确消防安全责任，落实消防安全措施，开展消防宣传教育、火灾隐患排查治理和灭火演练", false⟩
theorem rule_0292a1a33743_14 (xs : List Entry) :
    review check_0292a1a33743_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0292a1a33743_14 x :=
  witness _ _
example : tests check_0292a1a33743_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第二十七条（节选）　县级以上人民政府交通运输主管部门应当限期淘汰不能达到污染物排放标准的船舶，强制报废超过使用年限的船舶。
县级以上职责
-/
def check_c29499afb362_27 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "限期淘汰不能达到污染物排放标准的船舶，强制报废超过使用年限的船舶", false⟩
theorem rule_c29499afb362_27 (xs : List Entry) :
    review check_c29499afb362_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c29499afb362_27 x :=
  witness _ _
example : tests check_c29499afb362_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第七条（节选）　县级以上人民政府水行政主管部门应当明确相应的管理机构负责湖泊的日常保护工作。
县级以上职责
-/
def check_a6386d3bf255_7 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "明确相应的管理机构负责湖泊的日常保护工作", false⟩
theorem rule_a6386d3bf255_7 (xs : List Entry) :
    review check_a6386d3bf255_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6386d3bf255_7 x :=
  witness _ _
example : tests check_a6386d3bf255_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第九条（节选）　县级以上人民政府应当建立和完善湖泊保护的部门联动机制，实行由政府负责人召集，相关部门参加的湖泊保护联席会议制度。
县级以上职责
-/
def check_a6386d3bf255_9 : Rule := ⟨.countyUp, "县级以上人民政府", "建立和完善湖泊保护的部门联动机制，实行由政府负责人召集，相关部门参加的湖泊保护联席会议制度", false⟩
theorem rule_a6386d3bf255_9 (xs : List Entry) :
    review check_a6386d3bf255_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6386d3bf255_9 x :=
  witness _ _
example : tests check_a6386d3bf255_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第十八条（节选）　县级以上人民政府水行政主管部门应当定期组织实施湖泊状况普查，建立包括名称、位置、面（容）积、调蓄能力、主要功能等内容的湖泊档案。
县级以上职责
-/
def check_a6386d3bf255_18 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "定期组织实施湖泊状况普查，建立包括名称、位置、面（容）积、调蓄能力、主要功能等内容的湖泊档案", false⟩
theorem rule_a6386d3bf255_18 (xs : List Entry) :
    review check_a6386d3bf255_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6386d3bf255_18 x :=
  witness _ _
example : tests check_a6386d3bf255_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第三十五条（节选）　县级以上人民政府农业农村主管部门应当科学规划湖泊流域内畜禽饲养区域，鼓励建设生态养殖场，通过发展沼气、生产有机肥和无害化畜禽粪便还田等方式实现畜禽粪污综合利用，减少畜禽养殖污染。
县级以上职责
-/
def check_a6386d3bf255_35 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "科学规划湖泊流域内畜禽饲养区域，鼓励建设生态养殖场，通过发展沼气、生产有机肥和无害化畜禽粪便还田等方式实现畜禽粪污综合利用，减少畜禽养殖污染", false⟩
theorem rule_a6386d3bf255_35 (xs : List Entry) :
    review check_a6386d3bf255_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6386d3bf255_35 x :=
  witness _ _
example : tests check_a6386d3bf255_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第十四条（节选）　县级以上人民政府燃气管理、自然资源、建设工程管理部门应当依法审查燃气设施建设工程项目。
县级以上职责
-/
def check_1b1bd60fbc4c_14 : Rule := ⟨.countyUp, "县级以上人民政府燃气管理、自然资源、建设工程管理部门", "依法审查燃气设施建设工程项目", false⟩
theorem rule_1b1bd60fbc4c_14 (xs : List Entry) :
    review check_1b1bd60fbc4c_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b1bd60fbc4c_14 x :=
  witness _ _
example : tests check_1b1bd60fbc4c_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第五条（节选）　各级人民政府必须把爱国卫生工作纳入国民经济和社会发展总体规划，将创建卫生城镇、健康教育、除四害（鼠、蚊、蝇、蟑螂，下同）、农村改水改厕等爱国卫生工作所需专项补助经费和活动经费列入同级财政预算，保证爱国卫生工作与经济建设和社会进步协调发展。
各级职责
-/
def check_9b9720f8ac2b_5 : Rule := ⟨.localLevels, "各级人民政府", "把爱国卫生工作纳入国民经济和社会发展总体规划，将创建卫生城镇、健康教育、除四害（鼠、蚊、蝇、蟑螂，下同）、农村改水改厕等爱国卫生工作所需专项补助经费和活动经费列入同级财政预算，保证爱国卫生工作与经济建设和社会进步协调发展", false⟩
theorem rule_9b9720f8ac2b_5 (xs : List Entry) :
    review check_9b9720f8ac2b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b9720f8ac2b_5 x :=
  witness _ _
example : tests check_9b9720f8ac2b_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十条（节选）　县级以上人民政府电力行政主管部门应当制定和完善电力设施突发事件应急预案，报本级人民政府批准。
县级以上职责
-/
def check_1bdfdbe77caf_40 : Rule := ⟨.countyUp, "县级以上人民政府电力行政主管部门", "制定和完善电力设施突发事件应急预案，报本级人民政府批准", false⟩
theorem rule_1bdfdbe77caf_40 (xs : List Entry) :
    review check_1bdfdbe77caf_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1bdfdbe77caf_40 x :=
  witness _ _
example : tests check_1bdfdbe77caf_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十二条（节选）　县级以上人民政府应当制定既有住宅加装电梯计划、支持政策并督促落实，建立健全部门协作机制，协调解决工作推进中的重大问题。
县级以上职责
-/
def check_12ea15f0c5c4_32 : Rule := ⟨.countyUp, "县级以上人民政府", "制定既有住宅加装电梯计划、支持政策并督促落实，建立健全部门协作机制，协调解决工作推进中的重大问题", false⟩
theorem rule_12ea15f0c5c4_32 (xs : List Entry) :
    review check_12ea15f0c5c4_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12ea15f0c5c4_32 x :=
  witness _ _
example : tests check_12ea15f0c5c4_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当加强对既有住宅加装电梯的沟通协调，组织村（居）民委员会、业主委员会、物业服务企业、志愿服务组织等，协助业主开展意愿征询、项目申报等工作。
乡镇和街道职责
-/
def check_12ea15f0c5c4_33 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对既有住宅加装电梯的沟通协调，组织村（居）民委员会、业主委员会、物业服务企业、志愿服务组织等，协助业主开展意愿征询、项目申报等工作", false⟩
theorem rule_12ea15f0c5c4_33 (xs : List Entry) :
    review check_12ea15f0c5c4_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12ea15f0c5c4_33 x :=
  witness _ _
example : tests check_12ea15f0c5c4_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第四十六条（节选）　县级以上人民政府市场监督管理部门和其他有关部门应当畅通投诉、举报渠道，依法受理电梯安全相关投诉、举报，并及时予以处理。
县级以上职责
-/
def check_12ea15f0c5c4_46 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门和其他有关部门", "畅通投诉、举报渠道，依法受理电梯安全相关投诉、举报，并及时予以处理", false⟩
theorem rule_12ea15f0c5c4_46 (xs : List Entry) :
    review check_12ea15f0c5c4_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12ea15f0c5c4_46 x :=
  witness _ _
example : tests check_12ea15f0c5c4_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内畜牧业工作。
乡镇和街道职责
-/
def check_84aaa05e14de_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内畜牧业工作", false⟩
theorem rule_84aaa05e14de_4 (xs : List Entry) :
    review check_84aaa05e14de_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84aaa05e14de_4 x :=
  witness _ _
example : tests check_84aaa05e14de_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第四十一条（节选）　县级以上人民政府应当对天然草场改良及人工草地建设给予支持，增加饲草饲料供应量及储备量，统筹发展草食畜牧业。
县级以上职责
-/
def check_84aaa05e14de_41 : Rule := ⟨.countyUp, "县级以上人民政府", "对天然草场改良及人工草地建设给予支持，增加饲草饲料供应量及储备量，统筹发展草食畜牧业", false⟩
theorem rule_84aaa05e14de_41 (xs : List Entry) :
    review check_84aaa05e14de_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84aaa05e14de_41 x :=
  witness _ _
example : tests check_84aaa05e14de_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第九条（节选）　任何组织和个人不得滥用知识产权侵害国家利益、社会公共利益或者他人合法权益。
普遍禁止
-/
def check_770b46c47394_9 : Rule := ⟨.publicActors, "任何组织和个人", "滥用知识产权侵害国家利益、社会公共利益或者他人合法权益", true⟩
theorem rule_770b46c47394_9 (xs : List Entry) :
    review check_770b46c47394_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_770b46c47394_9 x :=
  witness _ _
example : tests check_770b46c47394_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第十四条（节选）　县级以上人民政府及著作权、文化主管部门应当鼓励和支持文学、艺术、科学作品创作传播，培育新闻出版、广播影视、软件设计、动漫游戏、文化创意等领域著作权精品。
县级以上职责
-/
def check_770b46c47394_14 : Rule := ⟨.countyUp, "县级以上人民政府及著作权、文化主管部门", "鼓励和支持文学、艺术、科学作品创作传播，培育新闻出版、广播影视、软件设计、动漫游戏、文化创意等领域著作权精品", false⟩
theorem rule_770b46c47394_14 (xs : List Entry) :
    review check_770b46c47394_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_770b46c47394_14 x :=
  witness _ _
example : tests check_770b46c47394_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第十八条（节选）　县级以上人民政府及农业农村、林业主管部门应当支持植物新品种培育和育种材料创新，支持育成品种、自育亲本材料等依法申请植物新品种权。
县级以上职责
-/
def check_770b46c47394_18 : Rule := ⟨.countyUp, "县级以上人民政府及农业农村、林业主管部门", "支持植物新品种培育和育种材料创新，支持育成品种、自育亲本材料等依法申请植物新品种权", false⟩
theorem rule_770b46c47394_18 (xs : List Entry) :
    review check_770b46c47394_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_770b46c47394_18 x :=
  witness _ _
example : tests check_770b46c47394_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第四十二条（节选）　任何组织和个人不得以不正当手段获取、披露、使用或者允许他人使用权利人的商业秘密。
普遍禁止
-/
def check_770b46c47394_42 : Rule := ⟨.publicActors, "任何组织和个人", "以不正当手段获取、披露、使用或者允许他人使用权利人的商业秘密", true⟩
theorem rule_770b46c47394_42 (xs : List Entry) :
    review check_770b46c47394_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_770b46c47394_42 x :=
  witness _ _
example : tests check_770b46c47394_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十七条（节选）　任何单位和个人不得擅自移动、刻划、涂污或者损毁保护标志和界桩。
普遍禁止
-/
def check_a11a0060db5d_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、刻划、涂污或者损毁保护标志和界桩", true⟩
theorem rule_a11a0060db5d_17 (xs : List Entry) :
    review check_a11a0060db5d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a11a0060db5d_17 x :=
  witness _ _
example : tests check_a11a0060db5d_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第二十条（节选）　县级以上人民政府生态环境主管部门应当会同有关部门建立产生、收集、贮存、运输、利用、处置磷石膏的企业和其他相关生产经营者信用记录制度，将相关信用记录纳入省社会信用信息服务平台。
县级以上职责
-/
def check_218f6b4eadcd_20 : Rule := ⟨.countyUp, "县级以上人民政府生态环境主管部门", "会同有关部门建立产生、收集、贮存、运输、利用、处置磷石膏的企业和其他相关生产经营者信用记录制度，将相关信用记录纳入省社会信用信息服务平台", false⟩
theorem rule_218f6b4eadcd_20 (xs : List Entry) :
    review check_218f6b4eadcd_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_218f6b4eadcd_20 x :=
  witness _ _
example : tests check_218f6b4eadcd_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十七条（节选）　任何单位和个人不得违法归集社会信用信息。
普遍禁止
-/
def check_6b9207781be9_17 : Rule := ⟨.publicActors, "任何单位和个人", "违法归集社会信用信息", true⟩
theorem rule_6b9207781be9_17 (xs : List Entry) :
    review check_6b9207781be9_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b9207781be9_17 x :=
  witness _ _
example : tests check_6b9207781be9_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当依法做好种子相关工作。
乡镇和街道职责
-/
def check_359a14a5b043_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "依法做好种子相关工作", false⟩
theorem rule_359a14a5b043_4 (xs : List Entry) :
    review check_359a14a5b043_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_359a14a5b043_4 x :=
  witness _ _
example : tests check_359a14a5b043_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十九条（节选）　县级以上人民政府农业农村、林业主管部门应当加强种子试验示范、质量监测、技术推广等服务设施和能力建设，制定品种示范推广计划，开展品种展示示范、跟踪评价和宣传推介，促进优良品种和现代农林技术的推广应用。
县级以上职责
-/
def check_359a14a5b043_29 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "加强种子试验示范、质量监测、技术推广等服务设施和能力建设，制定品种示范推广计划，开展品种展示示范、跟踪评价和宣传推介，促进优良品种和现代农林技术的推广应用", false⟩
theorem rule_359a14a5b043_29 (xs : List Entry) :
    review check_359a14a5b043_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_359a14a5b043_29 x :=
  witness _ _
example : tests check_359a14a5b043_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十九条（节选）　县级以上人民政府农业农村、林业、市场监督管理等有关部门应当建立信息共享、协同联动工作机制，加强对种子销售新模式新业态的监督管理。
县级以上职责
-/
def check_359a14a5b043_39 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、市场监督管理等有关部门", "建立信息共享、协同联动工作机制，加强对种子销售新模式新业态的监督管理", false⟩
theorem rule_359a14a5b043_39 (xs : List Entry) :
    review check_359a14a5b043_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_359a14a5b043_39 x :=
  witness _ _
example : tests check_359a14a5b043_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十四条（节选）　县级以上人民政府农业农村、林业主管部门应当加强种子执法，强化与市场监督管理、公安等有关部门的信息共享、线索通报、办案协作，依法打击生产经营假、劣种子和非法转基因种子等违法行为，维护种子使用者、生产经营者的合法权益。
县级以上职责
-/
def check_359a14a5b043_44 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "加强种子执法，强化与市场监督管理、公安等有关部门的信息共享、线索通报、办案协作，依法打击生产经营假、劣种子和非法转基因种子等违法行为，维护种子使用者、生产经营者的合法权益", false⟩
theorem rule_359a14a5b043_44 (xs : List Entry) :
    review check_359a14a5b043_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_359a14a5b043_44 x :=
  witness _ _
example : tests check_359a14a5b043_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第三条（节选）　任何单位和个人不得以科普为名传播不健康、不文明的行为方式和从事其他有损社会公共利益的活动。
普遍禁止
-/
def check_b4ddbfb06af1_3 : Rule := ⟨.publicActors, "任何单位和个人", "以科普为名传播不健康、不文明的行为方式和从事其他有损社会公共利益的活动", true⟩
theorem rule_b4ddbfb06af1_3 (xs : List Entry) :
    review check_b4ddbfb06af1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4ddbfb06af1_3 x :=
  witness _ _
example : tests check_b4ddbfb06af1_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第四条（节选）　县级以上各级人民政府应当建立科普工作联席会议制度，统筹、协调、指导本行政区域的科普工作，解决科普工作中的重大问题。
县级以上职责
-/
def check_b4ddbfb06af1_4 : Rule := ⟨.countyUp, "县级以上各级人民政府", "建立科普工作联席会议制度，统筹、协调、指导本行政区域的科普工作，解决科普工作中的重大问题", false⟩
theorem rule_b4ddbfb06af1_4 (xs : List Entry) :
    review check_b4ddbfb06af1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4ddbfb06af1_4 x :=
  witness _ _
example : tests check_b4ddbfb06af1_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第三条（节选）　县级以上人民政府应当将科学技术进步工作纳入国民经济和社会发展规划，建立协调机制，研究科学技术进步工作中的重大问题，优化科学技术发展环境。
县级以上职责
-/
def check_b5e8166d7f08_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将科学技术进步工作纳入国民经济和社会发展规划，建立协调机制，研究科学技术进步工作中的重大问题，优化科学技术发展环境", false⟩
theorem rule_b5e8166d7f08_3 (xs : List Entry) :
    review check_b5e8166d7f08_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5e8166d7f08_3 x :=
  witness _ _
example : tests check_b5e8166d7f08_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第五十五条（节选）　县级以上人民政府审计、财政、科学技术等部门应当完善财政性科学技术资金绩效评价制度，依法对财政性科学技术资金的管理和使用情况进行监督检查。
县级以上职责
-/
def check_b5e8166d7f08_55 : Rule := ⟨.countyUp, "县级以上人民政府审计、财政、科学技术等部门", "完善财政性科学技术资金绩效评价制度，依法对财政性科学技术资金的管理和使用情况进行监督检查", false⟩
theorem rule_b5e8166d7f08_55 (xs : List Entry) :
    review check_b5e8166d7f08_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5e8166d7f08_55 x :=
  witness _ _
example : tests check_b5e8166d7f08_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十八条（节选）　任何单位和个人不得私分、挪用、截留或者以其他方式侵占红十字会的财产。
普遍禁止
-/
def check_0bf31ff8f023_18 : Rule := ⟨.publicActors, "任何单位和个人", "私分、挪用、截留或者以其他方式侵占红十字会的财产", true⟩
theorem rule_0bf31ff8f023_18 (xs : List Entry) :
    review check_0bf31ff8f023_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bf31ff8f023_18 x :=
  witness _ _
example : tests check_0bf31ff8f023_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十八条（节选）　县级以上人民政府有关部门应当支持和配合红十字会对重点行业、重点人群开展应急救护培训。
县级以上职责
-/
def check_0bf31ff8f023_28 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "支持和配合红十字会对重点行业、重点人群开展应急救护培训", false⟩
theorem rule_0bf31ff8f023_28 (xs : List Entry) :
    review check_0bf31ff8f023_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bf31ff8f023_28 x :=
  witness _ _
example : tests check_0bf31ff8f023_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第十一条（节选）　县级以上人民政府应当开展绿色建筑集中示范，推动创建绿色社区、绿色城镇，促进绿色建筑规模化、集约化发展。
县级以上职责
-/
def check_eae75f59858a_11 : Rule := ⟨.countyUp, "县级以上人民政府", "开展绿色建筑集中示范，推动创建绿色社区、绿色城镇，促进绿色建筑规模化、集约化发展", false⟩
theorem rule_eae75f59858a_11 (xs : List Entry) :
    review check_eae75f59858a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eae75f59858a_11 x :=
  witness _ _
example : tests check_eae75f59858a_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第二十七条（节选）　县级以上人民政府住房和城乡建设主管部门应当会同生态环境、机关事务管理等相关部门建立健全国家机关办公建筑、大型公共建筑和国有资金参与投资建设的公益性建筑能耗统计、能源审计、能效公示等制度，提升公共建筑节能运行水平。
县级以上职责
-/
def check_eae75f59858a_27 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设主管部门", "会同生态环境、机关事务管理等相关部门建立健全国家机关办公建筑、大型公共建筑和国有资金参与投资建设的公益性建筑能耗统计、能源审计、能效公示等制度，提升公共建筑节能运行水平", false⟩
theorem rule_eae75f59858a_27 (xs : List Entry) :
    review check_eae75f59858a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eae75f59858a_27 x :=
  witness _ _
example : tests check_eae75f59858a_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第二十八条（节选）　县级以上人民政府应当根据国家和本省有关规定，制定既有建筑改造计划，明确改造的目标、范围和要求，有计划推动既有民用建筑绿色化改造。
县级以上职责
-/
def check_eae75f59858a_28 : Rule := ⟨.countyUp, "县级以上人民政府", "根据国家和本省有关规定，制定既有建筑改造计划，明确改造的目标、范围和要求，有计划推动既有民用建筑绿色化改造", false⟩
theorem rule_eae75f59858a_28 (xs : List Entry) :
    review check_eae75f59858a_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eae75f59858a_28 x :=
  witness _ _
example : tests check_eae75f59858a_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十二条（节选）　县级以上人民政府教育、民政、文化和旅游、市场监督管理、体育等部门应当加强对老年教育机构及其服务的日常监督管理，按照各自职责对老年教育机构登记、注册、备案和宣传、招生、收费、教学等运营行为进行监督管理，规范和指导老年教育相关活动。
县级以上职责
-/
def check_f8543bf344ec_32 : Rule := ⟨.countyUp, "县级以上人民政府教育、民政、文化和旅游、市场监督管理、体育等部门", "加强对老年教育机构及其服务的日常监督管理，按照各自职责对老年教育机构登记、注册、备案和宣传、招生、收费、教学等运营行为进行监督管理，规范和指导老年教育相关活动", false⟩
theorem rule_f8543bf344ec_32 (xs : List Entry) :
    review check_f8543bf344ec_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8543bf344ec_32 x :=
  witness _ _
example : tests check_f8543bf344ec_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十三条（节选）　县级以上人民政府教育、民政、文化和旅游、市场监督管理、体育等部门应当建立老年教育投诉举报机制，明确投诉举报渠道，及时反馈违法违规行为处理结果。
县级以上职责
-/
def check_f8543bf344ec_33 : Rule := ⟨.countyUp, "县级以上人民政府教育、民政、文化和旅游、市场监督管理、体育等部门", "建立老年教育投诉举报机制，明确投诉举报渠道，及时反馈违法违规行为处理结果", false⟩
theorem rule_f8543bf344ec_33 (xs : List Entry) :
    review check_f8543bf344ec_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8543bf344ec_33 x :=
  witness _ _
example : tests check_f8543bf344ec_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第十四条（节选）　县级以上人民政府农业农村主管部门应当加强对耕地地力培肥的培训和指导，及时解决应用中的技术问题。
县级以上职责
-/
def check_bfd734c6c040_14 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "加强对耕地地力培肥的培训和指导，及时解决应用中的技术问题", false⟩
theorem rule_bfd734c6c040_14 (xs : List Entry) :
    review check_bfd734c6c040_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfd734c6c040_14 x :=
  witness _ _
example : tests check_bfd734c6c040_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第十八条（节选）　县级以上人民政府农业农村主管部门应当指导耕地使用者科学、合理、安全使用农业投入品。
县级以上职责
-/
def check_bfd734c6c040_18 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "指导耕地使用者科学、合理、安全使用农业投入品", false⟩
theorem rule_bfd734c6c040_18 (xs : List Entry) :
    review check_bfd734c6c040_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfd734c6c040_18 x :=
  witness _ _
example : tests check_bfd734c6c040_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第十九条（节选）　县级以上人民政府农业农村、生态环境主管部门应当加强对焚烧农作物秸秆危害的宣传，并制定激励措施，鼓励、扶持和指导农作物秸秆还田，修复、改善土壤，补充土壤有机质。
县级以上职责
-/
def check_bfd734c6c040_19 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、生态环境主管部门", "加强对焚烧农作物秸秆危害的宣传，并制定激励措施，鼓励、扶持和指导农作物秸秆还田，修复、改善土壤，补充土壤有机质", false⟩
theorem rule_bfd734c6c040_19 (xs : List Entry) :
    review check_bfd734c6c040_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfd734c6c040_19 x :=
  witness _ _
example : tests check_bfd734c6c040_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第二十八条（节选）　县级以上人民政府发展改革、财政等主管部门应当依法建立完善分类定价、差别水价、阶梯式水价等水价机制，促进和引导全社会节约用水。
县级以上职责
-/
def check_bc94d2a8ca32_28 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政等主管部门", "依法建立完善分类定价、差别水价、阶梯式水价等水价机制，促进和引导全社会节约用水", false⟩
theorem rule_bc94d2a8ca32_28 (xs : List Entry) :
    review check_bc94d2a8ca32_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc94d2a8ca32_28 x :=
  witness _ _
example : tests check_bc94d2a8ca32_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十四条（节选）　任何组织和个人不得在公共场所、互联网或者利用广播电视、电影、出版物等，以侮辱、诽谤或者其他方式侵害英雄烈士的姓名、肖像、名誉、荣誉。
普遍禁止
-/
def check_ebb28f10c8a3_34 : Rule := ⟨.publicActors, "任何组织和个人", "在公共场所、互联网或者利用广播电视、电影、出版物等，以侮辱、诽谤或者其他方式侵害英雄烈士的姓名、肖像、名誉、荣誉", true⟩
theorem rule_ebb28f10c8a3_34 (xs : List Entry) :
    review check_ebb28f10c8a3_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ebb28f10c8a3_34 x :=
  witness _ _
example : tests check_ebb28f10c8a3_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四十一条（节选）　乡镇人民政府、街道办事处应当确定专（兼）职药品监督管理人员，负责宣传法律法规、传递信息，协助药品监督管理。
乡镇和街道职责
-/
def check_85d358200c7f_41 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定专（兼）职药品监督管理人员，负责宣传法律法规、传递信息，协助药品监督管理", false⟩
theorem rule_85d358200c7f_41 (xs : List Entry) :
    review check_85d358200c7f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85d358200c7f_41 x :=
  witness _ _
example : tests check_85d358200c7f_41 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第三十六条（节选）　县级以上人民政府财政部门应当每年汇总本级和下级行政事业性国有资产管理情况，报送本级人民政府和上一级人民政府财政部门。
县级以上职责
-/
def check_c95021a4b8fc_36 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "每年汇总本级和下级行政事业性国有资产管理情况，报送本级人民政府和上一级人民政府财政部门", false⟩
theorem rule_c95021a4b8fc_36 (xs : List Entry) :
    review check_c95021a4b8fc_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c95021a4b8fc_36 x :=
  witness _ _
example : tests check_c95021a4b8fc_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第三十八条（节选）　县级以上人民政府财政部门应当对本级各部门及其所属单位行政事业性国有资产管理情况进行监督检查，依法向社会公开检查结果。
县级以上职责
-/
def check_c95021a4b8fc_38 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "对本级各部门及其所属单位行政事业性国有资产管理情况进行监督检查，依法向社会公开检查结果", false⟩
theorem rule_c95021a4b8fc_38 (xs : List Entry) :
    review check_c95021a4b8fc_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c95021a4b8fc_38 x :=
  witness _ _
example : tests check_c95021a4b8fc_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四十条（节选）　任何组织或者个人不得压制和打击报复检举人、控告人。
普遍禁止
-/
def check_c95021a4b8fc_40 : Rule := ⟨.publicActors, "任何组织或者个人", "压制和打击报复检举人、控告人", true⟩
theorem rule_c95021a4b8fc_40 (xs : List Entry) :
    review check_c95021a4b8fc_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c95021a4b8fc_40 x :=
  witness _ _
example : tests check_c95021a4b8fc_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十条（节选）　任何单位和个人不得对行政执法活动下达或者变相下达罚款指标。
普遍禁止
-/
def check_5c25e84629db_20 : Rule := ⟨.publicActors, "任何单位和个人", "对行政执法活动下达或者变相下达罚款指标", true⟩
theorem rule_5c25e84629db_20 (xs : List Entry) :
    review check_5c25e84629db_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c25e84629db_20 x :=
  witness _ _
example : tests check_5c25e84629db_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十二条（节选）　县级以上人民政府应当对本级行政执法机关的执法检查活动予以指导、协调，避免重复检查和多头检查。
县级以上职责
-/
def check_5c25e84629db_22 : Rule := ⟨.countyUp, "县级以上人民政府", "对本级行政执法机关的执法检查活动予以指导、协调，避免重复检查和多头检查", false⟩
theorem rule_5c25e84629db_22 (xs : List Entry) :
    review check_5c25e84629db_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c25e84629db_22 x :=
  witness _ _
example : tests check_5c25e84629db_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十四条（节选）　任何单位和个人不得伪造、盗用、倒卖计量检定印证。
普遍禁止
-/
def check_419863ec2cee_14 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、盗用、倒卖计量检定印证", true⟩
theorem rule_419863ec2cee_14 (xs : List Entry) :
    review check_419863ec2cee_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_419863ec2cee_14 x :=
  witness _ _
example : tests check_419863ec2cee_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十一条（节选）　各级人民政府市场监督管理部门应当对与国民经济及人民群众生产、生活密切相关的医疗卫生、安全防护、环境监测和水、电、煤气、邮政、电信、商品房、土地出让转让、重点生产资料与生活资料等经营结算的计量活动和计量器具产品质量进行重点监督。
各级职责
-/
def check_419863ec2cee_21 : Rule := ⟨.localLevels, "各级人民政府市场监督管理部门", "对与国民经济及人民群众生产、生活密切相关的医疗卫生、安全防护、环境监测和水、电、煤气、邮政、电信、商品房、土地出让转让、重点生产资料与生活资料等经营结算的计量活动和计量器具产品质量进行重点监督", false⟩
theorem rule_419863ec2cee_21 (xs : List Entry) :
    review check_419863ec2cee_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_419863ec2cee_21 x :=
  witness _ _
example : tests check_419863ec2cee_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第三十条（节选）　县级以上人民政府市场监督管理、商务、文化和旅游、知识产权等部门应当健全老字号保护、传承、创新、发展长效机制，完善老字号名录，支持老字号企业研发符合现代消费理念的产品和服务。
县级以上职责
-/
def check_6d187b069b10_30 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、商务、文化和旅游、知识产权等部门", "健全老字号保护、传承、创新、发展长效机制，完善老字号名录，支持老字号企业研发符合现代消费理念的产品和服务", false⟩
theorem rule_6d187b069b10_30 (xs : List Entry) :
    review check_6d187b069b10_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d187b069b10_30 x :=
  witness _ _
example : tests check_6d187b069b10_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第三十九条（节选）　县级以上人民政府发展改革、经济和信息化、市场监督管理等部门应当会同金融监督管理部门按照国家有关规定，建立质量增信融资体系和制度。
县级以上职责
-/
def check_6d187b069b10_39 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、经济和信息化、市场监督管理等部门", "会同金融监督管理部门按照国家有关规定，建立质量增信融资体系和制度", false⟩
theorem rule_6d187b069b10_39 (xs : List Entry) :
    review check_6d187b069b10_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d187b069b10_39 x :=
  witness _ _
example : tests check_6d187b069b10_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第六条（节选）　县级以上人民政府及其公安、交通等部门应当加强对道路运输安全生产的宣传教育，检查、督促落实安全生产责任制度，提高道路运输安全生产的规范化水平。
县级以上职责
-/
def check_6c94a8a8a5c2_6 : Rule := ⟨.countyUp, "县级以上人民政府及其公安、交通等部门", "加强对道路运输安全生产的宣传教育，检查、督促落实安全生产责任制度，提高道路运输安全生产的规范化水平", false⟩
theorem rule_6c94a8a8a5c2_6 (xs : List Entry) :
    review check_6c94a8a8a5c2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c94a8a8a5c2_6 x :=
  witness _ _
example : tests check_6c94a8a8a5c2_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四条（节选）　各级人民政府及有关部门应当对邮政普遍服务和特殊服务给予财政扶持和政策优惠，重点扶持农村和交通不便地区的邮政普遍服务和特殊服务。
各级职责
-/
def check_2c9507505cfe_4 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "对邮政普遍服务和特殊服务给予财政扶持和政策优惠，重点扶持农村和交通不便地区的邮政普遍服务和特殊服务", false⟩
theorem rule_2c9507505cfe_4 (xs : List Entry) :
    review check_2c9507505cfe_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c9507505cfe_4 x :=
  witness _ _
example : tests check_2c9507505cfe_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十八条（节选）　任何单位和个人不得破坏和擅自移动铁路线路安全保护区标桩、标志。
普遍禁止
-/
def check_de1fa597a792_18 : Rule := ⟨.publicActors, "任何单位和个人", "破坏和擅自移动铁路线路安全保护区标桩、标志", true⟩
theorem rule_de1fa597a792_18 (xs : List Entry) :
    review check_de1fa597a792_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de1fa597a792_18 x :=
  witness _ _
example : tests check_de1fa597a792_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十八条（节选）　县级以上人民政府及船舶污染防治主管部门和生态环境等部门应当加强对利用船舶非法转移和倾倒固体废物的联防联控。
县级以上职责
-/
def check_5dcb054b2bcb_38 : Rule := ⟨.countyUp, "县级以上人民政府及船舶污染防治主管部门和生态环境等部门", "加强对利用船舶非法转移和倾倒固体废物的联防联控", false⟩
theorem rule_5dcb054b2bcb_38 (xs : List Entry) :
    review check_5dcb054b2bcb_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dcb054b2bcb_38 x :=
  witness _ _
example : tests check_5dcb054b2bcb_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第四十二条（节选）　县级以上人民政府应当组织生态环境等部门对事发地及其周边水域、下游饮用水水源地水质开展监测，及时向下游地区通报有关信息，并向社会公布监测结果。
县级以上职责
-/
def check_5dcb054b2bcb_42 : Rule := ⟨.countyUp, "县级以上人民政府", "组织生态环境等部门对事发地及其周边水域、下游饮用水水源地水质开展监测，及时向下游地区通报有关信息，并向社会公布监测结果", false⟩
theorem rule_5dcb054b2bcb_42 (xs : List Entry) :
    review check_5dcb054b2bcb_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dcb054b2bcb_42 x :=
  witness _ _
example : tests check_5dcb054b2bcb_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第二十条（节选）　任何单位和个人不得向社会散布地震预报意见及其评审结果。
普遍禁止
-/
def check_2a344d7569b3_20 : Rule := ⟨.publicActors, "任何单位和个人", "向社会散布地震预报意见及其评审结果", true⟩
theorem rule_2a344d7569b3_20 (xs : List Entry) :
    review check_2a344d7569b3_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a344d7569b3_20 x :=
  witness _ _
example : tests check_2a344d7569b3_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第四十一条（节选）　县级以上人民政府住房和城乡建设、交通、铁路、水利、电力、地震等有关部门应当按照职责分工，加强对工程建设强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查。
县级以上职责
-/
def check_2a344d7569b3_41 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、交通、铁路、水利、电力、地震等有关部门", "按照职责分工，加强对工程建设强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查", false⟩
theorem rule_2a344d7569b3_41 (xs : List Entry) :
    review check_2a344d7569b3_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a344d7569b3_41 x :=
  witness _ _
example : tests check_2a344d7569b3_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第四十三条（节选）　县级以上人民政府地震、财政、民政等有关部门和审计机关应当加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理。
县级以上职责
-/
def check_2a344d7569b3_43 : Rule := ⟨.countyUp, "县级以上人民政府地震、财政、民政等有关部门和审计机关", "加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理", false⟩
theorem rule_2a344d7569b3_43 (xs : List Entry) :
    review check_2a344d7569b3_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a344d7569b3_43 x :=
  witness _ _
example : tests check_2a344d7569b3_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第十八条（节选）　任何单位和个人不得损毁或者随意变动防雷装置。
普遍禁止
-/
def check_0be4e1b69f9a_18 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者随意变动防雷装置", true⟩
theorem rule_0be4e1b69f9a_18 (xs : List Entry) :
    review check_0be4e1b69f9a_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0be4e1b69f9a_18 x :=
  witness _ _
example : tests check_0be4e1b69f9a_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当会同县级人民政府文化主管部门做好非物质文化遗产保护、保存工作。
乡镇和街道职责
-/
def check_2bdfbe7f95fd_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "会同县级人民政府文化主管部门做好非物质文化遗产保护、保存工作", false⟩
theorem rule_2bdfbe7f95fd_9 (xs : List Entry) :
    review check_2bdfbe7f95fd_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2bdfbe7f95fd_9 x :=
  witness _ _
example : tests check_2bdfbe7f95fd_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十二条（节选）　县级以上人民政府应当合理规划布局，加强引导扶持，建设非物质文化遗产代表性项目生产性保护示范中心、示范基地或者示范园区，发挥示范带动作用，促进非物质文化遗产的物质化、市场化、社会化。
县级以上职责
-/
def check_2bdfbe7f95fd_42 : Rule := ⟨.countyUp, "县级以上人民政府", "合理规划布局，加强引导扶持，建设非物质文化遗产代表性项目生产性保护示范中心、示范基地或者示范园区，发挥示范带动作用，促进非物质文化遗产的物质化、市场化、社会化", false⟩
theorem rule_2bdfbe7f95fd_42 (xs : List Entry) :
    review check_2bdfbe7f95fd_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2bdfbe7f95fd_42 x :=
  witness _ _
example : tests check_2bdfbe7f95fd_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第八条（节选）　任何组织或者个人不得教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，以及为未成年人实施上述行为提供条件。
普遍禁止
-/
def check_cfc90dae5a2f_8 : Rule := ⟨.publicActors, "任何组织或者个人", "教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，以及为未成年人实施上述行为提供条件", true⟩
theorem rule_cfc90dae5a2f_8 (xs : List Entry) :
    review check_cfc90dae5a2f_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfc90dae5a2f_8 x :=
  witness _ _
example : tests check_cfc90dae5a2f_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当对留守或者困境未成年人家庭建档立卡，提供生活帮扶、创业就业支持等关爱服务，为其监护人履行监护职责、实施家庭教育创造条件。
乡镇和街道职责
-/
def check_cfc90dae5a2f_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对留守或者困境未成年人家庭建档立卡，提供生活帮扶、创业就业支持等关爱服务，为其监护人履行监护职责、实施家庭教育创造条件", false⟩
theorem rule_cfc90dae5a2f_29 (xs : List Entry) :
    review check_cfc90dae5a2f_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfc90dae5a2f_29 x :=
  witness _ _
example : tests check_cfc90dae5a2f_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责，协助相关部门和风景名胜区管理机构，做好风景名胜区的有关工作。
乡镇和街道职责
-/
def check_bb41621a16cb_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，协助相关部门和风景名胜区管理机构，做好风景名胜区的有关工作", false⟩
theorem rule_bb41621a16cb_5 (xs : List Entry) :
    review check_bb41621a16cb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb41621a16cb_5 x :=
  witness _ _
example : tests check_bb41621a16cb_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三十条（节选）　县级以上人民政府特种设备安全监督管理部门应当依法加强对风景名胜区内索道、缆车、电梯等特种设备的安全监督管理。
县级以上职责
-/
def check_bb41621a16cb_30 : Rule := ⟨.countyUp, "县级以上人民政府特种设备安全监督管理部门", "依法加强对风景名胜区内索道、缆车、电梯等特种设备的安全监督管理", false⟩
theorem rule_bb41621a16cb_30 (xs : List Entry) :
    review check_bb41621a16cb_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb41621a16cb_30 x :=
  witness _ _
example : tests check_bb41621a16cb_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当在村（居）民委员会、社区聘用食品安全协管员或者信息员，协助做好食品安全监督管理工作。
乡镇和街道职责
-/
def check_73230c315ebb_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在村（居）民委员会、社区聘用食品安全协管员或者信息员，协助做好食品安全监督管理工作", false⟩
theorem rule_73230c315ebb_7 (xs : List Entry) :
    review check_73230c315ebb_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73230c315ebb_7 x :=
  witness _ _
example : tests check_73230c315ebb_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十八条（节选）　县级以上人民政府农业农村、食品安全监督管理部门应当建立食用农产品产地准出和市场准入衔接机制，保障食用农产品的质量安全。
县级以上职责
-/
def check_73230c315ebb_28 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、食品安全监督管理部门", "建立食用农产品产地准出和市场准入衔接机制，保障食用农产品的质量安全", false⟩
theorem rule_73230c315ebb_28 (xs : List Entry) :
    review check_73230c315ebb_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73230c315ebb_28 x :=
  witness _ _
example : tests check_73230c315ebb_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五十八条（节选）　县级以上人民政府食品安全监督管理、农业农村等部门应当根据食品安全风险监测、安全状况和信用信息等，确定监督管理的重点、方式和频次，实施风险分级管理。
县级以上职责
-/
def check_73230c315ebb_58 : Rule := ⟨.countyUp, "县级以上人民政府食品安全监督管理、农业农村等部门", "根据食品安全风险监测、安全状况和信用信息等，确定监督管理的重点、方式和频次，实施风险分级管理", false⟩
theorem rule_73230c315ebb_58 (xs : List Entry) :
    review check_73230c315ebb_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73230c315ebb_58 x :=
  witness _ _
example : tests check_73230c315ebb_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六十九条（节选）　县级以上人民政府应当建立食品安全举报奖励制度，设立食品安全举报奖励专项资金，用于食品安全举报的奖励。
县级以上职责
-/
def check_73230c315ebb_69 : Rule := ⟨.countyUp, "县级以上人民政府", "建立食品安全举报奖励制度，设立食品安全举报奖励专项资金，用于食品安全举报的奖励", false⟩
theorem rule_73230c315ebb_69 (xs : List Entry) :
    review check_73230c315ebb_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73230c315ebb_69 x :=
  witness _ _
example : tests check_73230c315ebb_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十九条（节选）　任何单位和个人不得随意减免。
普遍禁止
-/
def check_b3ba3e7c2f82_19 : Rule := ⟨.publicActors, "任何单位和个人", "随意减免", true⟩
theorem rule_b3ba3e7c2f82_19 (xs : List Entry) :
    review check_b3ba3e7c2f82_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3ba3e7c2f82_19 x :=
  witness _ _
example : tests check_b3ba3e7c2f82_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十条（节选）　任何单位和个人不得擅自喷印、安装、使用与高速公路监督检查车辆相同或者相似的标志和示警灯。
普遍禁止
-/
def check_b3ba3e7c2f82_30 : Rule := ⟨.publicActors, "任何单位和个人", "擅自喷印、安装、使用与高速公路监督检查车辆相同或者相似的标志和示警灯", true⟩
theorem rule_b3ba3e7c2f82_30 (xs : List Entry) :
    review check_b3ba3e7c2f82_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3ba3e7c2f82_30 x :=
  witness _ _
example : tests check_b3ba3e7c2f82_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
