import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第九条（节选）　市、县（区）人民政府应当依托资源禀赋、产业基础和区位优势，培育壮大对外贸易优势产业、链主企业，因地制宜推进生产加工聚集区建设，推动对外贸易与产业发展协同联动。
层级履行核对
-/
def check_83876447cc30_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托资源禀赋、产业基础和区位优势，培育壮大对外贸易优势产业、链主企业，因地制宜推进生产加工聚集区建设，推动对外贸易与产业发展协同联动"⟩
theorem rule_83876447cc30_9 (e : Evidence) :
    review check_83876447cc30_9 e = .differentLevel ↔
    (e check_83876447cc30_9).area = .yes ∧ ∃ k, (e check_83876447cc30_9).category = some k ∧
      k ∉ check_83876447cc30_9.named := other_level_iff check_83876447cc30_9 e
example : tests check_83876447cc30_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十三条（节选）　市、县（区）人民政府应当培育和引进对外贸易综合服务主体，在产品采购、货源组织、集拼出货等方面，为市场主体开展对外贸易提供便利。
层级履行核对
-/
def check_83876447cc30_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "培育和引进对外贸易综合服务主体，在产品采购、货源组织、集拼出货等方面，为市场主体开展对外贸易提供便利"⟩
theorem rule_83876447cc30_13 (e : Evidence) :
    review check_83876447cc30_13 e = .differentLevel ↔
    (e check_83876447cc30_13).area = .yes ∧ ∃ k, (e check_83876447cc30_13).category = some k ∧
      k ∉ check_83876447cc30_13.named := other_level_iff check_83876447cc30_13 e
example : tests check_83876447cc30_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十七条（节选）　市、县（区）人民政府商务部门应当会同有关部门和单位，举办市场开拓、合规经营管理、权益维护等方面的培训交流活动，提升市场主体开展对外贸易的能力。
层级履行核对
-/
def check_83876447cc30_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "商务部门"), false, .duty, "会同有关部门和单位，举办市场开拓、合规经营管理、权益维护等方面的培训交流活动，提升市场主体开展对外贸易的能力"⟩
theorem rule_83876447cc30_17 (e : Evidence) :
    review check_83876447cc30_17 e = .differentLevel ↔
    (e check_83876447cc30_17).area = .yes ∧ ∃ k, (e check_83876447cc30_17).category = some k ∧
      k ∉ check_83876447cc30_17.named := other_level_iff check_83876447cc30_17 e
example : tests check_83876447cc30_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十九条（节选）　市、县（区）人民政府应当支持市场主体创新对外合作方式，精准选择海外目标市场开展对外贸易。
层级履行核对
-/
def check_83876447cc30_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持市场主体创新对外合作方式，精准选择海外目标市场开展对外贸易"⟩
theorem rule_83876447cc30_19 (e : Evidence) :
    review check_83876447cc30_19 e = .differentLevel ↔
    (e check_83876447cc30_19).area = .yes ∧ ∃ k, (e check_83876447cc30_19).category = some k ∧
      k ∉ check_83876447cc30_19.named := other_level_iff check_83876447cc30_19 e
example : tests check_83876447cc30_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十七条（节选）　市、县人民政府交通运输部门应当会同有关部门和单位，推进与青岛港、日照港等沿海港口的合作，优化通关协同模式，提升海铁联运效能。
层级履行核对
-/
def check_83876447cc30_27 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "交通运输部门"), false, .duty, "会同有关部门和单位，推进与青岛港、日照港等沿海港口的合作，优化通关协同模式，提升海铁联运效能"⟩
theorem rule_83876447cc30_27 (e : Evidence) :
    review check_83876447cc30_27 e = .differentLevel ↔
    (e check_83876447cc30_27).area = .yes ∧ ∃ k, (e check_83876447cc30_27).category = some k ∧
      k ∉ check_83876447cc30_27.named := other_level_iff check_83876447cc30_27 e
example : tests check_83876447cc30_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十九条（节选）　市、县人民政府交通运输部门应当会同有关部门和单位，完善公路、铁路、水运、航空一体化多式联运体系，降低社会物流成本，提升物流承载能力。
层级履行核对
-/
def check_83876447cc30_29 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "交通运输部门"), false, .duty, "会同有关部门和单位，完善公路、铁路、水运、航空一体化多式联运体系，降低社会物流成本，提升物流承载能力"⟩
theorem rule_83876447cc30_29 (e : Evidence) :
    review check_83876447cc30_29 e = .differentLevel ↔
    (e check_83876447cc30_29).area = .yes ∧ ∃ k, (e check_83876447cc30_29).category = some k ∧
      k ∉ check_83876447cc30_29.named := other_level_iff check_83876447cc30_29 e
