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

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第三条（节选）　任何组织和个人不得侵犯散居少数民族公民的合法权益。
普遍禁止
-/
def check_6476eff2df5f_3 : Rule := ⟨.publicActors, "任何组织和个人", "侵犯散居少数民族公民的合法权益", true⟩
theorem rule_6476eff2df5f_3 (xs : List Entry) :
    review check_6476eff2df5f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6476eff2df5f_3 x :=
  witness _ _
example : tests check_6476eff2df5f_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第七条（节选）　县级以上人民政府及有关部门应当按照本省关于珠三角核心区、沿海经济带、北部生态发展区的区域发展格局，加强数字经济区域优势互补、差异化协调发展。
县级以上职责
-/
def check_d52d99da2583_7 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "按照本省关于珠三角核心区、沿海经济带、北部生态发展区的区域发展格局，加强数字经济区域优势互补、差异化协调发展", false⟩
theorem rule_d52d99da2583_7 (xs : List Entry) :
    review check_d52d99da2583_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_7 x :=
  witness _ _
example : tests check_d52d99da2583_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十三条（节选）　县级以上人民政府及发展改革、商务、市场监督管理等有关部门应当培育互联网平台企业，支持利用互联网平台推进资源集成共享和优化配置。
县级以上职责
-/
def check_d52d99da2583_13 : Rule := ⟨.countyUp, "县级以上人民政府及发展改革、商务、市场监督管理等有关部门", "培育互联网平台企业，支持利用互联网平台推进资源集成共享和优化配置", false⟩
theorem rule_d52d99da2583_13 (xs : List Entry) :
    review check_d52d99da2583_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_13 x :=
  witness _ _
example : tests check_d52d99da2583_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十四条（节选）　县级以上人民政府及发展改革、科技、工业和信息化、商务、市场监督管理等有关部门应当引导支持数字经济领域的龙头企业、高新技术企业，以及科技型中小企业和专业化、精细化、特色化、新颖化中小企业发展。
县级以上职责
-/
def check_d52d99da2583_14 : Rule := ⟨.countyUp, "县级以上人民政府及发展改革、科技、工业和信息化、商务、市场监督管理等有关部门", "引导支持数字经济领域的龙头企业、高新技术企业，以及科技型中小企业和专业化、精细化、特色化、新颖化中小企业发展", false⟩
theorem rule_d52d99da2583_14 (xs : List Entry) :
    review check_d52d99da2583_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_14 x :=
  witness _ _
example : tests check_d52d99da2583_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十八条（节选）　县级以上人民政府及工业和信息化、通信管理等有关部门应当推动跨行业、跨领域以及特色型、专业型工业互联网平台建设，支持企业改造提升工业互联网内外网络，建立完善工业互联网标识解析体系，健全工业互联网安全保障体系。
县级以上职责
-/
def check_d52d99da2583_18 : Rule := ⟨.countyUp, "县级以上人民政府及工业和信息化、通信管理等有关部门", "推动跨行业、跨领域以及特色型、专业型工业互联网平台建设，支持企业改造提升工业互联网内外网络，建立完善工业互联网标识解析体系，健全工业互联网安全保障体系", false⟩
theorem rule_d52d99da2583_18 (xs : List Entry) :
    review check_d52d99da2583_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_18 x :=
  witness _ _
example : tests check_d52d99da2583_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第二十二条（节选）　县级以上人民政府及工业和信息化、国有资产监督管理等有关部门应当推动大型工业企业开展集成应用创新，推进关键业务环节数字化，带动供应链企业数字化转型。
县级以上职责
-/
def check_d52d99da2583_22 : Rule := ⟨.countyUp, "县级以上人民政府及工业和信息化、国有资产监督管理等有关部门", "推动大型工业企业开展集成应用创新，推进关键业务环节数字化，带动供应链企业数字化转型", false⟩
theorem rule_d52d99da2583_22 (xs : List Entry) :
    review check_d52d99da2583_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_22 x :=
  witness _ _
example : tests check_d52d99da2583_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第二十六条（节选）　县级以上人民政府及农业农村、商务等有关部门应当支持新型农业规模经营主体、加工流通企业与电子商务企业融合，推动农产品加工、包装、冷链、仓储、配送等物流设施数字化建设，培育电子商务农产品品牌，促进农业农村电子商务发展。
县级以上职责
-/
def check_d52d99da2583_26 : Rule := ⟨.countyUp, "县级以上人民政府及农业农村、商务等有关部门", "支持新型农业规模经营主体、加工流通企业与电子商务企业融合，推动农产品加工、包装、冷链、仓储、配送等物流设施数字化建设，培育电子商务农产品品牌，促进农业农村电子商务发展", false⟩
theorem rule_d52d99da2583_26 (xs : List Entry) :
    review check_d52d99da2583_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_26 x :=
  witness _ _
example : tests check_d52d99da2583_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第二十七条（节选）　县级以上人民政府及农业农村、通信管理等有关部门应当提升乡村信息网络水平，推动乡村信息服务供给和基础设施数字化转型。
县级以上职责
-/
def check_d52d99da2583_27 : Rule := ⟨.countyUp, "县级以上人民政府及农业农村、通信管理等有关部门", "提升乡村信息网络水平，推动乡村信息服务供给和基础设施数字化转型", false⟩
theorem rule_d52d99da2583_27 (xs : List Entry) :
    review check_d52d99da2583_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_27 x :=
  witness _ _
example : tests check_d52d99da2583_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第二十八条（节选）　县级以上人民政府及农业农村、文化和旅游等有关部门应当推动互联网与特色农业融合发展，培育推广创意农业、认养农业、观光农业以及游憩休闲、健康养生、创意民宿等数字乡村新业态新模式。
县级以上职责
-/
def check_d52d99da2583_28 : Rule := ⟨.countyUp, "县级以上人民政府及农业农村、文化和旅游等有关部门", "推动互联网与特色农业融合发展，培育推广创意农业、认养农业、观光农业以及游憩休闲、健康养生、创意民宿等数字乡村新业态新模式", false⟩
theorem rule_d52d99da2583_28 (xs : List Entry) :
    review check_d52d99da2583_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_28 x :=
  witness _ _
example : tests check_d52d99da2583_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第三十一条（节选）　县级以上人民政府及发展改革、交通运输、邮政管理等有关部门应当推动发展智慧物流，推进货物、运输工具、场站等物流要素数字化，支持物流园区、大型仓储设施、货运车辆等普及应用数字化技术和智能终端设备，提升物流智能化水平。
县级以上职责
-/
def check_d52d99da2583_31 : Rule := ⟨.countyUp, "县级以上人民政府及发展改革、交通运输、邮政管理等有关部门", "推动发展智慧物流，推进货物、运输工具、场站等物流要素数字化，支持物流园区、大型仓储设施、货运车辆等普及应用数字化技术和智能终端设备，提升物流智能化水平", false⟩
theorem rule_d52d99da2583_31 (xs : List Entry) :
    review check_d52d99da2583_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_31 x :=
  witness _ _
example : tests check_d52d99da2583_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第三十五条（节选）　县级以上人民政府卫生健康主管部门应当推动发展智慧医疗，推进人工智能、大数据、区块链和云计算在医学影像辅助诊断、临床辅助决策、智能化医学设备、公共卫生事件防控等领域的应用，加快开展网上预约、咨询、挂号、分诊、问诊、结算以及药品配送、检查检验报告推送等网络医疗服务，建设互联网医院，拓展医疗卫生机构服务空间和内容。
县级以上职责
-/
def check_d52d99da2583_35 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "推动发展智慧医疗，推进人工智能、大数据、区块链和云计算在医学影像辅助诊断、临床辅助决策、智能化医学设备、公共卫生事件防控等领域的应用，加快开展网上预约、咨询、挂号、分诊、问诊、结算以及药品配送、检查检验报告推送等网络医疗服务，建设互联网医院，拓展医疗卫生机构服务空间和内容", false⟩
theorem rule_d52d99da2583_35 (xs : List Entry) :
    review check_d52d99da2583_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_35 x :=
  witness _ _
example : tests check_d52d99da2583_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第三十六条（节选）　县级以上人民政府及网信、文化和旅游、广电、版权等有关部门应当推动发展互联网文体娱乐业等，支持建设公共文化云平台和智慧图书馆、博物馆等数字文化场馆，培育推广游戏、动漫、电竞、网络直播、融媒体等新业态新模式，发展网络视听、数字出版、数字娱乐、线上演播等产业，鼓励拓展优秀传统文化产品和影视剧、游戏等数字文化产品的海外市场。
县级以上职责
-/
def check_d52d99da2583_36 : Rule := ⟨.countyUp, "县级以上人民政府及网信、文化和旅游、广电、版权等有关部门", "推动发展互联网文体娱乐业等，支持建设公共文化云平台和智慧图书馆、博物馆等数字文化场馆，培育推广游戏、动漫、电竞、网络直播、融媒体等新业态新模式，发展网络视听、数字出版、数字娱乐、线上演播等产业，鼓励拓展优秀传统文化产品和影视剧、游戏等数字文化产品的海外市场", false⟩
theorem rule_d52d99da2583_36 (xs : List Entry) :
    review check_d52d99da2583_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_36 x :=
  witness _ _
example : tests check_d52d99da2583_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十八条（节选）　县级以上人民政府及教育、科技等有关部门应当推进数字经济产学研合作，支持科研机构、高等学校等与企业共建技术创新联盟、科技创新基地、博士工作站、博士后科研工作站等创新平台，加强科研力量优化配置和资源共享，促进关键共性技术研发、系统集成和工程化应用。
县级以上职责
-/
def check_d52d99da2583_48 : Rule := ⟨.countyUp, "县级以上人民政府及教育、科技等有关部门", "推进数字经济产学研合作，支持科研机构、高等学校等与企业共建技术创新联盟、科技创新基地、博士工作站、博士后科研工作站等创新平台，加强科研力量优化配置和资源共享，促进关键共性技术研发、系统集成和工程化应用", false⟩
theorem rule_d52d99da2583_48 (xs : List Entry) :
    review check_d52d99da2583_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_48 x :=
  witness _ _
