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

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十四条（节选）　任何单位和个人不得擅自更改各类保护对象涉及的传统地名。
普遍禁止
-/
def check_dfbd274d6aa0_54 : Rule := ⟨.publicActors, "任何单位和个人", "擅自更改各类保护对象涉及的传统地名", true⟩
theorem rule_dfbd274d6aa0_54 (xs : List Entry) :
    review check_dfbd274d6aa0_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfbd274d6aa0_54 x :=
  witness _ _
example : tests check_dfbd274d6aa0_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第四条（节选）　村民委员会、居民委员会应当依法做好计划生育工作。
村居委员会职责
-/
def check_5640cfd8d364_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法做好计划生育工作", false⟩
theorem rule_5640cfd8d364_4 (xs : List Entry) :
    review check_5640cfd8d364_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5640cfd8d364_4 x :=
  witness _ _
example : tests check_5640cfd8d364_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十三条（节选）　村民委员会、居民委员会应当将人口与计划生育工作纳入村规民约和居民公约，积极开展人口与计划生育宣传教育，实行计划生育自我教育、自我管理、自我服务，协助卫生健康部门及有关部门做好计划生育管理和服务工作。
村居委员会职责
-/
def check_5640cfd8d364_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "将人口与计划生育工作纳入村规民约和居民公约，积极开展人口与计划生育宣传教育，实行计划生育自我教育、自我管理、自我服务，协助卫生健康部门及有关部门做好计划生育管理和服务工作", false⟩
theorem rule_5640cfd8d364_13 (xs : List Entry) :
    review check_5640cfd8d364_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5640cfd8d364_13 x :=
  witness _ _
example : tests check_5640cfd8d364_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二十六条（节选）　任何组织和个人不得违反法律、法规规定，向私营企业和个体工商户收费、罚款、摊派。
普遍禁止
-/
def check_30c186e41709_26 : Rule := ⟨.publicActors, "任何组织和个人", "违反法律、法规规定，向私营企业和个体工商户收费、罚款、摊派", true⟩
theorem rule_30c186e41709_26 (xs : List Entry) :
    review check_30c186e41709_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30c186e41709_26 x :=
  witness _ _
example : tests check_30c186e41709_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第六条（节选）　乡、镇人民政府和街道办事处应当指定人员负责日常保密管理工作，加强保密宣传教育和保密检查，并对所属单位的保密工作进行监督和指导。
乡镇和街道职责
-/
def check_b82d056c48b1_6 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "指定人员负责日常保密管理工作，加强保密宣传教育和保密检查，并对所属单位的保密工作进行监督和指导", false⟩
theorem rule_b82d056c48b1_6 (xs : List Entry) :
    review check_b82d056c48b1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b82d056c48b1_6 x :=
  witness _ _
example : tests check_b82d056c48b1_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第六条（节选）　各级人民政府应当根据实际情况，支持综合的、专项的健身社会组织建设，支持健身社会组织和健身团队通过自办自律、互助合作等方式整合利用社会全民健身资源，开展全民健身活动。
各级职责
-/
def check_a0ef8dd9b933_6 : Rule := ⟨.localLevels, "各级人民政府", "根据实际情况，支持综合的、专项的健身社会组织建设，支持健身社会组织和健身团队通过自办自律、互助合作等方式整合利用社会全民健身资源，开展全民健身活动", false⟩
theorem rule_a0ef8dd9b933_6 (xs : List Entry) :
    review check_a0ef8dd9b933_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0ef8dd9b933_6 x :=
  witness _ _
example : tests check_a0ef8dd9b933_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照市、区人民政府公共文化服务有关规划和要求，加强基层公共文化设施的建设和管理，丰富公共文化产品供给，组织开展群众文化活动，指导和支持村民委员会、居民委员会开展公共文化服务相关工作。
乡镇和街道职责
-/
def check_70b7445c1a91_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市、区人民政府公共文化服务有关规划和要求，加强基层公共文化设施的建设和管理，丰富公共文化产品供给，组织开展群众文化活动，指导和支持村民委员会、居民委员会开展公共文化服务相关工作", false⟩
theorem rule_70b7445c1a91_6 (xs : List Entry) :
    review check_70b7445c1a91_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70b7445c1a91_6 x :=
  witness _ _
example : tests check_70b7445c1a91_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十四条（节选）　任何单位和个人不得侵占公共文化设施建设用地或者擅自改变其用途。
普遍禁止
-/
def check_70b7445c1a91_14 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共文化设施建设用地或者擅自改变其用途", true⟩
theorem rule_70b7445c1a91_14 (xs : List Entry) :
    review check_70b7445c1a91_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70b7445c1a91_14 x :=
  witness _ _
example : tests check_70b7445c1a91_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当整合资源，支持综合文化中心、综合文化室因地制宜、贴近群众，为各年龄段人群提供健康向上、丰富多彩的公共文化产品、文化活动和其他相关服务。
乡镇和街道职责
-/
def check_70b7445c1a91_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "整合资源，支持综合文化中心、综合文化室因地制宜、贴近群众，为各年龄段人群提供健康向上、丰富多彩的公共文化产品、文化活动和其他相关服务", false⟩
theorem rule_70b7445c1a91_31 (xs : List Entry) :
    review check_70b7445c1a91_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70b7445c1a91_31 x :=
  witness _ _
