import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十四条（节选）　省人民政府有关部门应当支持南沙按照国家有关规定为符合条件的外籍及港澳高层次人才聘用或者雇用的外籍家政服务人员申请居留许可提供便利。
层级履行核对
-/
def check_c761efce7b55_34 : Rule :=
  ⟨"省人民政府", [.province], (some "有关部门"), false, .duty, "支持南沙按照国家有关规定为符合条件的外籍及港澳高层次人才聘用或者雇用的外籍家政服务人员申请居留许可提供便利"⟩
theorem rule_c761efce7b55_34 (e : Evidence) :
    review check_c761efce7b55_34 e = .differentLevel ↔
    (e check_c761efce7b55_34).area = .yes ∧ ∃ k, (e check_c761efce7b55_34).category = some k ∧
      k ∉ check_c761efce7b55_34.named := other_level_iff check_c761efce7b55_34 e
example : tests check_c761efce7b55_34 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第六条（节选）　市、县、区人民政府应当根据实际情况，在本级财政预算中安排中小企业发展专项资金。
层级履行核对
-/
def check_319a5831a2b3_6 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "根据实际情况，在本级财政预算中安排中小企业发展专项资金"⟩
theorem rule_319a5831a2b3_6 (e : Evidence) :
    review check_319a5831a2b3_6 e = .differentLevel ↔
    (e check_319a5831a2b3_6).area = .yes ∧ ∃ k, (e check_319a5831a2b3_6).category = some k ∧
      k ∉ check_319a5831a2b3_6.named := other_level_iff check_319a5831a2b3_6 e
example : tests check_319a5831a2b3_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三条（节选）　县级以上人民政府负责本行政区域内历史文化名城、名镇、名村的保护与监督管理工作，加强统筹协调，将相关工作纳入国民经济和社会发展规划，并根据本地实际情况安排保护资金，列入本级财政预算。
层级职责核对
-/
def check_4d2c208bd80d_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史文化名城、名镇、名村的保护与监督管理工作，加强统筹协调，将相关工作纳入国民经济和社会发展规划，并根据本地实际情况安排保护资金，列入本级财政预算"⟩
theorem rule_4d2c208bd80d_3 (e : Evidence) :
    review check_4d2c208bd80d_3 e = .differentLevel ↔
    (e check_4d2c208bd80d_3).area = .yes ∧ ∃ k, (e check_4d2c208bd80d_3).category = some k ∧
      k ∉ check_4d2c208bd80d_3.named := other_level_iff check_4d2c208bd80d_3 e
example : tests check_4d2c208bd80d_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十三条（节选）　县级人民政府应当合理布局再生资源回收站点、专门收集点，公开预约联系方式，为投放体积较大的废弃物品提供便利。
层级履行核对
-/
def check_f58a6e422c0b_23 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "合理布局再生资源回收站点、专门收集点，公开预约联系方式，为投放体积较大的废弃物品提供便利"⟩
theorem rule_f58a6e422c0b_23 (e : Evidence) :
    review check_f58a6e422c0b_23 e = .differentLevel ↔
    (e check_f58a6e422c0b_23).area = .yes ∧ ∃ k, (e check_f58a6e422c0b_23).category = some k ∧
      k ∉ check_f58a6e422c0b_23.named := other_level_iff check_f58a6e422c0b_23 e
example : tests check_f58a6e422c0b_23 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第四十五条（节选）　市、县级人民政府应当根据实际情况为本地区发展循环经济提供财政支持。
层级履行核对
-/
def check_c16cb11b4deb_45 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据实际情况为本地区发展循环经济提供财政支持"⟩
theorem rule_c16cb11b4deb_45 (e : Evidence) :
    review check_c16cb11b4deb_45 e = .differentLevel ↔
    (e check_c16cb11b4deb_45).area = .yes ∧ ∃ k, (e check_c16cb11b4deb_45).category = some k ∧
      k ∉ check_c16cb11b4deb_45.named := other_level_iff check_c16cb11b4deb_45 e
example : tests check_c16cb11b4deb_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十五条（节选）　省、市人民政府及其有关部门应当帮助民族自治地方发展小水电。
层级履行核对
-/
def check_20b9e05bf9b0_15 : Rule :=
  ⟨"省、市人民政府", [.province, .city], (some "有关部门"), true, .duty, "帮助民族自治地方发展小水电"⟩
