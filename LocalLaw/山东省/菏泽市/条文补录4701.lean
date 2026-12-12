import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十五条（节选）　市、县（区）人民政府应当对持续时间长、解决难度大的诉求事项开展专题研究，建立会商交流、分析研判机制，制定解决方案，完善政策措施。
层级履行核对
-/
def check_53de64e33115_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对持续时间长、解决难度大的诉求事项开展专题研究，建立会商交流、分析研判机制，制定解决方案，完善政策措施"⟩
theorem rule_53de64e33115_25 (e : Evidence) :
    review check_53de64e33115_25 e = .differentLevel ↔
    (e check_53de64e33115_25).area = .yes ∧ ∃ k, (e check_53de64e33115_25).category = some k ∧
      k ∉ check_53de64e33115_25.named := other_level_iff check_53de64e33115_25 e
example : tests check_53de64e33115_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第九条（节选）　市、县（区）人民政府应当积极培育电子商务经营主体，规范提升电子商务园区，促进电子商务与传统产业融合，引导各类电子商务业态集聚发展。
层级履行核对
-/
def check_0a599f01b7f1_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "积极培育电子商务经营主体，规范提升电子商务园区，促进电子商务与传统产业融合，引导各类电子商务业态集聚发展"⟩
theorem rule_0a599f01b7f1_9 (e : Evidence) :
    review check_0a599f01b7f1_9 e = .differentLevel ↔
    (e check_0a599f01b7f1_9).area = .yes ∧ ∃ k, (e check_0a599f01b7f1_9).category = some k ∧
      k ∉ check_0a599f01b7f1_9.named := other_level_iff check_0a599f01b7f1_9 e
example : tests check_0a599f01b7f1_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当根据产业发展需要创新招商引资模式，实施专业化、精准化招商，在法定权限范围内制定招商引资优惠政策，严格履行招商引资过程中承诺的投资政策和优惠条件，为企业提供全流程服务保障，优化企业生存发展环境。
层级履行核对
-/
def check_0a599f01b7f1_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "根据产业发展需要创新招商引资模式，实施专业化、精准化招商，在法定权限范围内制定招商引资优惠政策，严格履行招商引资过程中承诺的投资政策和优惠条件，为企业提供全流程服务保障，优化企业生存发展环境"⟩
theorem rule_0a599f01b7f1_16 (e : Evidence) :
    review check_0a599f01b7f1_16 e = .differentLevel ↔
    (e check_0a599f01b7f1_16).area = .yes ∧ ∃ k, (e check_0a599f01b7f1_16).category = some k ∧
      k ∉ check_0a599f01b7f1_16.named := other_level_iff check_0a599f01b7f1_16 e
example : tests check_0a599f01b7f1_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十六条（节选）　市、县（区）人民政府应当聘请人大代表、政协委员、工商联代表、民主党派代表、无党派人士、专家学者、市场主体、城乡居民代表、新闻媒体记者等作为监督员，对营商环境进行社会监督。
层级履行核对
-/
def check_0a599f01b7f1_46 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "聘请人大代表、政协委员、工商联代表、民主党派代表、无党派人士、专家学者、市场主体、城乡居民代表、新闻媒体记者等作为监督员，对营商环境进行社会监督"⟩
theorem rule_0a599f01b7f1_46 (e : Evidence) :
    review check_0a599f01b7f1_46 e = .differentLevel ↔
    (e check_0a599f01b7f1_46).area = .yes ∧ ∃ k, (e check_0a599f01b7f1_46).category = some k ∧
      k ∉ check_0a599f01b7f1_46.named := other_level_iff check_0a599f01b7f1_46 e
example : tests check_0a599f01b7f1_46 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十八条（节选）　市、县（区）人民政府应当重视乡村教育事业的发展，实施乡村教育振兴计划，统筹配置城乡师资，发挥优质学校示范辐射作用，完善强校带弱校、城乡对口支援等办学机制，推进义务教育优质均衡发展和城乡一体化。
层级履行核对
-/
def check_6fca230784dc_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "重视乡村教育事业的发展，实施乡村教育振兴计划，统筹配置城乡师资，发挥优质学校示范辐射作用，完善强校带弱校、城乡对口支援等办学机制，推进义务教育优质均衡发展和城乡一体化"⟩
theorem rule_6fca230784dc_18 (e : Evidence) :
    review check_6fca230784dc_18 e = .differentLevel ↔
    (e check_6fca230784dc_18).area = .yes ∧ ∃ k, (e check_6fca230784dc_18).category = some k ∧
      k ∉ check_6fca230784dc_18.named := other_level_iff check_6fca230784dc_18 e