example : tests check_70b7445c1a91_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十条（节选）　乡镇人民政府、街道办事处应当根据市、区公共文化服务的指导性意见、目录和相关要求组织实施。
乡镇和街道职责
-/
def check_70b7445c1a91_50 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据市、区公共文化服务的指导性意见、目录和相关要求组织实施", false⟩
theorem rule_70b7445c1a91_50 (xs : List Entry) :
    review check_70b7445c1a91_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70b7445c1a91_50 x :=
  witness _ _
example : tests check_70b7445c1a91_50 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第五条（节选）　本市各级人民政府有关部门应当按照各自的职责，依法对公园工作进行管理。
各级职责
-/
def check_ddf273c16e37_5 : Rule := ⟨.localLevels, "本市各级人民政府有关部门", "按照各自的职责，依法对公园工作进行管理", false⟩
theorem rule_ddf273c16e37_5 (xs : List Entry) :
    review check_ddf273c16e37_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddf273c16e37_5 x :=
  witness _ _
example : tests check_ddf273c16e37_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当按照职责做好辖区内的养老服务工作。
乡镇和街道职责
-/
def check_a5d1e412c3da_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好辖区内的养老服务工作", false⟩
theorem rule_a5d1e412c3da_11 (xs : List Entry) :
    review check_a5d1e412c3da_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5d1e412c3da_11 x :=
  witness _ _
example : tests check_a5d1e412c3da_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当整合社会资源，落实政府购买服务、经费补贴等居家养老支持政策，依法依规确定养老服务中心、养老服务站服务运营商。
乡镇和街道职责
-/
def check_a5d1e412c3da_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "整合社会资源，落实政府购买服务、经费补贴等居家养老支持政策，依法依规确定养老服务中心、养老服务站服务运营商", false⟩
theorem rule_a5d1e412c3da_24 (xs : List Entry) :
    review check_a5d1e412c3da_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5d1e412c3da_24 x :=
  witness _ _
example : tests check_a5d1e412c3da_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第五条（节选）　任何组织和个人都应当爱护集体资产。
普遍义务
-/
def check_e89f1cef2b5d_5 : Rule := ⟨.publicActors, "任何组织和个人都", "爱护集体资产", false⟩
theorem rule_e89f1cef2b5d_5 (xs : List Entry) :
    review check_e89f1cef2b5d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e89f1cef2b5d_5 x :=
  witness _ _
example : tests check_e89f1cef2b5d_5 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十六条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_ca5e1d356da0_46 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_ca5e1d356da0_46 (xs : List Entry) :
    review check_ca5e1d356da0_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca5e1d356da0_46 x :=
  witness _ _
example : tests check_ca5e1d356da0_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四条（节选）　任何单位和个人都应当采取措施，减少危险废物的产生量，降低危险废物的危害性。
普遍义务
-/
def check_e7a45bffd17e_4 : Rule := ⟨.publicActors, "任何单位和个人都", "采取措施，减少危险废物的产生量，降低危险废物的危害性", false⟩
theorem rule_e7a45bffd17e_4 (xs : List Entry) :
    review check_e7a45bffd17e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7a45bffd17e_4 x :=
  witness _ _
example : tests check_e7a45bffd17e_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第六条（节选）　各级人民政府及有关部门应当采取多种形式加强可再生能源相关法律法规和知识的宣传教育，鼓励单位和个人参与可再生能源的开发利用，引导全社会的绿色能源消费，促进形成绿色低碳的生产生活方式。
各级职责
-/
def check_b70f2588d1a3_6 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "采取多种形式加强可再生能源相关法律法规和知识的宣传教育，鼓励单位和个人参与可再生能源的开发利用，引导全社会的绿色能源消费，促进形成绿色低碳的生产生活方式", false⟩
theorem rule_b70f2588d1a3_6 (xs : List Entry) :
    review check_b70f2588d1a3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b70f2588d1a3_6 x :=
  witness _ _
example : tests check_b70f2588d1a3_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第六条（节选）　各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_40a96db71e92_6 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_40a96db71e92_6 (xs : List Entry) :
    review check_40a96db71e92_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40a96db71e92_6 x :=
  witness _ _
example : tests check_40a96db71e92_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责组织实施土壤污染防治相关工作，并将土壤污染防治纳入网格化管理，加强巡查。
乡镇和街道职责
-/
def check_d51425112e1d_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责组织实施土壤污染防治相关工作，并将土壤污染防治纳入网格化管理，加强巡查", false⟩
theorem rule_d51425112e1d_4 (xs : List Entry) :
    review check_d51425112e1d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d51425112e1d_4 x :=
  witness _ _
example : tests check_d51425112e1d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十二条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_6265f046b122_12 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_6265f046b122_12 (xs : List Entry) :
    review check_6265f046b122_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6265f046b122_12 x :=
  witness _ _
example : tests check_6265f046b122_12 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当明确负责安全生产监督管理的有关工作机构及其职责，加强安全生产监管力量建设，配备监督检查人员，做好本地区安全生产监督管理工作。
乡镇和街道职责
-/
def check_714a6aeecc12_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确负责安全生产监督管理的有关工作机构及其职责，加强安全生产监管力量建设，配备监督检查人员，做好本地区安全生产监督管理工作", false⟩
theorem rule_714a6aeecc12_5 (xs : List Entry) :
    review check_714a6aeecc12_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_714a6aeecc12_5 x :=
  witness _ _
