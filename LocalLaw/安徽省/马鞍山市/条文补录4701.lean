import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十六条（节选）　市、县（区）人民政府应当尊重农民生活习惯和方式，支持利用农民房屋、农村集体房屋和农民集体所有的土地等资源，发展符合农村特点的养老服务。
层级履行核对
-/
def check_9fdd23174186_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "尊重农民生活习惯和方式，支持利用农民房屋、农村集体房屋和农民集体所有的土地等资源，发展符合农村特点的养老服务"⟩
theorem rule_9fdd23174186_16 (e : Evidence) :
    review check_9fdd23174186_16 e = .differentLevel ↔
    (e check_9fdd23174186_16).area = .yes ∧ ∃ k, (e check_9fdd23174186_16).category = some k ∧
      k ∉ check_9fdd23174186_16.named := other_level_iff check_9fdd23174186_16 e
example : tests check_9fdd23174186_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十二条（节选）　市、县（区）人民政府应当合理布局社区食堂、老年助餐点等社区助餐服务场所，通过政府购买服务、给予服务补贴、合作共建、公益众筹等方式，支持其为有需求的老年人提供就餐、送餐服务。
层级履行核对
-/
def check_9fdd23174186_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "合理布局社区食堂、老年助餐点等社区助餐服务场所，通过政府购买服务、给予服务补贴、合作共建、公益众筹等方式，支持其为有需求的老年人提供就餐、送餐服务"⟩
theorem rule_9fdd23174186_22 (e : Evidence) :
    review check_9fdd23174186_22 e = .differentLevel ↔
    (e check_9fdd23174186_22).area = .yes ∧ ∃ k, (e check_9fdd23174186_22).category = some k ∧
      k ∉ check_9fdd23174186_22.named := other_level_iff check_9fdd23174186_22 e
example : tests check_9fdd23174186_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十三条（节选）　市、县（区）人民政府应当支持在社区养老服务设施或者其他公共服务设施开辟专区，为老年人提供康复辅助器具的演示、体验、租赁等服务。
层级履行核对
-/
def check_9fdd23174186_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持在社区养老服务设施或者其他公共服务设施开辟专区，为老年人提供康复辅助器具的演示、体验、租赁等服务"⟩
theorem rule_9fdd23174186_23 (e : Evidence) :
    review check_9fdd23174186_23 e = .differentLevel ↔
    (e check_9fdd23174186_23).area = .yes ∧ ∃ k, (e check_9fdd23174186_23).category = some k ∧
      k ∉ check_9fdd23174186_23.named := other_level_iff check_9fdd23174186_23 e
example : tests check_9fdd23174186_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十三条（节选）　市、县（区）人民政府应当落实长江三角洲地区、南京都市圈等区域异地就医结算，推动优惠政策互享和标准互认、人才培养、项目投资等区域合作，实现区域养老服务一体化发展。
层级履行核对
-/
def check_9fdd23174186_43 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "落实长江三角洲地区、南京都市圈等区域异地就医结算，推动优惠政策互享和标准互认、人才培养、项目投资等区域合作，实现区域养老服务一体化发展"⟩
theorem rule_9fdd23174186_43 (e : Evidence) :
    review check_9fdd23174186_43 e = .differentLevel ↔
    (e check_9fdd23174186_43).area = .yes ∧ ∃ k, (e check_9fdd23174186_43).category = some k ∧
      k ∉ check_9fdd23174186_43.named := other_level_iff check_9fdd23174186_43 e
