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

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第十五条（节选）　任何单位或者个人不得非法实施他人专利或者为非法实施他人专利提供生产经营的便利。
普遍禁止
-/
def check_2bfa62861a85_15 : Rule := ⟨.publicActors, "任何单位或者个人", "非法实施他人专利或者为非法实施他人专利提供生产经营的便利", true⟩
theorem rule_2bfa62861a85_15 (xs : List Entry) :
    review check_2bfa62861a85_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2bfa62861a85_15 x :=
  witness _ _
example : tests check_2bfa62861a85_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十五条（节选）　任何单位或者个人不得假冒他人专利、冒充专利或者为假冒他人专利、冒充专利提供生产经营的便利。
普遍禁止
-/
def check_2bfa62861a85_25 : Rule := ⟨.publicActors, "任何单位或者个人", "假冒他人专利、冒充专利或者为假冒他人专利、冒充专利提供生产经营的便利", true⟩
theorem rule_2bfa62861a85_25 (xs : List Entry) :
    review check_2bfa62861a85_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2bfa62861a85_25 x :=
  witness _ _
example : tests check_2bfa62861a85_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当为辖区内中医药的推广、应用提供支持，发挥中医药在社区健康服务中的作用。
乡镇和街道职责
-/
def check_081afdb5775d_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为辖区内中医药的推广、应用提供支持，发挥中医药在社区健康服务中的作用", false⟩
theorem rule_081afdb5775d_4 (xs : List Entry) :
    review check_081afdb5775d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_081afdb5775d_4 x :=
  witness _ _
example : tests check_081afdb5775d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当按照职责，加强辖区内校外实践教育资源的开发利用，推动社区教育与校外实践教育相衔接，营造支持校外实践教育的环境。
乡镇和街道职责
-/
def check_528fa7c693c3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "按照职责，加强辖区内校外实践教育资源的开发利用，推动社区教育与校外实践教育相衔接，营造支持校外实践教育的环境", false⟩
theorem rule_528fa7c693c3_4 (xs : List Entry) :
    review check_528fa7c693c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_528fa7c693c3_4 x :=
  witness _ _
example : tests check_528fa7c693c3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划及年度计划，研究、协调乡村振兴促进工作中的重大事项，建立乡村振兴考核评价、工作年度报告和监督检查制度。
各级职责
-/
def check_94f4eb59eabd_3 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划及年度计划，研究、协调乡村振兴促进工作中的重大事项，建立乡村振兴考核评价、工作年度报告和监督检查制度", false⟩
theorem rule_94f4eb59eabd_3 (xs : List Entry) :
    review check_94f4eb59eabd_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94f4eb59eabd_3 x :=
  witness _ _
example : tests check_94f4eb59eabd_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三十条（节选）　各级人民政府应当加大投入，统筹乡村生活垃圾处理回收和生活污水处理设施的建设、运行维护和管理工作，推进生活垃圾分类减量和建筑垃圾规范处置、生活污水集中处理，持续推进农村卫生厕所改造提升。
各级职责
-/
def check_94f4eb59eabd_30 : Rule := ⟨.localLevels, "各级人民政府", "加大投入，统筹乡村生活垃圾处理回收和生活污水处理设施的建设、运行维护和管理工作，推进生活垃圾分类减量和建筑垃圾规范处置、生活污水集中处理，持续推进农村卫生厕所改造提升", false⟩
theorem rule_94f4eb59eabd_30 (xs : List Entry) :
    review check_94f4eb59eabd_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94f4eb59eabd_30 x :=
  witness _ _
example : tests check_94f4eb59eabd_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第三十七条（节选）　乡、镇人民政府和街道办事处应当根据实际需要，依托社区公共服务设施提供短期、临时婴幼儿照护服务，为家庭照护婴幼儿提供支持和帮助。
乡镇和街道职责
-/
def check_638d23623fa4_37 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "根据实际需要，依托社区公共服务设施提供短期、临时婴幼儿照护服务，为家庭照护婴幼儿提供支持和帮助", false⟩
theorem rule_638d23623fa4_37 (xs : List Entry) :
    review check_638d23623fa4_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_638d23623fa4_37 x :=
  witness _ _
example : tests check_638d23623fa4_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三条（节选）　乡镇人民政府和街道办事处应当协调、推动本辖区内社区公共体育设施的建设、开放和管理，配备社区体育工作人员，推动和组织开展经常性、群众性体育活动。
乡镇和街道职责
-/
def check_5ebc768aea75_3 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "协调、推动本辖区内社区公共体育设施的建设、开放和管理，配备社区体育工作人员，推动和组织开展经常性、群众性体育活动", false⟩
theorem rule_5ebc768aea75_3 (xs : List Entry) :
    review check_5ebc768aea75_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ebc768aea75_3 x :=
  witness _ _
example : tests check_5ebc768aea75_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十八条（节选）　任何单位或者个人不得制造、销售盗窃电能装置。
普遍禁止
-/
def check_bcdf40d25b74_28 : Rule := ⟨.publicActors, "任何单位或者个人", "制造、销售盗窃电能装置", true⟩
theorem rule_bcdf40d25b74_28 (xs : List Entry) :
    review check_bcdf40d25b74_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bcdf40d25b74_28 x :=
  witness _ _
example : tests check_bcdf40d25b74_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当组织协调辖区内公安派出所、司法所、居（村）民委员会和调解组织等，开展矛盾纠纷预防、排查和化解工作。
乡镇和街道职责
-/
def check_6fc2556db1f8_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织协调辖区内公安派出所、司法所、居（村）民委员会和调解组织等，开展矛盾纠纷预防、排查和化解工作", false⟩
theorem rule_6fc2556db1f8_6 (xs : List Entry) :
    review check_6fc2556db1f8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6fc2556db1f8_6 x :=
  witness _ _
example : tests check_6fc2556db1f8_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十八条（节选）　任何单位或者个人不得虚报、冒领、贪污、挪用、截留科技成果转化财政经费。
普遍禁止
-/
def check_b064a02fb8d5_28 : Rule := ⟨.publicActors, "任何单位或者个人", "虚报、冒领、贪污、挪用、截留科技成果转化财政经费", true⟩
theorem rule_b064a02fb8d5_28 (xs : List Entry) :
    review check_b064a02fb8d5_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b064a02fb8d5_28 x :=
  witness _ _
example : tests check_b064a02fb8d5_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第九条（节选）　居民委员会、村民委员会应当协助国家机关做好相关信访工作。
村居委员会职责
-/
def check_aed97cad5d74_9 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助国家机关做好相关信访工作", false⟩
theorem rule_aed97cad5d74_9 (xs : List Entry) :
    review check_aed97cad5d74_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aed97cad5d74_9 x :=
  witness _ _
example : tests check_aed97cad5d74_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十五条（节选）　居民委员会、村民委员会应当发挥自治作用，协助政府及其部门、派出机关做好社区公共卫生宣传教育和健康提示，落实相关预防与控制措施。
村居委员会职责
-/
def check_ebc060a6c84f_15 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥自治作用，协助政府及其部门、派出机关做好社区公共卫生宣传教育和健康提示，落实相关预防与控制措施", false⟩
theorem rule_ebc060a6c84f_15 (xs : List Entry) :
    review check_ebc060a6c84f_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ebc060a6c84f_15 x :=
  witness _ _
example : tests check_ebc060a6c84f_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当在区人民政府的统一指挥下，组织协调居民委员会、村民委员会、辖区内单位及个人共同参与应急演练。
乡镇和街道职责
-/
def check_ebc060a6c84f_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在区人民政府的统一指挥下，组织协调居民委员会、村民委员会、辖区内单位及个人共同参与应急演练", false⟩
theorem rule_ebc060a6c84f_24 (xs : List Entry) :
    review check_ebc060a6c84f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ebc060a6c84f_24 x :=
  witness _ _