example : tests check_d52d99da2583_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第六十一条（节选）　县级以上人民政府应当依法落实数字经济的税收优惠政策。
县级以上职责
-/
def check_d52d99da2583_61 : Rule := ⟨.countyUp, "县级以上人民政府", "依法落实数字经济的税收优惠政策", false⟩
theorem rule_d52d99da2583_61 (xs : List Entry) :
    review check_d52d99da2583_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_61 x :=
  witness _ _
example : tests check_d52d99da2583_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第六十二条（节选）　县级以上人民政府及教育、人力资源社会保障等有关部门应当鼓励企事业单位、社会组织等培养创新型、应用型、技能型、融合型人才，支持高等学校、中等职业学校与企业开展合作办学，培养数字经济专业人才。
县级以上职责
-/
def check_d52d99da2583_62 : Rule := ⟨.countyUp, "县级以上人民政府及教育、人力资源社会保障等有关部门", "鼓励企事业单位、社会组织等培养创新型、应用型、技能型、融合型人才，支持高等学校、中等职业学校与企业开展合作办学，培养数字经济专业人才", false⟩
theorem rule_d52d99da2583_62 (xs : List Entry) :
    review check_d52d99da2583_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_62 x :=
  witness _ _
example : tests check_d52d99da2583_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第六十三条（节选）　县级以上人民政府及市场监督管理、版权等有关部门应当加强数字经济领域知识产权保护，培育知识产权交易市场，探索建立知识产权保护规则和快速维权体系，依法打击知识产权侵权行为。
县级以上职责
-/
def check_d52d99da2583_63 : Rule := ⟨.countyUp, "县级以上人民政府及市场监督管理、版权等有关部门", "加强数字经济领域知识产权保护，培育知识产权交易市场，探索建立知识产权保护规则和快速维权体系，依法打击知识产权侵权行为", false⟩
theorem rule_d52d99da2583_63 (xs : List Entry) :
    review check_d52d99da2583_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d52d99da2583_63 x :=
  witness _ _
example : tests check_d52d99da2583_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十二条（节选）　任何单位和个人不得擅自占用或者改作他用。
普遍禁止
-/
def check_296539ecca20_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用或者改作他用", true⟩
theorem rule_296539ecca20_12 (xs : List Entry) :
    review check_296539ecca20_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_296539ecca20_12 x :=
  witness _ _
example : tests check_296539ecca20_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第六条（节选）　村民委员会、居民委员会应当加强文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_74e9b18dd9da_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_74e9b18dd9da_6 (xs : List Entry) :
    review check_74e9b18dd9da_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e9b18dd9da_6 x :=
  witness _ _
example : tests check_74e9b18dd9da_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十四条（节选）　各级人民政府及其有关部门、精神文明建设委员会及其办事机构应当建立健全文明行为促进与保障工作机制，推进新时代文明实践中心建设，组织开展文明创建等实践活动，引导和促进文明行为。
各级职责
-/
def check_74e9b18dd9da_24 : Rule := ⟨.localLevels, "各级人民政府及其有关部门、精神文明建设委员会及其办事机构", "建立健全文明行为促进与保障工作机制，推进新时代文明实践中心建设，组织开展文明创建等实践活动，引导和促进文明行为", false⟩
theorem rule_74e9b18dd9da_24 (xs : List Entry) :
    review check_74e9b18dd9da_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e9b18dd9da_24 x :=
  witness _ _
example : tests check_74e9b18dd9da_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第三条（节选）　县级以上人民政府应当将促进新型农村集体经济发展纳入县域经济发展布局，制定政策措施，加大土地、资金、人才等保障力度，建立健全统筹协调机制和监督管理体系，支持农村集体经济组织依法自主发展新型农村集体经济。
县级以上职责
-/
def check_dcaef41681b2_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将促进新型农村集体经济发展纳入县域经济发展布局，制定政策措施，加大土地、资金、人才等保障力度，建立健全统筹协调机制和监督管理体系，支持农村集体经济组织依法自主发展新型农村集体经济", false⟩
theorem rule_dcaef41681b2_3 (xs : List Entry) :
    review check_dcaef41681b2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaef41681b2_3 x :=
  witness _ _
example : tests check_dcaef41681b2_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第五条（节选）　县级以上人民政府自然资源、财政、住房城乡建设、水利、农业农村、林业等有关部门应当按照职责分工做好相关工作。
县级以上职责
-/
def check_dcaef41681b2_5 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、财政、住房城乡建设、水利、农业农村、林业等有关部门", "按照职责分工做好相关工作", false⟩
theorem rule_dcaef41681b2_5 (xs : List Entry) :
    review check_dcaef41681b2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaef41681b2_5 x :=
  witness _ _
example : tests check_dcaef41681b2_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十四条（节选）　县级以上人民政府发展改革、农业农村等有关部门应当制定适宜由农村集体经济组织及其设立的市场主体优先实施的项目范围和具体条件。
县级以上职责
-/
def check_dcaef41681b2_14 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、农业农村等有关部门", "制定适宜由农村集体经济组织及其设立的市场主体优先实施的项目范围和具体条件", false⟩
theorem rule_dcaef41681b2_14 (xs : List Entry) :
    review check_dcaef41681b2_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaef41681b2_14 x :=
  witness _ _
example : tests check_dcaef41681b2_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十五条（节选）　县级以上人民政府应当加强资金资源统筹，支持农村人居环境基础设施和用水、用电、用气、网络、交通等公共设施建设与管护以及公共服务、村级组织运转，推动新型农村集体经济发展。
县级以上职责
-/
def check_dcaef41681b2_15 : Rule := ⟨.countyUp, "县级以上人民政府", "加强资金资源统筹，支持农村人居环境基础设施和用水、用电、用气、网络、交通等公共设施建设与管护以及公共服务、村级组织运转，推动新型农村集体经济发展", false⟩
theorem rule_dcaef41681b2_15 (xs : List Entry) :
    review check_dcaef41681b2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaef41681b2_15 x :=
  witness _ _
example : tests check_dcaef41681b2_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十八条（节选）　县级以上人民政府农业农村、财政、人力资源社会保障等有关部门应当有计划地组织实施农村集体经济组织经营管理人员等专项培训。
县级以上职责
-/
def check_dcaef41681b2_18 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、财政、人力资源社会保障等有关部门", "有计划地组织实施农村集体经济组织经营管理人员等专项培训", false⟩
theorem rule_dcaef41681b2_18 (xs : List Entry) :
    review check_dcaef41681b2_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaef41681b2_18 x :=
  witness _ _
example : tests check_dcaef41681b2_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十九条（节选）　各级人民政府应当推行农村集体财产监管和财务管理制度化、信息化、规范化，做好监督指导工作。
各级职责
-/
def check_dcaef41681b2_19 : Rule := ⟨.localLevels, "各级人民政府", "推行农村集体财产监管和财务管理制度化、信息化、规范化，做好监督指导工作", false⟩
theorem rule_dcaef41681b2_19 (xs : List Entry) :
    review check_dcaef41681b2_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaef41681b2_19 x :=
  witness _ _
example : tests check_dcaef41681b2_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十七条（节选）　县级以上人民政府旅游主管部门应当组织有关部门开展本行政区域内的旅游资源普查、评估，建立旅游资源数据库，实行动态管理，协调旅游资源开发和保护工作。
县级以上职责
-/
def check_42272f657f0e_27 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "组织有关部门开展本行政区域内的旅游资源普查、评估，建立旅游资源数据库，实行动态管理，协调旅游资源开发和保护工作", false⟩
theorem rule_42272f657f0e_27 (xs : List Entry) :
    review check_42272f657f0e_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42272f657f0e_27 x :=
  witness _ _
example : tests check_42272f657f0e_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十八条（节选）　县级以上人民政府旅游主管部门及相关部门应当加强对旅游资源保护、开发、利用状况的监督检查。
县级以上职责
-/
def check_42272f657f0e_28 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门及相关部门", "加强对旅游资源保护、开发、利用状况的监督检查", false⟩
theorem rule_42272f657f0e_28 (xs : List Entry) :
    review check_42272f657f0e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42272f657f0e_28 x :=
  witness _ _
example : tests check_42272f657f0e_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第三十一条（节选）　县级以上人民政府应当改善旅游投资和经营环境，鼓励投资者参与本地旅游资源开发和基础设施建设、设立旅游发展投资基金，金融、保险机构提供符合旅游业特点的金融、保险产品和服务。
县级以上职责
-/
def check_42272f657f0e_31 : Rule := ⟨.countyUp, "县级以上人民政府", "改善旅游投资和经营环境，鼓励投资者参与本地旅游资源开发和基础设施建设、设立旅游发展投资基金，金融、保险机构提供符合旅游业特点的金融、保险产品和服务", false⟩
theorem rule_42272f657f0e_31 (xs : List Entry) :
    review check_42272f657f0e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42272f657f0e_31 x :=
  witness _ _
example : tests check_42272f657f0e_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第四十五条（节选）　县级以上人民政府旅游主管部门应当逐步建立在线行政审批、产业统计分析、旅游安全监管等智慧旅游管理体系，建立基于移动互联网新媒体的智慧旅游营销体系和游客信息服务体系。
县级以上职责
-/
def check_42272f657f0e_45 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "逐步建立在线行政审批、产业统计分析、旅游安全监管等智慧旅游管理体系，建立基于移动互联网新媒体的智慧旅游营销体系和游客信息服务体系", false⟩
theorem rule_42272f657f0e_45 (xs : List Entry) :
    review check_42272f657f0e_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42272f657f0e_45 x :=
  witness _ _
example : tests check_42272f657f0e_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第五十一条（节选）　县级以上人民政府旅游主管部门应当配备专职或者兼职统计人员，及时、准确、完整地开展属地旅游统计报送工作，定期开展旅游产业监测，向社会发布旅游统计信息。
县级以上职责
-/
def check_42272f657f0e_51 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "配备专职或者兼职统计人员，及时、准确、完整地开展属地旅游统计报送工作，定期开展旅游产业监测，向社会发布旅游统计信息", false⟩
theorem rule_42272f657f0e_51 (xs : List Entry) :
    review check_42272f657f0e_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42272f657f0e_51 x :=
  witness _ _
example : tests check_42272f657f0e_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十八条（节选）　任何单位或者个人不得为非法设置、使用无线电台（站）提供场所、设备等便利条件。
普遍禁止
-/
def check_ef99b9ac4dbb_18 : Rule := ⟨.publicActors, "任何单位或者个人", "为非法设置、使用无线电台（站）提供场所、设备等便利条件", true⟩
theorem rule_ef99b9ac4dbb_18 (xs : List Entry) :
    review check_ef99b9ac4dbb_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef99b9ac4dbb_18 x :=
  witness _ _
