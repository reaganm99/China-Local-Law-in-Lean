import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第六条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查，其他有关部门在各自职责范围内负责有关的乡村振兴促进工作。
层级职责核对
-/
def check_5137605e8517_6 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查，其他有关部门在各自职责范围内负责有关的乡村振兴促进工作"⟩
theorem rule_5137605e8517_6 (e : Evidence) :
    review check_5137605e8517_6 e = .differentLevel ↔
    (e check_5137605e8517_6).area = .yes ∧ ∃ k, (e check_5137605e8517_6).category = some k ∧
      k ∉ check_5137605e8517_6.named := other_level_iff check_5137605e8517_6 e
example : tests check_5137605e8517_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十八条（节选）　省、设区的市人民政府应当按照国家有关规定，在保障工程建设质量和安全的前提下，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，改进审批环节，简化审批手续，提高审批效能。
层级履行核对
-/
def check_7f9882335c0b_28 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "按照国家有关规定，在保障工程建设质量和安全的前提下，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，改进审批环节，简化审批手续，提高审批效能"⟩
theorem rule_7f9882335c0b_28 (e : Evidence) :
    review check_7f9882335c0b_28 e = .differentLevel ↔
    (e check_7f9882335c0b_28).area = .yes ∧ ∃ k, (e check_7f9882335c0b_28).category = some k ∧
      k ∉ check_7f9882335c0b_28.named := other_level_iff check_7f9882335c0b_28 e
example : tests check_7f9882335c0b_28 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第五条（节选）　县级以上地方人民政府可以根据实际情况和工作需要，在台湾同胞投资集中的开发（园）区设立为台湾同胞投资者服务的机构。
层级权限核对
-/
def check_0ceedc21338d_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据实际情况和工作需要，在台湾同胞投资集中的开发（园）区设立为台湾同胞投资者服务的机构"⟩
theorem rule_0ceedc21338d_5 (e : Evidence) :
    review check_0ceedc21338d_5 e = .differentLevel ↔
    (e check_0ceedc21338d_5).area = .yes ∧ ∃ k, (e check_0ceedc21338d_5).category = some k ∧
      k ∉ check_0ceedc21338d_5.named := other_level_iff check_0ceedc21338d_5 e
example : tests check_0ceedc21338d_5 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十五条（节选）　县（市、区）人民政府应当按照国家规定，建立以县级公共图书馆为总馆，乡镇（街道）公共图书馆（室）、村（社区）图书室等为分馆或者基层服务点的总分馆制。
层级履行核对
-/
def check_4e288de2f90d_25 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "按照国家规定，建立以县级公共图书馆为总馆，乡镇（街道）公共图书馆（室）、村（社区）图书室等为分馆或者基层服务点的总分馆制"⟩
theorem rule_4e288de2f90d_25 (e : Evidence) :
    review check_4e288de2f90d_25 e = .differentLevel ↔
    (e check_4e288de2f90d_25).area = .yes ∧ ∃ k, (e check_4e288de2f90d_25).category = some k ∧
      k ∉ check_4e288de2f90d_25.named := other_level_iff check_4e288de2f90d_25 e
example : tests check_4e288de2f90d_25 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十六条（节选）　设区的市人民政府应当支持或者培育在本行政区域建立具有完整法律服务业务的综合性法律服务集聚区，通过整合优质法律服务资源，与知识产权、金融税务、信息科技等专业服务机构开展合作等方式，为企业提供全方位公共法律服务，针对合规审查、安全生产、知识产权保护等提供专项公共法律服务。
层级履行核对
-/
def check_0c30386814eb_26 : Rule :=
  ⟨"设区的市人民政府", [.dividedCity], none, false, .duty, "支持或者培育在本行政区域建立具有完整法律服务业务的综合性法律服务集聚区，通过整合优质法律服务资源，与知识产权、金融税务、信息科技等专业服务机构开展合作等方式，为企业提供全方位公共法律服务，针对合规审查、安全生产、知识产权保护等提供专项公共法律服务"⟩
theorem rule_0c30386814eb_26 (e : Evidence) :
    review check_0c30386814eb_26 e = .differentLevel ↔
    (e check_0c30386814eb_26).area = .yes ∧ ∃ k, (e check_0c30386814eb_26).category = some k ∧
      k ∉ check_0c30386814eb_26.named := other_level_iff check_0c30386814eb_26 e