example : tests check_714a6aeecc12_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十七条（节选）　任何组织或者个人不得编印、接收、复制、运送、销售和散发非法宗教印刷品和音像制品。
普遍禁止
-/
def check_30bb351ee42a_37 : Rule := ⟨.publicActors, "任何组织或者个人", "编印、接收、复制、运送、销售和散发非法宗教印刷品和音像制品", true⟩
theorem rule_30bb351ee42a_37 (xs : List Entry) :
    review check_30bb351ee42a_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30bb351ee42a_37 x :=
  witness _ _
example : tests check_30bb351ee42a_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第六条（节选）　乡、镇人民政府和街道办事处应当按照职责配合教育行政部门做好义务教育实施工作。
乡镇和街道职责
-/
def check_92bcc0147d61_6 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "按照职责配合教育行政部门做好义务教育实施工作", false⟩
theorem rule_92bcc0147d61_6 (xs : List Entry) :
    review check_92bcc0147d61_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92bcc0147d61_6 x :=
  witness _ _
example : tests check_92bcc0147d61_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第十一条（节选）　本市各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，明确机构和人员的代表工作职责，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_c2c574d595ee_11 : Rule := ⟨.localLevels, "本市各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，明确机构和人员的代表工作职责，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_c2c574d595ee_11 (xs : List Entry) :
    review check_c2c574d595ee_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c574d595ee_11 x :=
  witness _ _
example : tests check_c2c574d595ee_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十一条（节选）　任何单位或者个人不得截留或者挪用用于农业技术推广的资金。
普遍禁止
-/
def check_d0c79d6bb059_21 : Rule := ⟨.publicActors, "任何单位或者个人", "截留或者挪用用于农业技术推广的资金", true⟩
theorem rule_d0c79d6bb059_21 (xs : List Entry) :
    review check_d0c79d6bb059_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0c79d6bb059_21 x :=
  witness _ _
example : tests check_d0c79d6bb059_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十二条（节选）　任何单位和个人不得任意扣减或者停止拨付农业技术推广机构的经费。
普遍禁止
-/
def check_d0c79d6bb059_22 : Rule := ⟨.publicActors, "任何单位和个人", "任意扣减或者停止拨付农业技术推广机构的经费", true⟩
theorem rule_d0c79d6bb059_22 (xs : List Entry) :
    review check_d0c79d6bb059_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0c79d6bb059_22 x :=
  witness _ _
example : tests check_d0c79d6bb059_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十三条（节选）　本市各级人民政府应当对扶持农民专业合作社的资金使用情况予以监督。
各级职责
-/
def check_964a54902e2e_33 : Rule := ⟨.localLevels, "本市各级人民政府", "对扶持农民专业合作社的资金使用情况予以监督", false⟩
theorem rule_964a54902e2e_33 (xs : List Entry) :
    review check_964a54902e2e_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_964a54902e2e_33 x :=
  witness _ _
example : tests check_964a54902e2e_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第十九条（节选）　居民委员会、村民委员会应当配合有关部门对本地区的居民、村民开展国防教育。
村居委员会职责
-/
def check_18b6bf551313_19 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合有关部门对本地区的居民、村民开展国防教育", false⟩
theorem rule_18b6bf551313_19 (xs : List Entry) :
    review check_18b6bf551313_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b6bf551313_19 x :=
  witness _ _
example : tests check_18b6bf551313_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第六条（节选）　乡、镇人民政府和街道办事处应当明确相关机构和人员负责妇女权益保障工作。
乡镇和街道职责
-/
def check_608c67bfe4b5_6 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "明确相关机构和人员负责妇女权益保障工作", false⟩
theorem rule_608c67bfe4b5_6 (xs : List Entry) :
    review check_608c67bfe4b5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_608c67bfe4b5_6 x :=
  witness _ _
example : tests check_608c67bfe4b5_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第八条（节选）　居民委员会、村民委员会应当在人民政府的指导下做好妇女权益保障工作。
村居委员会职责
-/
def check_608c67bfe4b5_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "在人民政府的指导下做好妇女权益保障工作", false⟩
theorem rule_608c67bfe4b5_8 (xs : List Entry) :
    review check_608c67bfe4b5_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_608c67bfe4b5_8 x :=
  witness _ _
example : tests check_608c67bfe4b5_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十六条（节选）　居民委员会、村民委员会应当协助人民政府及其有关部门开展面向妇女的法律知识教育和健康的文化娱乐活动。
村居委员会职责
-/
def check_608c67bfe4b5_16 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府及其有关部门开展面向妇女的法律知识教育和健康的文化娱乐活动", false⟩
theorem rule_608c67bfe4b5_16 (xs : List Entry) :
    review check_608c67bfe4b5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_608c67bfe4b5_16 x :=
  witness _ _
example : tests check_608c67bfe4b5_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第七条（节选）　任何单位和个人不得侵犯或者干预企业经营自主权。
普遍禁止
-/
def check_5a30ec14cc75_7 : Rule := ⟨.publicActors, "任何单位和个人", "侵犯或者干预企业经营自主权", true⟩
theorem rule_5a30ec14cc75_7 (xs : List Entry) :
    review check_5a30ec14cc75_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a30ec14cc75_7 x :=
  witness _ _