example : tests check_ebc060a6c84f_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第四条（节选）　各级人民政府应当根据经济社会发展状况，加大对政府设立的公共图书馆的投入，将所需经费列入本级政府预算，并及时、足额拨付。
各级职责
-/
def check_c502f98652d6_4 : Rule := ⟨.localLevels, "各级人民政府", "根据经济社会发展状况，加大对政府设立的公共图书馆的投入，将所需经费列入本级政府预算，并及时、足额拨付", false⟩
theorem rule_c502f98652d6_4 (xs : List Entry) :
    review check_c502f98652d6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c502f98652d6_4 x :=
  witness _ _
example : tests check_c502f98652d6_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第八条（节选）　各级人民政府应当根据未成年人、老年人、残疾人和流动人口等群体的特点与需求，提供有针对性的公共文化服务。
各级职责
-/
def check_59b5edb871ff_8 : Rule := ⟨.localLevels, "各级人民政府", "根据未成年人、老年人、残疾人和流动人口等群体的特点与需求，提供有针对性的公共文化服务", false⟩
theorem rule_59b5edb871ff_8 (xs : List Entry) :
    review check_59b5edb871ff_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_8 x :=
  witness _ _
example : tests check_59b5edb871ff_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二十六条（节选）　各级人民政府及文化、新闻出版、电影、体育等部门应当加大对远郊地区以及大型居住社区的公共文化服务供给。
各级职责
-/
def check_59b5edb871ff_26 : Rule := ⟨.localLevels, "各级人民政府及文化、新闻出版、电影、体育等部门", "加大对远郊地区以及大型居住社区的公共文化服务供给", false⟩
theorem rule_59b5edb871ff_26 (xs : List Entry) :
    review check_59b5edb871ff_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_26 x :=
  witness _ _
example : tests check_59b5edb871ff_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二十八条（节选）　各级人民政府及其文化等有关主管部门应当依托公共文化服务数字平台等途径，建立公众文化需求征询反馈制度。
各级职责
-/
def check_59b5edb871ff_28 : Rule := ⟨.localLevels, "各级人民政府及其文化等有关主管部门", "依托公共文化服务数字平台等途径，建立公众文化需求征询反馈制度", false⟩
theorem rule_59b5edb871ff_28 (xs : List Entry) :
    review check_59b5edb871ff_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_28 x :=
  witness _ _
example : tests check_59b5edb871ff_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十条（节选）　各级人民政府及有关部门应当组织开展阅读指导、优秀读物推荐等全民阅读活动。
各级职责
-/
def check_59b5edb871ff_30 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "组织开展阅读指导、优秀读物推荐等全民阅读活动", false⟩
theorem rule_59b5edb871ff_30 (xs : List Entry) :
    review check_59b5edb871ff_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_30 x :=
  witness _ _
example : tests check_59b5edb871ff_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十一条（节选）　各级人民政府及有关部门应当推进社会主义法治文化建设，加强法治文化产品创作和推广，开展多种形式的普法宣传、以案释法等群众性法治文化活动，推动全民尊法学法守法用法。
各级职责
-/
def check_59b5edb871ff_31 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "推进社会主义法治文化建设，加强法治文化产品创作和推广，开展多种形式的普法宣传、以案释法等群众性法治文化活动，推动全民尊法学法守法用法", false⟩
theorem rule_59b5edb871ff_31 (xs : List Entry) :
    review check_59b5edb871ff_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_31 x :=
  witness _ _
example : tests check_59b5edb871ff_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十三条（节选）　各级人民政府及有关部门应当制定科普工作规划，实行政策引导，进行督促检查，推动科普工作发展。
各级职责
-/
def check_59b5edb871ff_33 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "制定科普工作规划，实行政策引导，进行督促检查，推动科普工作发展", false⟩
theorem rule_59b5edb871ff_33 (xs : List Entry) :
    review check_59b5edb871ff_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_33 x :=
  witness _ _
example : tests check_59b5edb871ff_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十七条（节选）　各级人民政府及有关部门应当支持开展农村群众性文化活动和节日民俗活动，重视发掘乡土文化产品，丰富农村公共文化服务内容。
各级职责
-/
def check_59b5edb871ff_37 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "支持开展农村群众性文化活动和节日民俗活动，重视发掘乡土文化产品，丰富农村公共文化服务内容", false⟩
theorem rule_59b5edb871ff_37 (xs : List Entry) :
    review check_59b5edb871ff_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59b5edb871ff_37 x :=
  witness _ _
example : tests check_59b5edb871ff_37 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第二十条（节选）　任何单位和个人不得非法制造、销售、购买、使用辅警制式服装、标识和工作证件。
普遍禁止
-/
def check_69c4d6e20a33_20 : Rule := ⟨.publicActors, "任何单位和个人", "非法制造、销售、购买、使用辅警制式服装、标识和工作证件", true⟩
theorem rule_69c4d6e20a33_20 (xs : List Entry) :
    review check_69c4d6e20a33_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69c4d6e20a33_20 x :=
  witness _ _
example : tests check_69c4d6e20a33_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四条（节选）　各级人民政府应当聚焦突出问题，完善政策机制，把农村公路建好、管好、护好、运营好，为加快推进农业农村现代化提供更好保障。
各级职责
-/
def check_a738fb39af4d_4 : Rule := ⟨.localLevels, "各级人民政府", "聚焦突出问题，完善政策机制，把农村公路建好、管好、护好、运营好，为加快推进农业农村现代化提供更好保障", false⟩
theorem rule_a738fb39af4d_4 (xs : List Entry) :
    review check_a738fb39af4d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a738fb39af4d_4 x :=
  witness _ _
example : tests check_a738fb39af4d_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十条（节选）　居民委员会、村民委员会应当发挥自治功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_47edc0560861_10 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥自治功能和优势，协助做好养老服务工作", false⟩
theorem rule_47edc0560861_10 (xs : List Entry) :
    review check_47edc0560861_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47edc0560861_10 x :=
  witness _ _
example : tests check_47edc0560861_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第六条（节选）　任何单位和个人不得强制农村集体经济组织捐助或者向农村集体经济组织摊派。
普遍禁止
-/
def check_9bb66f7a66d1_6 : Rule := ⟨.publicActors, "任何单位和个人", "强制农村集体经济组织捐助或者向农村集体经济组织摊派", true⟩
theorem rule_9bb66f7a66d1_6 (xs : List Entry) :
    review check_9bb66f7a66d1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9bb66f7a66d1_6 x :=
  witness _ _
example : tests check_9bb66f7a66d1_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十五条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_c4eb1675a11e_35 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_c4eb1675a11e_35 (xs : List Entry) :
    review check_c4eb1675a11e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4eb1675a11e_35 x :=
  witness _ _
example : tests check_c4eb1675a11e_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好医疗保障相关工作，指导居民委员会、村民委员会协助做好基本医疗保险参保和医疗救助信息排摸、政策宣传等工作。
乡镇和街道职责
-/
def check_ce5b2d44e722_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好医疗保障相关工作，指导居民委员会、村民委员会协助做好基本医疗保险参保和医疗救助信息排摸、政策宣传等工作", false⟩
theorem rule_ce5b2d44e722_4 (xs : List Entry) :
    review check_ce5b2d44e722_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5b2d44e722_4 x :=
  witness _ _