example : tests check_83876447cc30_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十七条（节选）　市、县（区）人民政府有关部门应当优化外籍人员服务保障工作，按照有关规定在身份认证、社会保障、金融服务等方面，为外籍人员提供便利。
层级履行核对
-/
def check_83876447cc30_37 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "优化外籍人员服务保障工作，按照有关规定在身份认证、社会保障、金融服务等方面，为外籍人员提供便利"⟩
theorem rule_83876447cc30_37 (e : Evidence) :
    review check_83876447cc30_37 e = .differentLevel ↔
    (e check_83876447cc30_37).area = .yes ∧ ∃ k, (e check_83876447cc30_37).category = some k ∧
      k ∉ check_83876447cc30_37.named := other_level_iff check_83876447cc30_37 e
example : tests check_83876447cc30_37 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十五条（节选）　市、县（区）人民政府有关部门应当优化办事流程，提升政务服务效能，依法高效办理有关诉求；
层级履行核对
-/
def check_40881c0ebe39_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "优化办事流程，提升政务服务效能，依法高效办理有关诉求"⟩
theorem rule_40881c0ebe39_25 (e : Evidence) :
    review check_40881c0ebe39_25 e = .differentLevel ↔
    (e check_40881c0ebe39_25).area = .yes ∧ ∃ k, (e check_40881c0ebe39_25).category = some k ∧
      k ∉ check_40881c0ebe39_25.named := other_level_iff check_40881c0ebe39_25 e
example : tests check_40881c0ebe39_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十六条（节选）　市、县（区）人民政府应当聚焦诉求反映集中的高频次、共性问题，开展重点领域和区域治理，推动社会主动治理。
层级履行核对
-/
def check_40881c0ebe39_36 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "聚焦诉求反映集中的高频次、共性问题，开展重点领域和区域治理，推动社会主动治理"⟩
theorem rule_40881c0ebe39_36 (e : Evidence) :
    review check_40881c0ebe39_36 e = .differentLevel ↔
    (e check_40881c0ebe39_36).area = .yes ∧ ∃ k, (e check_40881c0ebe39_36).category = some k ∧
      k ∉ check_40881c0ebe39_36.named := other_level_iff check_40881c0ebe39_36 e
example : tests check_40881c0ebe39_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十五条（节选）　市、县（区）人民政府有关部门应当按照各自职责，通过统计调查、投诉处理、资质核查、信用监管等方式，加强对第三方服务机构及其从业人员的监管。
层级履行核对
-/
def check_4042fff46363_45 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "按照各自职责，通过统计调查、投诉处理、资质核查、信用监管等方式，加强对第三方服务机构及其从业人员的监管"⟩
theorem rule_4042fff46363_45 (e : Evidence) :
    review check_4042fff46363_45 e = .differentLevel ↔
    (e check_4042fff46363_45).area = .yes ∧ ∃ k, (e check_4042fff46363_45).category = some k ∧
      k ∉ check_4042fff46363_45.named := other_level_iff check_4042fff46363_45 e
example : tests check_4042fff46363_45 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十六条（节选）　市、县（区）人民政府及其有关部门应当根据优化营商环境需要，在研究改革方案或者改革措施时，同步考虑改革涉及的立法问题，及时提出制定或者修改、废止、解释有关地方性法规、规章、行政规范性文件的建议。
层级履行核对
-/
def check_4042fff46363_46 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "根据优化营商环境需要，在研究改革方案或者改革措施时，同步考虑改革涉及的立法问题，及时提出制定或者修改、废止、解释有关地方性法规、规章、行政规范性文件的建议"⟩
theorem rule_4042fff46363_46 (e : Evidence) :
    review check_4042fff46363_46 e = .differentLevel ↔
    (e check_4042fff46363_46).area = .yes ∧ ∃ k, (e check_4042fff46363_46).category = some k ∧
      k ∉ check_4042fff46363_46.named := other_level_iff check_4042fff46363_46 e
