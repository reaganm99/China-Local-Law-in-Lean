import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第四条（节选）　省人民政府负责全省乡村振兴工作，将乡村振兴工作纳入国民经济和社会发展规划，建立健全城乡融合发展体制机制和政策体系，建立联席会议制度，研究解决乡村振兴工作中的重大问题，统筹推进乡村振兴战略的实施。
层级职责核对
-/
def check_e980e999d395_4 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "全省乡村振兴工作，将乡村振兴工作纳入国民经济和社会发展规划，建立健全城乡融合发展体制机制和政策体系，建立联席会议制度，研究解决乡村振兴工作中的重大问题，统筹推进乡村振兴战略的实施"⟩
theorem rule_e980e999d395_4 (e : Evidence) :
    review check_e980e999d395_4 e = .differentLevel ↔
    (e check_e980e999d395_4).area = .yes ∧ ∃ k, (e check_e980e999d395_4).category = some k ∧
      k ∉ check_e980e999d395_4.named := other_level_iff check_e980e999d395_4 e
example : tests check_e980e999d395_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第三十二条（节选）　县级以上人民政府可以通过政府购买服务，支持经营性人力资源服务机构参与或者承接公共就业、人才引进等人力资源服务领域相关活动和项目。
层级权限核对
-/
def check_e89c8cff8cf9_32 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "通过政府购买服务，支持经营性人力资源服务机构参与或者承接公共就业、人才引进等人力资源服务领域相关活动和项目"⟩
theorem rule_e89c8cff8cf9_32 (e : Evidence) :
    review check_e89c8cff8cf9_32 e = .differentLevel ↔
    (e check_e89c8cff8cf9_32).area = .yes ∧ ∃ k, (e check_e89c8cff8cf9_32).category = some k ∧
      k ∉ check_e89c8cff8cf9_32.named := other_level_iff check_e89c8cff8cf9_32 e
example : tests check_e89c8cff8cf9_32 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十一条（节选）　省人民政府价格主管部门应当按照与就近区域市场价格水平大体相当的原则，并参照经营成本，依法制定相对封闭区域内的商品和服务价格行为规范。
层级履行核对
-/
def check_6de1381e0511_11 : Rule :=
  ⟨"省人民政府", [.province], (some "价格主管部门"), false, .duty, "按照与就近区域市场价格水平大体相当的原则，并参照经营成本，依法制定相对封闭区域内的商品和服务价格行为规范"⟩
theorem rule_6de1381e0511_11 (e : Evidence) :
    review check_6de1381e0511_11 e = .differentLevel ↔
    (e check_6de1381e0511_11).area = .yes ∧ ∃ k, (e check_6de1381e0511_11).category = some k ∧
      k ∉ check_6de1381e0511_11.named := other_level_iff check_6de1381e0511_11 e
example : tests check_6de1381e0511_11 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十八条（节选）　县级以上人民政府财政部门负责国有资本经营预算草案的编制工作，履行出资人职责的机构向财政部门提出国有资本经营预算建议草案。
层级职责核对
-/
def check_1607f82761db_38 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .assignment, "国有资本经营预算草案的编制工作，履行出资人职责的机构向财政部门提出国有资本经营预算建议草案"⟩
theorem rule_1607f82761db_38 (e : Evidence) :
    review check_1607f82761db_38 e = .differentLevel ↔
    (e check_1607f82761db_38).area = .yes ∧ ∃ k, (e check_1607f82761db_38).category = some k ∧
      k ∉ check_1607f82761db_38.named := other_level_iff check_1607f82761db_38 e
example : tests check_1607f82761db_38 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十八条（节选）　省人民政府发展改革主管部门应当会同有关部门，通过省社会信用信息服务平台，加强营商环境领域信用信息归集共享和应用；
层级履行核对
-/
def check_fccf89162cd6_48 : Rule :=
  ⟨"省人民政府", [.province], (some "发展改革主管部门"), false, .duty, "会同有关部门，通过省社会信用信息服务平台，加强营商环境领域信用信息归集共享和应用"⟩
theorem rule_fccf89162cd6_48 (e : Evidence) :
    review check_fccf89162cd6_48 e = .differentLevel ↔
    (e check_fccf89162cd6_48).area = .yes ∧ ∃ k, (e check_fccf89162cd6_48).category = some k ∧
      k ∉ check_fccf89162cd6_48.named := other_level_iff check_fccf89162cd6_48 e