example : tests check_ef99b9ac4dbb_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十一条（节选）　任何单位或者个人不得擅自使用具有无线电信号阻断能力的设备。
普遍禁止
-/
def check_ef99b9ac4dbb_21 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自使用具有无线电信号阻断能力的设备", true⟩
theorem rule_ef99b9ac4dbb_21 (xs : List Entry) :
    review check_ef99b9ac4dbb_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef99b9ac4dbb_21 x :=
  witness _ _
example : tests check_ef99b9ac4dbb_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三条（节选）　各级人民政府应当建立村民委员会选举重大事项报告制度。
各级职责
-/
def check_d7af62f10d57_3 : Rule := ⟨.localLevels, "各级人民政府", "建立村民委员会选举重大事项报告制度", false⟩
theorem rule_d7af62f10d57_3 (xs : List Entry) :
    review check_d7af62f10d57_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7af62f10d57_3 x :=
  witness _ _
example : tests check_d7af62f10d57_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第五条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_d7af62f10d57_5 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_d7af62f10d57_5 (xs : List Entry) :
    review check_d7af62f10d57_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7af62f10d57_5 x :=
  witness _ _
example : tests check_d7af62f10d57_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十二条（节选）　县级以上人民政府标准化行政主管部门、有关行政主管部门应当向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，并安排人员受理举报、投诉。
县级以上职责
-/
def check_847b7b9ab5dc_42 : Rule := ⟨.countyUp, "县级以上人民政府标准化行政主管部门、有关行政主管部门", "向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，并安排人员受理举报、投诉", false⟩
theorem rule_847b7b9ab5dc_42 (xs : List Entry) :
    review check_847b7b9ab5dc_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_847b7b9ab5dc_42 x :=
  witness _ _
example : tests check_847b7b9ab5dc_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十七条（节选）　任何单位和个人不得擅自公布不属于自己所有的档案。
普遍禁止
-/
def check_a0809deadbb0_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布不属于自己所有的档案", true⟩
theorem rule_a0809deadbb0_37 (xs : List Entry) :
    review check_a0809deadbb0_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0809deadbb0_37 x :=
  witness _ _
example : tests check_a0809deadbb0_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第七条（节选）　村民委员会、居民委员会应当协助做好森林资源保护相关工作。
村居委员会职责
-/
def check_3dc273cf44ae_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好森林资源保护相关工作", false⟩
theorem rule_3dc273cf44ae_7 (xs : List Entry) :
    review check_3dc273cf44ae_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dc273cf44ae_7 x :=
  witness _ _
example : tests check_3dc273cf44ae_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十二条（节选）　县级以上人民政府应当加强公益林的建设，实施严格保护，督促公益林管理责任单位科学经营。
县级以上职责
-/
def check_3dc273cf44ae_32 : Rule := ⟨.countyUp, "县级以上人民政府", "加强公益林的建设，实施严格保护，督促公益林管理责任单位科学经营", false⟩
theorem rule_3dc273cf44ae_32 (xs : List Entry) :
    review check_3dc273cf44ae_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dc273cf44ae_32 x :=
  witness _ _
example : tests check_3dc273cf44ae_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当根据县级人民政府森林火灾应急预案，制定森林火灾应急处置办法。
乡镇和街道职责
-/
def check_c93d9065b1c4_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据县级人民政府森林火灾应急预案，制定森林火灾应急处置办法", false⟩
theorem rule_c93d9065b1c4_15 (xs : List Entry) :
    review check_c93d9065b1c4_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c93d9065b1c4_15 x :=
  witness _ _
example : tests check_c93d9065b1c4_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十八条（节选）　任何单位和个人不得编造、传播有关森林火灾发展及应急处置工作的虚假信息。
普遍禁止
-/
def check_c93d9065b1c4_38 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关森林火灾发展及应急处置工作的虚假信息", true⟩
theorem rule_c93d9065b1c4_38 (xs : List Entry) :
    review check_c93d9065b1c4_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c93d9065b1c4_38 x :=
  witness _ _
example : tests check_c93d9065b1c4_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第七条（节选）　县级以上人民政府农业农村行政主管部门、市场监督管理部门应当建立水产品质量安全监督管理协作机制和水产品质量安全追溯体系，推动实施动态监测。
县级以上职责
-/
def check_60ca16bfb4cf_7 : Rule := ⟨.countyUp, "县级以上人民政府农业农村行政主管部门、市场监督管理部门", "建立水产品质量安全监督管理协作机制和水产品质量安全追溯体系，推动实施动态监测", false⟩
theorem rule_60ca16bfb4cf_7 (xs : List Entry) :
    review check_60ca16bfb4cf_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60ca16bfb4cf_7 x :=
  witness _ _
example : tests check_60ca16bfb4cf_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三条（节选）　县级以上人民政府应当加强对水土保持工作的统一领导，明确本行政区域的水土保持目标，将水土流失防治目标、任务及重点项目等内容纳入本级国民经济和社会发展规划。
县级以上职责
-/
def check_ffbf3ebc24fb_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对水土保持工作的统一领导，明确本行政区域的水土保持目标，将水土流失防治目标、任务及重点项目等内容纳入本级国民经济和社会发展规划", false⟩
theorem rule_ffbf3ebc24fb_3 (xs : List Entry) :
    review check_ffbf3ebc24fb_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffbf3ebc24fb_3 x :=
  witness _ _
example : tests check_ffbf3ebc24fb_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当在职责范围内做好本辖区内的水土保持工作。
乡镇和街道职责
-/
def check_ffbf3ebc24fb_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "在职责范围内做好本辖区内的水土保持工作", false⟩
theorem rule_ffbf3ebc24fb_4 (xs : List Entry) :
    review check_ffbf3ebc24fb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffbf3ebc24fb_4 x :=
  witness _ _
example : tests check_ffbf3ebc24fb_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十七条（节选）　任何单位和个人不得擅自占用、损坏水土保持设施。
普遍禁止
-/
def check_ffbf3ebc24fb_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、损坏水土保持设施", true⟩
theorem rule_ffbf3ebc24fb_27 (xs : List Entry) :
    review check_ffbf3ebc24fb_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffbf3ebc24fb_27 x :=
  witness _ _
example : tests check_ffbf3ebc24fb_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第三条（节选）　县级以上人民政府应当将水文事业纳入国民经济和社会发展规划，加强水文基础设施建设，根据实际需要扩大水文站网覆盖范围，支持和促进水文事业发展，确保水文事业发展与经济社会发展相适应。
县级以上职责
-/
def check_a1b48d54ba55_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将水文事业纳入国民经济和社会发展规划，加强水文基础设施建设，根据实际需要扩大水文站网覆盖范围，支持和促进水文事业发展，确保水文事业发展与经济社会发展相适应", false⟩
theorem rule_a1b48d54ba55_3 (xs : List Entry) :
    review check_a1b48d54ba55_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1b48d54ba55_3 x :=
  witness _ _
example : tests check_a1b48d54ba55_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四条（节选）　县级以上人民政府应当将水生态环境保护工作纳入国民经济和社会发展相关规划，采取有效对策和措施，保护和改善水生态环境质量。
县级以上职责
-/
def check_fa0ffd2b5a0f_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将水生态环境保护工作纳入国民经济和社会发展相关规划，采取有效对策和措施，保护和改善水生态环境质量", false⟩
theorem rule_fa0ffd2b5a0f_4 (xs : List Entry) :
    review check_fa0ffd2b5a0f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa0ffd2b5a0f_4 x :=
  witness _ _
example : tests check_fa0ffd2b5a0f_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十条（节选）　各级人民政府及其有关部门应当加强水生态环境保护的宣传教育，增强公众水生态环境保护意识，拓展公众参与水生态环境保护渠道，充分听取公众对重大决策的意见，引导公众依法参与水生态环境保护。
各级职责
-/
def check_fa0ffd2b5a0f_10 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "加强水生态环境保护的宣传教育，增强公众水生态环境保护意识，拓展公众参与水生态环境保护渠道，充分听取公众对重大决策的意见，引导公众依法参与水生态环境保护", false⟩
theorem rule_fa0ffd2b5a0f_10 (xs : List Entry) :
    review check_fa0ffd2b5a0f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa0ffd2b5a0f_10 x :=
  witness _ _
example : tests check_fa0ffd2b5a0f_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第二十三条（节选）　县级以上人民政府有关部门应当为生态环境主管部门开展生态环境监测活动提供相关数据支持。
县级以上职责
-/
def check_fa0ffd2b5a0f_23 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "为生态环境主管部门开展生态环境监测活动提供相关数据支持", false⟩
theorem rule_fa0ffd2b5a0f_23 (xs : List Entry) :
    review check_fa0ffd2b5a0f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa0ffd2b5a0f_23 x :=
  witness _ _
example : tests check_fa0ffd2b5a0f_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十一条（节选）　任何单位和个人不得拆除、覆盖、擅自移动、涂改和损坏饮用水水源保护区地理界标、警示标志、隔离防护设施或者监控设备。
普遍禁止
-/
def check_fa0ffd2b5a0f_41 : Rule := ⟨.publicActors, "任何单位和个人", "拆除、覆盖、擅自移动、涂改和损坏饮用水水源保护区地理界标、警示标志、隔离防护设施或者监控设备", true⟩
theorem rule_fa0ffd2b5a0f_41 (xs : List Entry) :
    review check_fa0ffd2b5a0f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa0ffd2b5a0f_41 x :=
  witness _ _
example : tests check_fa0ffd2b5a0f_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十条（节选）　各级人民政府应当为村级河长湖长提供必要工作条件。
各级职责
-/
def check_acca8ae37184_10 : Rule := ⟨.localLevels, "各级人民政府", "为村级河长湖长提供必要工作条件", false⟩
theorem rule_acca8ae37184_10 (xs : List Entry) :
    review check_acca8ae37184_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acca8ae37184_10 x :=
  witness _ _