example : tests check_4042fff46363_46 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第六十八条（节选）　市、县（区）人民政府及其有关部门应当科学布局城乡交通基础设施，建设市域快速路网，构建综合立体大交通，优化城市交通出行结构，实现多种交通方式互联互通。
层级履行核对
-/
def check_4042fff46363_68 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "科学布局城乡交通基础设施，建设市域快速路网，构建综合立体大交通，优化城市交通出行结构，实现多种交通方式互联互通"⟩
theorem rule_4042fff46363_68 (e : Evidence) :
    review check_4042fff46363_68 e = .differentLevel ↔
    (e check_4042fff46363_68).area = .yes ∧ ∃ k, (e check_4042fff46363_68).category = some k ∧
      k ∉ check_4042fff46363_68.named := other_level_iff check_4042fff46363_68 e
example : tests check_4042fff46363_68 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当坚持绿色发展理念，保护农村生态环境，改善农村人居环境，强化农村公共安全，创造健康宜居的乡村环境。
层级履行核对
-/
def check_a2182ab675fe_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "坚持绿色发展理念，保护农村生态环境，改善农村人居环境，强化农村公共安全，创造健康宜居的乡村环境"⟩
theorem rule_a2182ab675fe_10 (e : Evidence) :
    review check_a2182ab675fe_10 e = .differentLevel ↔
    (e check_a2182ab675fe_10).area = .yes ∧ ∃ k, (e check_a2182ab675fe_10).category = some k ∧
      k ∉ check_a2182ab675fe_10.named := other_level_iff check_a2182ab675fe_10 e
example : tests check_a2182ab675fe_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十一条（节选）　市、县（区）人民政府应当实施大气污染防治目标责任制，根据国家、省大气环境质量标准和要求，结合本行政区域现状，确定本行政区域大气环境质量改善目标，明确大气环境质量改善的重点任务并组织实施。
层级履行核对
-/
def check_e9af02c37e22_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "实施大气污染防治目标责任制，根据国家、省大气环境质量标准和要求，结合本行政区域现状，确定本行政区域大气环境质量改善目标，明确大气环境质量改善的重点任务并组织实施"⟩
theorem rule_e9af02c37e22_11 (e : Evidence) :
    review check_e9af02c37e22_11 e = .differentLevel ↔
    (e check_e9af02c37e22_11).area = .yes ∧ ∃ k, (e check_e9af02c37e22_11).category = some k ∧
      k ∉ check_e9af02c37e22_11.named := other_level_iff check_e9af02c37e22_11 e
example : tests check_e9af02c37e22_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第二十条（节选）　市、县（区）人民政府应当采取措施，推动城市建成区及其周边的钢铁、焦化、建筑陶瓷等重污染企业，逐步搬迁改造或者转型退出。
层级履行核对
-/
def check_e9af02c37e22_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "采取措施，推动城市建成区及其周边的钢铁、焦化、建筑陶瓷等重污染企业，逐步搬迁改造或者转型退出"⟩
theorem rule_e9af02c37e22_20 (e : Evidence) :
    review check_e9af02c37e22_20 e = .differentLevel ↔
    (e check_e9af02c37e22_20).area = .yes ∧ ∃ k, (e check_e9af02c37e22_20).category = some k ∧
      k ∉ check_e9af02c37e22_20.named := other_level_iff check_e9af02c37e22_20 e
example : tests check_e9af02c37e22_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第二十七条（节选）　市、县（区）人民政府应当推广清洁能源，因地制宜推进太阳能、风能等新能源利用与常规能源体系相融合，逐步提高天然气在一次能源消费结构中的比重。
层级履行核对
-/
def check_e9af02c37e22_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推广清洁能源，因地制宜推进太阳能、风能等新能源利用与常规能源体系相融合，逐步提高天然气在一次能源消费结构中的比重"⟩
theorem rule_e9af02c37e22_27 (e : Evidence) :
    review check_e9af02c37e22_27 e = .differentLevel ↔
    (e check_e9af02c37e22_27).area = .yes ∧ ∃ k, (e check_e9af02c37e22_27).category = some k ∧
      k ∉ check_e9af02c37e22_27.named := other_level_iff check_e9af02c37e22_27 e
example : tests check_e9af02c37e22_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当完善海绵城市建设产业扶持政策，鼓励支持产业研究和技术创新，推广运用先进适用的新技术、新材料、新产品，加强专业人才队伍建设，为海绵城市建设管理提供支持和保障。
层级履行核对
-/
def check_8e079a8d6a6a_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "完善海绵城市建设产业扶持政策，鼓励支持产业研究和技术创新，推广运用先进适用的新技术、新材料、新产品，加强专业人才队伍建设，为海绵城市建设管理提供支持和保障"⟩
theorem rule_8e079a8d6a6a_8 (e : Evidence) :
    review check_8e079a8d6a6a_8 e = .differentLevel ↔
    (e check_8e079a8d6a6a_8).area = .yes ∧ ∃ k, (e check_8e079a8d6a6a_8).category = some k ∧
      k ∉ check_8e079a8d6a6a_8.named := other_level_iff check_8e079a8d6a6a_8 e