example : tests check_ce5b2d44e722_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第九条（节选）　任何组织和个人不得非法干预和侵犯华侨投资设立的企业依法享有的经营管理自主权。
普遍禁止
-/
def check_16b1c498444e_9 : Rule := ⟨.publicActors, "任何组织和个人", "非法干预和侵犯华侨投资设立的企业依法享有的经营管理自主权", true⟩
theorem rule_16b1c498444e_9 (xs : List Entry) :
    review check_16b1c498444e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16b1c498444e_9 x :=
  witness _ _
example : tests check_16b1c498444e_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责，做好所辖区域内发展方式绿色转型的相关工作。
乡镇和街道职责
-/
def check_0805a830aefd_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，做好所辖区域内发展方式绿色转型的相关工作", false⟩
theorem rule_0805a830aefd_4 (xs : List Entry) :
    review check_0805a830aefd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0805a830aefd_4 x :=
  witness _ _
example : tests check_0805a830aefd_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六条（节选）　各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_c63def2813fc_6 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_c63def2813fc_6 (xs : List Entry) :
    review check_c63def2813fc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c63def2813fc_6 x :=
  witness _ _
example : tests check_c63def2813fc_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第二十九条（节选）　本市各级人民政府及其有关部门应当加强对未利用地的保护。
各级职责
-/
def check_8b94bdea824c_29 : Rule := ⟨.localLevels, "本市各级人民政府及其有关部门", "加强对未利用地的保护", false⟩
theorem rule_8b94bdea824c_29 (xs : List Entry) :
    review check_8b94bdea824c_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b94bdea824c_29 x :=
  witness _ _
example : tests check_8b94bdea824c_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当协助区生态环境等部门加强对列入建设用地土壤污染风险管控和修复名录的地块的巡查。
乡镇和街道职责
-/
def check_8b94bdea824c_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助区生态环境等部门加强对列入建设用地土壤污染风险管控和修复名录的地块的巡查", false⟩
theorem rule_8b94bdea824c_34 (xs : List Entry) :
    review check_8b94bdea824c_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b94bdea824c_34 x :=
  witness _ _
example : tests check_8b94bdea824c_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十五条（节选）　任何单位和个人不得侵占、损毁或者损坏地面沉降监测设施和防治设施。
普遍禁止
-/
def check_655bb45f217c_15 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁或者损坏地面沉降监测设施和防治设施", true⟩
theorem rule_655bb45f217c_15 (xs : List Entry) :
    review check_655bb45f217c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655bb45f217c_15 x :=
  witness _ _
example : tests check_655bb45f217c_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划。
普遍义务
-/
def check_f9563f9fdfd6_5 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划", false⟩
theorem rule_f9563f9fdfd6_5 (xs : List Entry) :
    review check_f9563f9fdfd6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9563f9fdfd6_5 x :=
  witness _ _
example : tests check_f9563f9fdfd6_5 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十八条（节选）　任何单位和个人不得违法对币种、数额以及汇入、汇出的频次等进行限制。
普遍禁止
-/
def check_c9d2e14e3855_28 : Rule := ⟨.publicActors, "任何单位和个人", "违法对币种、数额以及汇入、汇出的频次等进行限制", true⟩
theorem rule_c9d2e14e3855_28 (xs : List Entry) :
    review check_c9d2e14e3855_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9d2e14e3855_28 x :=
  witness _ _
example : tests check_c9d2e14e3855_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十一条（节选）　各级人民政府及其有关部门应当加强宣传，普及大气环境保护的科学知识，营造保护大气环境的良好风气。
各级职责
-/
def check_8cf39f0bccc5_11 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "加强宣传，普及大气环境保护的科学知识，营造保护大气环境的良好风气", false⟩
theorem rule_8cf39f0bccc5_11 (xs : List Entry) :
    review check_8cf39f0bccc5_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8cf39f0bccc5_11 x :=
  witness _ _
example : tests check_8cf39f0bccc5_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五条（节选）　各级人民政府应当重视和加强妇女权益的保障工作。
各级职责
-/
def check_60170d42a2fb_5 : Rule := ⟨.localLevels, "各级人民政府", "重视和加强妇女权益的保障工作", false⟩
theorem rule_60170d42a2fb_5 (xs : List Entry) :
    review check_60170d42a2fb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60170d42a2fb_5 x :=
  witness _ _
example : tests check_60170d42a2fb_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十四条（节选）　居民委员会、村民委员会应当组织妇女参与制定或者修改居民公约、村规民约，开展协商议事活动。
村居委员会职责
-/
def check_60170d42a2fb_14 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织妇女参与制定或者修改居民公约、村规民约，开展协商议事活动", false⟩
theorem rule_60170d42a2fb_14 (xs : List Entry) :
    review check_60170d42a2fb_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60170d42a2fb_14 x :=
  witness _ _
example : tests check_60170d42a2fb_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二十五条（节选）　任何组织和个人不得歧视被拐卖、绑架的妇女。
普遍禁止
-/
def check_60170d42a2fb_25 : Rule := ⟨.publicActors, "任何组织和个人", "歧视被拐卖、绑架的妇女", true⟩
theorem rule_60170d42a2fb_25 (xs : List Entry) :
    review check_60170d42a2fb_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60170d42a2fb_25 x :=
  witness _ _
example : tests check_60170d42a2fb_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十六条（节选）　居民委员会、村民委员会应当协助做好相关工作。
村居委员会职责
-/
def check_60170d42a2fb_36 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好相关工作", false⟩
theorem rule_60170d42a2fb_36 (xs : List Entry) :
    review check_60170d42a2fb_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60170d42a2fb_36 x :=
  witness _ _
example : tests check_60170d42a2fb_36 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四十条（节选）　各级人民政府和有关部门应当完善就业保障政策措施，为妇女创造公平的就业创业环境，防止和纠正就业性别歧视，并为就业困难的妇女提供必要的扶持和援助。
各级职责
-/
def check_60170d42a2fb_40 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "完善就业保障政策措施，为妇女创造公平的就业创业环境，防止和纠正就业性别歧视，并为就业困难的妇女提供必要的扶持和援助", false⟩
theorem rule_60170d42a2fb_40 (xs : List Entry) :
    review check_60170d42a2fb_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60170d42a2fb_40 x :=
  witness _ _
example : tests check_60170d42a2fb_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第八条（节选）　居民委员会、村民委员会应当协助政府及有关部门宣传学前教育与托育服务的法律法规，指导、帮助和监督儿童的父母或者其他监护人依法履行抚养与教育责任。
村居委员会职责
-/
def check_c1af9d7fab8a_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府及有关部门宣传学前教育与托育服务的法律法规，指导、帮助和监督儿童的父母或者其他监护人依法履行抚养与教育责任", false⟩
theorem rule_c1af9d7fab8a_8 (xs : List Entry) :
    review check_c1af9d7fab8a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1af9d7fab8a_8 x :=
  witness _ _
example : tests check_c1af9d7fab8a_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十三条（节选）　任何组织或者个人不得利用财政经费、国有资产、集体资产举办或者支持举办营利性民办幼儿园。
普遍禁止
-/
def check_c1af9d7fab8a_23 : Rule := ⟨.publicActors, "任何组织或者个人", "利用财政经费、国有资产、集体资产举办或者支持举办营利性民办幼儿园", true⟩
theorem rule_c1af9d7fab8a_23 (xs : List Entry) :
    review check_c1af9d7fab8a_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1af9d7fab8a_23 x :=
  witness _ _
example : tests check_c1af9d7fab8a_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十九条（节选）　各级人民政府应当完善普惠性托育服务经费支持机制。
各级职责
-/
def check_c1af9d7fab8a_49 : Rule := ⟨.localLevels, "各级人民政府", "完善普惠性托育服务经费支持机制", false⟩
theorem rule_c1af9d7fab8a_49 (xs : List Entry) :
    review check_c1af9d7fab8a_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1af9d7fab8a_49 x :=
  witness _ _