example : tests check_acca8ae37184_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十九条（节选）　县级以上人民政府应当组织河湖长制相关成员单位建立联合执法机制。
县级以上职责
-/
def check_acca8ae37184_19 : Rule := ⟨.countyUp, "县级以上人民政府", "组织河湖长制相关成员单位建立联合执法机制", false⟩
theorem rule_acca8ae37184_19 (xs : List Entry) :
    review check_acca8ae37184_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acca8ae37184_19 x :=
  witness _ _
example : tests check_acca8ae37184_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第六条（节选）　县级以上人民政府应当设置河长制办公室，乡镇人民政府、街道办事处根据实际需要明确负责河长制工作的机构。
县级以上职责
-/
def check_0a4d2fb00dff_6 : Rule := ⟨.countyUp, "县级以上人民政府", "设置河长制办公室，乡镇人民政府、街道办事处根据实际需要明确负责河长制工作的机构", false⟩
theorem rule_0a4d2fb00dff_6 (xs : List Entry) :
    review check_0a4d2fb00dff_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a4d2fb00dff_6 x :=
  witness _ _
example : tests check_0a4d2fb00dff_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十七条（节选）　任何单位和个人不得擅自移动、损毁界桩、标示牌和公示牌。
普遍禁止
-/
def check_0a4d2fb00dff_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁界桩、标示牌和公示牌", true⟩
theorem rule_0a4d2fb00dff_17 (xs : List Entry) :
    review check_0a4d2fb00dff_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a4d2fb00dff_17 x :=
  witness _ _
example : tests check_0a4d2fb00dff_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第六条（节选）　村民委员会、居民委员会应当协助做好本村、居所在河段的采砂管理工作。
村居委员会职责
-/
def check_bdb86caab565_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好本村、居所在河段的采砂管理工作", false⟩
theorem rule_bdb86caab565_6 (xs : List Entry) :
    review check_bdb86caab565_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb86caab565_6 x :=
  witness _ _
example : tests check_bdb86caab565_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协同做好法律援助工作。
乡镇和街道职责
-/
def check_722b769ff7dd_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协同做好法律援助工作", false⟩
theorem rule_722b769ff7dd_4 (xs : List Entry) :
    review check_722b769ff7dd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_722b769ff7dd_4 x :=
  witness _ _
example : tests check_722b769ff7dd_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第四条（节选）　居民委员会、村民委员会应当配合有关国家机关，向居民、村民开展法治宣传教育。
村居委员会职责
-/
def check_b7dbaa5b76f6_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合有关国家机关，向居民、村民开展法治宣传教育", false⟩
theorem rule_b7dbaa5b76f6_4 (xs : List Entry) :
    review check_b7dbaa5b76f6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7dbaa5b76f6_4 x :=
  witness _ _
example : tests check_b7dbaa5b76f6_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第八条（节选）　县级以上人民政府应当建立落实普法责任制部门联席会议制度，协调解决实行普法责任制工作中的重大问题。
县级以上职责
-/
def check_b7dbaa5b76f6_8 : Rule := ⟨.countyUp, "县级以上人民政府", "建立落实普法责任制部门联席会议制度，协调解决实行普法责任制工作中的重大问题", false⟩
theorem rule_b7dbaa5b76f6_8 (xs : List Entry) :
    review check_b7dbaa5b76f6_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7dbaa5b76f6_8 x :=
  witness _ _
example : tests check_b7dbaa5b76f6_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第十八条（节选）　县级以上人民政府公安、民政、人力资源社会保障、卫生等有关部门应当按照各自职责，依托用工单位和社区，加强对外来务工人员的法治宣传教育，建立岗前普法教育制度，增强外来务工人员的民主法治意识和依法维权意识。
县级以上职责
-/
def check_b7dbaa5b76f6_18 : Rule := ⟨.countyUp, "县级以上人民政府公安、民政、人力资源社会保障、卫生等有关部门", "按照各自职责，依托用工单位和社区，加强对外来务工人员的法治宣传教育，建立岗前普法教育制度，增强外来务工人员的民主法治意识和依法维权意识", false⟩
theorem rule_b7dbaa5b76f6_18 (xs : List Entry) :
    review check_b7dbaa5b76f6_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7dbaa5b76f6_18 x :=
  witness _ _
example : tests check_b7dbaa5b76f6_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第五条（节选）　各级人民政府应当将流动人口的服务管理工作纳入国民经济和社会发展规划，逐步实现基本公共服务均等化。
各级职责
-/
def check_a6d1dc385501_5 : Rule := ⟨.localLevels, "各级人民政府", "将流动人口的服务管理工作纳入国民经济和社会发展规划，逐步实现基本公共服务均等化", false⟩
theorem rule_a6d1dc385501_5 (xs : List Entry) :
    review check_a6d1dc385501_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d1dc385501_5 x :=
  witness _ _
example : tests check_a6d1dc385501_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十三条（节选）　任何单位和个人不得妨碍、阻挠测绘人员依法进行测绘活动。
普遍禁止
-/
def check_ba3a17fc959b_23 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍、阻挠测绘人员依法进行测绘活动", true⟩
theorem rule_ba3a17fc959b_23 (xs : List Entry) :
    review check_ba3a17fc959b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba3a17fc959b_23 x :=
  witness _ _
example : tests check_ba3a17fc959b_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十七条（节选）　县级以上人民政府测绘行政主管部门应当将测绘年度统计结果报上一级测绘行政主管部门。
县级以上职责
-/
def check_ba3a17fc959b_27 : Rule := ⟨.countyUp, "县级以上人民政府测绘行政主管部门", "将测绘年度统计结果报上一级测绘行政主管部门", false⟩
theorem rule_ba3a17fc959b_27 (xs : List Entry) :
    review check_ba3a17fc959b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba3a17fc959b_27 x :=
  witness _ _
example : tests check_ba3a17fc959b_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第二十一条（节选）　县级以上人民政府应当鼓励、支持海洋捕捞渔业船舶所有人，淘汰中、小型海洋捕捞渔业船舶，发展大型海洋捕捞渔业船舶，增强从事外海和远洋渔业捕捞生产能力。
县级以上职责
-/
def check_1f04223f90c3_21 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励、支持海洋捕捞渔业船舶所有人，淘汰中、小型海洋捕捞渔业船舶，发展大型海洋捕捞渔业船舶，增强从事外海和远洋渔业捕捞生产能力", false⟩
theorem rule_1f04223f90c3_21 (xs : List Entry) :
    review check_1f04223f90c3_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f04223f90c3_21 x :=
  witness _ _
example : tests check_1f04223f90c3_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第二十八条（节选）　县级以上人民政府港口行政管理部门应当依法制定可能危及社会公共利益的港口危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系。
县级以上职责
-/
def check_5cb5fa1f73a2_28 : Rule := ⟨.countyUp, "县级以上人民政府港口行政管理部门", "依法制定可能危及社会公共利益的港口危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系", false⟩
theorem rule_5cb5fa1f73a2_28 (xs : List Entry) :
    review check_5cb5fa1f73a2_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cb5fa1f73a2_28 x :=
  witness _ _
example : tests check_5cb5fa1f73a2_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第十二条（节选）　县级以上人民政府能源管理部门、燃气管理部门应当推动气源企业与燃气经营者共同做好燃气的供应保障，按照燃气发展规划推动储气设施建设。
县级以上职责
-/
def check_73217265eb57_12 : Rule := ⟨.countyUp, "县级以上人民政府能源管理部门、燃气管理部门", "推动气源企业与燃气经营者共同做好燃气的供应保障，按照燃气发展规划推动储气设施建设", false⟩
theorem rule_73217265eb57_12 (xs : List Entry) :
    review check_73217265eb57_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73217265eb57_12 x :=
  witness _ _
example : tests check_73217265eb57_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第十八条（节选）　各级人民政府应当加强生活饮用水卫生设施建设和管理，推进城市供水管网向农村延伸和农村生活饮用水工程建设。
各级职责
-/
def check_27e71cb82a11_18 : Rule := ⟨.localLevels, "各级人民政府", "加强生活饮用水卫生设施建设和管理，推进城市供水管网向农村延伸和农村生活饮用水工程建设", false⟩
theorem rule_27e71cb82a11_18 (xs : List Entry) :
    review check_27e71cb82a11_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27e71cb82a11_18 x :=
  witness _ _
example : tests check_27e71cb82a11_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十九条（节选）　各级人民政府应当制定厕所建设管理专项规划和年度工作计划，提出工作目标和任务，制定相应管理办法，明确相关部门职责。
各级职责
-/
def check_27e71cb82a11_29 : Rule := ⟨.localLevels, "各级人民政府", "制定厕所建设管理专项规划和年度工作计划，提出工作目标和任务，制定相应管理办法，明确相关部门职责", false⟩
theorem rule_27e71cb82a11_29 (xs : List Entry) :
    review check_27e71cb82a11_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27e71cb82a11_29 x :=
  witness _ _
example : tests check_27e71cb82a11_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十二条（节选）　各级人民政府及有关部门应当建立健全行政执法违法行为投诉举报处理机制，健全涉企收费长效监管和拖欠企业账款清偿长效机制，依法处理侵犯企业和企业经营者合法权益的行为。
各级职责
-/
def check_ddb64f830ec8_32 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "建立健全行政执法违法行为投诉举报处理机制，健全涉企收费长效监管和拖欠企业账款清偿长效机制，依法处理侵犯企业和企业经营者合法权益的行为", false⟩
theorem rule_ddb64f830ec8_32 (xs : List Entry) :
    review check_ddb64f830ec8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddb64f830ec8_32 x :=
  witness _ _
example : tests check_ddb64f830ec8_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十五条（节选）　县级以上人民政府及有关部门应当完善企业国际化经营的公共服务，支持和引导企业依法合规开展投资经营等活动，为企业识别和规避境外投资风险、维护合法权益提供帮助。
县级以上职责
-/
def check_ddb64f830ec8_35 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "完善企业国际化经营的公共服务，支持和引导企业依法合规开展投资经营等活动，为企业识别和规避境外投资风险、维护合法权益提供帮助", false⟩
theorem rule_ddb64f830ec8_35 (xs : List Entry) :
    review check_ddb64f830ec8_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddb64f830ec8_35 x :=
  witness _ _
example : tests check_ddb64f830ec8_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好生态环境教育工作。
乡镇和街道职责
-/
def check_0e0f04755d60_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好生态环境教育工作", false⟩
theorem rule_0e0f04755d60_5 (xs : List Entry) :
    review check_0e0f04755d60_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e0f04755d60_5 x :=
  witness _ _