theorem rule_20b9e05bf9b0_15 (e : Evidence) :
    review check_20b9e05bf9b0_15 e = .differentLevel ↔
    (e check_20b9e05bf9b0_15).area = .yes ∧ ∃ k, (e check_20b9e05bf9b0_15).category = some k ∧
      k ∉ check_20b9e05bf9b0_15.named := other_level_iff check_20b9e05bf9b0_15 e
example : tests check_20b9e05bf9b0_15 =
    [.fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十四条（节选）　省、市人民政府及其有关部门应当帮助民族自治地方发展文化事业，培养少数民族文艺人才，加强文化设施和公共文化服务建设，培育和发展民族文化产业，丰富人民群众的文化生活。
层级履行核对
-/
def check_20b9e05bf9b0_24 : Rule :=
  ⟨"省、市人民政府", [.province, .city], (some "有关部门"), true, .duty, "帮助民族自治地方发展文化事业，培养少数民族文艺人才，加强文化设施和公共文化服务建设，培育和发展民族文化产业，丰富人民群众的文化生活"⟩
theorem rule_20b9e05bf9b0_24 (e : Evidence) :
    review check_20b9e05bf9b0_24 e = .differentLevel ↔
    (e check_20b9e05bf9b0_24).area = .yes ∧ ∃ k, (e check_20b9e05bf9b0_24).category = some k ∧
      k ∉ check_20b9e05bf9b0_24.named := other_level_iff check_20b9e05bf9b0_24 e
example : tests check_20b9e05bf9b0_24 =
    [.fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十六条（节选）　省、市人民政府及其有关部门应当帮助民族自治地方发展少数民族传统体育事业，加强民族体育队伍和体育设施建设，培养少数民族体育人才，举办少数民族传统体育运动会，开展群众体育活动，增强人民体质。
层级履行核对
-/
def check_20b9e05bf9b0_26 : Rule :=
  ⟨"省、市人民政府", [.province, .city], (some "有关部门"), true, .duty, "帮助民族自治地方发展少数民族传统体育事业，加强民族体育队伍和体育设施建设，培养少数民族体育人才，举办少数民族传统体育运动会，开展群众体育活动，增强人民体质"⟩
theorem rule_20b9e05bf9b0_26 (e : Evidence) :
    review check_20b9e05bf9b0_26 e = .differentLevel ↔
    (e check_20b9e05bf9b0_26).area = .yes ∧ ∃ k, (e check_20b9e05bf9b0_26).category = some k ∧
      k ∉ check_20b9e05bf9b0_26.named := other_level_iff check_20b9e05bf9b0_26 e
example : tests check_20b9e05bf9b0_26 =
    [.fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十六条（节选）　县级以上人民政府应当简化市场准入行政许可办理流程，推行当场办结、一次办结、限时办结等制度；
层级履行核对
-/
def check_4dc9ee201108_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "简化市场准入行政许可办理流程，推行当场办结、一次办结、限时办结等制度"⟩
theorem rule_4dc9ee201108_16 (e : Evidence) :
    review check_4dc9ee201108_16 e = .differentLevel ↔
    (e check_4dc9ee201108_16).area = .yes ∧ ∃ k, (e check_4dc9ee201108_16).category = some k ∧
      k ∉ check_4dc9ee201108_16.named := other_level_iff check_4dc9ee201108_16 e
example : tests check_4dc9ee201108_16 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十六条（节选）　省人民政府民政部门负责制定志愿服务协议示范文本。
层级职责核对
-/
def check_2965f1952397_16 : Rule :=
  ⟨"省人民政府", [.province], (some "民政部门"), false, .assignment, "制定志愿服务协议示范文本"⟩
theorem rule_2965f1952397_16 (e : Evidence) :
    review check_2965f1952397_16 e = .differentLevel ↔
    (e check_2965f1952397_16).area = .yes ∧ ∃ k, (e check_2965f1952397_16).category = some k ∧
      k ∉ check_2965f1952397_16.named := other_level_iff check_2965f1952397_16 e
example : tests check_2965f1952397_16 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第六条（节选）　省人民政府发展改革主管部门负责拟制促进数字化发展战略、规划和重大政策，推进数字化发展重大工程和项目实施；
层级职责核对
-/
def check_d52d99da2583_6 : Rule :=
  ⟨"省人民政府", [.province], (some "发展改革主管部门"), false, .assignment, "拟制促进数字化发展战略、规划和重大政策，推进数字化发展重大工程和项目实施"⟩
theorem rule_d52d99da2583_6 (e : Evidence) :
    review check_d52d99da2583_6 e = .differentLevel ↔
    (e check_d52d99da2583_6).area = .yes ∧ ∃ k, (e check_d52d99da2583_6).category = some k ∧
      k ∉ check_d52d99da2583_6.named := other_level_iff check_d52d99da2583_6 e
example : tests check_d52d99da2583_6 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第十九条（节选）　县级以上人民政府负责本行政区域的造林绿化与生态修复，根据森林资源保护发展目标，统筹开展城乡造林绿化和山水林田湖草沙系统治理。
层级职责核对
-/
def check_3dc273cf44ae_19 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域的造林绿化与生态修复，根据森林资源保护发展目标，统筹开展城乡造林绿化和山水林田湖草沙系统治理"⟩
theorem rule_3dc273cf44ae_19 (e : Evidence) :
    review check_3dc273cf44ae_19 e = .differentLevel ↔
    (e check_3dc273cf44ae_19).area = .yes ∧ ∃ k, (e check_3dc273cf44ae_19).category = some k ∧
      k ∉ check_3dc273cf44ae_19.named := other_level_iff check_3dc273cf44ae_19 e
example : tests check_3dc273cf44ae_19 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三条（节选）　县级以上人民政府负责统一领导、组织、协调本行政区域内的水产品质量安全监督管理工作，实行水产品质量安全监督管理责任制，建立健全水产品质量安全监督管理工作机制和水产品质量安全服务体系，提高水产品质量安全水平。
层级职责核对
-/
def check_60ca16bfb4cf_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "统一领导、组织、协调本行政区域内的水产品质量安全监督管理工作，实行水产品质量安全监督管理责任制，建立健全水产品质量安全监督管理工作机制和水产品质量安全服务体系，提高水产品质量安全水平"⟩
theorem rule_60ca16bfb4cf_3 (e : Evidence) :
    review check_60ca16bfb4cf_3 e = .differentLevel ↔
    (e check_60ca16bfb4cf_3).area = .yes ∧ ∃ k, (e check_60ca16bfb4cf_3).category = some k ∧
      k ∉ check_60ca16bfb4cf_3.named := other_level_iff check_60ca16bfb4cf_3 e
example : tests check_60ca16bfb4cf_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十条（节选）　省人民政府水行政主管部门负责省主要河道的基础调查，组织编制河道管理有关规划，实施河道管理范围内工程建设方案行政许可。
层级职责核对
-/
def check_0a4d2fb00dff_10 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "省主要河道的基础调查，组织编制河道管理有关规划，实施河道管理范围内工程建设方案行政许可"⟩
theorem rule_0a4d2fb00dff_10 (e : Evidence) :
    review check_0a4d2fb00dff_10 e = .differentLevel ↔
    (e check_0a4d2fb00dff_10).area = .yes ∧ ∃ k, (e check_0a4d2fb00dff_10).category = some k ∧
      k ∉ check_0a4d2fb00dff_10.named := other_level_iff check_0a4d2fb00dff_10 e
example : tests check_0a4d2fb00dff_10 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第六条（节选）　省人民政府社会信用主管部门负责制定全省公共信用信息归集、公开、共享、查询和应用等方面的管理规范和政策措施，并加强对信用服务行业的管理和政策引导。
层级职责核对
-/
def check_f33edbcd2fa9_6 : Rule :=
  ⟨"省人民政府", [.province], (some "社会信用主管部门"), false, .assignment, "制定全省公共信用信息归集、公开、共享、查询和应用等方面的管理规范和政策措施，并加强对信用服务行业的管理和政策引导"⟩
theorem rule_f33edbcd2fa9_6 (e : Evidence) :
    review check_f33edbcd2fa9_6 e = .differentLevel ↔
    (e check_f33edbcd2fa9_6).area = .yes ∧ ∃ k, (e check_f33edbcd2fa9_6).category = some k ∧
      k ∉ check_f33edbcd2fa9_6.named := other_level_iff check_f33edbcd2fa9_6 e
example : tests check_f33edbcd2fa9_6 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第十一条（节选）　县级以上人民政府科学技术主管部门负责研究、制定科普工作规划和政策措施，组织重大科普活动，指导协调和检查督促科普工作。
层级职责核对
-/
def check_f0bfc5e30677_11 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "科学技术主管部门"), false, .assignment, "研究、制定科普工作规划和政策措施，组织重大科普活动，指导协调和检查督促科普工作"⟩
theorem rule_f0bfc5e30677_11 (e : Evidence) :
    review check_f0bfc5e30677_11 e = .differentLevel ↔
    (e check_f0bfc5e30677_11).area = .yes ∧ ∃ k, (e check_f0bfc5e30677_11).category = some k ∧
      k ∉ check_f0bfc5e30677_11.named := other_level_iff check_f0bfc5e30677_11 e
example : tests check_f0bfc5e30677_11 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第九条（节选）　市、县（区）人民政府应当根据全省突发事件应急预案，结合本地实际，制定本地突发事件应急实施预案。
层级履行核对
-/
def check_e2a7e3873933_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据全省突发事件应急预案，结合本地实际，制定本地突发事件应急实施预案"⟩
theorem rule_e2a7e3873933_9 (e : Evidence) :
    review check_e2a7e3873933_9 e = .differentLevel ↔
    (e check_e2a7e3873933_9).area = .yes ∧ ∃ k, (e check_e2a7e3873933_9).category = some k ∧
      k ∉ check_e2a7e3873933_9.named := other_level_iff check_e2a7e3873933_9 e
example : tests check_e2a7e3873933_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三条（节选）　县级以上人民政府应当承担保障本行政区域粮食安全的具体责任，提高粮食可持续生产能力，充实粮食储备，保障粮食市场稳定，维护粮食流通秩序，确保粮食质量安全。
层级履行核对
-/
def check_456221371312_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "承担保障本行政区域粮食安全的具体责任，提高粮食可持续生产能力，充实粮食储备，保障粮食市场稳定，维护粮食流通秩序，确保粮食质量安全"⟩
theorem rule_456221371312_3 (e : Evidence) :
    review check_456221371312_3 e = .differentLevel ↔
    (e check_456221371312_3).area = .yes ∧ ∃ k, (e check_456221371312_3).category = some k ∧
      k ∉ check_456221371312_3.named := other_level_iff check_456221371312_3 e
example : tests check_456221371312_3 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十五条（节选）　县级以上人民政府交通运输行政主管部门负责本行政区域内交通运输领域的节能监督管理工作，会同同级节能行政主管部门制定交通领域的节能规划。
层级职责核对
-/
def check_50409fafc431_15 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通运输行政主管部门"), false, .assignment, "本行政区域内交通运输领域的节能监督管理工作，会同同级节能行政主管部门制定交通领域的节能规划"⟩
theorem rule_50409fafc431_15 (e : Evidence) :
    review check_50409fafc431_15 e = .differentLevel ↔
    (e check_50409fafc431_15).area = .yes ∧ ∃ k, (e check_50409fafc431_15).category = some k ∧
      k ∉ check_50409fafc431_15.named := other_level_iff check_50409fafc431_15 e
example : tests check_50409fafc431_15 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十九条（节选）　县级以上人民政府应当将符合住房保障条件的城市见义勇为人员家庭优先纳入住房保障范围，优先配租、配售保障性住房或者发放住房租赁补贴；
层级履行核对
-/
def check_7bee37c14c0c_29 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "将符合住房保障条件的城市见义勇为人员家庭优先纳入住房保障范围，优先配租、配售保障性住房或者发放住房租赁补贴"⟩
theorem rule_7bee37c14c0c_29 (e : Evidence) :
    review check_7bee37c14c0c_29 e = .differentLevel ↔
    (e check_7bee37c14c0c_29).area = .yes ∧ ∃ k, (e check_7bee37c14c0c_29).category = some k ∧
      k ∉ check_7bee37c14c0c_29.named := other_level_iff check_7bee37c14c0c_29 e
example : tests check_7bee37c14c0c_29 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