example : tests check_0c30386814eb_26 =
    [.differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第六条（节选）　县级以上地方人民政府劳动行政部门负责对本行政区域内劳动合同制度的实施进行指导、协调、管理和监督检查，依法协调劳动关系，妥善处理劳动争议。
层级职责核对
-/
def check_8878110c6bcf_6 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "劳动行政部门"), false, .assignment, "对本行政区域内劳动合同制度的实施进行指导、协调、管理和监督检查，依法协调劳动关系，妥善处理劳动争议"⟩
theorem rule_8878110c6bcf_6 (e : Evidence) :
    review check_8878110c6bcf_6 e = .differentLevel ↔
    (e check_8878110c6bcf_6).area = .yes ∧ ∃ k, (e check_8878110c6bcf_6).category = some k ∧
      k ∉ check_8878110c6bcf_6.named := other_level_iff check_8878110c6bcf_6 e
example : tests check_8878110c6bcf_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第十四条（节选）　省、设区的市人民政府可以根据本行政区域土壤污染实际情况，以农用地、土壤污染防治重点行业企业事业单位用地等为重点，组织开展土壤污染状况详查。
层级权限核对
-/
def check_0a2b1f5bf235_14 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .power, "根据本行政区域土壤污染实际情况，以农用地、土壤污染防治重点行业企业事业单位用地等为重点，组织开展土壤污染状况详查"⟩
theorem rule_0a2b1f5bf235_14 (e : Evidence) :
    review check_0a2b1f5bf235_14 e = .differentLevel ↔
    (e check_0a2b1f5bf235_14).area = .yes ∧ ∃ k, (e check_0a2b1f5bf235_14).category = some k ∧
      k ∉ check_0a2b1f5bf235_14.named := other_level_iff check_0a2b1f5bf235_14 e