example : tests check_6fca230784dc_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十九条（节选）　市、县（区）人民政府应当制作和传播适儿精神文化产品，引导儿童践行社会主义核心价值观，组织开展优秀传统文化进学校、进课堂活动，培育本土儿童文化品牌，为儿童营造积极向上的文化氛围。
层级履行核对
-/
def check_6fca230784dc_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制作和传播适儿精神文化产品，引导儿童践行社会主义核心价值观，组织开展优秀传统文化进学校、进课堂活动，培育本土儿童文化品牌，为儿童营造积极向上的文化氛围"⟩
theorem rule_6fca230784dc_19 (e : Evidence) :
    review check_6fca230784dc_19 e = .differentLevel ↔
    (e check_6fca230784dc_19).area = .yes ∧ ∃ k, (e check_6fca230784dc_19).category = some k ∧
      k ∉ check_6fca230784dc_19.named := other_level_iff check_6fca230784dc_19 e
example : tests check_6fca230784dc_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第三十条（节选）　市、县（区）人民政府及有关部门应当搭建儿童参与社会公共事务平台，建立儿童参与保障机制，在涉及儿童的立法、规划、政策、项目决策等方面征集儿童和有关儿童专家意见，考虑儿童诉求。
层级履行核对
-/
def check_6fca230784dc_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "搭建儿童参与社会公共事务平台，建立儿童参与保障机制，在涉及儿童的立法、规划、政策、项目决策等方面征集儿童和有关儿童专家意见，考虑儿童诉求"⟩
theorem rule_6fca230784dc_30 (e : Evidence) :
    review check_6fca230784dc_30 e = .differentLevel ↔
    (e check_6fca230784dc_30).area = .yes ∧ ∃ k, (e check_6fca230784dc_30).category = some k ∧
      k ∉ check_6fca230784dc_30.named := other_level_iff check_6fca230784dc_30 e
example : tests check_6fca230784dc_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第四条（节选）　市、县（区）人民政府应当对本行政区域内的土壤污染防治和安全利用负责，加强对土壤污染防治工作的领导，建立土壤污染防治工作协调机制，将土壤污染防治工作纳入国民经济和社会发展规划，完善多元化资金投入和保障机制，采取有效措施防治土壤污染。
层级履行核对
-/
def check_b2a94ee0afa3_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对本行政区域内的土壤污染防治和安全利用负责，加强对土壤污染防治工作的领导，建立土壤污染防治工作协调机制，将土壤污染防治工作纳入国民经济和社会发展规划，完善多元化资金投入和保障机制，采取有效措施防治土壤污染"⟩
theorem rule_b2a94ee0afa3_4 (e : Evidence) :
    review check_b2a94ee0afa3_4 e = .differentLevel ↔
    (e check_b2a94ee0afa3_4).area = .yes ∧ ∃ k, (e check_b2a94ee0afa3_4).category = some k ∧
      k ∉ check_b2a94ee0afa3_4.named := other_level_iff check_b2a94ee0afa3_4 e
example : tests check_b2a94ee0afa3_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十条（节选）　市人民政府应当运用省级土壤环境信息化管理平台，编制市级数据资源共享目录，明确共享权限和方式，完善部门联动信息沟通机制，实现数据共享。
层级履行核对
-/
def check_b2a94ee0afa3_10 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "运用省级土壤环境信息化管理平台，编制市级数据资源共享目录，明确共享权限和方式，完善部门联动信息沟通机制，实现数据共享"⟩
theorem rule_b2a94ee0afa3_10 (e : Evidence) :
    review check_b2a94ee0afa3_10 e = .differentLevel ↔
    (e check_b2a94ee0afa3_10).area = .yes ∧ ∃ k, (e check_b2a94ee0afa3_10).category = some k ∧
      k ∉ check_b2a94ee0afa3_10.named := other_level_iff check_b2a94ee0afa3_10 e