example : tests check_c1af9d7fab8a_49 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十五条（节选）　各级人民政府应当统筹协调相关职能部门，加强对学前教育与托育服务的综合监督管理。
各级职责
-/
def check_c1af9d7fab8a_55 : Rule := ⟨.localLevels, "各级人民政府", "统筹协调相关职能部门，加强对学前教育与托育服务的综合监督管理", false⟩
theorem rule_c1af9d7fab8a_55 (xs : List Entry) :
    review check_c1af9d7fab8a_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1af9d7fab8a_55 x :=
  witness _ _
example : tests check_c1af9d7fab8a_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四条（节选）　任何组织和个人不得利用宗教进行违法活动。
普遍禁止
-/
def check_d24e8c610dab_4 : Rule := ⟨.publicActors, "任何组织和个人", "利用宗教进行违法活动", true⟩
theorem rule_d24e8c610dab_4 (xs : List Entry) :
    review check_d24e8c610dab_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d24e8c610dab_4 x :=
  witness _ _
example : tests check_d24e8c610dab_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五条（节选）　居民委员会、村民委员会应当依法协助政府管理宗教事务。
村居委员会职责
-/
def check_d24e8c610dab_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法协助政府管理宗教事务", false⟩
theorem rule_d24e8c610dab_5 (xs : List Entry) :
    review check_d24e8c610dab_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d24e8c610dab_5 x :=
  witness _ _
example : tests check_d24e8c610dab_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十一条（节选）　本市各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_862463fa6200_11 : Rule := ⟨.localLevels, "本市各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_862463fa6200_11 (xs : List Entry) :
    review check_862463fa6200_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_862463fa6200_11 x :=
  witness _ _
example : tests check_862463fa6200_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十五条（节选）　任何单位和个人不得侵占或者无偿调拨农业技术推广机构的试验基地、生产资料及其他财产。
普遍禁止
-/
def check_ddc7d9b8d56c_25 : Rule := ⟨.publicActors, "任何单位和个人", "侵占或者无偿调拨农业技术推广机构的试验基地、生产资料及其他财产", true⟩
theorem rule_ddc7d9b8d56c_25 (xs : List Entry) :
    review check_ddc7d9b8d56c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddc7d9b8d56c_25 x :=
  witness _ _
example : tests check_ddc7d9b8d56c_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第五条（节选）　乡、镇人民政府和街道办事处应当根据区、县人民政府的要求和部署，负责做好本区域内国家通用语言文字的相关工作。
乡镇和街道职责
-/
def check_073535fbf1cb_5 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "根据区、县人民政府的要求和部署，负责做好本区域内国家通用语言文字的相关工作", false⟩
theorem rule_073535fbf1cb_5 (xs : List Entry) :
    review check_073535fbf1cb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_073535fbf1cb_5 x :=
  witness _ _
example : tests check_073535fbf1cb_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当会同区规划资源等部门，编制全域土地综合整治实施方案，报区人民政府批准后组织实施。
乡镇和街道职责
-/
def check_0a5e96b40015_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "会同区规划资源等部门，编制全域土地综合整治实施方案，报区人民政府批准后组织实施", false⟩
theorem rule_0a5e96b40015_13 (xs : List Entry) :
    review check_0a5e96b40015_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a5e96b40015_13 x :=
  witness _ _
example : tests check_0a5e96b40015_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第四条（节选）　乡、镇人民政府和街道办事处应当做好本辖区内的归侨、侨眷权益保护工作，并明确相应的专职或者兼职工作人员。
乡镇和街道职责
-/
def check_ddbce27c6e02_4 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "做好本辖区内的归侨、侨眷权益保护工作，并明确相应的专职或者兼职工作人员", false⟩
theorem rule_ddbce27c6e02_4 (xs : List Entry) :
    review check_ddbce27c6e02_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddbce27c6e02_4 x :=
  witness _ _
example : tests check_ddbce27c6e02_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第四条（节选）　各级人民政府应当加强教师队伍建设，改善教师的工作、学习和生活条件，保障教师依法享有的权利，提高教师的社会地位。
各级职责
-/
def check_338df1f281c2_4 : Rule := ⟨.localLevels, "各级人民政府", "加强教师队伍建设，改善教师的工作、学习和生活条件，保障教师依法享有的权利，提高教师的社会地位", false⟩
theorem rule_338df1f281c2_4 (xs : List Entry) :
    review check_338df1f281c2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_338df1f281c2_4 x :=
  witness _ _
example : tests check_338df1f281c2_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第十九条（节选）　各级人民政府应当按时足额发放教师养老金。
各级职责
-/
def check_338df1f281c2_19 : Rule := ⟨.localLevels, "各级人民政府", "按时足额发放教师养老金", false⟩
theorem rule_338df1f281c2_19 (xs : List Entry) :
    review check_338df1f281c2_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_338df1f281c2_19 x :=
  witness _ _
example : tests check_338df1f281c2_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第二条（节选）　任何组织和个人不得歧视残疾人。
普遍禁止
-/
def check_017a46b6a220_2 : Rule := ⟨.publicActors, "任何组织和个人", "歧视残疾人", true⟩
theorem rule_017a46b6a220_2 (xs : List Entry) :
    review check_017a46b6a220_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_017a46b6a220_2 x :=
  witness _ _
example : tests check_017a46b6a220_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第十一条（节选）　各级人民政府应当对邮政企业提供邮政普遍服务给予支持和优惠。
各级职责
-/
def check_363926a23f66_11 : Rule := ⟨.localLevels, "各级人民政府", "对邮政企业提供邮政普遍服务给予支持和优惠", false⟩
theorem rule_363926a23f66_11 (xs : List Entry) :
    review check_363926a23f66_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_363926a23f66_11 x :=
  witness _ _
example : tests check_363926a23f66_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十二条（节选）　各级人民政府以及教育、人力资源社会保障、公务员管理等部门应当面向高校毕业生，开发基层服务项目、基层就业岗位，并鼓励和支持国有企业、机关、事业单位扩大招聘规模，吸纳高校毕业生就业。
各级职责
-/
def check_cec54cbf2876_62 : Rule := ⟨.localLevels, "各级人民政府以及教育、人力资源社会保障、公务员管理等部门", "面向高校毕业生，开发基层服务项目、基层就业岗位，并鼓励和支持国有企业、机关、事业单位扩大招聘规模，吸纳高校毕业生就业", false⟩
theorem rule_cec54cbf2876_62 (xs : List Entry) :
    review check_cec54cbf2876_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cec54cbf2876_62 x :=
  witness _ _
example : tests check_cec54cbf2876_62 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十七条（节选）　各级人民政府人力资源社会保障部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题。
各级职责
-/
def check_104aa92e6ec7_17 : Rule := ⟨.localLevels, "各级人民政府人力资源社会保障部门", "会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题", false⟩
theorem rule_104aa92e6ec7_17 (xs : List Entry) :
    review check_104aa92e6ec7_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_104aa92e6ec7_17 x :=
  witness _ _
example : tests check_104aa92e6ec7_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三条（节选）　各级人民政府应当依法保障市民参加体育健身活动的权利。
各级职责
-/
def check_35b03af98b37_3 : Rule := ⟨.localLevels, "各级人民政府", "依法保障市民参加体育健身活动的权利", false⟩
theorem rule_35b03af98b37_3 (xs : List Entry) :
    review check_35b03af98b37_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35b03af98b37_3 x :=
  witness _ _