example : tests check_0e0f04755d60_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障部门应当公开社会保障卡经办业务的办理指南、服务网点等信息，完善基层服务网点，多渠道提供申领、挂失、补换、注销等服务，实现线上线下办理和本省行政区域内跨地区办理。
县级以上职责
-/
def check_c0f52610da60_5 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "公开社会保障卡经办业务的办理指南、服务网点等信息，完善基层服务网点，多渠道提供申领、挂失、补换、注销等服务，实现线上线下办理和本省行政区域内跨地区办理", false⟩
theorem rule_c0f52610da60_5 (xs : List Entry) :
    review check_c0f52610da60_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0f52610da60_5 x :=
  witness _ _
example : tests check_c0f52610da60_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第十一条（节选）　县级以上人民政府人力资源社会保障部门及有关部门、合作金融机构应当通过应用场所、服务网点、线上平台和电话热线等，提供用卡咨询、业务引导和投诉受理等服务。
县级以上职责
-/
def check_c0f52610da60_11 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门及有关部门、合作金融机构", "通过应用场所、服务网点、线上平台和电话热线等，提供用卡咨询、业务引导和投诉受理等服务", false⟩
theorem rule_c0f52610da60_11 (xs : List Entry) :
    review check_c0f52610da60_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0f52610da60_11 x :=
  witness _ _
example : tests check_c0f52610da60_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十六条（节选）　县级以上人民政府医疗保障、财政、卫生健康、人力资源社会保障部门和保险监督管理部门应当建立健全医疗救助与基本医疗保险、大病保险相衔接的医疗费用结算机制，与即时结算系统数据对接，实现即时结算，为医疗救助对象提供便捷服务。
县级以上职责
-/
def check_8df9b92c80c1_36 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障、财政、卫生健康、人力资源社会保障部门和保险监督管理部门", "建立健全医疗救助与基本医疗保险、大病保险相衔接的医疗费用结算机制，与即时结算系统数据对接，实现即时结算，为医疗救助对象提供便捷服务", false⟩
theorem rule_8df9b92c80c1_36 (xs : List Entry) :
    review check_8df9b92c80c1_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8df9b92c80c1_36 x :=
  witness _ _
example : tests check_8df9b92c80c1_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十三条（节选）　乡镇人民政府、街道办事处应当主动了解本行政区域居民的生活状况，发现需要救助的困难家庭和个人，及时组织救助。
乡镇和街道职责
-/
def check_8df9b92c80c1_83 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "主动了解本行政区域居民的生活状况，发现需要救助的困难家庭和个人，及时组织救助", false⟩
theorem rule_8df9b92c80c1_83 (xs : List Entry) :
    review check_8df9b92c80c1_83 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8df9b92c80c1_83 x :=
  witness _ _
example : tests check_8df9b92c80c1_83 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第十六条（节选）　县级以上人民政府人力资源社会保障、教育主管部门应当按照各自职责将科学素质内容纳入职业教育课程和培训教材，加强对城镇劳动者科技教育培训，普及绿色发展、安全生产、信息技术等知识。
县级以上职责
-/
def check_f0bfc5e30677_16 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、教育主管部门", "按照各自职责将科学素质内容纳入职业教育课程和培训教材，加强对城镇劳动者科技教育培训，普及绿色发展、安全生产、信息技术等知识", false⟩
theorem rule_f0bfc5e30677_16 (xs : List Entry) :
    review check_f0bfc5e30677_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0bfc5e30677_16 x :=
  witness _ _
example : tests check_f0bfc5e30677_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第十八条（节选）　县级以上人民政府卫生健康主管部门应当加强健康教育体系建设，分级建立健全健康科普专家库、资料库，构建健康科普核心信息发布机制，建设健康科普平台和健康科普基地。
县级以上职责
-/
def check_f0bfc5e30677_18 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "加强健康教育体系建设，分级建立健全健康科普专家库、资料库，构建健康科普核心信息发布机制，建设健康科普平台和健康科普基地", false⟩
theorem rule_f0bfc5e30677_18 (xs : List Entry) :
    review check_f0bfc5e30677_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0bfc5e30677_18 x :=
  witness _ _
example : tests check_f0bfc5e30677_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第十九条（节选）　县级以上人民政府自然资源、水行政和生态环境主管部门应当加强土地资源、海洋资源、水资源、生态环境保护的科普工作，倡导绿色低碳发展，促进社会形成节约自然资源、保护生态环境的生产生活方式。
县级以上职责
-/
def check_f0bfc5e30677_19 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、水行政和生态环境主管部门", "加强土地资源、海洋资源、水资源、生态环境保护的科普工作，倡导绿色低碳发展，促进社会形成节约自然资源、保护生态环境的生产生活方式", false⟩
theorem rule_f0bfc5e30677_19 (xs : List Entry) :
    review check_f0bfc5e30677_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0bfc5e30677_19 x :=
  witness _ _
example : tests check_f0bfc5e30677_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当落实捐赠的税收优惠政策。
县级以上职责
-/
def check_f0bfc5e30677_48 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "落实捐赠的税收优惠政策", false⟩
theorem rule_f0bfc5e30677_48 (xs : List Entry) :
    review check_f0bfc5e30677_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0bfc5e30677_48 x :=
  witness _ _
example : tests check_f0bfc5e30677_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第五条（节选）　县级以上人民政府应当加强对科技创新工作的组织协调，将其纳入国民经济和社会发展规划，优化科技创新环境。
县级以上职责
-/
def check_85cd4dd0c58e_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对科技创新工作的组织协调，将其纳入国民经济和社会发展规划，优化科技创新环境", false⟩
theorem rule_85cd4dd0c58e_5 (xs : List Entry) :
    review check_85cd4dd0c58e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85cd4dd0c58e_5 x :=
  witness _ _
example : tests check_85cd4dd0c58e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第二十六条（节选）　县级以上人民政府科技、发展改革、工业和信息化等有关部门应当推动技术创新和成果转化平台建设，支持开展共性关键技术和工程化技术研究，推动科技成果应用示范和产业化。
县级以上职责
-/
def check_85cd4dd0c58e_26 : Rule := ⟨.countyUp, "县级以上人民政府科技、发展改革、工业和信息化等有关部门", "推动技术创新和成果转化平台建设，支持开展共性关键技术和工程化技术研究，推动科技成果应用示范和产业化", false⟩
theorem rule_85cd4dd0c58e_26 (xs : List Entry) :
    review check_85cd4dd0c58e_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85cd4dd0c58e_26 x :=
  witness _ _
example : tests check_85cd4dd0c58e_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第二十八条（节选）　县级以上人民政府有关部门应当加快专业镇建设，支持建设农业科技园区和农业科技创新平台，推进高等学校、科研机构、企业等开展农业新品种、新技术、新装备的研发和应用示范。
县级以上职责
-/
def check_85cd4dd0c58e_28 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加快专业镇建设，支持建设农业科技园区和农业科技创新平台，推进高等学校、科研机构、企业等开展农业新品种、新技术、新装备的研发和应用示范", false⟩
theorem rule_85cd4dd0c58e_28 (xs : List Entry) :
    review check_85cd4dd0c58e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85cd4dd0c58e_28 x :=
  witness _ _
example : tests check_85cd4dd0c58e_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十九条（节选）　县级以上人民政府应当完善科技人才发展机制，优化科技人才发展环境。
县级以上职责
-/
def check_85cd4dd0c58e_49 : Rule := ⟨.countyUp, "县级以上人民政府", "完善科技人才发展机制，优化科技人才发展环境", false⟩
theorem rule_85cd4dd0c58e_49 (xs : List Entry) :
    review check_85cd4dd0c58e_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85cd4dd0c58e_49 x :=
  witness _ _
example : tests check_85cd4dd0c58e_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第七十四条（节选）　县级以上人民政府应当引导社会培育创新精神，弘扬科学家精神、工匠精神，营造崇尚创新、求实奉献、追求卓越、宽容失败的创新环境。
县级以上职责
-/
def check_85cd4dd0c58e_74 : Rule := ⟨.countyUp, "县级以上人民政府", "引导社会培育创新精神，弘扬科学家精神、工匠精神，营造崇尚创新、求实奉献、追求卓越、宽容失败的创新环境", false⟩
theorem rule_85cd4dd0c58e_74 (xs : List Entry) :
    review check_85cd4dd0c58e_74 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85cd4dd0c58e_74 x :=
  witness _ _
example : tests check_85cd4dd0c58e_74 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第三条（节选）　县级以上人民政府应当健全基层应急管理组织体系，加强在人才、科技、装备、专业培训、业务指导等方面的支持，保障乡镇人民政府、街道办事处、居民委员会、村民委员会提升基层防范化解安全风险和处置突发事件能力。
县级以上职责
-/
def check_200647ffa78f_3 : Rule := ⟨.countyUp, "县级以上人民政府", "健全基层应急管理组织体系，加强在人才、科技、装备、专业培训、业务指导等方面的支持，保障乡镇人民政府、街道办事处、居民委员会、村民委员会提升基层防范化解安全风险和处置突发事件能力", false⟩
theorem rule_200647ffa78f_3 (xs : List Entry) :
    review check_200647ffa78f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_3 x :=
  witness _ _
example : tests check_200647ffa78f_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当明确专门工作力量，按照国家规定开展巡查巡护、隐患排查、信息传递、先期处置、组织群众疏散撤离等突发事件应对有关工作。
乡镇和街道职责
-/
def check_200647ffa78f_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确专门工作力量，按照国家规定开展巡查巡护、隐患排查、信息传递、先期处置、组织群众疏散撤离等突发事件应对有关工作", false⟩
theorem rule_200647ffa78f_12 (xs : List Entry) :
    review check_200647ffa78f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_12 x :=
  witness _ _
example : tests check_200647ffa78f_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十八条（节选）　县级以上人民政府应当根据区域安全风险情况和应急避难需求组织编制应急避难场所规划，合理规划布局，加强乡镇、街道和村、社区应急避难场所建设。
县级以上职责
-/
def check_200647ffa78f_18 : Rule := ⟨.countyUp, "县级以上人民政府", "根据区域安全风险情况和应急避难需求组织编制应急避难场所规划，合理规划布局，加强乡镇、街道和村、社区应急避难场所建设", false⟩
theorem rule_200647ffa78f_18 (xs : List Entry) :
    review check_200647ffa78f_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_18 x :=
  witness _ _