example : tests check_fccf89162cd6_48 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第十七条（节选）　县级以上人民政府农业农村主管部门负责茶叶质量安全的监督管理工作，指导茶叶生产经营主体全面推行茶叶标准化生产和产品质量安全可追溯制度，推进茶叶种植绿色化、管理规范化、经营集约化，提高茶叶质量。
层级职责核对
-/
def check_77bfe32ea24e_17 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "茶叶质量安全的监督管理工作，指导茶叶生产经营主体全面推行茶叶标准化生产和产品质量安全可追溯制度，推进茶叶种植绿色化、管理规范化、经营集约化，提高茶叶质量"⟩
theorem rule_77bfe32ea24e_17 (e : Evidence) :
    review check_77bfe32ea24e_17 e = .differentLevel ↔
    (e check_77bfe32ea24e_17).area = .yes ∧ ∃ k, (e check_77bfe32ea24e_17).category = some k ∧
      k ∉ check_77bfe32ea24e_17.named := other_level_iff check_77bfe32ea24e_17 e
example : tests check_77bfe32ea24e_17 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十九条（节选）　省人民政府应当在预算中安排革命老区发展专项资金并逐年增长，其幅度高于省级财政经常性收入的增长幅度。
层级履行核对
-/
def check_c07c8100ec8d_19 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "在预算中安排革命老区发展专项资金并逐年增长，其幅度高于省级财政经常性收入的增长幅度"⟩
theorem rule_c07c8100ec8d_19 (e : Evidence) :
    review check_c07c8100ec8d_19 e = .differentLevel ↔
    (e check_c07c8100ec8d_19).area = .yes ∧ ∃ k, (e check_c07c8100ec8d_19).category = some k ∧
      k ∉ check_c07c8100ec8d_19.named := other_level_iff check_c07c8100ec8d_19 e
example : tests check_c07c8100ec8d_19 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十二条（节选）　县级以上人民政府应当按照国家和省有关规定，根据所承担的职能、任务及所服务的人口规模，采取县聘乡用、派出制等形式，配备乡镇（街道）综合文化服务中心工作人员；
层级履行核对
-/
def check_944564c8d6fe_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "按照国家和省有关规定，根据所承担的职能、任务及所服务的人口规模，采取县聘乡用、派出制等形式，配备乡镇（街道）综合文化服务中心工作人员"⟩
theorem rule_944564c8d6fe_42 (e : Evidence) :
    review check_944564c8d6fe_42 e = .differentLevel ↔
    (e check_944564c8d6fe_42).area = .yes ∧ ∃ k, (e check_944564c8d6fe_42).category = some k ∧
      k ∉ check_944564c8d6fe_42.named := other_level_iff check_944564c8d6fe_42 e
example : tests check_944564c8d6fe_42 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十七条（节选）　县级以上人民政府可以根据本地区优质农产品质量安全要求，制定并推广实施本地区特定区域、特定类别的农产品禁止和限制使用的农业投入品目录。
层级权限核对
-/
def check_c543ab12af9d_17 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据本地区优质农产品质量安全要求，制定并推广实施本地区特定区域、特定类别的农产品禁止和限制使用的农业投入品目录"⟩
theorem rule_c543ab12af9d_17 (e : Evidence) :
    review check_c543ab12af9d_17 e = .differentLevel ↔
    (e check_c543ab12af9d_17).area = .yes ∧ ∃ k, (e check_c543ab12af9d_17).category = some k ∧
      k ∉ check_c543ab12af9d_17.named := other_level_iff check_c543ab12af9d_17 e
example : tests check_c543ab12af9d_17 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第十二条（节选）　省人民政府农业农村主管部门应当制定本省的强制免疫计划；
层级履行核对
-/
def check_9375f55d4569_12 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .duty, "制定本省的强制免疫计划"⟩
theorem rule_9375f55d4569_12 (e : Evidence) :
    review check_9375f55d4569_12 e = .differentLevel ↔
    (e check_9375f55d4569_12).area = .yes ∧ ∃ k, (e check_9375f55d4569_12).category = some k ∧
      k ∉ check_9375f55d4569_12.named := other_level_iff check_9375f55d4569_12 e