example : tests check_5a30ec14cc75_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二十三条（节选）　任何组织和个人不得压制或者阻挠。
普遍禁止
-/
def check_5a30ec14cc75_23 : Rule := ⟨.publicActors, "任何组织和个人", "压制或者阻挠", true⟩
theorem rule_5a30ec14cc75_23 (xs : List Entry) :
    review check_5a30ec14cc75_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a30ec14cc75_23 x :=
  witness _ _
example : tests check_5a30ec14cc75_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第十一条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_7a1c3c943ebe_11 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_7a1c3c943ebe_11 (xs : List Entry) :
    review check_7a1c3c943ebe_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a1c3c943ebe_11 x :=
  witness _ _
example : tests check_7a1c3c943ebe_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十一条（节选）　任何单位和个人不得拒绝归档或者据为己有。
普遍禁止
-/
def check_0a6927abf77a_11 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝归档或者据为己有", true⟩
theorem rule_0a6927abf77a_11 (xs : List Entry) :
    review check_0a6927abf77a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a6927abf77a_11 x :=
  witness _ _
example : tests check_0a6927abf77a_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第六条（节选）　居民委员会、村民委员会应当协助政府及有关部门开展残疾人权益保障和服务工作，反映残疾人的特殊需求，组织残疾人开展文化体育等有益活动。
村居委员会职责
-/
def check_d4c0b22ca88a_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府及有关部门开展残疾人权益保障和服务工作，反映残疾人的特殊需求，组织残疾人开展文化体育等有益活动", false⟩
theorem rule_d4c0b22ca88a_6 (xs : List Entry) :
    review check_d4c0b22ca88a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4c0b22ca88a_6 x :=
  witness _ _
example : tests check_d4c0b22ca88a_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十四条（节选）　各级人民政府和有关部门应当开发适合残疾人特点的公益性岗位，按照合理、就近、便利的原则安置残疾人就业。
各级职责
-/
def check_d4c0b22ca88a_34 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "开发适合残疾人特点的公益性岗位，按照合理、就近、便利的原则安置残疾人就业", false⟩
theorem rule_d4c0b22ca88a_34 (xs : List Entry) :
    review check_d4c0b22ca88a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4c0b22ca88a_34 x :=
  witness _ _
example : tests check_d4c0b22ca88a_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十三条（节选）　各级人民政府和有关部门应当有计划地在残疾人集中的企业、学校、居住区、公共服务机构进行无障碍设施改造，支持残疾人家庭进行无障碍设施改造。
各级职责
-/
def check_d4c0b22ca88a_53 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "有计划地在残疾人集中的企业、学校、居住区、公共服务机构进行无障碍设施改造，支持残疾人家庭进行无障碍设施改造", false⟩
theorem rule_d4c0b22ca88a_53 (xs : List Entry) :
    review check_d4c0b22ca88a_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4c0b22ca88a_53 x :=
  witness _ _
example : tests check_d4c0b22ca88a_53 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第四条（节选）　任何单位和个人不得干涉、压制有关保护消费者合法权益的真实报道。
普遍禁止
-/
def check_6a7f1ac0321c_4 : Rule := ⟨.publicActors, "任何单位和个人", "干涉、压制有关保护消费者合法权益的真实报道", true⟩
theorem rule_6a7f1ac0321c_4 (xs : List Entry) :
    review check_6a7f1ac0321c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a7f1ac0321c_4 x :=
  witness _ _
example : tests check_6a7f1ac0321c_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当设立或者确定应急管理机构，配备专职工作人员。
乡镇和街道职责
-/
def check_c747a087ce4a_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "设立或者确定应急管理机构，配备专职工作人员", false⟩
theorem rule_c747a087ce4a_6 (xs : List Entry) :
    review check_c747a087ce4a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c747a087ce4a_6 x :=
  witness _ _
example : tests check_c747a087ce4a_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十二条（节选）　任何单位和个人不得编造、传播有关突发事件事态发展或者应急处置工作的虚假信息。
普遍禁止
-/
def check_c747a087ce4a_52 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关突发事件事态发展或者应急处置工作的虚假信息", true⟩
theorem rule_c747a087ce4a_52 (xs : List Entry) :
    review check_c747a087ce4a_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c747a087ce4a_52 x :=
  witness _ _
example : tests check_c747a087ce4a_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十一条（节选）　各级人民政府、办学主管部门应当在设置专业（工种）、制定教学计划、选编教材、组织实施教育教学活动、使用经费、聘用教师和招生等方面，逐步扩大职业学校和职业培训机构的自主权。
各级职责
-/
def check_27499f068498_11 : Rule := ⟨.localLevels, "各级人民政府、办学主管部门", "在设置专业（工种）、制定教学计划、选编教材、组织实施教育教学活动、使用经费、聘用教师和招生等方面，逐步扩大职业学校和职业培训机构的自主权", false⟩
theorem rule_27499f068498_11 (xs : List Entry) :
    review check_27499f068498_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27499f068498_11 x :=
  witness _ _
example : tests check_27499f068498_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十六条（节选）　各级人民政府、有关部门应当扶持残疾人职业教育事业的发展。
各级职责
-/
def check_27499f068498_16 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "扶持残疾人职业教育事业的发展", false⟩
theorem rule_27499f068498_16 (xs : List Entry) :
    review check_27499f068498_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27499f068498_16 x :=
  witness _ _