example : tests check_200647ffa78f_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第二十二条（节选）　县级以上人民政府应当组织应急管理、自然资源、住房城乡建设、交通运输、水利、农业农村、卫生健康以及气象、海事、地震等有关主管部门，按照国家规定对本行政区域内容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域进行调查、登记、风险评估，开展定期检查，实施动态监控，并责令有关单位采取安全防范措施。
县级以上职责
-/
def check_200647ffa78f_22 : Rule := ⟨.countyUp, "县级以上人民政府", "组织应急管理、自然资源、住房城乡建设、交通运输、水利、农业农村、卫生健康以及气象、海事、地震等有关主管部门，按照国家规定对本行政区域内容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域进行调查、登记、风险评估，开展定期检查，实施动态监控，并责令有关单位采取安全防范措施", false⟩
theorem rule_200647ffa78f_22 (xs : List Entry) :
    review check_200647ffa78f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_22 x :=
  witness _ _
example : tests check_200647ffa78f_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当将属地政府专职消防队纳入本区域应急救援力量体系，建立完善基层应急救援队伍和政府专职消防队统一调度指挥工作机制。
乡镇和街道职责
-/
def check_200647ffa78f_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将属地政府专职消防队纳入本区域应急救援力量体系，建立完善基层应急救援队伍和政府专职消防队统一调度指挥工作机制", false⟩
theorem rule_200647ffa78f_24 (xs : List Entry) :
    review check_200647ffa78f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_24 x :=
  witness _ _
example : tests check_200647ffa78f_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第二十六条（节选）　县级以上人民政府应当根据需要建设应急救援训练场地。
县级以上职责
-/
def check_200647ffa78f_26 : Rule := ⟨.countyUp, "县级以上人民政府", "根据需要建设应急救援训练场地", false⟩
theorem rule_200647ffa78f_26 (xs : List Entry) :
    review check_200647ffa78f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_26 x :=
  witness _ _
example : tests check_200647ffa78f_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第二十九条（节选）　各级人民政府应当根据实际情况加强应急物资实物储备，并通过企业协议代储、产能储备等多种方式，健全政府储备为主、社会储备为辅的应急物资储备模式。
各级职责
-/
def check_200647ffa78f_29 : Rule := ⟨.localLevels, "各级人民政府", "根据实际情况加强应急物资实物储备，并通过企业协议代储、产能储备等多种方式，健全政府储备为主、社会储备为辅的应急物资储备模式", false⟩
theorem rule_200647ffa78f_29 (xs : List Entry) :
    review check_200647ffa78f_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_29 x :=
  witness _ _
example : tests check_200647ffa78f_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当统筹应急物流力量建设与管理，完善应急物流干线运输和区域配送体系，发挥物流企业、即时配送企业等社会力量在应急运输保障中的积极作用。
县级以上职责
-/
def check_200647ffa78f_31 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "统筹应急物流力量建设与管理，完善应急物流干线运输和区域配送体系，发挥物流企业、即时配送企业等社会力量在应急运输保障中的积极作用", false⟩
theorem rule_200647ffa78f_31 (xs : List Entry) :
    review check_200647ffa78f_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_31 x :=
  witness _ _
example : tests check_200647ffa78f_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第三十五条（节选）　县级以上人民政府和应急管理、民航、卫生健康等有关主管部门应当推动构建航空应急救援体系，建设航空医疗救援应急设施，加强镇村直升机起降点布局和建设，拓展直升机、无人机等在应急救援、应急通信、应急指挥等领域的应用。
县级以上职责
-/
def check_200647ffa78f_35 : Rule := ⟨.countyUp, "县级以上人民政府和应急管理、民航、卫生健康等有关主管部门", "推动构建航空应急救援体系，建设航空医疗救援应急设施，加强镇村直升机起降点布局和建设，拓展直升机、无人机等在应急救援、应急通信、应急指挥等领域的应用", false⟩
theorem rule_200647ffa78f_35 (xs : List Entry) :
    review check_200647ffa78f_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_35 x :=
  witness _ _
example : tests check_200647ffa78f_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十六条（节选）　县级以上人民政府应当建立突发事件预警与应急响应联动机制和上下级应急响应协同机制。
县级以上职责
-/
def check_200647ffa78f_46 : Rule := ⟨.countyUp, "县级以上人民政府", "建立突发事件预警与应急响应联动机制和上下级应急响应协同机制", false⟩
theorem rule_200647ffa78f_46 (xs : List Entry) :
    review check_200647ffa78f_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_200647ffa78f_46 x :=
  witness _ _
example : tests check_200647ffa78f_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当根据指挥部和上级人民政府的统一部署，做好本区域的突发事件防范、应急处理工作。
乡镇和街道职责
-/
def check_e2a7e3873933_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据指挥部和上级人民政府的统一部署，做好本区域的突发事件防范、应急处理工作", false⟩
theorem rule_e2a7e3873933_7 (xs : List Entry) :
    review check_e2a7e3873933_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2a7e3873933_7 x :=
  witness _ _
example : tests check_e2a7e3873933_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第八条（节选）　县级以上人民政府及其商务、市场监督管理等部门应当加强对本地粤菜集体商标、公共品牌、地理标志等的宣传、保护，根据实际培育粤菜名店、名品、美食街（城）。
县级以上职责
-/
def check_d237fbc480b7_8 : Rule := ⟨.countyUp, "县级以上人民政府及其商务、市场监督管理等部门", "加强对本地粤菜集体商标、公共品牌、地理标志等的宣传、保护，根据实际培育粤菜名店、名品、美食街（城）", false⟩
theorem rule_d237fbc480b7_8 (xs : List Entry) :
    review check_d237fbc480b7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d237fbc480b7_8 x :=
  witness _ _
example : tests check_d237fbc480b7_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第九条（节选）　县级以上人民政府及其商务、市场监督管理、工业和信息化、交通运输等部门应当扶持发展连锁粤菜、粤菜食品工业，鼓励粤菜餐饮规模化、集团化、标准化、连锁化发展。
县级以上职责
-/
def check_d237fbc480b7_9 : Rule := ⟨.countyUp, "县级以上人民政府及其商务、市场监督管理、工业和信息化、交通运输等部门", "扶持发展连锁粤菜、粤菜食品工业，鼓励粤菜餐饮规模化、集团化、标准化、连锁化发展", false⟩
theorem rule_d237fbc480b7_9 (xs : List Entry) :
    review check_d237fbc480b7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d237fbc480b7_9 x :=
  witness _ _
example : tests check_d237fbc480b7_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十一条（节选）　县级以上人民政府农业农村、市场监督管理等部门应当挖掘与培育本地优质特色食材和康养饮食资源，加强原辅材料地理标志保护，推进粤菜特色原辅材料基地建设，带动种植、畜牧、水产等行业发展。
县级以上职责
-/
def check_d237fbc480b7_11 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监督管理等部门", "挖掘与培育本地优质特色食材和康养饮食资源，加强原辅材料地理标志保护，推进粤菜特色原辅材料基地建设，带动种植、畜牧、水产等行业发展", false⟩
theorem rule_d237fbc480b7_11 (xs : List Entry) :
    review check_d237fbc480b7_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d237fbc480b7_11 x :=
  witness _ _
example : tests check_d237fbc480b7_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十二条（节选）　县级以上人民政府及其农业农村、工业和信息化等部门应当根据本地特色农业优势和粤菜品牌优势，建立预制菜产业项目储备库，培育预制菜知名品牌和示范企业，开发本地粤菜产业资源。
县级以上职责
-/
def check_d237fbc480b7_12 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、工业和信息化等部门", "根据本地特色农业优势和粤菜品牌优势，建立预制菜产业项目储备库，培育预制菜知名品牌和示范企业，开发本地粤菜产业资源", false⟩
theorem rule_d237fbc480b7_12 (xs : List Entry) :
    review check_d237fbc480b7_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d237fbc480b7_12 x :=
  witness _ _
example : tests check_d237fbc480b7_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十三条（节选）　县级以上人民政府及其文化和旅游、商务等部门应当统筹规划粤菜美食与文化旅游发展，培育精品线路，发布美食地图，推动美食体验与历史文化、文化创意、自然生态、滨海休闲等文化旅游项目融合发展。
县级以上职责
-/
def check_d237fbc480b7_13 : Rule := ⟨.countyUp, "县级以上人民政府及其文化和旅游、商务等部门", "统筹规划粤菜美食与文化旅游发展，培育精品线路，发布美食地图，推动美食体验与历史文化、文化创意、自然生态、滨海休闲等文化旅游项目融合发展", false⟩
theorem rule_d237fbc480b7_13 (xs : List Entry) :
    review check_d237fbc480b7_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d237fbc480b7_13 x :=
  witness _ _
example : tests check_d237fbc480b7_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十九条（节选）　县级以上人民政府及其教育、人力资源社会保障等部门应当推动校企合作，鼓励粤菜企业接收普通高等学校、职业学校（含技工学校）、培训机构相关专业学生实习和毕业生就业见习。
县级以上职责
-/
def check_d237fbc480b7_19 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、人力资源社会保障等部门", "推动校企合作，鼓励粤菜企业接收普通高等学校、职业学校（含技工学校）、培训机构相关专业学生实习和毕业生就业见习", false⟩
theorem rule_d237fbc480b7_19 (xs : List Entry) :
    review check_d237fbc480b7_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d237fbc480b7_19 x :=
  witness _ _
example : tests check_d237fbc480b7_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第二十条（节选）　县级以上人民政府应当按照不低于核定规模，组织落实本级政府粮食储备，并根据政府粮食储备正常储存年限规定和品质变化情况等组织轮换。
县级以上职责
-/
def check_456221371312_20 : Rule := ⟨.countyUp, "县级以上人民政府", "按照不低于核定规模，组织落实本级政府粮食储备，并根据政府粮食储备正常储存年限规定和品质变化情况等组织轮换", false⟩
theorem rule_456221371312_20 (xs : List Entry) :
    review check_456221371312_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_456221371312_20 x :=
  witness _ _