example : tests check_9375f55d4569_12 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第五条（节选）　县级以上人民政府负责妇女儿童工作的机构在同级妇女联合会设立的办事机构，负责日常工作。
层级职责核对
-/
def check_6a402c77fa88_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构在同级妇女联合会设立的办事机构，负责日常工作"⟩
theorem rule_6a402c77fa88_5 (e : Evidence) :
    review check_6a402c77fa88_5 e = .differentLevel ↔
    (e check_6a402c77fa88_5).area = .yes ∧ ∃ k, (e check_6a402c77fa88_5).category = some k ∧
      k ∉ check_6a402c77fa88_5.named := other_level_iff check_6a402c77fa88_5 e
example : tests check_6a402c77fa88_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五条（节选）　省人民政府司法行政部门负责本省行政区域内司法鉴定活动的监督管理，依法履行司法鉴定机构和司法鉴定人的登记、名册编制、公告等管理职责。
层级职责核对
-/
def check_8d9affa2c75a_5 : Rule :=
  ⟨"省人民政府", [.province], (some "司法行政部门"), false, .assignment, "本省行政区域内司法鉴定活动的监督管理，依法履行司法鉴定机构和司法鉴定人的登记、名册编制、公告等管理职责"⟩
theorem rule_8d9affa2c75a_5 (e : Evidence) :
    review check_8d9affa2c75a_5 e = .differentLevel ↔
    (e check_8d9affa2c75a_5).area = .yes ∧ ∃ k, (e check_8d9affa2c75a_5).category = some k ∧
      k ∉ check_8d9affa2c75a_5.named := other_level_iff check_8d9affa2c75a_5 e
example : tests check_8d9affa2c75a_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十四条（节选）　市、县级人民政府应当科学规划、建设垃圾消纳场，组织开展垃圾无害化处置和综合利用。
层级履行核对
-/
def check_5be3f7717b57_54 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学规划、建设垃圾消纳场，组织开展垃圾无害化处置和综合利用"⟩
theorem rule_5be3f7717b57_54 (e : Evidence) :
    review check_5be3f7717b57_54 e = .differentLevel ↔
    (e check_5be3f7717b57_54).area = .yes ∧ ∃ k, (e check_5be3f7717b57_54).category = some k ∧
      k ∉ check_5be3f7717b57_54.named := other_level_iff check_5be3f7717b57_54 e
example : tests check_5be3f7717b57_54 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十五条（节选）　县级以上人民政府可以根据扬尘污染防治的需要，依法划定禁止从事矿产勘探、开采和加工的区域，并向社会公布。
层级权限核对
-/
def check_5be3f7717b57_55 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据扬尘污染防治的需要，依法划定禁止从事矿产勘探、开采和加工的区域，并向社会公布"⟩
theorem rule_5be3f7717b57_55 (e : Evidence) :
    review check_5be3f7717b57_55 e = .differentLevel ↔
    (e check_5be3f7717b57_55).area = .yes ∧ ∃ k, (e check_5be3f7717b57_55).category = some k ∧
      k ∉ check_5be3f7717b57_55.named := other_level_iff check_5be3f7717b57_55 e
example : tests check_5be3f7717b57_55 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第四十七条（节选）　县级以上人民政府有关部门应当完善供水、供电、供气、供热等相关基础设施建设，加强对基础公共服务的市场监管，优化市场供给，禁止转供环节违反规定的加价行为，降低中小企业用能成本。
层级履行核对
-/
def check_d76a19df33c5_47 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), false, .duty, "完善供水、供电、供气、供热等相关基础设施建设，加强对基础公共服务的市场监管，优化市场供给，禁止转供环节违反规定的加价行为，降低中小企业用能成本"⟩
theorem rule_d76a19df33c5_47 (e : Evidence) :
    review check_d76a19df33c5_47 e = .differentLevel ↔
    (e check_d76a19df33c5_47).area = .yes ∧ ∃ k, (e check_d76a19df33c5_47).category = some k ∧
      k ∉ check_d76a19df33c5_47.named := other_level_iff check_d76a19df33c5_47 e