example : tests check_0a2b1f5bf235_14 =
    [.empowered, .differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四十九条（节选）　省、设区的市人民政府应当对下一级人民政府地下水取水总量控制、水位控制、超采治理和污染防治等目标完成情况和制度建设、措施落实等情况进行监督。
层级履行核对
-/
def check_3aa230e66e8c_49 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "对下一级人民政府地下水取水总量控制、水位控制、超采治理和污染防治等目标完成情况和制度建设、措施落实等情况进行监督"⟩
theorem rule_3aa230e66e8c_49 (e : Evidence) :
    review check_3aa230e66e8c_49 e = .differentLevel ↔
    (e check_3aa230e66e8c_49).area = .yes ∧ ∃ k, (e check_3aa230e66e8c_49).category = some k ∧
      k ∉ check_3aa230e66e8c_49.named := other_level_iff check_3aa230e66e8c_49 e
example : tests check_3aa230e66e8c_49 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第四十五条（节选）　省人民政府可以根据当地实际情况，依法决定将基层管理迫切需要而且易发现易处置、专业要求适宜的安全生产行政执法事项下放给能够有效承接的乡镇人民政府、街道办事处行使，并定期组织评估。
层级权限核对
-/
def check_003a0d56f5bc_45 : Rule :=
  ⟨"省人民政府", [.province], none, false, .power, "根据当地实际情况，依法决定将基层管理迫切需要而且易发现易处置、专业要求适宜的安全生产行政执法事项下放给能够有效承接的乡镇人民政府、街道办事处行使，并定期组织评估"⟩
theorem rule_003a0d56f5bc_45 (e : Evidence) :
    review check_003a0d56f5bc_45 e = .differentLevel ↔
    (e check_003a0d56f5bc_45).area = .yes ∧ ∃ k, (e check_003a0d56f5bc_45).category = some k ∧
      k ∉ check_003a0d56f5bc_45.named := other_level_iff check_003a0d56f5bc_45 e
example : tests check_003a0d56f5bc_45 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十三条（节选）　县级以上地方人民政府农业技术推广部门应当根据农业技术推广人员专业状况、现代农业发展和农民的农业技术需求，会同有关部门制定农业技术推广人员素质提升计划，统筹教育培训资源，通过组织专业进修、选送到院校学习等方式，分级分类分批开展农业技术推广人员培训，不断改善农业技术推广人员的知识结构，提高农业技术推广的服务能力和水平。
层级履行核对
-/
def check_ca67efd60384_33 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业技术推广部门"), false, .duty, "根据农业技术推广人员专业状况、现代农业发展和农民的农业技术需求，会同有关部门制定农业技术推广人员素质提升计划，统筹教育培训资源，通过组织专业进修、选送到院校学习等方式，分级分类分批开展农业技术推广人员培训，不断改善农业技术推广人员的知识结构，提高农业技术推广的服务能力和水平"⟩
theorem rule_ca67efd60384_33 (e : Evidence) :
    review check_ca67efd60384_33 e = .differentLevel ↔
    (e check_ca67efd60384_33).area = .yes ∧ ∃ k, (e check_ca67efd60384_33).category = some k ∧
      k ∉ check_ca67efd60384_33.named := other_level_iff check_ca67efd60384_33 e
example : tests check_ca67efd60384_33 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第十条（节选）　县级以上地方人民政府负责组织实施本区域的旅游发展规划，并对执行情况进行评估，评估结果向社会公布。
层级职责核对
-/
def check_744ed1c0d3b9_10 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "组织实施本区域的旅游发展规划，并对执行情况进行评估，评估结果向社会公布"⟩
theorem rule_744ed1c0d3b9_10 (e : Evidence) :
    review check_744ed1c0d3b9_10 e = .differentLevel ↔
    (e check_744ed1c0d3b9_10).area = .yes ∧ ∃ k, (e check_744ed1c0d3b9_10).category = some k ∧
      k ∉ check_744ed1c0d3b9_10.named := other_level_iff check_744ed1c0d3b9_10 e
example : tests check_744ed1c0d3b9_10 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第三十四条（节选）　乡镇人民政府应当向新当选的村民委员会成员颁发由省民政部门会同基层群众自治指导监督部门统一印制的当选证书。
层级履行核对
-/
def check_64d5cea611c1_34 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "向新当选的村民委员会成员颁发由省民政部门会同基层群众自治指导监督部门统一印制的当选证书"⟩
theorem rule_64d5cea611c1_34 (e : Evidence) :
    review check_64d5cea611c1_34 e = .differentLevel ↔
    (e check_64d5cea611c1_34).area = .yes ∧ ∃ k, (e check_64d5cea611c1_34).category = some k ∧
      k ∉ check_64d5cea611c1_34.named := other_level_iff check_64d5cea611c1_34 e
example : tests check_64d5cea611c1_34 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第二十六条（节选）　省人民政府应当依法确定洪泽湖禁止采砂区和禁止采砂期，并予以公告。
层级履行核对
-/
def check_5e510dac9013_26 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "依法确定洪泽湖禁止采砂区和禁止采砂期，并予以公告"⟩
theorem rule_5e510dac9013_26 (e : Evidence) :
    review check_5e510dac9013_26 e = .differentLevel ↔
    (e check_5e510dac9013_26).area = .yes ∧ ∃ k, (e check_5e510dac9013_26).category = some k ∧
      k ∉ check_5e510dac9013_26.named := other_level_iff check_5e510dac9013_26 e
example : tests check_5e510dac9013_26 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十一条（节选）　省人民政府农业农村主管部门应当依法确定洪泽湖禁止捕捞和限制捕捞的渔业资源区域、种类、期限。
层级履行核对
-/
def check_5e510dac9013_31 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .duty, "依法确定洪泽湖禁止捕捞和限制捕捞的渔业资源区域、种类、期限"⟩
theorem rule_5e510dac9013_31 (e : Evidence) :
    review check_5e510dac9013_31 e = .differentLevel ↔
    (e check_5e510dac9013_31).area = .yes ∧ ∃ k, (e check_5e510dac9013_31).category = some k ∧
      k ∉ check_5e510dac9013_31.named := other_level_iff check_5e510dac9013_31 e
example : tests check_5e510dac9013_31 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十八条（节选）　省人民政府渔业渔政主管部门负责制定全省养殖渔业船舶和海洋渔获物运销船总量控制指标。
层级职责核对
-/
def check_8b440ac3f355_28 : Rule :=
  ⟨"省人民政府", [.province], (some "渔业渔政主管部门"), false, .assignment, "制定全省养殖渔业船舶和海洋渔获物运销船总量控制指标"⟩
theorem rule_8b440ac3f355_28 (e : Evidence) :
    review check_8b440ac3f355_28 e = .differentLevel ↔
    (e check_8b440ac3f355_28).area = .yes ∧ ∃ k, (e check_8b440ac3f355_28).category = some k ∧
      k ∉ check_8b440ac3f355_28.named := other_level_iff check_8b440ac3f355_28 e
example : tests check_8b440ac3f355_28 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第二十四条（节选）　县级以上地方人民政府可以根据本地区经济社会发展水平，扩大免除基本丧葬服务费的范围。
层级权限核对
-/
def check_a0eebf2a4b94_24 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据本地区经济社会发展水平，扩大免除基本丧葬服务费的范围"⟩
theorem rule_a0eebf2a4b94_24 (e : Evidence) :
    review check_a0eebf2a4b94_24 e = .differentLevel ↔
    (e check_a0eebf2a4b94_24).area = .yes ∧ ∃ k, (e check_a0eebf2a4b94_24).category = some k ∧
      k ∉ check_a0eebf2a4b94_24.named := other_level_iff check_a0eebf2a4b94_24 e
example : tests check_a0eebf2a4b94_24 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第十七条（节选）　县级以上地方人民政府工业和信息化主管部门负责工业节能的监督管理工作，会同有关部门组织实施工业节能技术政策，加大工业结构调整优化力度，加快推动企业节能技术改造。
层级职责核对
-/
def check_aab5993d91c1_17 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "工业和信息化主管部门"), false, .assignment, "工业节能的监督管理工作，会同有关部门组织实施工业节能技术政策，加大工业结构调整优化力度，加快推动企业节能技术改造"⟩
theorem rule_aab5993d91c1_17 (e : Evidence) :
    review check_aab5993d91c1_17 e = .differentLevel ↔
    (e check_aab5993d91c1_17).area = .yes ∧ ∃ k, (e check_aab5993d91c1_17).category = some k ∧
      k ∉ check_aab5993d91c1_17.named := other_level_iff check_aab5993d91c1_17 e