example : tests check_456221371312_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十三条（节选）　县级以上人民政府应当按照核定的规模落实资金，并加强对粮食风险基金的监督管理，防止被挤占、截留、挪用。
县级以上职责
-/
def check_456221371312_33 : Rule := ⟨.countyUp, "县级以上人民政府", "按照核定的规模落实资金，并加强对粮食风险基金的监督管理，防止被挤占、截留、挪用", false⟩
theorem rule_456221371312_33 (xs : List Entry) :
    review check_456221371312_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_456221371312_33 x :=
  witness _ _
example : tests check_456221371312_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十六条（节选）　各级人民政府应当将红十字应急救援工作纳入政府灾害应急响应体系，根据实际需要将红十字备灾救灾中心或者物资库建设列入当地防灾减灾规划，依法保障红十字会组织社会力量执行应急救援任务。
各级职责
-/
def check_fc2036c8f60a_16 : Rule := ⟨.localLevels, "各级人民政府", "将红十字应急救援工作纳入政府灾害应急响应体系，根据实际需要将红十字备灾救灾中心或者物资库建设列入当地防灾减灾规划，依法保障红十字会组织社会力量执行应急救援任务", false⟩
theorem rule_fc2036c8f60a_16 (xs : List Entry) :
    review check_fc2036c8f60a_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc2036c8f60a_16 x :=
  witness _ _
example : tests check_fc2036c8f60a_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十一条（节选）　各级人民政府应当支持红十字会各类救援志愿者队伍建设，提高救援的能力和水平。
各级职责
-/
def check_fc2036c8f60a_21 : Rule := ⟨.localLevels, "各级人民政府", "支持红十字会各类救援志愿者队伍建设，提高救援的能力和水平", false⟩
theorem rule_fc2036c8f60a_21 (xs : List Entry) :
    review check_fc2036c8f60a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc2036c8f60a_21 x :=
  witness _ _
example : tests check_fc2036c8f60a_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十六条（节选）　任何组织和个人不得盗窃、损毁或者以其他方式侵害红十字会的财产。
普遍禁止
-/
def check_fc2036c8f60a_36 : Rule := ⟨.publicActors, "任何组织和个人", "盗窃、损毁或者以其他方式侵害红十字会的财产", true⟩
theorem rule_fc2036c8f60a_36 (xs : List Entry) :
    review check_fc2036c8f60a_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc2036c8f60a_36 x :=
  witness _ _
example : tests check_fc2036c8f60a_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第六条（节选）　各级人民政府、政府统计机构和有关部门应当加强统计信息化建设，推进互联网、大数据、云计算等现代信息技术在统计工作中的应用，构建安全、高效、便捷的统计信息化系统，提高统计资料搜集、处理、传输、存储、分析、共享和公开的信息化水平。
各级职责
-/
def check_61ad0282761c_6 : Rule := ⟨.localLevels, "各级人民政府、政府统计机构和有关部门", "加强统计信息化建设，推进互联网、大数据、云计算等现代信息技术在统计工作中的应用，构建安全、高效、便捷的统计信息化系统，提高统计资料搜集、处理、传输、存储、分析、共享和公开的信息化水平", false⟩
theorem rule_61ad0282761c_6 (xs : List Entry) :
    review check_61ad0282761c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61ad0282761c_6 x :=
  witness _ _
example : tests check_61ad0282761c_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十九条（节选）　任何单位和个人不得扣取、截留学生实习报酬、补贴。
普遍禁止
-/
def check_dcad5e46f835_39 : Rule := ⟨.publicActors, "任何单位和个人", "扣取、截留学生实习报酬、补贴", true⟩
theorem rule_dcad5e46f835_39 (xs : List Entry) :
    review check_dcad5e46f835_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcad5e46f835_39 x :=
  witness _ _
example : tests check_dcad5e46f835_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十四条（节选）　各级人民政府应当按照国家和省的规定通过财政补贴支持节能产品的推广和使用。
各级职责
-/
def check_50409fafc431_44 : Rule := ⟨.localLevels, "各级人民政府", "按照国家和省的规定通过财政补贴支持节能产品的推广和使用", false⟩
theorem rule_50409fafc431_44 (xs : List Entry) :
    review check_50409fafc431_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50409fafc431_44 x :=
  witness _ _
example : tests check_50409fafc431_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十二条（节选）　县级以上人民政府机构编制管理机关和监察机关应当建立健全机构编制监督检查协调机制，互相通报处理机构编制违法违纪行为信息。
县级以上职责
-/
def check_1606ed57b61b_32 : Rule := ⟨.countyUp, "县级以上人民政府机构编制管理机关和监察机关", "建立健全机构编制监督检查协调机制，互相通报处理机构编制违法违纪行为信息", false⟩
theorem rule_1606ed57b61b_32 (xs : List Entry) :
    review check_1606ed57b61b_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1606ed57b61b_32 x :=
  witness _ _
example : tests check_1606ed57b61b_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十六条（节选）　县级以上人民政府机构编制管理机关应当接受本级人民代表大会及其常务委员会监督。
县级以上职责
-/
def check_1606ed57b61b_36 : Rule := ⟨.countyUp, "县级以上人民政府机构编制管理机关", "接受本级人民代表大会及其常务委员会监督", false⟩
theorem rule_1606ed57b61b_36 (xs : List Entry) :
    review check_1606ed57b61b_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1606ed57b61b_36 x :=
  witness _ _
example : tests check_1606ed57b61b_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第七条（节选）　各级人民政府及行政许可实施机关应当向社会公开行政许可目录，包括行政许可的项目、依据、实施机关等情况。
各级职责
-/
def check_dcb392ab084b_7 : Rule := ⟨.localLevels, "各级人民政府及行政许可实施机关", "向社会公开行政许可目录，包括行政许可的项目、依据、实施机关等情况", false⟩
theorem rule_dcb392ab084b_7 (xs : List Entry) :
    review check_dcb392ab084b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcb392ab084b_7 x :=
  witness _ _
example : tests check_dcb392ab084b_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第十八条（节选）　县级以上人民政府应当制定并公布本地区见义勇为人员奖励办法。
县级以上职责
-/
def check_7bee37c14c0c_18 : Rule := ⟨.countyUp, "县级以上人民政府", "制定并公布本地区见义勇为人员奖励办法", false⟩
theorem rule_7bee37c14c0c_18 (xs : List Entry) :
    review check_7bee37c14c0c_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7bee37c14c0c_18 x :=
  witness _ _
example : tests check_7bee37c14c0c_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第十九条（节选）　任何单位和个人不得在设置警示标志的地方设置广告及其他标牌。
普遍禁止
-/
def check_9798e26ad56c_19 : Rule := ⟨.publicActors, "任何单位和个人", "在设置警示标志的地方设置广告及其他标牌", true⟩
theorem rule_9798e26ad56c_19 (xs : List Entry) :
    review check_9798e26ad56c_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9798e26ad56c_19 x :=
  witness _ _
example : tests check_9798e26ad56c_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第六条（节选）　任何单位和个人不得封锁或者垄断道路运输市场。
普遍禁止
-/
def check_853061e5b1f4_6 : Rule := ⟨.publicActors, "任何单位和个人", "封锁或者垄断道路运输市场", true⟩
theorem rule_853061e5b1f4_6 (xs : List Entry) :
    review check_853061e5b1f4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_853061e5b1f4_6 x :=
  witness _ _
example : tests check_853061e5b1f4_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第四条（节选）　县级以上地方人民政府应当加强野生动物及其栖息地保护，制定保护规划，健全保护管理体系和目标责任制，纳入生态文明建设考核体系，将保护经费纳入同级财政预算。
县级以上职责
-/
def check_325032f06bc0_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强野生动物及其栖息地保护，制定保护规划，健全保护管理体系和目标责任制，纳入生态文明建设考核体系，将保护经费纳入同级财政预算", false⟩
theorem rule_325032f06bc0_4 (xs : List Entry) :
    review check_325032f06bc0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_325032f06bc0_4 x :=
  witness _ _
example : tests check_325032f06bc0_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十七条（节选）　县级以上人民政府、铁路监督管理机构应当依照《铁路安全管理条例》的规定，组织划定铁路线路安全保护区并向社会公告。
县级以上职责
-/
def check_e0da50bc38ba_17 : Rule := ⟨.countyUp, "县级以上人民政府、铁路监督管理机构", "依照《铁路安全管理条例》的规定，组织划定铁路线路安全保护区并向社会公告", false⟩
theorem rule_e0da50bc38ba_17 (xs : List Entry) :
    review check_e0da50bc38ba_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0da50bc38ba_17 x :=
  witness _ _
example : tests check_e0da50bc38ba_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四条（节选）　县级以上人民政府应当将防汛防旱防风工作纳入本级国民经济和社会发展规划，建立健全防汛防旱防风工作机制，提高防汛防旱防风指挥的信息化水平，将防汛防旱防风工作所需经费纳入本级财政预算。
县级以上职责
-/
def check_86217c80e785_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将防汛防旱防风工作纳入本级国民经济和社会发展规划，建立健全防汛防旱防风工作机制，提高防汛防旱防风指挥的信息化水平，将防汛防旱防风工作所需经费纳入本级财政预算", false⟩
theorem rule_86217c80e785_4 (xs : List Entry) :
    review check_86217c80e785_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86217c80e785_4 x :=
  witness _ _
example : tests check_86217c80e785_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当以村民委员会、居民委员会为单元，划分责任网格区，明确并公布预警转移责任人。
乡镇和街道职责
-/
def check_86217c80e785_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "以村民委员会、居民委员会为单元，划分责任网格区，明确并公布预警转移责任人", false⟩
theorem rule_86217c80e785_15 (xs : List Entry) :
    review check_86217c80e785_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86217c80e785_15 x :=
  witness _ _
example : tests check_86217c80e785_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当及时通知辖区内村民委员会、居民委员会和机关、企业事业单位。
乡镇和街道职责
-/
def check_86217c80e785_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "及时通知辖区内村民委员会、居民委员会和机关、企业事业单位", false⟩
theorem rule_86217c80e785_32 (xs : List Entry) :
    review check_86217c80e785_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86217c80e785_32 x :=
  witness _ _
example : tests check_86217c80e785_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十九条（节选）　任何单位和个人不得截留、挤占、挪用、私分防汛防旱防风抢险救援物资。
普遍禁止
-/
def check_86217c80e785_49 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挤占、挪用、私分防汛防旱防风抢险救援物资", true⟩
theorem rule_86217c80e785_49 (xs : List Entry) :
    review check_86217c80e785_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86217c80e785_49 x :=
  witness _ _