example : tests check_d76a19df33c5_47 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第六条（节选）　县级以上人民政府残疾人工作委员会负责组织、协调、指导、督促有关部门和单位做好残疾人工作，研究解决残疾人工作中的重大问题，监督检查有关法律、法规、规章和政策的实施。
层级职责核对
-/
def check_b335d74bc9ca_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "残疾人工作委员会"), false, .assignment, "组织、协调、指导、督促有关部门和单位做好残疾人工作，研究解决残疾人工作中的重大问题，监督检查有关法律、法规、规章和政策的实施"⟩
theorem rule_b335d74bc9ca_6 (e : Evidence) :
    review check_b335d74bc9ca_6 e = .differentLevel ↔
    (e check_b335d74bc9ca_6).area = .yes ∧ ∃ k, (e check_b335d74bc9ca_6).category = some k ∧
      k ∉ check_b335d74bc9ca_6.named := other_level_iff check_b335d74bc9ca_6 e
example : tests check_b335d74bc9ca_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十四条（节选）　县级以上人民政府水行政主管部门负责本行政区域内的节约用水的工作，编制节约用水规划，制定有关标准和措施，并监督实施。
层级职责核对
-/
def check_516d8b90dda1_34 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内的节约用水的工作，编制节约用水规划，制定有关标准和措施，并监督实施"⟩
theorem rule_516d8b90dda1_34 (e : Evidence) :
    review check_516d8b90dda1_34 e = .differentLevel ↔
    (e check_516d8b90dda1_34).area = .yes ∧ ∃ k, (e check_516d8b90dda1_34).category = some k ∧
      k ∉ check_516d8b90dda1_34.named := other_level_iff check_516d8b90dda1_34 e
example : tests check_516d8b90dda1_34 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第二十三条（节选）　省人民政府数据主管部门应当建立常态化公共数据回流机制，为各地或者相关单位履行法定职责、提供公共服务、开展数据应用等提供支撑。
层级履行核对
-/
def check_20f8718c0a5b_23 : Rule :=
  ⟨"省人民政府", [.province], (some "数据主管部门"), false, .duty, "建立常态化公共数据回流机制，为各地或者相关单位履行法定职责、提供公共服务、开展数据应用等提供支撑"⟩
theorem rule_20f8718c0a5b_23 (e : Evidence) :
    review check_20f8718c0a5b_23 e = .differentLevel ↔
    (e check_20f8718c0a5b_23).area = .yes ∧ ∃ k, (e check_20f8718c0a5b_23).category = some k ∧
      k ∉ check_20f8718c0a5b_23.named := other_level_iff check_20f8718c0a5b_23 e
example : tests check_20f8718c0a5b_23 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十一条（节选）　省人民政府应当根据水环境保护需要，制定禁止新建、改建、扩建的严重污染水环境的生产项目名录，并公布实施。
层级履行核对
-/
def check_11584eabb1f8_21 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "根据水环境保护需要，制定禁止新建、改建、扩建的严重污染水环境的生产项目名录，并公布实施"⟩
theorem rule_11584eabb1f8_21 (e : Evidence) :
    review check_11584eabb1f8_21 e = .differentLevel ↔
    (e check_11584eabb1f8_21).area = .yes ∧ ∃ k, (e check_11584eabb1f8_21).category = some k ∧
      k ∉ check_11584eabb1f8_21.named := other_level_iff check_11584eabb1f8_21 e
example : tests check_11584eabb1f8_21 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五十六条（节选）　省人民政府生态环境主管部门可以对重大水污染事故和实行排污许可管理的企业事业单位和其他生产经营者实行挂牌督办，派驻专员监督执行。
层级权限核对
-/
def check_11584eabb1f8_56 : Rule :=
  ⟨"省人民政府", [.province], (some "生态环境主管部门"), false, .power, "对重大水污染事故和实行排污许可管理的企业事业单位和其他生产经营者实行挂牌督办，派驻专员监督执行"⟩
theorem rule_11584eabb1f8_56 (e : Evidence) :
    review check_11584eabb1f8_56 e = .differentLevel ↔
    (e check_11584eabb1f8_56).area = .yes ∧ ∃ k, (e check_11584eabb1f8_56).category = some k ∧
      k ∉ check_11584eabb1f8_56.named := other_level_iff check_11584eabb1f8_56 e