example : tests check_27499f068498_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十条（节选）　任何组织和个人不得挪用、克扣职业教育的经费。
普遍禁止
-/
def check_27499f068498_20 : Rule := ⟨.publicActors, "任何组织和个人", "挪用、克扣职业教育的经费", true⟩
theorem rule_27499f068498_20 (xs : List Entry) :
    review check_27499f068498_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27499f068498_20 x :=
  witness _ _
example : tests check_27499f068498_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十八条（节选）　任何单位和个人不得干扰防汛通信和雨情、水情采集专用频率。
普遍禁止
-/
def check_48a8b1488034_28 : Rule := ⟨.publicActors, "任何单位和个人", "干扰防汛通信和雨情、水情采集专用频率", true⟩
theorem rule_48a8b1488034_28 (xs : List Entry) :
    review check_48a8b1488034_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48a8b1488034_28 x :=
  witness _ _
example : tests check_48a8b1488034_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第四十三条（节选）　各级人民政府应当支持单位和个人按照防洪规划，采取自办、联办等多种形式，建设、修建水利工程和营造护堤、护岸林。
各级职责
-/
def check_48a8b1488034_43 : Rule := ⟨.localLevels, "各级人民政府", "支持单位和个人按照防洪规划，采取自办、联办等多种形式，建设、修建水利工程和营造护堤、护岸林", false⟩
theorem rule_48a8b1488034_43 (xs : List Entry) :
    review check_48a8b1488034_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48a8b1488034_43 x :=
  witness _ _
example : tests check_48a8b1488034_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当明确专人负责防震减灾工作。
乡镇和街道职责
-/
def check_a031177a6e8e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确专人负责防震减灾工作", false⟩
theorem rule_a031177a6e8e_3 (xs : List Entry) :
    review check_a031177a6e8e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a031177a6e8e_3 x :=
  witness _ _
example : tests check_a031177a6e8e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第十四条（节选）　任何单位和个人不得阻挠、妨碍抗震加固的实施。
普遍禁止
-/
def check_a031177a6e8e_14 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠、妨碍抗震加固的实施", true⟩
theorem rule_a031177a6e8e_14 (xs : List Entry) :
    review check_a031177a6e8e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a031177a6e8e_14 x :=
  witness _ _
example : tests check_a031177a6e8e_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三条（节选）　任何组织和个人不得侵犯少数民族公民的合法权益。
普遍禁止
-/
def check_3a418b23f3a3_3 : Rule := ⟨.publicActors, "任何组织和个人", "侵犯少数民族公民的合法权益", true⟩
theorem rule_3a418b23f3a3_3 (xs : List Entry) :
    review check_3a418b23f3a3_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a418b23f3a3_3 x :=
  witness _ _
example : tests check_3a418b23f3a3_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十八条（节选）　本市各级人民政府应当重视发展少数民族教育事业，加强对少数民族教育事业的领导和支持。
各级职责
-/
def check_3a418b23f3a3_18 : Rule := ⟨.localLevels, "本市各级人民政府", "重视发展少数民族教育事业，加强对少数民族教育事业的领导和支持", false⟩
theorem rule_3a418b23f3a3_18 (xs : List Entry) :
    review check_3a418b23f3a3_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a418b23f3a3_18 x :=
  witness _ _
example : tests check_3a418b23f3a3_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当落实国家和本市有关就业援助的政策和措施，组织开展基层就业援助服务工作。
乡镇和街道职责
-/
def check_41920b4784ac_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实国家和本市有关就业援助的政策和措施，组织开展基层就业援助服务工作", false⟩
theorem rule_41920b4784ac_5 (xs : List Entry) :
    review check_41920b4784ac_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41920b4784ac_5 x :=
  witness _ _
example : tests check_41920b4784ac_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第四十条（节选）　乡镇人民政府和街道办事处应当在胡同、街巷和住宅小区等处选择适当地点组织设置公共信息栏，为发布信息者提供方便，并负责管理和保洁。
乡镇和街道职责
-/
def check_eece1816ecf7_40 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "在胡同、街巷和住宅小区等处选择适当地点组织设置公共信息栏，为发布信息者提供方便，并负责管理和保洁", false⟩
theorem rule_eece1816ecf7_40 (xs : List Entry) :
    review check_eece1816ecf7_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eece1816ecf7_40 x :=
  witness _ _
example : tests check_eece1816ecf7_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当加强对辖区内开展志愿服务活动的指导，在资金、场地等方面提供支持和帮助，协助有关部门做好与志愿服务相关的工作。
乡镇和街道职责
-/
def check_1c2eccfbe339_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对辖区内开展志愿服务活动的指导，在资金、场地等方面提供支持和帮助，协助有关部门做好与志愿服务相关的工作", false⟩
theorem rule_1c2eccfbe339_6 (xs : List Entry) :
    review check_1c2eccfbe339_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c2eccfbe339_6 x :=
  witness _ _
example : tests check_1c2eccfbe339_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十三条（节选）　任何组织和个人不得私分、挪用、截留或者侵占用于志愿服务活动的财产。
普遍禁止
-/
def check_1c2eccfbe339_33 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占用于志愿服务活动的财产", true⟩
theorem rule_1c2eccfbe339_33 (xs : List Entry) :
    review check_1c2eccfbe339_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c2eccfbe339_33 x :=
  witness _ _