example : tests check_35b03af98b37_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四条（节选）　各级人民政府有关行政管理部门应当按照各自职责，共同做好市民体育健身工作。
各级职责
-/
def check_35b03af98b37_4 : Rule := ⟨.localLevels, "各级人民政府有关行政管理部门", "按照各自职责，共同做好市民体育健身工作", false⟩
theorem rule_35b03af98b37_4 (xs : List Entry) :
    review check_35b03af98b37_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35b03af98b37_4 x :=
  witness _ _
example : tests check_35b03af98b37_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第四条（节选）　任何单位和个人不得随意要求压缩建设工程的合理工期。
普遍禁止
-/
def check_d7062fcb715b_4 : Rule := ⟨.publicActors, "任何单位和个人", "随意要求压缩建设工程的合理工期", true⟩
theorem rule_d7062fcb715b_4 (xs : List Entry) :
    review check_d7062fcb715b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7062fcb715b_4 x :=
  witness _ _
example : tests check_d7062fcb715b_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十五条（节选）　乡、镇人民政府和街道办事处应当按照市和区、县人民政府征兵办公室的要求，告示和书面通知户籍在本辖区内的适龄公民按时履行兵役登记手续，并在兵役登记工作结束时向区、县人民政府征兵办公室如实报告兵役登记结果。
乡镇和街道职责
-/
def check_881baf7c18cf_15 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "按照市和区、县人民政府征兵办公室的要求，告示和书面通知户籍在本辖区内的适龄公民按时履行兵役登记手续，并在兵役登记工作结束时向区、县人民政府征兵办公室如实报告兵役登记结果", false⟩
theorem rule_881baf7c18cf_15 (xs : List Entry) :
    review check_881baf7c18cf_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_881baf7c18cf_15 x :=
  witness _ _
example : tests check_881baf7c18cf_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第七条（节选）　乡、镇人民政府和街道办事处应当根据实际情况，在资金、场地等方面为本辖区内的志愿服务提供支持和帮助。
乡镇和街道职责
-/
def check_bfa4b7a34e12_7 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "根据实际情况，在资金、场地等方面为本辖区内的志愿服务提供支持和帮助", false⟩
theorem rule_bfa4b7a34e12_7 (xs : List Entry) :
    review check_bfa4b7a34e12_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfa4b7a34e12_7 x :=
  witness _ _
example : tests check_bfa4b7a34e12_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十四条（节选）　任何单位和个人不得使用救护车开展非院前急救医疗服务活动。
普遍禁止
-/
def check_28c4a859cadc_14 : Rule := ⟨.publicActors, "任何单位和个人", "使用救护车开展非院前急救医疗服务活动", true⟩
theorem rule_28c4a859cadc_14 (xs : List Entry) :
    review check_28c4a859cadc_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28c4a859cadc_14 x :=
  witness _ _
example : tests check_28c4a859cadc_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十六条（节选）　居民委员会、村民委员会应当配合做好急救知识、技能普及工作。
村居委员会职责
-/
def check_28c4a859cadc_46 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合做好急救知识、技能普及工作", false⟩
theorem rule_28c4a859cadc_46 (xs : List Entry) :
    review check_28c4a859cadc_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28c4a859cadc_46 x :=
  witness _ _
example : tests check_28c4a859cadc_46 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十五条（节选）　任何组织和个人不得私分、挪用、截留或者侵占慈善财产。
普遍禁止
-/
def check_c72788648042_15 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占慈善财产", true⟩
theorem rule_c72788648042_15 (xs : List Entry) :
    review check_c72788648042_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c72788648042_15 x :=
  witness _ _
example : tests check_c72788648042_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六十一条（节选）　乡镇人民政府、街道办事处应当在场地、人员等方面为慈善超市、社区基金会提供支持。
乡镇和街道职责
-/
def check_c72788648042_61 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在场地、人员等方面为慈善超市、社区基金会提供支持", false⟩
theorem rule_c72788648042_61 (xs : List Entry) :
    review check_c72788648042_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c72788648042_61 x :=
  witness _ _
example : tests check_c72788648042_61 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第三十五条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥。
普遍禁止
-/
def check_efc9d9465cf8_35 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥", true⟩
theorem rule_efc9d9465cf8_35 (xs : List Entry) :
    review check_efc9d9465cf8_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efc9d9465cf8_35 x :=
  witness _ _
example : tests check_efc9d9465cf8_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十二条（节选）　任何单位或者个人不得非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密。
普遍禁止
-/
def check_e522a675232f_42 : Rule := ⟨.publicActors, "任何单位或者个人", "非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密", true⟩
theorem rule_e522a675232f_42 (xs : List Entry) :
    review check_e522a675232f_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e522a675232f_42 x :=
  witness _ _
example : tests check_e522a675232f_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四条（节选）　任何单位和个人都应当厉行节约、反对浪费，预防和减少固体废物的产生，促进固体废物的回收和循环利用，积极参与、支持无废城市建设。
普遍义务
-/
def check_041a6a6c507b_4 : Rule := ⟨.publicActors, "任何单位和个人都", "厉行节约、反对浪费，预防和减少固体废物的产生，促进固体废物的回收和循环利用，积极参与、支持无废城市建设", false⟩
theorem rule_041a6a6c507b_4 (xs : List Entry) :
    review check_041a6a6c507b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_041a6a6c507b_4 x :=
  witness _ _
example : tests check_041a6a6c507b_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责，做好无废城市建设的相关工作。
乡镇和街道职责
-/
def check_041a6a6c507b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，做好无废城市建设的相关工作", false⟩
theorem rule_041a6a6c507b_5 (xs : List Entry) :
    review check_041a6a6c507b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_041a6a6c507b_5 x :=
  witness _ _
example : tests check_041a6a6c507b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当指导居（村）民委员会等有关单位为居（村）民开展相关活动提供帮助和支持。
乡镇和街道职责
-/
def check_041a6a6c507b_27 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导居（村）民委员会等有关单位为居（村）民开展相关活动提供帮助和支持", false⟩
theorem rule_041a6a6c507b_27 (xs : List Entry) :
    review check_041a6a6c507b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_041a6a6c507b_27 x :=
  witness _ _
example : tests check_041a6a6c507b_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五条（节选）　各级人民政府及相关部门应当采取措施，指导、支持、帮助和监督未成年人的父母或者其他监护人履行监护职责。
各级职责
-/
def check_c997d5bb5253_5 : Rule := ⟨.localLevels, "各级人民政府及相关部门", "采取措施，指导、支持、帮助和监督未成年人的父母或者其他监护人履行监护职责", false⟩
theorem rule_c997d5bb5253_5 (xs : List Entry) :
    review check_c997d5bb5253_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c997d5bb5253_5 x :=
  witness _ _
example : tests check_c997d5bb5253_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十七条（节选）　居民委员会、村民委员会应当协助政府有关部门组织、指导未成年人在课余和闲暇时间，开展有益于身心健康的文体活动和社会实践。
村居委员会职责
-/
def check_c997d5bb5253_37 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府有关部门组织、指导未成年人在课余和闲暇时间，开展有益于身心健康的文体活动和社会实践", false⟩
theorem rule_c997d5bb5253_37 (xs : List Entry) :
    review check_c997d5bb5253_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c997d5bb5253_37 x :=
  witness _ _
example : tests check_c997d5bb5253_37 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五十四条（节选）　任何组织或者个人不得以任何形式向未成年人提供网络游戏账号租售交易服务。
普遍禁止
-/
def check_c997d5bb5253_54 : Rule := ⟨.publicActors, "任何组织或者个人", "以任何形式向未成年人提供网络游戏账号租售交易服务", true⟩
theorem rule_c997d5bb5253_54 (xs : List Entry) :
    review check_c997d5bb5253_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c997d5bb5253_54 x :=
  witness _ _