example : tests check_11584eabb1f8_56 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十一条（节选）　县级以上人民政府应当在丹江口水库及其水源保护区范围内划定禁止或者限制采伐、开垦、种植、养殖的区域；
层级履行核对
-/
def check_c678db679fa1_41 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "在丹江口水库及其水源保护区范围内划定禁止或者限制采伐、开垦、种植、养殖的区域"⟩
theorem rule_c678db679fa1_41 (e : Evidence) :
    review check_c678db679fa1_41 e = .differentLevel ↔
    (e check_c678db679fa1_41).area = .yes ∧ ∃ k, (e check_c678db679fa1_41).category = some k ∧
      k ∉ check_c678db679fa1_41.named := other_level_iff check_c678db679fa1_41 e
example : tests check_c678db679fa1_41 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第三条（节选）　县级以上人民政府应当将法律援助作为社会建设的重要内容，纳入国民经济和社会发展规划，建立健全覆盖城乡的法律援助服务体系，加强法律援助队伍建设；
层级履行核对
-/
def check_09bf010a5a0e_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "将法律援助作为社会建设的重要内容，纳入国民经济和社会发展规划，建立健全覆盖城乡的法律援助服务体系，加强法律援助队伍建设"⟩
theorem rule_09bf010a5a0e_3 (e : Evidence) :
    review check_09bf010a5a0e_3 e = .differentLevel ↔
    (e check_09bf010a5a0e_3).area = .yes ∧ ∃ k, (e check_09bf010a5a0e_3).category = some k ∧
      k ∉ check_09bf010a5a0e_3.named := other_level_iff check_09bf010a5a0e_3 e
example : tests check_09bf010a5a0e_3 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第十八条（节选）　县级以上人民政府价格主管部门应当对价格认定结论进行内部审核；
层级履行核对
-/
def check_b5ad06b48b6d_18 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "价格主管部门"), false, .duty, "对价格认定结论进行内部审核"⟩
theorem rule_b5ad06b48b6d_18 (e : Evidence) :
    review check_b5ad06b48b6d_18 e = .differentLevel ↔
    (e check_b5ad06b48b6d_18).area = .yes ∧ ∃ k, (e check_b5ad06b48b6d_18).category = some k ∧
      k ∉ check_b5ad06b48b6d_18.named := other_level_iff check_b5ad06b48b6d_18 e
example : tests check_b5ad06b48b6d_18 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第四十二条（节选）　县级以上人民政府可以采取贷款贴息、保险补贴等措施，引导和鼓励各类金融机构增加对畜牧业的金融支持，鼓励社会资本投资畜牧业，建立畜牧业多元化融资渠道，鼓励畜禽养殖者参加政策性保险和商业保险，降低养殖业风险。
层级权限核对
-/
def check_84aaa05e14de_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "采取贷款贴息、保险补贴等措施，引导和鼓励各类金融机构增加对畜牧业的金融支持，鼓励社会资本投资畜牧业，建立畜牧业多元化融资渠道，鼓励畜禽养殖者参加政策性保险和商业保险，降低养殖业风险"⟩
theorem rule_84aaa05e14de_42 (e : Evidence) :
    review check_84aaa05e14de_42 e = .differentLevel ↔
    (e check_84aaa05e14de_42).area = .yes ∧ ∃ k, (e check_84aaa05e14de_42).category = some k ∧
      k ∉ check_84aaa05e14de_42.named := other_level_iff check_84aaa05e14de_42 e
example : tests check_84aaa05e14de_42 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第二十条（节选）　省人民政府发展改革部门应当加强与有关部门合作，推动设立社会信用信息综合服务窗口，为社会提供查询服务。
层级履行核对
-/
def check_6b9207781be9_20 : Rule :=
  ⟨"省人民政府", [.province], (some "发展改革部门"), false, .duty, "加强与有关部门合作，推动设立社会信用信息综合服务窗口，为社会提供查询服务"⟩
theorem rule_6b9207781be9_20 (e : Evidence) :
    review check_6b9207781be9_20 e = .differentLevel ↔
    (e check_6b9207781be9_20).area = .yes ∧ ∃ k, (e check_6b9207781be9_20).category = some k ∧
      k ∉ check_6b9207781be9_20.named := other_level_iff check_6b9207781be9_20 e
example : tests check_6b9207781be9_20 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第四条（节选）　省人民政府科学技术主管部门负责全省科学技术进步工作的统筹管理、组织协调、服务保障和监督实施，制定并组织实施科学技术专项计划，会同有关部门实施科技创新综合考评。
层级职责核对
-/
def check_b5e8166d7f08_4 : Rule :=
  ⟨"省人民政府", [.province], (some "科学技术主管部门"), false, .assignment, "全省科学技术进步工作的统筹管理、组织协调、服务保障和监督实施，制定并组织实施科学技术专项计划，会同有关部门实施科技创新综合考评"⟩