example : tests check_86217c80e785_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第七条（节选）　各级人民政府应当加强防震减灾宣传教育，增强全社会防震减灾意识，提高公民的防震避震和自救互救能力。
各级职责
-/
def check_eb38f7e91d65_7 : Rule := ⟨.localLevels, "各级人民政府", "加强防震减灾宣传教育，增强全社会防震减灾意识，提高公民的防震避震和自救互救能力", false⟩
theorem rule_eb38f7e91d65_7 (xs : List Entry) :
    review check_eb38f7e91d65_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb38f7e91d65_7 x :=
  witness _ _
example : tests check_eb38f7e91d65_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第九条（节选）　各级人民政府应当将本行政区域内的地震烈度速报系统建设纳入同级地震监测台网规划，支持全省地震烈度速报系统建设。
各级职责
-/
def check_eb38f7e91d65_9 : Rule := ⟨.localLevels, "各级人民政府", "将本行政区域内的地震烈度速报系统建设纳入同级地震监测台网规划，支持全省地震烈度速报系统建设", false⟩
theorem rule_eb38f7e91d65_9 (xs : List Entry) :
    review check_eb38f7e91d65_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb38f7e91d65_9 x :=
  witness _ _
example : tests check_eb38f7e91d65_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十六条（节选）　县级以上人民政府地震工作主管部门应当建立异常信息处理制度，及时组织调查核实所收到的可能与地震有关的异常信息，并视情况公开核实结果。
县级以上职责
-/
def check_eb38f7e91d65_16 : Rule := ⟨.countyUp, "县级以上人民政府地震工作主管部门", "建立异常信息处理制度，及时组织调查核实所收到的可能与地震有关的异常信息，并视情况公开核实结果", false⟩
theorem rule_eb38f7e91d65_16 (xs : List Entry) :
    review check_eb38f7e91d65_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb38f7e91d65_16 x :=
  witness _ _
example : tests check_eb38f7e91d65_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第四条（节选）　县级以上人民政府应当设立非物质文化遗产保护专项资金，用于本行政区域内非物质文化遗产的调查、传承、传播、濒危项目抢救等保护、保存工作。
县级以上职责
-/
def check_f545c813c3d9_4 : Rule := ⟨.countyUp, "县级以上人民政府", "设立非物质文化遗产保护专项资金，用于本行政区域内非物质文化遗产的调查、传承、传播、濒危项目抢救等保护、保存工作", false⟩
theorem rule_f545c813c3d9_4 (xs : List Entry) :
    review check_f545c813c3d9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f545c813c3d9_4 x :=
  witness _ _
example : tests check_f545c813c3d9_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第三十六条（节选）　县级以上人民政府应当对与非物质文化遗产代表性项目直接关联的建筑物、场所、遗迹及其附属物划定保护范围，作出标志说明，建立专门档案，并在城乡规划和建设中采取有效措施予以保护。
县级以上职责
-/
def check_f545c813c3d9_36 : Rule := ⟨.countyUp, "县级以上人民政府", "对与非物质文化遗产代表性项目直接关联的建筑物、场所、遗迹及其附属物划定保护范围，作出标志说明，建立专门档案，并在城乡规划和建设中采取有效措施予以保护", false⟩
theorem rule_f545c813c3d9_36 (xs : List Entry) :
    review check_f545c813c3d9_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f545c813c3d9_36 x :=
  witness _ _
example : tests check_f545c813c3d9_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十三条（节选）　县级以上人民政府革命遗址保护主管部门应当指导和监督革命遗址保护管理人或者参与相关保护工作的社会力量最大限度地保持革命遗址本体及环境的原状。
县级以上职责
-/
def check_7bb08f1a1c01_23 : Rule := ⟨.countyUp, "县级以上人民政府革命遗址保护主管部门", "指导和监督革命遗址保护管理人或者参与相关保护工作的社会力量最大限度地保持革命遗址本体及环境的原状", false⟩
theorem rule_7bb08f1a1c01_23 (xs : List Entry) :
    review check_7bb08f1a1c01_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7bb08f1a1c01_23 x :=
  witness _ _
example : tests check_7bb08f1a1c01_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第七条（节选）　任何单位或者个人不得压制和打击报复检举人、控告人。
普遍禁止
-/
def check_591612901918_7 : Rule := ⟨.publicActors, "任何单位或者个人", "压制和打击报复检举人、控告人", true⟩
theorem rule_591612901918_7 (xs : List Entry) :
    review check_591612901918_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_591612901918_7 x :=
  witness _ _
example : tests check_591612901918_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三条（节选）　各级人民政府应当推动建立健全预防未成年人犯罪综合治理工作机制，加强城乡社区预防未成年人犯罪能力建设。
各级职责
-/
def check_f20e1015ece9_3 : Rule := ⟨.localLevels, "各级人民政府", "推动建立健全预防未成年人犯罪综合治理工作机制，加强城乡社区预防未成年人犯罪能力建设", false⟩
theorem rule_f20e1015ece9_3 (xs : List Entry) :
    review check_f20e1015ece9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_3 x :=
  witness _ _
example : tests check_f20e1015ece9_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当指导村民委员会、居民委员会做好预防未成年人犯罪工作。
乡镇和街道职责
-/
def check_f20e1015ece9_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "指导村民委员会、居民委员会做好预防未成年人犯罪工作", false⟩
theorem rule_f20e1015ece9_4 (xs : List Entry) :
    review check_f20e1015ece9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_4 x :=
  witness _ _
example : tests check_f20e1015ece9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第九条（节选）　县级以上人民政府、人民检察院、人民法院应当加强预防未成年人犯罪工作支持体系建设，培育、引导和规范有关社会组织、社会工作者参与预防未成年人犯罪工作。
县级以上职责
-/
def check_f20e1015ece9_9 : Rule := ⟨.countyUp, "县级以上人民政府、人民检察院、人民法院", "加强预防未成年人犯罪工作支持体系建设，培育、引导和规范有关社会组织、社会工作者参与预防未成年人犯罪工作", false⟩
theorem rule_f20e1015ece9_9 (xs : List Entry) :
    review check_f20e1015ece9_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_9 x :=
  witness _ _
example : tests check_f20e1015ece9_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当统筹辖区内的社区服务中心、党群服务中心、新时代文明实践中心、青少年活动中心、法治教育实践基地、企业事业单位等资源，设置至少一处预防未成年人犯罪服务站点，为专业服务机构等开展预防未成年人犯罪工作提供条件。
乡镇和街道职责
-/
def check_f20e1015ece9_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "统筹辖区内的社区服务中心、党群服务中心、新时代文明实践中心、青少年活动中心、法治教育实践基地、企业事业单位等资源，设置至少一处预防未成年人犯罪服务站点，为专业服务机构等开展预防未成年人犯罪工作提供条件", false⟩
theorem rule_f20e1015ece9_12 (xs : List Entry) :
    review check_f20e1015ece9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_12 x :=
  witness _ _
example : tests check_f20e1015ece9_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第二十八条（节选）　居民委员会、村民委员会应当配合有关部门和乡镇人民政府、街道办事处开展预防未成年人犯罪的法治宣传教育活动，引导未成年人参与健康有益的活动。
村居委员会职责
-/
def check_f20e1015ece9_28 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合有关部门和乡镇人民政府、街道办事处开展预防未成年人犯罪的法治宣传教育活动，引导未成年人参与健康有益的活动", false⟩
theorem rule_f20e1015ece9_28 (xs : List Entry) :
    review check_f20e1015ece9_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_28 x :=
  witness _ _
example : tests check_f20e1015ece9_28 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十七条（节选）　居民委员会、村民委员会应当协助维护学校周边的社会治安秩序。
村居委员会职责
-/
def check_f20e1015ece9_37 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助维护学校周边的社会治安秩序", false⟩
theorem rule_f20e1015ece9_37 (xs : List Entry) :
    review check_f20e1015ece9_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_37 x :=
  witness _ _
example : tests check_f20e1015ece9_37 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十五条（节选）　县级以上人民政府教育行政、人力资源社会保障部门应当加强专门学校师资队伍建设，建立健全适用于专门学校教师职称评审、岗位聘用、奖励激励的相关机制，完善绩效考核制度，在绩效工资核定时予以倾斜。
县级以上职责
-/
def check_f20e1015ece9_45 : Rule := ⟨.countyUp, "县级以上人民政府教育行政、人力资源社会保障部门", "加强专门学校师资队伍建设，建立健全适用于专门学校教师职称评审、岗位聘用、奖励激励的相关机制，完善绩效考核制度，在绩效工资核定时予以倾斜", false⟩
theorem rule_f20e1015ece9_45 (xs : List Entry) :
    review check_f20e1015ece9_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20e1015ece9_45 x :=
  witness _ _
example : tests check_f20e1015ece9_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助食品药品监督管理部门监督管理本行政区域的食品小作坊和食品摊贩的食品安全。
乡镇和街道职责
-/
def check_3a2b557dc59b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助食品药品监督管理部门监督管理本行政区域的食品小作坊和食品摊贩的食品安全", false⟩
theorem rule_3a2b557dc59b_5 (xs : List Entry) :
    review check_3a2b557dc59b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a2b557dc59b_5 x :=
  witness _ _
example : tests check_3a2b557dc59b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当按照方便群众生活、合理布局的原则，统筹规划，划定食品摊贩经营区域和确定经营时段。
乡镇和街道职责
-/
def check_3a2b557dc59b_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照方便群众生活、合理布局的原则，统筹规划，划定食品摊贩经营区域和确定经营时段", false⟩
theorem rule_3a2b557dc59b_18 (xs : List Entry) :
    review check_3a2b557dc59b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a2b557dc59b_18 x :=
  witness _ _
example : tests check_3a2b557dc59b_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当将食品摊贩集中经营区域、路段和时段的规划设置、摊位数量等信息向社会公开。
乡镇和街道职责
-/
def check_3a2b557dc59b_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将食品摊贩集中经营区域、路段和时段的规划设置、摊位数量等信息向社会公开", false⟩
theorem rule_3a2b557dc59b_20 (xs : List Entry) :
    review check_3a2b557dc59b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a2b557dc59b_20 x :=
  witness _ _
example : tests check_3a2b557dc59b_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