example : tests check_b2a94ee0afa3_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十一条（节选）　市、县（区）人民政府应当按照省人民政府审定的农用地风险管控类别建立农用地分类管理档案，依法进行分类管理。
层级履行核对
-/
def check_b2a94ee0afa3_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照省人民政府审定的农用地风险管控类别建立农用地分类管理档案，依法进行分类管理"⟩
theorem rule_b2a94ee0afa3_11 (e : Evidence) :
    review check_b2a94ee0afa3_11 e = .differentLevel ↔
    (e check_b2a94ee0afa3_11).area = .yes ∧ ∃ k, (e check_b2a94ee0afa3_11).category = some k ∧
      k ∉ check_b2a94ee0afa3_11.named := other_level_iff check_b2a94ee0afa3_11 e
example : tests check_b2a94ee0afa3_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十三条（节选）　市、县（区）人民政府应当利用现有绿地资源，建设以林荫道路为主，连接公园、广场、街头绿地的城市绿道系统。
层级履行核对
-/
def check_599dd72c644a_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "利用现有绿地资源，建设以林荫道路为主，连接公园、广场、街头绿地的城市绿道系统"⟩
theorem rule_599dd72c644a_13 (e : Evidence) :
    review check_599dd72c644a_13 e = .differentLevel ↔
    (e check_599dd72c644a_13).area = .yes ∧ ∃ k, (e check_599dd72c644a_13).category = some k ∧
      k ∉ check_599dd72c644a_13.named := other_level_iff check_599dd72c644a_13 e
example : tests check_599dd72c644a_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第八条（节选）　市、县（区）人民政府应当转变经济发展方式，调整能源结构、交通运输结构和产业结构，发展绿色、循环经济，推行清洁生产，从源头上减少大气污染物和温室气体的产生和排放。
层级履行核对
-/
def check_27cc98f88101_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "转变经济发展方式，调整能源结构、交通运输结构和产业结构，发展绿色、循环经济，推行清洁生产，从源头上减少大气污染物和温室气体的产生和排放"⟩
theorem rule_27cc98f88101_8 (e : Evidence) :
    review check_27cc98f88101_8 e = .differentLevel ↔
    (e check_27cc98f88101_8).area = .yes ∧ ∃ k, (e check_27cc98f88101_8).category = some k ∧
      k ∉ check_27cc98f88101_8.named := other_level_iff check_27cc98f88101_8 e
example : tests check_27cc98f88101_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十六条（节选）　市、县（区）人民政府可以根据扬尘污染防治的需要，划定禁止开采、加工砂、石、粘土等易产生扬尘污染的区域。
层级权限核对
-/
def check_27cc98f88101_46 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据扬尘污染防治的需要，划定禁止开采、加工砂、石、粘土等易产生扬尘污染的区域"⟩
theorem rule_27cc98f88101_46 (e : Evidence) :
    review check_27cc98f88101_46 e = .differentLevel ↔
    (e check_27cc98f88101_46).area = .yes ∧ ∃ k, (e check_27cc98f88101_46).category = some k ∧
      k ∉ check_27cc98f88101_46.named := other_level_iff check_27cc98f88101_46 e
example : tests check_27cc98f88101_46 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十五条（节选）　市、县（区）人民政府应当依托本行政区域内的祖源文化、古国文化等人文资源发展旅游业，开发具有地方特色的旅游项目和产品。
层级履行核对
-/
def check_309a301c4f9c_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托本行政区域内的祖源文化、古国文化等人文资源发展旅游业，开发具有地方特色的旅游项目和产品"⟩
theorem rule_309a301c4f9c_15 (e : Evidence) :
    review check_309a301c4f9c_15 e = .differentLevel ↔
    (e check_309a301c4f9c_15).area = .yes ∧ ∃ k, (e check_309a301c4f9c_15).category = some k ∧
      k ∉ check_309a301c4f9c_15.named := other_level_iff check_309a301c4f9c_15 e