theorem rule_b5e8166d7f08_4 (e : Evidence) :
    review check_b5e8166d7f08_4 e = .differentLevel ↔
    (e check_b5e8166d7f08_4).area = .yes ∧ ∃ k, (e check_b5e8166d7f08_4).category = some k ∧
      k ∉ check_b5e8166d7f08_4.named := other_level_iff check_b5e8166d7f08_4 e
example : tests check_b5e8166d7f08_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第六条（节选）　县级以上人民政府财政部门负责履行行政事业性国有资产综合监督管理职责，制定本级行政事业性国有资产管理制度并组织实施和监督检查，编制行政事业性国有资产管理情况报告。
层级职责核对
-/
def check_c95021a4b8fc_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .assignment, "履行行政事业性国有资产综合监督管理职责，制定本级行政事业性国有资产管理制度并组织实施和监督检查，编制行政事业性国有资产管理情况报告"⟩
theorem rule_c95021a4b8fc_6 (e : Evidence) :
    review check_c95021a4b8fc_6 e = .differentLevel ↔
    (e check_c95021a4b8fc_6).area = .yes ∧ ∃ k, (e check_c95021a4b8fc_6).category = some k ∧
      k ∉ check_c95021a4b8fc_6.named := other_level_iff check_c95021a4b8fc_6 e
example : tests check_c95021a4b8fc_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十八条（节选）　县级以上人民政府应当有计划地对所属工作部门和下级人民政府的执法情况进行检查；
层级履行核对
-/
def check_5c25e84629db_38 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "有计划地对所属工作部门和下级人民政府的执法情况进行检查"⟩
theorem rule_5c25e84629db_38 (e : Evidence) :
    review check_5c25e84629db_38 e = .differentLevel ↔
    (e check_5c25e84629db_38).area = .yes ∧ ∃ k, (e check_5c25e84629db_38).category = some k ∧
      k ∉ check_5c25e84629db_38.named := other_level_iff check_5c25e84629db_38 e
example : tests check_5c25e84629db_38 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十四条（节选）　县级以上人民政府应当采取限量开采、提高利用率等措施，保护与非物质文化遗产项目密切相关的动物、植物和珍稀矿产等天然原材料，严禁非法获取或者盗卖。
层级履行核对
-/
def check_2bdfbe7f95fd_44 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "采取限量开采、提高利用率等措施，保护与非物质文化遗产项目密切相关的动物、植物和珍稀矿产等天然原材料，严禁非法获取或者盗卖"⟩
theorem rule_2bdfbe7f95fd_44 (e : Evidence) :
    review check_2bdfbe7f95fd_44 e = .differentLevel ↔
    (e check_2bdfbe7f95fd_44).area = .yes ∧ ∃ k, (e check_2bdfbe7f95fd_44).category = some k ∧
      k ∉ check_2bdfbe7f95fd_44.named := other_level_iff check_2bdfbe7f95fd_44 e
example : tests check_2bdfbe7f95fd_44 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第四条（节选）　省人民政府负责神农架国家公园的组织领导工作，将神农架国家公园的发展纳入国民经济和社会发展规划，建立健全神农架国家公园管理体制，完善生态保护绩效考核制度和生态保护补偿机制，将神农架国家公园生态管护、生态修复、生态建设等保护和管理经费列入财政预算。
层级职责核对
-/
def check_c51764d30e3d_4 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "神农架国家公园的组织领导工作，将神农架国家公园的发展纳入国民经济和社会发展规划，建立健全神农架国家公园管理体制，完善生态保护绩效考核制度和生态保护补偿机制，将神农架国家公园生态管护、生态修复、生态建设等保护和管理经费列入财政预算"⟩
theorem rule_c51764d30e3d_4 (e : Evidence) :
    review check_c51764d30e3d_4 e = .differentLevel ↔
    (e check_c51764d30e3d_4).area = .yes ∧ ∃ k, (e check_c51764d30e3d_4).category = some k ∧
      k ∉ check_c51764d30e3d_4.named := other_level_iff check_c51764d30e3d_4 e
example : tests check_c51764d30e3d_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