example : tests check_1c2eccfbe339_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十八条（节选）　任何单位和个人不得为违反户外广告设施设置规划的户外广告设施提供设置载体。
普遍禁止
-/
def check_a7be32fafc73_18 : Rule := ⟨.publicActors, "任何单位和个人", "为违反户外广告设施设置规划的户外广告设施提供设置载体", true⟩
theorem rule_a7be32fafc73_18 (xs : List Entry) :
    review check_a7be32fafc73_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7be32fafc73_18 x :=
  witness _ _
example : tests check_a7be32fafc73_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当按照职责协助做好辖区内房屋建筑使用安全管理工作，加强对房屋建筑的日常巡查，告知并督促房屋建筑使用安全责任人落实隐患房屋治理和危险房屋解危责任。
乡镇和街道职责
-/
def check_0358d2cfdd3e_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责协助做好辖区内房屋建筑使用安全管理工作，加强对房屋建筑的日常巡查，告知并督促房屋建筑使用安全责任人落实隐患房屋治理和危险房屋解危责任", false⟩
theorem rule_0358d2cfdd3e_8 (xs : List Entry) :
    review check_0358d2cfdd3e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0358d2cfdd3e_8 x :=
  witness _ _
example : tests check_0358d2cfdd3e_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十四条（节选）　任何单位和个人不得将危险房屋用于生产经营、公益事业等活动。
普遍禁止
-/
def check_0358d2cfdd3e_34 : Rule := ⟨.publicActors, "任何单位和个人", "将危险房屋用于生产经营、公益事业等活动", true⟩
theorem rule_0358d2cfdd3e_34 (xs : List Entry) :
    review check_0358d2cfdd3e_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0358d2cfdd3e_34 x :=
  witness _ _
example : tests check_0358d2cfdd3e_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十五条（节选）　任何单位和个人不得非法干预、影响评标过程及结果。
普遍禁止
-/
def check_2acedd4bc502_25 : Rule := ⟨.publicActors, "任何单位和个人", "非法干预、影响评标过程及结果", true⟩
theorem rule_2acedd4bc502_25 (xs : List Entry) :
    review check_2acedd4bc502_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2acedd4bc502_25 x :=
  witness _ _
example : tests check_2acedd4bc502_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十七条（节选）　居民委员会、村民委员会应当积极履行基层自治职能，创新工作方法，发挥社区议事会议、业主委员会、物业管理委员会等的作用，及时了解、反映居（村）民需求，组织居（村）民参与社区治理。
村居委员会职责
-/
def check_d0b8878945dc_27 : Rule := ⟨.committees, "居民委员会、村民委员会", "积极履行基层自治职能，创新工作方法，发挥社区议事会议、业主委员会、物业管理委员会等的作用，及时了解、反映居（村）民需求，组织居（村）民参与社区治理", false⟩
theorem rule_d0b8878945dc_27 (xs : List Entry) :
    review check_d0b8878945dc_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0b8878945dc_27 x :=
  witness _ _
example : tests check_d0b8878945dc_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十五条（节选）　任何单位和个人不得非法处理他人个人信息。
普遍禁止
-/
def check_38d40b066a52_45 : Rule := ⟨.publicActors, "任何单位和个人", "非法处理他人个人信息", true⟩
theorem rule_38d40b066a52_45 (xs : List Entry) :
    review check_38d40b066a52_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38d40b066a52_45 x :=
  witness _ _
example : tests check_38d40b066a52_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当按照区精神文明建设委员会的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_f169fc7964b5_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照区精神文明建设委员会的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_f169fc7964b5_8 (xs : List Entry) :
    review check_f169fc7964b5_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f169fc7964b5_8 x :=
  witness _ _
example : tests check_f169fc7964b5_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十八条（节选）　本市各级人民政府及其有关部门、精神文明建设委员会办事机构应当深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城区、文明村镇、文明单位、文明家庭、文明校园等创建活动全过程。
各级职责
-/
def check_f169fc7964b5_38 : Rule := ⟨.localLevels, "本市各级人民政府及其有关部门、精神文明建设委员会办事机构", "深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城区、文明村镇、文明单位、文明家庭、文明校园等创建活动全过程", false⟩
theorem rule_f169fc7964b5_38 (xs : List Entry) :
    review check_f169fc7964b5_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f169fc7964b5_38 x :=
  witness _ _
example : tests check_f169fc7964b5_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作。
村居委员会职责
-/
def check_1885527c062b_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作", false⟩
theorem rule_1885527c062b_5 (xs : List Entry) :
    review check_1885527c062b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1885527c062b_5 x :=
  witness _ _
example : tests check_1885527c062b_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十六条（节选）　居民委员会、村民委员会应当对监护情况进行随访。
村居委员会职责
-/
def check_1885527c062b_46 : Rule := ⟨.committees, "居民委员会、村民委员会", "对监护情况进行随访", false⟩
theorem rule_1885527c062b_46 (xs : List Entry) :
    review check_1885527c062b_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1885527c062b_46 x :=
  witness _ _
example : tests check_1885527c062b_46 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当履行气象灾害防御职责，将气象灾害防御纳入安全社区建设和网格化管理体系，确定人员与气象主管机构和应急管理等部门共同做好气象灾害防御工作。
乡镇和街道职责
-/
def check_3672cad15814_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行气象灾害防御职责，将气象灾害防御纳入安全社区建设和网格化管理体系，确定人员与气象主管机构和应急管理等部门共同做好气象灾害防御工作", false⟩
theorem rule_3672cad15814_5 (xs : List Entry) :
    review check_3672cad15814_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3672cad15814_5 x :=
  witness _ _