example : tests check_309a301c4f9c_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十四条（节选）　市、县（区）人民政府应当完善牡丹市场体系建设，推动综合型花卉集中交易市场、电子交易平台的建设和运用，优化仓储物流、快递配送、质量检测等配套设施和服务，畅通产销对接渠道。
层级履行核对
-/
def check_9b63ffe859fa_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "完善牡丹市场体系建设，推动综合型花卉集中交易市场、电子交易平台的建设和运用，优化仓储物流、快递配送、质量检测等配套设施和服务，畅通产销对接渠道"⟩
theorem rule_9b63ffe859fa_14 (e : Evidence) :
    review check_9b63ffe859fa_14 e = .differentLevel ↔
    (e check_9b63ffe859fa_14).area = .yes ∧ ∃ k, (e check_9b63ffe859fa_14).category = some k ∧
      k ∉ check_9b63ffe859fa_14.named := other_level_iff check_9b63ffe859fa_14 e
example : tests check_9b63ffe859fa_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十五条（节选）　市、县（区）人民政府应当培育科技含量高、经济效益好、带动能力强的牡丹产业企业。
层级履行核对
-/
def check_9b63ffe859fa_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "培育科技含量高、经济效益好、带动能力强的牡丹产业企业"⟩
theorem rule_9b63ffe859fa_15 (e : Evidence) :
    review check_9b63ffe859fa_15 e = .differentLevel ↔
    (e check_9b63ffe859fa_15).area = .yes ∧ ∃ k, (e check_9b63ffe859fa_15).category = some k ∧
      k ∉ check_9b63ffe859fa_15.named := other_level_iff check_9b63ffe859fa_15 e
example : tests check_9b63ffe859fa_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十二条（节选）　市、县（区）人民政府应当在公园、市政基础设施、公共文化场馆、特色街区等规划建设中因地制宜融入牡丹主题元素，展示牡丹文化，支持建设牡丹博物馆、展览馆等文化场馆。
层级履行核对
-/
def check_9b63ffe859fa_32 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在公园、市政基础设施、公共文化场馆、特色街区等规划建设中因地制宜融入牡丹主题元素，展示牡丹文化，支持建设牡丹博物馆、展览馆等文化场馆"⟩
theorem rule_9b63ffe859fa_32 (e : Evidence) :
    review check_9b63ffe859fa_32 e = .differentLevel ↔
    (e check_9b63ffe859fa_32).area = .yes ∧ ∃ k, (e check_9b63ffe859fa_32).category = some k ∧
      k ∉ check_9b63ffe859fa_32.named := other_level_iff check_9b63ffe859fa_32 e
example : tests check_9b63ffe859fa_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十八条（节选）　市、县（区）人民政府应当在政策、土地、资金、项目等方面加强对牡丹产业的扶持，加大招商引资力度，培育特色产业集群，促进牡丹产业高质量发展。
层级履行核对
-/
def check_9b63ffe859fa_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在政策、土地、资金、项目等方面加强对牡丹产业的扶持，加大招商引资力度，培育特色产业集群，促进牡丹产业高质量发展"⟩
theorem rule_9b63ffe859fa_38 (e : Evidence) :
    review check_9b63ffe859fa_38 e = .differentLevel ↔
    (e check_9b63ffe859fa_38).area = .yes ∧ ∃ k, (e check_9b63ffe859fa_38).category = some k ∧
      k ∉ check_9b63ffe859fa_38.named := other_level_iff check_9b63ffe859fa_38 e
example : tests check_9b63ffe859fa_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第六条（节选）　市、县（区）人民政府应当结合现代水网建设，因地制宜推进水利工程建设和管护，建立与水资源优化配置相适应的水利工程体系。
层级履行核对
-/
def check_dcde4a77fc55_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "结合现代水网建设，因地制宜推进水利工程建设和管护，建立与水资源优化配置相适应的水利工程体系"⟩
theorem rule_dcde4a77fc55_6 (e : Evidence) :
    review check_dcde4a77fc55_6 e = .differentLevel ↔
    (e check_dcde4a77fc55_6).area = .yes ∧ ∃ k, (e check_dcde4a77fc55_6).category = some k ∧
      k ∉ check_dcde4a77fc55_6.named := other_level_iff check_dcde4a77fc55_6 e
example : tests check_dcde4a77fc55_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