example : tests check_c997d5bb5253_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十三条（节选）　乡镇人民政府、街道办事处应当开展校园周边环境综合整治，协调相关部门加强对有关经营服务场所和经营活动的管理和监督。
乡镇和街道职责
-/
def check_c997d5bb5253_63 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "开展校园周边环境综合整治，协调相关部门加强对有关经营服务场所和经营活动的管理和监督", false⟩
theorem rule_c997d5bb5253_63 (xs : List Entry) :
    review check_c997d5bb5253_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c997d5bb5253_63 x :=
  witness _ _
example : tests check_c997d5bb5253_63 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十六条（节选）　乡镇人民政府、街道办事处应当加强并优化未成年人活动场所和设施的配置，整合社区资源，开展适合未成年人身心特点、兼顾不同年龄段未成年人成长需求的活动和服务项目，建设儿童友好社区。
乡镇和街道职责
-/
def check_c997d5bb5253_66 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强并优化未成年人活动场所和设施的配置，整合社区资源，开展适合未成年人身心特点、兼顾不同年龄段未成年人成长需求的活动和服务项目，建设儿童友好社区", false⟩
theorem rule_c997d5bb5253_66 (xs : List Entry) :
    review check_c997d5bb5253_66 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c997d5bb5253_66 x :=
  witness _ _
example : tests check_c997d5bb5253_66 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第二条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_c9dfe2428413_2 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_c9dfe2428413_2 (xs : List Entry) :
    review check_c9dfe2428413_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9dfe2428413_2 x :=
  witness _ _
example : tests check_c9dfe2428413_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三条（节选）　本市各级人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入财政预算，确保档案事业发展与国民经济和社会发展水平相适应。
各级职责
-/
def check_d5645e67f5b6_3 : Rule := ⟨.localLevels, "本市各级人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入财政预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_d5645e67f5b6_3 (xs : List Entry) :
    review check_d5645e67f5b6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5645e67f5b6_3 x :=
  witness _ _
example : tests check_d5645e67f5b6_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十三条（节选）　任何单位和个人不得擅自公布不属于自己所有的档案。
普遍禁止
-/
def check_d5645e67f5b6_33 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布不属于自己所有的档案", true⟩
theorem rule_d5645e67f5b6_33 (xs : List Entry) :
    review check_d5645e67f5b6_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5645e67f5b6_33 x :=
  witness _ _
example : tests check_d5645e67f5b6_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十二条（节选）　任何单位和个人不得违反国家有关规定，泄露死者及其亲属个人信息。
普遍禁止
-/
def check_39929d89fc2b_22 : Rule := ⟨.publicActors, "任何单位和个人", "违反国家有关规定，泄露死者及其亲属个人信息", true⟩
theorem rule_39929d89fc2b_22 (xs : List Entry) :
    review check_39929d89fc2b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39929d89fc2b_22 x :=
  witness _ _
example : tests check_39929d89fc2b_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十条（节选）　任何单位和个人不得利用互联网等传播渠道，以侮辱、诽谤等方式侵害民营经济组织及其经营者的合法权益。
普遍禁止
-/
def check_c452535b2b0c_70 : Rule := ⟨.publicActors, "任何单位和个人", "利用互联网等传播渠道，以侮辱、诽谤等方式侵害民营经济组织及其经营者的合法权益", true⟩
theorem rule_c452535b2b0c_70 (xs : List Entry) :
    review check_c452535b2b0c_70 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c452535b2b0c_70 x :=
  witness _ _
example : tests check_c452535b2b0c_70 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十二条（节选）　任何单位和个人不得编造、传播有关水上搜救的虚假信息。
普遍禁止
-/
def check_c2f81e80b2e6_32 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关水上搜救的虚假信息", true⟩
theorem rule_c2f81e80b2e6_32 (xs : List Entry) :
    review check_c2f81e80b2e6_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2f81e80b2e6_32 x :=
  witness _ _
example : tests check_c2f81e80b2e6_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十二条（节选）　任何单位和个人不得对水路货物运输实行部门、地区垄断。
普遍禁止
-/
def check_8e8be50d9280_22 : Rule := ⟨.publicActors, "任何单位和个人", "对水路货物运输实行部门、地区垄断", true⟩
theorem rule_8e8be50d9280_22 (xs : List Entry) :
    review check_8e8be50d9280_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e8be50d9280_22 x :=
  witness _ _
example : tests check_8e8be50d9280_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第八条（节选）　乡（镇）人民政府和街道办事处应当加强对本区域内河道的日常检查和监督。
乡镇和街道职责
-/
def check_b15b03ef2e8b_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "加强对本区域内河道的日常检查和监督", false⟩
theorem rule_b15b03ef2e8b_8 (xs : List Entry) :
    review check_b15b03ef2e8b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b15b03ef2e8b_8 x :=
  witness _ _
example : tests check_b15b03ef2e8b_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十五条（节选）　各级人民政府应当提高投入的总体水平。
各级职责
-/
def check_b15b03ef2e8b_35 : Rule := ⟨.localLevels, "各级人民政府", "提高投入的总体水平", false⟩
theorem rule_b15b03ef2e8b_35 (xs : List Entry) :
    review check_b15b03ef2e8b_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b15b03ef2e8b_35 x :=
  witness _ _
example : tests check_b15b03ef2e8b_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十条（节选）　乡、镇人民政府和街道办事处应当根据国家和本市有关规定，结合当地经济发展和消防工作的需要，建立专职消防队、志愿消防队、基层消防安全组织。
乡镇和街道职责
-/
def check_7fa2c991aff9_50 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "根据国家和本市有关规定，结合当地经济发展和消防工作的需要，建立专职消防队、志愿消防队、基层消防安全组织", false⟩
theorem rule_7fa2c991aff9_50 (xs : List Entry) :
    review check_7fa2c991aff9_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fa2c991aff9_50 x :=
  witness _ _
example : tests check_7fa2c991aff9_50 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十条（节选）　任何单位和个人都应当为报警无偿提供便利。
普遍义务
-/
def check_7fa2c991aff9_60 : Rule := ⟨.publicActors, "任何单位和个人都", "为报警无偿提供便利", false⟩
theorem rule_7fa2c991aff9_60 (xs : List Entry) :
    review check_7fa2c991aff9_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fa2c991aff9_60 x :=
  witness _ _
example : tests check_7fa2c991aff9_60 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第七条（节选）　乡、镇人民政府和街道办事处应当将烟花爆竹安全管理纳入基层社会治理工作，加强组织协调和指导监督。
乡镇和街道职责
-/
def check_0ff6f9b14ffd_7 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "将烟花爆竹安全管理纳入基层社会治理工作，加强组织协调和指导监督", false⟩
theorem rule_0ff6f9b14ffd_7 (xs : List Entry) :
    review check_0ff6f9b14ffd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ff6f9b14ffd_7 x :=
  witness _ _
example : tests check_0ff6f9b14ffd_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责，做好燃气相关工作。
乡镇和街道职责
-/
def check_177d5a71248a_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，做好燃气相关工作", false⟩
theorem rule_177d5a71248a_4 (xs : List Entry) :
    review check_177d5a71248a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_177d5a71248a_4 x :=
  witness _ _