example : tests check_aab5993d91c1_17 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第十九条（节选）　县级以上地方人民政府住房城乡建设主管部门负责建筑节能的监督管理工作，推进新建建筑节能、可再生能源建筑应用、既有建筑节能改造、建筑用能系统运行节能管理等工作。
层级职责核对
-/
def check_aab5993d91c1_19 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "住房城乡建设主管部门"), false, .assignment, "建筑节能的监督管理工作，推进新建建筑节能、可再生能源建筑应用、既有建筑节能改造、建筑用能系统运行节能管理等工作"⟩
theorem rule_aab5993d91c1_19 (e : Evidence) :
    review check_aab5993d91c1_19 e = .differentLevel ↔
    (e check_aab5993d91c1_19).area = .yes ∧ ∃ k, (e check_aab5993d91c1_19).category = some k ∧
      k ∉ check_aab5993d91c1_19.named := other_level_iff check_aab5993d91c1_19 e
example : tests check_aab5993d91c1_19 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第二十一条（节选）　县级以上地方人民政府交通运输主管部门负责交通运输的节能监督管理工作，加强交通运输组织管理，推进运输结构和运力调整，引导运输企业加强车船用油定额管理、提高运输组织化程度和集约化水平，组织开展重点运输企业油耗统计、监测和考核工作。
层级职责核对
-/
def check_aab5993d91c1_21 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通运输主管部门"), false, .assignment, "交通运输的节能监督管理工作，加强交通运输组织管理，推进运输结构和运力调整，引导运输企业加强车船用油定额管理、提高运输组织化程度和集约化水平，组织开展重点运输企业油耗统计、监测和考核工作"⟩
theorem rule_aab5993d91c1_21 (e : Evidence) :
    review check_aab5993d91c1_21 e = .differentLevel ↔
    (e check_aab5993d91c1_21).area = .yes ∧ ∃ k, (e check_aab5993d91c1_21).category = some k ∧
      k ∉ check_aab5993d91c1_21.named := other_level_iff check_aab5993d91c1_21 e
example : tests check_aab5993d91c1_21 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第二十二条（节选）　县级以上地方人民政府计量行政部门应当按照职责分工，依法对计量行为实施监督管理；
层级履行核对
-/
def check_cd12087beec2_22 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "计量行政部门"), false, .duty, "按照职责分工，依法对计量行为实施监督管理"⟩
theorem rule_cd12087beec2_22 (e : Evidence) :
    review check_cd12087beec2_22 e = .differentLevel ↔
    (e check_cd12087beec2_22).area = .yes ∧ ∃ k, (e check_cd12087beec2_22).category = some k ∧
      k ∉ check_cd12087beec2_22.named := other_level_iff check_cd12087beec2_22 e
example : tests check_cd12087beec2_22 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