example : tests check_3672cad15814_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第六条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处做好气象灾害防御知识宣传、预警信息传递、应急演练、应急联络和灾情调查等工作。
村居委员会职责
-/
def check_3672cad15814_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处做好气象灾害防御知识宣传、预警信息传递、应急演练、应急联络和灾情调查等工作", false⟩
theorem rule_3672cad15814_6 (xs : List Entry) :
    review check_3672cad15814_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3672cad15814_6 x :=
  witness _ _
example : tests check_3672cad15814_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第四条（节选）　乡、镇人民政府和街道办事处应当协助水行政部门做好本地区水土保持工作。
乡镇和街道职责
-/
def check_59c897e1fced_4 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "协助水行政部门做好本地区水土保持工作", false⟩
theorem rule_59c897e1fced_4 (xs : List Entry) :
    review check_59c897e1fced_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59c897e1fced_4 x :=
  witness _ _
example : tests check_59c897e1fced_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第十一条（节选）　本市各级人民政府应当加强水环境保护的宣传教育，普及相关科学知识，提高公民的水环境保护意识，拓宽公众参与水环境保护的渠道，并对在水环境保护方面做出显著成绩的单位和个人给予表彰和奖励。
各级职责
-/
def check_c07088b7d566_11 : Rule := ⟨.localLevels, "本市各级人民政府", "加强水环境保护的宣传教育，普及相关科学知识，提高公民的水环境保护意识，拓宽公众参与水环境保护的渠道，并对在水环境保护方面做出显著成绩的单位和个人给予表彰和奖励", false⟩
theorem rule_c07088b7d566_11 (xs : List Entry) :
    review check_c07088b7d566_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c07088b7d566_11 x :=
  witness _ _
example : tests check_c07088b7d566_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十九条（节选）　任何单位和个人不得向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物。
普遍禁止
-/
def check_c07088b7d566_39 : Rule := ⟨.publicActors, "任何单位和个人", "向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物", true⟩
theorem rule_c07088b7d566_39 (xs : List Entry) :
    review check_c07088b7d566_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c07088b7d566_39 x :=
  witness _ _
example : tests check_c07088b7d566_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十九条（节选）　本市各级人民政府应当根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体，确保饮用水安全。
各级职责
-/
def check_c07088b7d566_59 : Rule := ⟨.localLevels, "本市各级人民政府", "根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体，确保饮用水安全", false⟩
theorem rule_c07088b7d566_59 (xs : List Entry) :
    review check_c07088b7d566_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c07088b7d566_59 x :=
  witness _ _
example : tests check_c07088b7d566_59 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十八条（节选）　任何单位和个人不得破坏、侵占、毁损水库大坝、堤防、水闸、护岸、抽水站、排水渠系等防洪工程和水文、通信设施以及防汛备用的器材、物料等。
普遍禁止
-/
def check_a1d28a3cc3d7_18 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、侵占、毁损水库大坝、堤防、水闸、护岸、抽水站、排水渠系等防洪工程和水文、通信设施以及防汛备用的器材、物料等", true⟩
theorem rule_a1d28a3cc3d7_18 (xs : List Entry) :
    review check_a1d28a3cc3d7_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1d28a3cc3d7_18 x :=
  witness _ _
example : tests check_a1d28a3cc3d7_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十五条（节选）　村民委员会、居民委员会应当协助做好防汛抗洪相关准备工作。
村居委员会职责
-/
def check_a1d28a3cc3d7_25 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好防汛抗洪相关准备工作", false⟩
theorem rule_a1d28a3cc3d7_25 (xs : List Entry) :
    review check_a1d28a3cc3d7_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1d28a3cc3d7_25 x :=
  witness _ _
example : tests check_a1d28a3cc3d7_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十九条（节选）　任何单位和个人不得毁坏、非法拆除列入保护名录的水工建筑物、构筑物或者遗址。
普遍禁止
-/
def check_a1d28a3cc3d7_49 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏、非法拆除列入保护名录的水工建筑物、构筑物或者遗址", true⟩
theorem rule_a1d28a3cc3d7_49 (xs : List Entry) :
    review check_a1d28a3cc3d7_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1d28a3cc3d7_49 x :=
  witness _ _
example : tests check_a1d28a3cc3d7_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十四条（节选）　任何单位和个人不得毁坏、拆除列入保护名录中的水工建筑物、构筑物或者遗址。
普遍禁止
-/
def check_67ba9cb96090_24 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏、拆除列入保护名录中的水工建筑物、构筑物或者遗址", true⟩
theorem rule_67ba9cb96090_24 (xs : List Entry) :
    review check_67ba9cb96090_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67ba9cb96090_24 x :=
  witness _ _
example : tests check_67ba9cb96090_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十五条（节选）　村民委员会、居民委员会应当确定消防安全管理人，组织村民、居民制定防火安全公约，开展消防宣传教育，协助实施消防安全网格化管理。
村居委员会职责
-/
def check_e9ae54ac125c_15 : Rule := ⟨.committees, "村民委员会、居民委员会", "确定消防安全管理人，组织村民、居民制定防火安全公约，开展消防宣传教育，协助实施消防安全网格化管理", false⟩
theorem rule_e9ae54ac125c_15 (xs : List Entry) :
    review check_e9ae54ac125c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9ae54ac125c_15 x :=
  witness _ _