example : tests check_177d5a71248a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十九条（节选）　乡镇人民政府、街道办事处应当发挥网格化管理作用，加强日常巡查，协助相关部门做好燃气安全隐患的排查、督促整改以及燃气安全使用的宣传、引导等工作。
乡镇和街道职责
-/
def check_177d5a71248a_49 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "发挥网格化管理作用，加强日常巡查，协助相关部门做好燃气安全隐患的排查、督促整改以及燃气安全使用的宣传、引导等工作", false⟩
theorem rule_177d5a71248a_49 (xs : List Entry) :
    review check_177d5a71248a_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_177d5a71248a_49 x :=
  witness _ _
example : tests check_177d5a71248a_49 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第十八条（节选）　居（村）民委员会应当组织动员居（村）民开展经常性环境卫生清洁，通过制定居民公约、村规民约，引导居（村）民自觉遵守生活垃圾分类、文明养宠、楼道清洁等行为规范，保持社区环境卫生整洁。
村居委员会职责
-/
def check_998b11a0c8b4_18 : Rule := ⟨.committees, "居（村）民委员会", "组织动员居（村）民开展经常性环境卫生清洁，通过制定居民公约、村规民约，引导居（村）民自觉遵守生活垃圾分类、文明养宠、楼道清洁等行为规范，保持社区环境卫生整洁", false⟩
theorem rule_998b11a0c8b4_18 (xs : List Entry) :
    review check_998b11a0c8b4_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_998b11a0c8b4_18 x :=
  witness _ _
example : tests check_998b11a0c8b4_18 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十条（节选）　乡镇人民政府、街道办事处应当依托社区卫生服务中心或者通过购买服务等方式，为辖区内爱国卫生与健康促进工作提供技术支持。
乡镇和街道职责
-/
def check_998b11a0c8b4_40 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托社区卫生服务中心或者通过购买服务等方式，为辖区内爱国卫生与健康促进工作提供技术支持", false⟩
theorem rule_998b11a0c8b4_40 (xs : List Entry) :
    review check_998b11a0c8b4_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_998b11a0c8b4_40 x :=
  witness _ _
example : tests check_998b11a0c8b4_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十五条（节选）　乡镇人民政府和街道办事处应当对所辖区域内管理责任人履行管理责任的情况进行监督。
乡镇和街道职责
-/
def check_247de5fb2342_25 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "对所辖区域内管理责任人履行管理责任的情况进行监督", false⟩
theorem rule_247de5fb2342_25 (xs : List Entry) :
    review check_247de5fb2342_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_247de5fb2342_25 x :=
  witness _ _
example : tests check_247de5fb2342_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十一条（节选）　居民委员会、村民委员会应当配合乡镇人民政府和街道办事处做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作。
村居委员会职责
-/
def check_247de5fb2342_41 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合乡镇人民政府和街道办事处做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作", false⟩
theorem rule_247de5fb2342_41 (xs : List Entry) :
    review check_247de5fb2342_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_247de5fb2342_41 x :=
  witness _ _
example : tests check_247de5fb2342_41 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四条（节选）　各级人民政府应当完善社会救助资金、物资保障机制，将政府安排的社会救助资金和社会救助工作经费纳入财政预算。
各级职责
-/
def check_f63336d1b683_4 : Rule := ⟨.localLevels, "各级人民政府", "完善社会救助资金、物资保障机制，将政府安排的社会救助资金和社会救助工作经费纳入财政预算", false⟩
theorem rule_f63336d1b683_4 (xs : List Entry) :
    review check_f63336d1b683_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f63336d1b683_4 x :=
  witness _ _
example : tests check_f63336d1b683_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处应当将获得最低生活保障、刚性支出困难家庭生活救助、特困人员供养待遇的家庭或者个人有关信息，在其所在地的居（村）务公开栏、电子屏等场所或者相关政府网站公布。
乡镇和街道职责
-/
def check_f63336d1b683_38 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将获得最低生活保障、刚性支出困难家庭生活救助、特困人员供养待遇的家庭或者个人有关信息，在其所在地的居（村）务公开栏、电子屏等场所或者相关政府网站公布", false⟩
theorem rule_f63336d1b683_38 (xs : List Entry) :
    review check_f63336d1b683_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f63336d1b683_38 x :=
  witness _ _
example : tests check_f63336d1b683_38 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十一条（节选）　各级人民政府应当鼓励、支持社会组织、企业事业单位以各种形式参与社会治安综合治理。
各级职责
-/
def check_b665fd80fd95_31 : Rule := ⟨.localLevels, "各级人民政府", "鼓励、支持社会组织、企业事业单位以各种形式参与社会治安综合治理", false⟩
theorem rule_b665fd80fd95_31 (xs : List Entry) :
    review check_b665fd80fd95_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b665fd80fd95_31 x :=
  witness _ _
example : tests check_b665fd80fd95_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第四条（节选）　各级人民政府应当将禁毒工作纳入国民经济和社会发展规划，纳入政府绩效考核及城市精神文明建设、平安建设内容，将禁毒经费列入本级财政预算。
各级职责
-/
def check_65323869b786_4 : Rule := ⟨.localLevels, "各级人民政府", "将禁毒工作纳入国民经济和社会发展规划，纳入政府绩效考核及城市精神文明建设、平安建设内容，将禁毒经费列入本级财政预算", false⟩
theorem rule_65323869b786_4 (xs : List Entry) :
    review check_65323869b786_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65323869b786_4 x :=
  witness _ _
example : tests check_65323869b786_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当根据本区域实际，利用科技、教育、文化旅游、卫生健康、体育等资源，结合居民生活、学习、健康娱乐等需求开展科普活动。
乡镇和街道职责
-/
def check_0001d21d3106_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据本区域实际，利用科技、教育、文化旅游、卫生健康、体育等资源，结合居民生活、学习、健康娱乐等需求开展科普活动", false⟩
theorem rule_0001d21d3106_17 (xs : List Entry) :
    review check_0001d21d3106_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0001d21d3106_17 x :=
  witness _ _
example : tests check_0001d21d3106_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十一条（节选）　任何单位和个人不得假借科普名义误导公众、损害社会公共利益及他人合法权益。
普遍禁止
-/
def check_0001d21d3106_21 : Rule := ⟨.publicActors, "任何单位和个人", "假借科普名义误导公众、损害社会公共利益及他人合法权益", true⟩
theorem rule_0001d21d3106_21 (xs : List Entry) :
    review check_0001d21d3106_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0001d21d3106_21 x :=
  witness _ _
example : tests check_0001d21d3106_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好所辖区域内粮食安全保障相关工作。
乡镇和街道职责
-/
def check_184b7bdb6999_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好所辖区域内粮食安全保障相关工作", false⟩
theorem rule_184b7bdb6999_4 (xs : List Entry) :
    review check_184b7bdb6999_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_184b7bdb6999_4 x :=
  witness _ _
example : tests check_184b7bdb6999_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第十六条（节选）　居民委员会、村民委员会应当协助街道办事处和乡、镇人民政府开展心理健康促进、精神卫生知识宣传教育等活动。
村居委员会职责
-/
def check_fa1fa3a5574d_16 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助街道办事处和乡、镇人民政府开展心理健康促进、精神卫生知识宣传教育等活动", false⟩
theorem rule_fa1fa3a5574d_16 (xs : List Entry) :
    review check_fa1fa3a5574d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa1fa3a5574d_16 x :=
  witness _ _
example : tests check_fa1fa3a5574d_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第五十条（节选）　乡、镇人民政府和街道办事处应当为公益性社区康复机构的建设、改造和管理提供支持，组织社区康复机构为精神障碍患者提供就近康复的场所和生活技能、职业技能训练,满足精神障碍患者社区康复和生活的基本需求。
乡镇和街道职责
-/
def check_fa1fa3a5574d_50 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "为公益性社区康复机构的建设、改造和管理提供支持，组织社区康复机构为精神障碍患者提供就近康复的场所和生活技能、职业技能训练,满足精神障碍患者社区康复和生活的基本需求", false⟩
theorem rule_fa1fa3a5574d_50 (xs : List Entry) :
    review check_fa1fa3a5574d_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa1fa3a5574d_50 x :=
  witness _ _