example : tests check_9fdd23174186_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第七条（节选）　市、县（区）人民政府应当坚持全过程人民民主，建立城市更新公众参与机制，畅通公众表达意见渠道，保障公众在城市更新中的知情权、参与权、表达权和监督权。
层级履行核对
-/
def check_3c89a3d34a41_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持全过程人民民主，建立城市更新公众参与机制，畅通公众表达意见渠道，保障公众在城市更新中的知情权、参与权、表达权和监督权"⟩
theorem rule_3c89a3d34a41_7 (e : Evidence) :
    review check_3c89a3d34a41_7 e = .differentLevel ↔
    (e check_3c89a3d34a41_7).area = .yes ∧ ∃ k, (e check_3c89a3d34a41_7).category = some k ∧
      k ∉ check_3c89a3d34a41_7.named := other_level_iff check_3c89a3d34a41_7 e
example : tests check_3c89a3d34a41_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强与文明行为促进工作有关的基础设施的规划、建设，为文明行为促进工作提供保障。
层级履行核对
-/
def check_7a374cbff06e_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强与文明行为促进工作有关的基础设施的规划、建设，为文明行为促进工作提供保障"⟩
theorem rule_7a374cbff06e_26 (e : Evidence) :
    review check_7a374cbff06e_26 e = .differentLevel ↔
    (e check_7a374cbff06e_26).area = .yes ∧ ∃ k, (e check_7a374cbff06e_26).category = some k ∧
      k ∉ check_7a374cbff06e_26.named := other_level_iff check_7a374cbff06e_26 e
example : tests check_7a374cbff06e_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十一条（节选）　市、县人民政府应当将本级文物主管部门纳入国土利用和规划建设协调决策机制成员单位。
层级履行核对
-/
def check_ca0e308ea003_11 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "将本级文物主管部门纳入国土利用和规划建设协调决策机制成员单位"⟩
theorem rule_ca0e308ea003_11 (e : Evidence) :
    review check_ca0e308ea003_11 e = .differentLevel ↔
    (e check_ca0e308ea003_11).area = .yes ∧ ∃ k, (e check_ca0e308ea003_11).category = some k ∧
      k ∉ check_ca0e308ea003_11.named := other_level_iff check_ca0e308ea003_11 e
example : tests check_ca0e308ea003_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十五条（节选）　市、县（区）人民政府应当制定扶持政策，鼓励合理利用文物，支持建立博物馆、纪念馆，并对社会公众开放或者用作旅游观光场所。
层级履行核对
-/
def check_ca0e308ea003_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制定扶持政策，鼓励合理利用文物，支持建立博物馆、纪念馆，并对社会公众开放或者用作旅游观光场所"⟩
theorem rule_ca0e308ea003_25 (e : Evidence) :
    review check_ca0e308ea003_25 e = .differentLevel ↔
    (e check_ca0e308ea003_25).area = .yes ∧ ∃ k, (e check_ca0e308ea003_25).category = some k ∧
      k ∉ check_ca0e308ea003_25.named := other_level_iff check_ca0e308ea003_25 e
example : tests check_ca0e308ea003_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第九条（节选）　市、县（区）人民政府应当根据气象灾害防御的需要，在人口密集区、交通和通信干线、农业主产区、通江河流和气象灾害易发区等区域，设置相应的气象监测设施或者建立自动气象观测站。
层级履行核对
-/
def check_b17968234f49_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据气象灾害防御的需要，在人口密集区、交通和通信干线、农业主产区、通江河流和气象灾害易发区等区域，设置相应的气象监测设施或者建立自动气象观测站"⟩
theorem rule_b17968234f49_9 (e : Evidence) :
    review check_b17968234f49_9 e = .differentLevel ↔
    (e check_b17968234f49_9).area = .yes ∧ ∃ k, (e check_b17968234f49_9).category = some k ∧
      k ∉ check_b17968234f49_9.named := other_level_iff check_b17968234f49_9 e