example : tests check_e9ae54ac125c_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十六条（节选）　乡镇人民政府和街道办事处应当对业主约定或者确定共用消防设施和器材维护费用的有关事项给予协调和指导。
乡镇和街道职责
-/
def check_e9ae54ac125c_26 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "对业主约定或者确定共用消防设施和器材维护费用的有关事项给予协调和指导", false⟩
theorem rule_e9ae54ac125c_26 (xs : List Entry) :
    review check_e9ae54ac125c_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9ae54ac125c_26 x :=
  witness _ _
example : tests check_e9ae54ac125c_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十六条（节选）　任何单位和个人不得擅自改变消防车通道用途或者设置妨碍消防车通行和火灾扑救的障碍物。
普遍禁止
-/
def check_e9ae54ac125c_46 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变消防车通道用途或者设置妨碍消防车通行和火灾扑救的障碍物", true⟩
theorem rule_e9ae54ac125c_46 (xs : List Entry) :
    review check_e9ae54ac125c_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9ae54ac125c_46 x :=
  witness _ _
example : tests check_e9ae54ac125c_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十四条（节选）　本市各级人民政府和负有消防工作职责的部门应当在消防日组织开展多种形式的消防安全宣传活动。
各级职责
-/
def check_e9ae54ac125c_64 : Rule := ⟨.localLevels, "本市各级人民政府和负有消防工作职责的部门", "在消防日组织开展多种形式的消防安全宣传活动", false⟩
theorem rule_e9ae54ac125c_64 (xs : List Entry) :
    review check_e9ae54ac125c_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9ae54ac125c_64 x :=
  witness _ _
example : tests check_e9ae54ac125c_64 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第八十六条（节选）　乡镇人民政府和街道办事处应当建立健全本辖区消防安全检查制度，制定并及时调整本辖区单位名录，组织开展消防安全巡查检查和专项治理，督促火灾隐患整改。
乡镇和街道职责
-/
def check_e9ae54ac125c_86 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "建立健全本辖区消防安全检查制度，制定并及时调整本辖区单位名录，组织开展消防安全巡查检查和专项治理，督促火灾隐患整改", false⟩
theorem rule_e9ae54ac125c_86 (xs : List Entry) :
    review check_e9ae54ac125c_86 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9ae54ac125c_86 x :=
  witness _ _
example : tests check_e9ae54ac125c_86 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三条（节选）　乡镇人民政府和街道办事处应当做好本辖区内湿地保护的相关工作。
乡镇和街道职责
-/
def check_89753a224609_3 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "做好本辖区内湿地保护的相关工作", false⟩
theorem rule_89753a224609_3 (xs : List Entry) :
    review check_89753a224609_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89753a224609_3 x :=
  witness _ _
example : tests check_89753a224609_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第七条（节选）　居民委员会、村民委员会应当协助人民政府以及公安机关等部门开展禁毒宣传教育，落实禁毒防范措施。
村居委员会职责
-/
def check_ea0d759128f0_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府以及公安机关等部门开展禁毒宣传教育，落实禁毒防范措施", false⟩
theorem rule_ea0d759128f0_7 (xs : List Entry) :
    review check_ea0d759128f0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea0d759128f0_7 x :=
  witness _ _
example : tests check_ea0d759128f0_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第七条（节选）　任何单位和个人不得干扰精神卫生机构及其从业人员的正常执业活动。
普遍禁止
-/
def check_20a816d10e6c_7 : Rule := ⟨.publicActors, "任何单位和个人", "干扰精神卫生机构及其从业人员的正常执业活动", true⟩
theorem rule_20a816d10e6c_7 (xs : List Entry) :
    review check_20a816d10e6c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20a816d10e6c_7 x :=
  witness _ _
example : tests check_20a816d10e6c_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第四十一条（节选）　任何单位和个人不得强迫精神疾病患者参加生产劳动。
普遍禁止
-/
def check_20a816d10e6c_41 : Rule := ⟨.publicActors, "任何单位和个人", "强迫精神疾病患者参加生产劳动", true⟩
theorem rule_20a816d10e6c_41 (xs : List Entry) :
    review check_20a816d10e6c_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20a816d10e6c_41 x :=
  witness _ _
example : tests check_20a816d10e6c_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十九条（节选）　任何单位和个人不得恶意拨打、占用急救呼叫号码和线路。
普遍禁止
-/
def check_07bdbb0617bb_19 : Rule := ⟨.publicActors, "任何单位和个人", "恶意拨打、占用急救呼叫号码和线路", true⟩
theorem rule_07bdbb0617bb_19 (xs : List Entry) :
    review check_07bdbb0617bb_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07bdbb0617bb_19 x :=
  witness _ _
example : tests check_07bdbb0617bb_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当协助文化和旅游主管部门做好辖区内非物质文化遗产保护、保存工作。
乡镇和街道职责
-/
def check_b5d83e6244aa_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助文化和旅游主管部门做好辖区内非物质文化遗产保护、保存工作", false⟩
theorem rule_b5d83e6244aa_7 (xs : List Entry) :
    review check_b5d83e6244aa_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5d83e6244aa_7 x :=
  witness _ _
example : tests check_b5d83e6244aa_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