example : tests check_fa1fa3a5574d_50 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当为红十字服务总站、红十字服务站提供固定工作场所，根据实际工作需要，配备专业工作力量，开展社区红十字工作。
乡镇和街道职责
-/
def check_ed8919f13dc8_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为红十字服务总站、红十字服务站提供固定工作场所，根据实际工作需要，配备专业工作力量，开展社区红十字工作", false⟩
theorem rule_ed8919f13dc8_20 (xs : List Entry) :
    review check_ed8919f13dc8_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed8919f13dc8_20 x :=
  witness _ _
example : tests check_ed8919f13dc8_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十六条（节选）　任何单位和个人不得擅自设置、移动、涂污、损毁纪念或者保护标识。
普遍禁止
-/
def check_37432314a98e_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、损毁纪念或者保护标识", true⟩
theorem rule_37432314a98e_16 (xs : List Entry) :
    review check_37432314a98e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37432314a98e_16 x :=
  witness _ _
example : tests check_37432314a98e_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三条（节选）　任何单位和个人都应当依法履行节水义务。
普遍义务
-/
def check_00e95d6e8d64_3 : Rule := ⟨.publicActors, "任何单位和个人都", "依法履行节水义务", false⟩
theorem rule_00e95d6e8d64_3 (xs : List Entry) :
    review check_00e95d6e8d64_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00e95d6e8d64_3 x :=
  witness _ _
example : tests check_00e95d6e8d64_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第五条（节选）　任何组织或者个人不得非法干涉。
普遍禁止
-/
def check_3795c534d58a_5 : Rule := ⟨.publicActors, "任何组织或者个人", "非法干涉", true⟩
theorem rule_3795c534d58a_5 (xs : List Entry) :
    review check_3795c534d58a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3795c534d58a_5 x :=
  witness _ _
example : tests check_3795c534d58a_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第六条（节选）　乡镇人民政府和街道办事处应当对本辖区的行业协会商会开展工作提供支持和帮助。
乡镇和街道职责
-/
def check_3795c534d58a_6 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "对本辖区的行业协会商会开展工作提供支持和帮助", false⟩
theorem rule_3795c534d58a_6 (xs : List Entry) :
    review check_3795c534d58a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3795c534d58a_6 x :=
  witness _ _
example : tests check_3795c534d58a_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十四条（节选）　任何单位和个人不得私分、侵占、挪用。
普遍禁止
-/
def check_3795c534d58a_24 : Rule := ⟨.publicActors, "任何单位和个人", "私分、侵占、挪用", true⟩
theorem rule_3795c534d58a_24 (xs : List Entry) :
    review check_3795c534d58a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3795c534d58a_24 x :=
  witness _ _
example : tests check_3795c534d58a_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第六条（节选）　本市各级人民政府应当对轨道交通的投资、建设和运营给予支持。
各级职责
-/
def check_a0188ff8101d_6 : Rule := ⟨.localLevels, "本市各级人民政府", "对轨道交通的投资、建设和运营给予支持", false⟩
theorem rule_a0188ff8101d_6 (xs : List Entry) :
    review check_a0188ff8101d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0188ff8101d_6 x :=
  witness _ _
example : tests check_a0188ff8101d_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十三条（节选）　任何单位和个人不得擅自设置、移动、占用或者损毁交通标志、标线等交通设施。
普遍禁止
-/
def check_6554fedcb342_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、占用或者损毁交通标志、标线等交通设施", true⟩
theorem rule_6554fedcb342_13 (xs : List Entry) :
    review check_6554fedcb342_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6554fedcb342_13 x :=
  witness _ _
example : tests check_6554fedcb342_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十二条（节选）　乡镇人民政府和街道办事处应当根据区防汛预案的要求，编制本辖区防汛预案，报区水行政主管部门备案。
乡镇和街道职责
-/
def check_80cb2a349fed_12 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据区防汛预案的要求，编制本辖区防汛预案，报区水行政主管部门备案", false⟩
theorem rule_80cb2a349fed_12 (xs : List Entry) :
    review check_80cb2a349fed_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80cb2a349fed_12 x :=
  witness _ _
example : tests check_80cb2a349fed_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十六条（节选）　各级人民政府应当采取措施，提高防汛投入的总体水平。
各级职责
-/
def check_80cb2a349fed_46 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，提高防汛投入的总体水平", false⟩
theorem rule_80cb2a349fed_46 (xs : List Entry) :
    review check_80cb2a349fed_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80cb2a349fed_46 x :=
  witness _ _
example : tests check_80cb2a349fed_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十八条（节选）　任何单位或者个人不得截留、挪用防汛、救灾资金和物资。
普遍禁止
-/
def check_80cb2a349fed_48 : Rule := ⟨.publicActors, "任何单位或者个人", "截留、挪用防汛、救灾资金和物资", true⟩
theorem rule_80cb2a349fed_48 (xs : List Entry) :
    review check_80cb2a349fed_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80cb2a349fed_48 x :=
  witness _ _
example : tests check_80cb2a349fed_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三条（节选）　乡、镇人民政府和街道办事处应当配合做好非物质文化遗产保护的相关工作。
乡镇和街道职责
-/
def check_866ab8169fa6_3 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "配合做好非物质文化遗产保护的相关工作", false⟩
theorem rule_866ab8169fa6_3 (xs : List Entry) :
    review check_866ab8169fa6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_866ab8169fa6_3 x :=
  witness _ _
example : tests check_866ab8169fa6_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十六条（节选）　居民委员会、村民委员会应当积极开展预防未成年人犯罪宣传教育活动，协助公安机关维护学校周围治安，及时掌握本辖区内未成年人的监护、就学、就业情况，组织、引导社会组织参与预防未成年人犯罪工作。
村居委员会职责
-/
def check_861079669184_26 : Rule := ⟨.committees, "居民委员会、村民委员会", "积极开展预防未成年人犯罪宣传教育活动，协助公安机关维护学校周围治安，及时掌握本辖区内未成年人的监护、就学、就业情况，组织、引导社会组织参与预防未成年人犯罪工作", false⟩
theorem rule_861079669184_26 (xs : List Entry) :
    review check_861079669184_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_861079669184_26 x :=
  witness _ _
example : tests check_861079669184_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十三条（节选）　各级人民政府及其相关部门应当按照应急预案的要求，开展食品安全事故应急处置。
各级职责
-/
def check_aabc3adf7d85_73 : Rule := ⟨.localLevels, "各级人民政府及其相关部门", "按照应急预案的要求，开展食品安全事故应急处置", false⟩
theorem rule_aabc3adf7d85_73 (xs : List Entry) :
    review check_aabc3adf7d85_73 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aabc3adf7d85_73 x :=
  witness _ _
example : tests check_aabc3adf7d85_73 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十条（节选）　任何单位和个人不得移动或者损毁饮用水水源保护区界标和警示标志。
普遍禁止
-/
def check_7cffcf441d6c_10 : Rule := ⟨.publicActors, "任何单位和个人", "移动或者损毁饮用水水源保护区界标和警示标志", true⟩
theorem rule_7cffcf441d6c_10 (xs : List Entry) :
    review check_7cffcf441d6c_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cffcf441d6c_10 x :=
  witness _ _
example : tests check_7cffcf441d6c_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