example : tests check_b17968234f49_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第四条（节选）　市、县（区）人民政府负责统筹推进海绵城市建设管理工作，将海绵城市工作纳入国民经济和社会发展规划，建立综合协调机制，协调解决海绵城市有关重大问题。
层级职责核对
-/
def check_b3a2da714978_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "统筹推进海绵城市建设管理工作，将海绵城市工作纳入国民经济和社会发展规划，建立综合协调机制，协调解决海绵城市有关重大问题"⟩
theorem rule_b3a2da714978_4 (e : Evidence) :
    review check_b3a2da714978_4 e = .differentLevel ↔
    (e check_b3a2da714978_4).area = .yes ∧ ∃ k, (e check_b3a2da714978_4).category = some k ∧
      k ∉ check_b3a2da714978_4.named := other_level_iff check_b3a2da714978_4 e
example : tests check_b3a2da714978_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十一条（节选）　市、县（区）人民政府应当对在生活垃圾分类管理工作中取得显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
层级履行核对
-/
def check_4bf8addc7eae_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在生活垃圾分类管理工作中取得显著成绩的单位和个人，按照国家有关规定给予表彰和奖励"⟩
theorem rule_4bf8addc7eae_11 (e : Evidence) :
    review check_4bf8addc7eae_11 e = .differentLevel ↔
    (e check_4bf8addc7eae_11).area = .yes ∧ ∃ k, (e check_4bf8addc7eae_11).category = some k ∧
      k ∉ check_4bf8addc7eae_11.named := other_level_iff check_4bf8addc7eae_11 e
example : tests check_4bf8addc7eae_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十三条（节选）　市、县（区）人民政府应当按照生活垃圾分类要求，依据国家行业技术和规范，新建或者改建与生活垃圾分类管理相适应的生活垃圾转运站点以及处理设施。
层级履行核对
-/
def check_4bf8addc7eae_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照生活垃圾分类要求，依据国家行业技术和规范，新建或者改建与生活垃圾分类管理相适应的生活垃圾转运站点以及处理设施"⟩
theorem rule_4bf8addc7eae_23 (e : Evidence) :
    review check_4bf8addc7eae_23 e = .differentLevel ↔
    (e check_4bf8addc7eae_23).area = .yes ∧ ∃ k, (e check_4bf8addc7eae_23).category = some k ∧
      k ∉ check_4bf8addc7eae_23.named := other_level_iff check_4bf8addc7eae_23 e
example : tests check_4bf8addc7eae_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第三十条（节选）　市、县（区）人民政府应当建立和完善生活垃圾分类管理工作的综合考核制度，将生活垃圾分类管理工作纳入政府绩效考评体系，并作为文明村镇、文明单位、文明校园、文明家庭等评选条件之一。
层级履行核对
-/
def check_4bf8addc7eae_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立和完善生活垃圾分类管理工作的综合考核制度，将生活垃圾分类管理工作纳入政府绩效考评体系，并作为文明村镇、文明单位、文明校园、文明家庭等评选条件之一"⟩
theorem rule_4bf8addc7eae_30 (e : Evidence) :
    review check_4bf8addc7eae_30 e = .differentLevel ↔
    (e check_4bf8addc7eae_30).area = .yes ∧ ∃ k, (e check_4bf8addc7eae_30).category = some k ∧
      k ∉ check_4bf8addc7eae_30.named := other_level_iff check_4bf8addc7eae_30 e
example : tests check_4bf8addc7eae_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十三条（节选）　市、县（区）人民政府应当在规划布局、项目准入、资金投入、场所调配等方面制定优惠政策，鼓励公民、法人和其他组织参与非物质文化遗产保护。
层级履行核对
-/
def check_db93bfc20414_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在规划布局、项目准入、资金投入、场所调配等方面制定优惠政策，鼓励公民、法人和其他组织参与非物质文化遗产保护"⟩
theorem rule_db93bfc20414_23 (e : Evidence) :
    review check_db93bfc20414_23 e = .differentLevel ↔
    (e check_db93bfc20414_23).area = .yes ∧ ∃ k, (e check_db93bfc20414_23).category = some k ∧
      k ∉ check_db93bfc20414_23.named := other_level_iff check_db93bfc20414_23 e
example : tests check_db93bfc20414_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