example : tests check_8e079a8d6a6a_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十七条（节选）　市、县（区）人民政府应当根据红色文化物质资源保护单位的历史和现状，合理划定保护范围和建设控制地带，确定保护内容和保护措施。
层级履行核对
-/
def check_8f262eb76525_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据红色文化物质资源保护单位的历史和现状，合理划定保护范围和建设控制地带，确定保护内容和保护措施"⟩
theorem rule_8f262eb76525_17 (e : Evidence) :
    review check_8f262eb76525_17 e = .differentLevel ↔
    (e check_8f262eb76525_17).area = .yes ∧ ∃ k, (e check_8f262eb76525_17).category = some k ∧
      k ∉ check_8f262eb76525_17.named := other_level_iff check_8f262eb76525_17 e
example : tests check_8f262eb76525_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第四十条（节选）　市、县（区）人民政府应当以生态优先、绿色发展为导向，制定乡村产业振兴方案，立足区位优势和资源条件，优化产业布局，发展特色产业。
层级履行核对
-/
def check_43f16a4da418_40 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "以生态优先、绿色发展为导向，制定乡村产业振兴方案，立足区位优势和资源条件，优化产业布局，发展特色产业"⟩
theorem rule_43f16a4da418_40 (e : Evidence) :
    review check_43f16a4da418_40 e = .differentLevel ↔
    (e check_43f16a4da418_40).area = .yes ∧ ∃ k, (e check_43f16a4da418_40).category = some k ∧
      k ∉ check_43f16a4da418_40.named := other_level_iff check_43f16a4da418_40 e
example : tests check_43f16a4da418_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第四十一条（节选）　市、县（区）人民政府应当大力推进生态农业、生态旅游、生态服务业等生态经济发展，推动传统产业转型升级，促进农村经济健康发展。
层级履行核对
-/
def check_43f16a4da418_41 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "大力推进生态农业、生态旅游、生态服务业等生态经济发展，推动传统产业转型升级，促进农村经济健康发展"⟩
theorem rule_43f16a4da418_41 (e : Evidence) :
    review check_43f16a4da418_41 e = .differentLevel ↔
    (e check_43f16a4da418_41).area = .yes ∧ ∃ k, (e check_43f16a4da418_41).category = some k ∧
      k ∉ check_43f16a4da418_41.named := other_level_iff check_43f16a4da418_41 e
example : tests check_43f16a4da418_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五十八条（节选）　市、县（区）人民政府应当建立监督举报制度，公布投诉电话、举报信箱或者其他联系方式，受理对破坏美丽乡村建设行为的投诉、举报，并依法及时处理。
层级履行核对
-/
def check_43f16a4da418_58 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立监督举报制度，公布投诉电话、举报信箱或者其他联系方式，受理对破坏美丽乡村建设行为的投诉、举报，并依法及时处理"⟩
theorem rule_43f16a4da418_58 (e : Evidence) :
    review check_43f16a4da418_58 e = .differentLevel ↔
    (e check_43f16a4da418_58).area = .yes ∧ ∃ k, (e check_43f16a4da418_58).category = some k ∧
      k ∉ check_43f16a4da418_58.named := other_level_iff check_43f16a4da418_58 e
example : tests check_43f16a4da418_58 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十九条（节选）　市、县（区）人民政府应当根据情况及时启动应急预案，采取控制或者切断污染源等有效措施，组织有关部门做好应急供水准备，保障饮用水安全。
层级履行核对
-/
def check_24b216551924_29 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据情况及时启动应急预案，采取控制或者切断污染源等有效措施，组织有关部门做好应急供水准备，保障饮用水安全"⟩
theorem rule_24b216551924_29 (e : Evidence) :
    review check_24b216551924_29 e = .differentLevel ↔
    (e check_24b216551924_29).area = .yes ∧ ∃ k, (e check_24b216551924_29).category = some k ∧
      k ∉ check_24b216551924_29.named := other_level_iff check_24b216551924_29 e
example : tests check_24b216551924_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
