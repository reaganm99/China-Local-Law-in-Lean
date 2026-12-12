import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第六条（节选）　本市鼓励在建设工程中采用先进施工安全技术，创建施工安全标准化示范工程，推进建设工程施工安全的科学管理，全面提高施工安全管理水平。
政策表述与事项
-/
def check_a0e88c5e36be_6 : Rule := ⟨"本市", [.encourage], .none, "在建设工程中采用先进施工安全技术，创建施工安全标准化示范工程，推进建设工程施工安全的科学管理，全面提高施工安全管理水平"⟩
theorem rule_a0e88c5e36be_6 (e : Evidence) (cs : List Claim) :
    review check_a0e88c5e36be_6 e cs = .matchesText ↔ applies check_a0e88c5e36be_6 e cs :=
  matches_iff check_a0e88c5e36be_6 e cs
example : tests check_a0e88c5e36be_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十一条（节选）　鼓励和支持机关、团体、企业事业单位、社会组织等成立志愿服务队伍，开展专业志愿服务活动。
政策表述与事项
-/
def check_b53dc4842997_21 : Rule := ⟨"", [.encourage, .support], .none, "机关、团体、企业事业单位、社会组织等成立志愿服务队伍，开展专业志愿服务活动"⟩
theorem rule_b53dc4842997_21 (e : Evidence) (cs : List Claim) :
    review check_b53dc4842997_21 e cs = .matchesText ↔ applies check_b53dc4842997_21 e cs :=
  matches_iff check_b53dc4842997_21 e cs
example : tests check_b53dc4842997_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四十二条（节选）　鼓励保险机构设置符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供保险服务。
政策表述与事项
-/
def check_b53dc4842997_42 : Rule := ⟨"", [.encourage], .none, "保险机构设置符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供保险服务"⟩
theorem rule_b53dc4842997_42 (e : Evidence) (cs : List Claim) :
    review check_b53dc4842997_42 e cs = .matchesText ↔ applies check_b53dc4842997_42 e cs :=
  matches_iff check_b53dc4842997_42 e cs
example : tests check_b53dc4842997_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十四条（节选）　鼓励社会保障卡合作金融机构依托社会保障卡的金融功能，为持卡人提供优惠和便利服务。
政策表述与事项
-/
def check_40bc20663135_14 : Rule := ⟨"", [.encourage], .none, "社会保障卡合作金融机构依托社会保障卡的金融功能，为持卡人提供优惠和便利服务"⟩
theorem rule_40bc20663135_14 (e : Evidence) (cs : List Claim) :
    review check_40bc20663135_14 e cs = .matchesText ↔ applies check_40bc20663135_14 e cs :=
  matches_iff check_40bc20663135_14 e cs
example : tests check_40bc20663135_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十六条（节选）　本市鼓励建设基于大数据、人工智能、云计算、区块链等现代信息技术的基础设施，推进装卸、运输、仓储等环节自动化、智能化改造升级和新一代自动化码头建设；
政策表述与事项
-/
def check_72f30b0c0fa3_16 : Rule := ⟨"本市", [.encourage], .none, "建设基于大数据、人工智能、云计算、区块链等现代信息技术的基础设施，推进装卸、运输、仓储等环节自动化、智能化改造升级和新一代自动化码头建设"⟩
theorem rule_72f30b0c0fa3_16 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_16 e cs = .matchesText ↔ applies check_72f30b0c0fa3_16 e cs :=
  matches_iff check_72f30b0c0fa3_16 e cs
example : tests check_72f30b0c0fa3_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十七条（节选）　本市支持建设智慧化经营管理平台，推动港航生产要素集约化管理，对接国际贸易单一窗口，推行电子单证、线上受理、网上结算等互联网服务，实现港口作业单证无纸化、全程一站式服务。
政策表述与事项
-/
def check_72f30b0c0fa3_17 : Rule := ⟨"本市", [.support], .none, "建设智慧化经营管理平台，推动港航生产要素集约化管理，对接国际贸易单一窗口，推行电子单证、线上受理、网上结算等互联网服务，实现港口作业单证无纸化、全程一站式服务"⟩
theorem rule_72f30b0c0fa3_17 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_17 e cs = .matchesText ↔ applies check_72f30b0c0fa3_17 e cs :=
  matches_iff check_72f30b0c0fa3_17 e cs
example : tests check_72f30b0c0fa3_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十九条（节选）　本市支持高水平航运科技研发平台建设，构建产、学、研、用协同创新机制，提升航运科技水平。
政策表述与事项
-/
def check_72f30b0c0fa3_19 : Rule := ⟨"本市", [.support], .none, "高水平航运科技研发平台建设，构建产、学、研、用协同创新机制，提升航运科技水平"⟩
theorem rule_72f30b0c0fa3_19 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_19 e cs = .matchesText ↔ applies check_72f30b0c0fa3_19 e cs :=
  matches_iff check_72f30b0c0fa3_19 e cs
example : tests check_72f30b0c0fa3_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十条（节选）　本市鼓励港航相关企业、物流企业、铁路运输企业等以资本融合、资源共享为纽带，组建多式联运专业化经营主体，开发运营服务产品。
政策表述与事项
-/
def check_72f30b0c0fa3_30 : Rule := ⟨"本市", [.encourage], .none, "港航相关企业、物流企业、铁路运输企业等以资本融合、资源共享为纽带，组建多式联运专业化经营主体，开发运营服务产品"⟩
theorem rule_72f30b0c0fa3_30 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_30 e cs = .matchesText ↔ applies check_72f30b0c0fa3_30 e cs :=
  matches_iff check_72f30b0c0fa3_30 e cs
example : tests check_72f30b0c0fa3_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十二条（节选）　鼓励本市航运组织积极参与国际航运规则制定，提高天津北方国际航运枢纽的国际影响力。
政策表述与事项
-/
def check_72f30b0c0fa3_32 : Rule := ⟨"", [.encourage], .none, "本市航运组织积极参与国际航运规则制定，提高天津北方国际航运枢纽的国际影响力"⟩
theorem rule_72f30b0c0fa3_32 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_32 e cs = .matchesText ↔ applies check_72f30b0c0fa3_32 e cs :=
  matches_iff check_72f30b0c0fa3_32 e cs
example : tests check_72f30b0c0fa3_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十三条（节选）　鼓励航运中介组织与技术服务、金融服务等组织开展合作经营，发展航运经纪业务。
政策表述与事项
-/
def check_72f30b0c0fa3_33 : Rule := ⟨"", [.encourage], .none, "航运中介组织与技术服务、金融服务等组织开展合作经营，发展航运经纪业务"⟩
theorem rule_72f30b0c0fa3_33 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_33 e cs = .matchesText ↔ applies check_72f30b0c0fa3_33 e cs :=
  matches_iff check_72f30b0c0fa3_33 e cs
example : tests check_72f30b0c0fa3_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十五条（节选）　支持航运企业开展自保、互保业务，推动船东互保组织在本市开展保赔业务。
政策表述与事项
-/
def check_72f30b0c0fa3_35 : Rule := ⟨"", [.support], .none, "航运企业开展自保、互保业务，推动船东互保组织在本市开展保赔业务"⟩
theorem rule_72f30b0c0fa3_35 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_35 e cs = .matchesText ↔ applies check_72f30b0c0fa3_35 e cs :=
  matches_iff check_72f30b0c0fa3_35 e cs
example : tests check_72f30b0c0fa3_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十六条（节选）　本市支持建设面向亚太和欧美等地区的国际采购、分拨、配送中心和国际物流运营中心，发展国际中转、国际采购配送、保税物流，做优冷链、商品汽车等专业物流。
政策表述与事项
-/
def check_72f30b0c0fa3_36 : Rule := ⟨"本市", [.support], .none, "建设面向亚太和欧美等地区的国际采购、分拨、配送中心和国际物流运营中心，发展国际中转、国际采购配送、保税物流，做优冷链、商品汽车等专业物流"⟩
theorem rule_72f30b0c0fa3_36 (e : Evidence) (cs : List Claim) :
    review check_72f30b0c0fa3_36 e cs = .matchesText ↔ applies check_72f30b0c0fa3_36 e cs :=
  matches_iff check_72f30b0c0fa3_36 e cs
example : tests check_72f30b0c0fa3_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十六条（节选）　鼓励和支持利用历史文化街区、名镇名村、名人故居、工商业遗址、老字号店铺、历史名校、历史风貌建筑等具有本市地方特色和历史文化内涵的场所，开发文化旅游项目和产品。
政策表述与事项
-/
def check_5945dc7423fb_16 : Rule := ⟨"", [.encourage, .support], .none, "利用历史文化街区、名镇名村、名人故居、工商业遗址、老字号店铺、历史名校、历史风貌建筑等具有本市地方特色和历史文化内涵的场所，开发文化旅游项目和产品"⟩
theorem rule_5945dc7423fb_16 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_16 e cs = .matchesText ↔ applies check_5945dc7423fb_16 e cs :=
  matches_iff check_5945dc7423fb_16 e cs
example : tests check_5945dc7423fb_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十七条（节选）　鼓励和支持在保护生态环境的前提下，依托湖泊、湿地、森林、绿色生态屏障等生态资源，开发生态体验、生态认知、生态教育等生态旅游项目和产品。
政策表述与事项
-/
def check_5945dc7423fb_17 : Rule := ⟨"", [.encourage, .support], .none, "在保护生态环境的前提下，依托湖泊、湿地、森林、绿色生态屏障等生态资源，开发生态体验、生态认知、生态教育等生态旅游项目和产品"⟩
theorem rule_5945dc7423fb_17 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_17 e cs = .matchesText ↔ applies check_5945dc7423fb_17 e cs :=
  matches_iff check_5945dc7423fb_17 e cs
example : tests check_5945dc7423fb_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十九条（节选）　鼓励和支持利用工业遗产、工业博物馆、现代工厂等工业文化特色资源，创建工业旅游示范基地，开发制造业认知和体验、工业科普、企业文化等旅游项目和产品。
政策表述与事项
-/
def check_5945dc7423fb_19 : Rule := ⟨"", [.encourage, .support], .none, "利用工业遗产、工业博物馆、现代工厂等工业文化特色资源，创建工业旅游示范基地，开发制造业认知和体验、工业科普、企业文化等旅游项目和产品"⟩
theorem rule_5945dc7423fb_19 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_19 e cs = .matchesText ↔ applies check_5945dc7423fb_19 e cs :=
  matches_iff check_5945dc7423fb_19 e cs
example : tests check_5945dc7423fb_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十条（节选）　鼓励和支持依托特色旅游资源，推进国际消费中心城市和区域商贸中心城市载体建设，打造商业与文化、旅游相融合的国际化地标商圈。
政策表述与事项
-/
def check_5945dc7423fb_20 : Rule := ⟨"", [.encourage, .support], .none, "依托特色旅游资源，推进国际消费中心城市和区域商贸中心城市载体建设，打造商业与文化、旅游相融合的国际化地标商圈"⟩
theorem rule_5945dc7423fb_20 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_20 e cs = .matchesText ↔ applies check_5945dc7423fb_20 e cs :=
  matches_iff check_5945dc7423fb_20 e cs
example : tests check_5945dc7423fb_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十一条（节选）　鼓励和支持结合乡村资源、山地资源、森林资源、水域资源、地热资源、冰雪资源、中医药资源等，开发采摘体验、森林观光、山地度假、水域休闲、冰雪娱乐、温泉疗养、中医药康养、自驾游等旅游产品。
政策表述与事项
-/
def check_5945dc7423fb_21 : Rule := ⟨"", [.encourage, .support], .none, "结合乡村资源、山地资源、森林资源、水域资源、地热资源、冰雪资源、中医药资源等，开发采摘体验、森林观光、山地度假、水域休闲、冰雪娱乐、温泉疗养、中医药康养、自驾游等旅游产品"⟩
theorem rule_5945dc7423fb_21 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_21 e cs = .matchesText ↔ applies check_5945dc7423fb_21 e cs :=
  matches_iff check_5945dc7423fb_21 e cs
example : tests check_5945dc7423fb_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十四条（节选）　本市鼓励各类市场主体通过资源整合、改革重组、收购兼并等方式投资旅游业，促进旅游投资主体多元化。
政策表述与事项
-/
def check_5945dc7423fb_24 : Rule := ⟨"本市", [.encourage], .none, "各类市场主体通过资源整合、改革重组、收购兼并等方式投资旅游业，促进旅游投资主体多元化"⟩
theorem rule_5945dc7423fb_24 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_24 e cs = .matchesText ↔ applies check_5945dc7423fb_24 e cs :=
  matches_iff check_5945dc7423fb_24 e cs
example : tests check_5945dc7423fb_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十五条（节选）　本市鼓励利用城市夜间景观、商业设施、剧院书场、特色餐饮等优势要素，丰富夜游海河、夜赏津曲、夜品津味等消费体验，规划建设夜间文化和旅游消费集聚区，提升夜间经济活跃度。
政策表述与事项
-/
def check_5945dc7423fb_35 : Rule := ⟨"本市", [.encourage], .none, "利用城市夜间景观、商业设施、剧院书场、特色餐饮等优势要素，丰富夜游海河、夜赏津曲、夜品津味等消费体验，规划建设夜间文化和旅游消费集聚区，提升夜间经济活跃度"⟩
theorem rule_5945dc7423fb_35 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_35 e cs = .matchesText ↔ applies check_5945dc7423fb_35 e cs :=
  matches_iff check_5945dc7423fb_35 e cs
example : tests check_5945dc7423fb_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十六条（节选）　本市鼓励利用具有天津特色的红色文化、历史文化、工业文化、商业文化、民俗文化、长城文化、运河文化等研学素材，创新开发研学旅游产品，开展研学旅游。
政策表述与事项
-/
def check_5945dc7423fb_36 : Rule := ⟨"本市", [.encourage], .none, "利用具有天津特色的红色文化、历史文化、工业文化、商业文化、民俗文化、长城文化、运河文化等研学素材，创新开发研学旅游产品，开展研学旅游"⟩
theorem rule_5945dc7423fb_36 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_36 e cs = .matchesText ↔ applies check_5945dc7423fb_36 e cs :=
  matches_iff check_5945dc7423fb_36 e cs
example : tests check_5945dc7423fb_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十九条（节选）　鼓励景区根据自身特点，梳理、挖掘景区的文化内涵，提升景区文化品位。
政策表述与事项
-/
def check_5945dc7423fb_49 : Rule := ⟨"", [.encourage], .none, "景区根据自身特点，梳理、挖掘景区的文化内涵，提升景区文化品位"⟩
theorem rule_5945dc7423fb_49 (e : Evidence) (cs : List Claim) :
    review check_5945dc7423fb_49 e cs = .matchesText ↔ applies check_5945dc7423fb_49 e cs :=
  matches_iff check_5945dc7423fb_49 e cs
example : tests check_5945dc7423fb_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十条（节选）　鼓励高等院校、科研院所、行业组织等加强未成年人保护理论研究和实践创新，开展未成年人保护专业服务活动，参与未成年人保护工作。
政策表述与事项
-/
def check_e3984df81cb9_10 : Rule := ⟨"", [.encourage], .none, "高等院校、科研院所、行业组织等加强未成年人保护理论研究和实践创新，开展未成年人保护专业服务活动，参与未成年人保护工作"⟩
theorem rule_e3984df81cb9_10 (e : Evidence) (cs : List Claim) :
    review check_e3984df81cb9_10 e cs = .matchesText ↔ applies check_e3984df81cb9_10 e cs :=
  matches_iff check_e3984df81cb9_10 e cs
example : tests check_e3984df81cb9_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十六条（节选）　本市鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_e3984df81cb9_36 : Rule := ⟨"本市", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_e3984df81cb9_36 (e : Evidence) (cs : List Claim) :
    review check_e3984df81cb9_36 e cs = .matchesText ↔ applies check_e3984df81cb9_36 e cs :=
  matches_iff check_e3984df81cb9_36 e cs
example : tests check_e3984df81cb9_36 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十八条（节选）　鼓励学校、家庭教育指导机构和其他社会组织依托家长学校、社区家长学校等公共服务设施，为未成年人的父母或者其他监护人提供公益性家庭教育指导服务。
政策表述与事项
-/
def check_e3984df81cb9_38 : Rule := ⟨"", [.encourage], .none, "学校、家庭教育指导机构和其他社会组织依托家长学校、社区家长学校等公共服务设施，为未成年人的父母或者其他监护人提供公益性家庭教育指导服务"⟩
theorem rule_e3984df81cb9_38 (e : Evidence) (cs : List Claim) :
    review check_e3984df81cb9_38 e cs = .matchesText ↔ applies check_e3984df81cb9_38 e cs :=
  matches_iff check_e3984df81cb9_38 e cs
example : tests check_e3984df81cb9_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第九条（节选）　鼓励、支持用于保障城市运行的车辆、大型场站内的非道路移动机械使用新能源，逐步淘汰高排放、高能耗的机动车和非道路移动机械。
政策表述与事项
-/
def check_2f951d25b636_9 : Rule := ⟨"", [.encourage, .support], .none, "用于保障城市运行的车辆、大型场站内的非道路移动机械使用新能源，逐步淘汰高排放、高能耗的机动车和非道路移动机械"⟩
theorem rule_2f951d25b636_9 (e : Evidence) (cs : List Claim) :
    review check_2f951d25b636_9 e cs = .matchesText ↔ applies check_2f951d25b636_9 e cs :=
  matches_iff check_2f951d25b636_9 e cs
example : tests check_2f951d25b636_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十二条（节选）　倡导燃油工程机械安装精准定位系统和实时排放监控装置，并与生态环境主管部门联网。
政策表述与事项
-/
def check_2f951d25b636_12 : Rule := ⟨"", [.advocate], .none, "燃油工程机械安装精准定位系统和实时排放监控装置，并与生态环境主管部门联网"⟩
theorem rule_2f951d25b636_12 (e : Evidence) (cs : List Claim) :
    review check_2f951d25b636_12 e cs = .matchesText ↔ applies check_2f951d25b636_12 e cs :=
  matches_iff check_2f951d25b636_12 e cs
example : tests check_2f951d25b636_12 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十五条（节选）　鼓励和支持生产企业和科研单位积极研发节能、减排新技术，生产节能环保型、新能源或者符合国家标准的低排放机动车和非道路移动机械。
政策表述与事项
-/
def check_2f951d25b636_15 : Rule := ⟨"", [.encourage, .support], .none, "生产企业和科研单位积极研发节能、减排新技术，生产节能环保型、新能源或者符合国家标准的低排放机动车和非道路移动机械"⟩
theorem rule_2f951d25b636_15 (e : Evidence) (cs : List Claim) :
    review check_2f951d25b636_15 e cs = .matchesText ↔ applies check_2f951d25b636_15 e cs :=
  matches_iff check_2f951d25b636_15 e cs
example : tests check_2f951d25b636_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第三十二条（节选）　鼓励对具备深度治理条件的柴油车加装或者更换符合要求的污染控制装置，并安装远程排放车载管理终端。
政策表述与事项
-/
def check_2f951d25b636_32 : Rule := ⟨"", [.encourage], .none, "对具备深度治理条件的柴油车加装或者更换符合要求的污染控制装置，并安装远程排放车载管理终端"⟩
theorem rule_2f951d25b636_32 (e : Evidence) (cs : List Claim) :
    review check_2f951d25b636_32 e cs = .matchesText ↔ applies check_2f951d25b636_32 e cs :=
  matches_iff check_2f951d25b636_32 e cs
example : tests check_2f951d25b636_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十一条（节选）　鼓励企业对标国际标准和国内外先进标准，基于创新技术成果和良好实践经验，制定高于推荐性标准相关技术要求的企业标准，支撑产品质量和服务水平提升。
政策表述与事项
-/
def check_59b6e4cc1dc8_21 : Rule := ⟨"", [.encourage], .none, "企业对标国际标准和国内外先进标准，基于创新技术成果和良好实践经验，制定高于推荐性标准相关技术要求的企业标准，支撑产品质量和服务水平提升"⟩
theorem rule_59b6e4cc1dc8_21 (e : Evidence) (cs : List Claim) :
    review check_59b6e4cc1dc8_21 e cs = .matchesText ↔ applies check_59b6e4cc1dc8_21 e cs :=
  matches_iff check_59b6e4cc1dc8_21 e cs
example : tests check_59b6e4cc1dc8_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十五条（节选）　鼓励企业对标先进标准，提高标准水平。
政策表述与事项
-/
def check_59b6e4cc1dc8_25 : Rule := ⟨"", [.encourage], .none, "企业对标先进标准，提高标准水平"⟩
theorem rule_59b6e4cc1dc8_25 (e : Evidence) (cs : List Claim) :
    review check_59b6e4cc1dc8_25 e cs = .matchesText ↔ applies check_59b6e4cc1dc8_25 e cs :=
  matches_iff check_59b6e4cc1dc8_25 e cs
example : tests check_59b6e4cc1dc8_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十六条（节选）　本市支持开展标准化试点示范工作，在高新技术、现代服务、社会管理、农业农村等领域创建标准化试点示范项目，推进标准实施应用。
政策表述与事项
-/
def check_59b6e4cc1dc8_26 : Rule := ⟨"本市", [.support], .none, "开展标准化试点示范工作，在高新技术、现代服务、社会管理、农业农村等领域创建标准化试点示范项目，推进标准实施应用"⟩
theorem rule_59b6e4cc1dc8_26 (e : Evidence) (cs : List Claim) :
    review check_59b6e4cc1dc8_26 e cs = .matchesText ↔ applies check_59b6e4cc1dc8_26 e cs :=
  matches_iff check_59b6e4cc1dc8_26 e cs
example : tests check_59b6e4cc1dc8_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第五条（节选）　本市鼓励和支持档案科学研究和技术创新，促进科技成果和现代信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步。
政策表述与事项
-/
def check_a01d2347a516_5 : Rule := ⟨"本市", [.encourage, .support], .none, "档案科学研究和技术创新，促进科技成果和现代信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步"⟩
theorem rule_a01d2347a516_5 (e : Evidence) (cs : List Claim) :
    review check_a01d2347a516_5 e cs = .matchesText ↔ applies check_a01d2347a516_5 e cs :=
  matches_iff check_a01d2347a516_5 e cs
example : tests check_a01d2347a516_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十六条（节选）　鼓励二级综合医疗机构设立康复科，为残疾人提供康复服务。
政策表述与事项
-/
def check_f1feda06fcc4_16 : Rule := ⟨"", [.encourage], .none, "二级综合医疗机构设立康复科，为残疾人提供康复服务"⟩
theorem rule_f1feda06fcc4_16 (e : Evidence) (cs : List Claim) :
    review check_f1feda06fcc4_16 e cs = .matchesText ↔ applies check_f1feda06fcc4_16 e cs :=
  matches_iff check_f1feda06fcc4_16 e cs
example : tests check_f1feda06fcc4_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十三条（节选）　鼓励民营经济组织积极参与京津冀区域一体化和京津同城化发展，对接北京市产业、金融、市场、人才等资源，加强与河北省生产要素对接，开展投资经营等活动。
政策表述与事项
-/
def check_faf73ea8e947_23 : Rule := ⟨"", [.encourage], .none, "民营经济组织积极参与京津冀区域一体化和京津同城化发展，对接北京市产业、金融、市场、人才等资源，加强与河北省生产要素对接，开展投资经营等活动"⟩
theorem rule_faf73ea8e947_23 (e : Evidence) (cs : List Claim) :
    review check_faf73ea8e947_23 e cs = .matchesText ↔ applies check_faf73ea8e947_23 e cs :=
  matches_iff check_faf73ea8e947_23 e cs
example : tests check_faf73ea8e947_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十三条（节选）　本市引导民营经济组织根据国家和本市战略需要、行业发展趋势和世界科技前沿，加强基础性、前沿性研究，开发关键核心技术、共性基础技术和前沿交叉技术。
政策表述与事项
-/
def check_faf73ea8e947_33 : Rule := ⟨"本市", [.guide], .none, "民营经济组织根据国家和本市战略需要、行业发展趋势和世界科技前沿，加强基础性、前沿性研究，开发关键核心技术、共性基础技术和前沿交叉技术"⟩
theorem rule_faf73ea8e947_33 (e : Evidence) (cs : List Claim) :
    review check_faf73ea8e947_33 e cs = .matchesText ↔ applies check_faf73ea8e947_33 e cs :=
  matches_iff check_faf73ea8e947_33 e cs
example : tests check_faf73ea8e947_33 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十六条（节选）　支持民营经济组织加强新技术应用，发挥技术市场、中介服务机构作用，通过产业化实施、许可转让、质押融资、作价入股等多种方式推动科技成果应用推广、转移转化。
政策表述与事项
-/
def check_faf73ea8e947_36 : Rule := ⟨"", [.support], .none, "民营经济组织加强新技术应用，发挥技术市场、中介服务机构作用，通过产业化实施、许可转让、质押融资、作价入股等多种方式推动科技成果应用推广、转移转化"⟩
theorem rule_faf73ea8e947_36 (e : Evidence) (cs : List Claim) :
    review check_faf73ea8e947_36 e cs = .matchesText ↔ applies check_faf73ea8e947_36 e cs :=
  matches_iff check_faf73ea8e947_36 e cs
example : tests check_faf73ea8e947_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十八条（节选）　鼓励民营经济组织深度融入与北京的科技创新协同和产业体系融合，深化与北京企业、高等学校、科研院所的交流合作，将企业制造研发优势与北京科技成果外溢需求相结合，提升技术承接转化能力。
政策表述与事项
-/
def check_faf73ea8e947_38 : Rule := ⟨"", [.encourage], .none, "民营经济组织深度融入与北京的科技创新协同和产业体系融合，深化与北京企业、高等学校、科研院所的交流合作，将企业制造研发优势与北京科技成果外溢需求相结合，提升技术承接转化能力"⟩
theorem rule_faf73ea8e947_38 (e : Evidence) (cs : List Claim) :
    review check_faf73ea8e947_38 e cs = .matchesText ↔ applies check_faf73ea8e947_38 e cs :=
  matches_iff check_faf73ea8e947_38 e cs
example : tests check_faf73ea8e947_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十条（节选）　支持民营经济组织加快数字化转型，依法参与数字化、智能化共性技术研发，参与数据中心、工业互联网等新型基础设施建设和应用创新，推动数字化赋能民营经济，促进数字经济和实体经济融合发展。
政策表述与事项
-/
def check_faf73ea8e947_40 : Rule := ⟨"", [.support], .none, "民营经济组织加快数字化转型，依法参与数字化、智能化共性技术研发，参与数据中心、工业互联网等新型基础设施建设和应用创新，推动数字化赋能民营经济，促进数字经济和实体经济融合发展"⟩
theorem rule_faf73ea8e947_40 (e : Evidence) (cs : List Claim) :
    review check_faf73ea8e947_40 e cs = .matchesText ↔ applies check_faf73ea8e947_40 e cs :=
  matches_iff check_faf73ea8e947_40 e cs
example : tests check_faf73ea8e947_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十七条（节选）　支持民营经济组织依法参与数据要素市场建设，依法合理使用数据，对开放的公共数据资源依法进行开发利用，增强数据要素共享性、普惠性、安全性，充分发挥数据赋能作用。
政策表述与事项
-/
def check_faf73ea8e947_47 : Rule := ⟨"", [.support], .none, "民营经济组织依法参与数据要素市场建设，依法合理使用数据，对开放的公共数据资源依法进行开发利用，增强数据要素共享性、普惠性、安全性，充分发挥数据赋能作用"⟩
theorem rule_faf73ea8e947_47 (e : Evidence) (cs : List Claim) :
    review check_faf73ea8e947_47 e cs = .matchesText ↔ applies check_faf73ea8e947_47 e cs :=
  matches_iff check_faf73ea8e947_47 e cs
example : tests check_faf73ea8e947_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第七条（节选）　本市鼓励和支持气候资源保护和开发利用相关领域的科学研究和技术攻关，推动人工智能、大数据、云计算等新技术与气候资源保护和开发利用深度融合，促进科技成果转化应用、先进技术推广。
政策表述与事项
-/
def check_b1d0296d60e2_7 : Rule := ⟨"本市", [.encourage, .support], .none, "气候资源保护和开发利用相关领域的科学研究和技术攻关，推动人工智能、大数据、云计算等新技术与气候资源保护和开发利用深度融合，促进科技成果转化应用、先进技术推广"⟩
theorem rule_b1d0296d60e2_7 (e : Evidence) (cs : List Claim) :
    review check_b1d0296d60e2_7 e cs = .matchesText ↔ applies check_b1d0296d60e2_7 e cs :=
  matches_iff check_b1d0296d60e2_7 e cs
example : tests check_b1d0296d60e2_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第七条（节选）　本市鼓励利用社会资本，通过市场化运作等方式，推动多元主体参与流域治理。
政策表述与事项
-/
def check_1565e1b7abde_7 : Rule := ⟨"本市", [.encourage], .none, "利用社会资本，通过市场化运作等方式，推动多元主体参与流域治理"⟩
theorem rule_1565e1b7abde_7 (e : Evidence) (cs : List Claim) :
    review check_1565e1b7abde_7 e cs = .matchesText ↔ applies check_1565e1b7abde_7 e cs :=
  matches_iff check_1565e1b7abde_7 e cs
example : tests check_1565e1b7abde_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第四十八条（节选）　本市鼓励在有效保护的前提下，推动永定河流域相关非物质文化遗产代表性项目与展览、展卖、展演等活动相结合，实现创造性转化、创新性发展。
政策表述与事项
-/
def check_1565e1b7abde_48 : Rule := ⟨"本市", [.encourage], .none, "在有效保护的前提下，推动永定河流域相关非物质文化遗产代表性项目与展览、展卖、展演等活动相结合，实现创造性转化、创新性发展"⟩
theorem rule_1565e1b7abde_48 (e : Evidence) (cs : List Claim) :
    review check_1565e1b7abde_48 e cs = .matchesText ↔ applies check_1565e1b7abde_48 e cs :=
  matches_iff check_1565e1b7abde_48 e cs
example : tests check_1565e1b7abde_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第九条（节选）　本市鼓励和支持群团组织、事业单位、社会组织在司法行政部门的指导下，依法提供法律援助。
政策表述与事项
-/
def check_8a4910fa2c92_9 : Rule := ⟨"本市", [.encourage, .support], .none, "群团组织、事业单位、社会组织在司法行政部门的指导下，依法提供法律援助"⟩
theorem rule_8a4910fa2c92_9 (e : Evidence) (cs : List Claim) :
    review check_8a4910fa2c92_9 e cs = .matchesText ↔ applies check_8a4910fa2c92_9 e cs :=
  matches_iff check_8a4910fa2c92_9 e cs
example : tests check_8a4910fa2c92_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十一条（节选）　鼓励和引导行业协会、商会等组织对其成员开展法治宣传教育活动。
政策表述与事项
-/
def check_aac27703cae1_21 : Rule := ⟨"", [.encourage, .guide], .none, "行业协会、商会等组织对其成员开展法治宣传教育活动"⟩
theorem rule_aac27703cae1_21 (e : Evidence) (cs : List Claim) :
    review check_aac27703cae1_21 e cs = .matchesText ↔ applies check_aac27703cae1_21 e cs :=
  matches_iff check_aac27703cae1_21 e cs
example : tests check_aac27703cae1_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第五条（节选）　本市鼓励和支持测绘科学技术创新和进步，加强关键技术的研究开发，提升自主可控技术应用能力和水平，促进测绘成果的应用。
政策表述与事项
-/
def check_fdd73ddfb5d6_5 : Rule := ⟨"本市", [.encourage, .support], .none, "测绘科学技术创新和进步，加强关键技术的研究开发，提升自主可控技术应用能力和水平，促进测绘成果的应用"⟩
theorem rule_fdd73ddfb5d6_5 (e : Evidence) (cs : List Claim) :
    review check_fdd73ddfb5d6_5 e cs = .matchesText ↔ applies check_fdd73ddfb5d6_5 e cs :=
  matches_iff check_fdd73ddfb5d6_5 e cs
example : tests check_fdd73ddfb5d6_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十八条（节选）　鼓励地理信息资源开发利用，加强具有自主知识产权的地理信息关键核心技术研究开发，推进地理信息资源在数字政府、智慧城市、低空经济、自动驾驶等方面的应用，促进发展新质生产力。
政策表述与事项
-/
def check_fdd73ddfb5d6_28 : Rule := ⟨"", [.encourage], .none, "地理信息资源开发利用，加强具有自主知识产权的地理信息关键核心技术研究开发，推进地理信息资源在数字政府、智慧城市、低空经济、自动驾驶等方面的应用，促进发展新质生产力"⟩
theorem rule_fdd73ddfb5d6_28 (e : Evidence) (cs : List Claim) :
    review check_fdd73ddfb5d6_28 e cs = .matchesText ↔ applies check_fdd73ddfb5d6_28 e cs :=
  matches_iff check_fdd73ddfb5d6_28 e cs
example : tests check_fdd73ddfb5d6_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十四条（节选）　本市鼓励应用消防新技术、新产品，预防消除火灾隐患。
政策表述与事项
-/
def check_cc42897975d9_34 : Rule := ⟨"本市", [.encourage], .none, "应用消防新技术、新产品，预防消除火灾隐患"⟩
theorem rule_cc42897975d9_34 (e : Evidence) (cs : List Claim) :
    review check_cc42897975d9_34 e cs = .matchesText ↔ applies check_cc42897975d9_34 e cs :=
  matches_iff check_cc42897975d9_34 e cs
example : tests check_cc42897975d9_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第八条（节选）　本市鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保和智能化的燃气新技术、新材料、新工艺和新产品，发展智慧燃气，提高燃气经营服务和管理的信息化水平。
政策表述与事项
-/
def check_df29656f29ec_8 : Rule := ⟨"本市", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保和智能化的燃气新技术、新材料、新工艺和新产品，发展智慧燃气，提高燃气经营服务和管理的信息化水平"⟩
theorem rule_df29656f29ec_8 (e : Evidence) (cs : List Claim) :
    review check_df29656f29ec_8 e cs = .matchesText ↔ applies check_df29656f29ec_8 e cs :=
  matches_iff check_df29656f29ec_8 e cs
example : tests check_df29656f29ec_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第十条（节选）　引导和支持业主中的党员通过法定程序成为业主代表、业主委员会成员，发挥先锋模范作用，依法履行职责。
政策表述与事项
-/
def check_d020bc3e5b24_10 : Rule := ⟨"", [.guide, .support], .none, "业主中的党员通过法定程序成为业主代表、业主委员会成员，发挥先锋模范作用，依法履行职责"⟩
theorem rule_d020bc3e5b24_10 (e : Evidence) (cs : List Claim) :
    review check_d020bc3e5b24_10 e cs = .matchesText ↔ applies check_d020bc3e5b24_10 e cs :=
  matches_iff check_d020bc3e5b24_10 e cs
example : tests check_d020bc3e5b24_10 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十六条（节选）　鼓励社会团体发挥自身的专业性和能力，积极参与生态文明相关宣传教育，履行社会责任。
政策表述与事项
-/
def check_23eba352c589_16 : Rule := ⟨"", [.encourage], .none, "社会团体发挥自身的专业性和能力，积极参与生态文明相关宣传教育，履行社会责任"⟩
theorem rule_23eba352c589_16 (e : Evidence) (cs : List Claim) :
    review check_23eba352c589_16 e cs = .matchesText ↔ applies check_23eba352c589_16 e cs :=
  matches_iff check_23eba352c589_16 e cs
example : tests check_23eba352c589_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十八条（节选）　鼓励文化艺术界人士积极参与生态文明建设题材文学创作、影视创作、词曲创作等，发挥生态文化引领风尚、凝聚共识的作用。
政策表述与事项
-/
def check_23eba352c589_18 : Rule := ⟨"", [.encourage], .none, "文化艺术界人士积极参与生态文明建设题材文学创作、影视创作、词曲创作等，发挥生态文化引领风尚、凝聚共识的作用"⟩
theorem rule_23eba352c589_18 (e : Evidence) (cs : List Claim) :
    review check_23eba352c589_18 e cs = .matchesText ↔ applies check_23eba352c589_18 e cs :=
  matches_iff check_23eba352c589_18 e cs
example : tests check_23eba352c589_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十一条（节选）　鼓励基层群众性自治组织、社会组织通过组织居民开展捐赠、义卖、置换等活动，推动居民闲置物品的再利用。
政策表述与事项
-/
def check_bff3b40f8659_41 : Rule := ⟨"", [.encourage], .none, "基层群众性自治组织、社会组织通过组织居民开展捐赠、义卖、置换等活动，推动居民闲置物品的再利用"⟩
theorem rule_bff3b40f8659_41 (e : Evidence) (cs : List Claim) :
    review check_bff3b40f8659_41 e cs = .matchesText ↔ applies check_bff3b40f8659_41 e cs :=
  matches_iff check_bff3b40f8659_41 e cs
example : tests check_bff3b40f8659_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第七十一条（节选）　鼓励和支持本市与北京市、河北省接壤的相关区，与北京市、河北省相关地区建立定期会商、联动执法、信息共享等机制，联合排查与处置跨区域、跨流域的重点污染企业、环境污染行为、生态环境违法案件或者突发环境事件。
政策表述与事项
-/
def check_bff3b40f8659_71 : Rule := ⟨"", [.encourage, .support], .none, "本市与北京市、河北省接壤的相关区，与北京市、河北省相关地区建立定期会商、联动执法、信息共享等机制，联合排查与处置跨区域、跨流域的重点污染企业、环境污染行为、生态环境违法案件或者突发环境事件"⟩
theorem rule_bff3b40f8659_71 (e : Evidence) (cs : List Claim) :
    review check_bff3b40f8659_71 e cs = .matchesText ↔ applies check_bff3b40f8659_71 e cs :=
  matches_iff check_bff3b40f8659_71 e cs
example : tests check_bff3b40f8659_71 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第七条（节选）　鼓励和支持开展生活垃圾分类、处理和资源化利用的科学研究、技术开发、先进技术推广应用，加强生活垃圾管理工作的科技支撑。
政策表述与事项
-/
def check_97e8557f0368_7 : Rule := ⟨"", [.encourage, .support], .none, "开展生活垃圾分类、处理和资源化利用的科学研究、技术开发、先进技术推广应用，加强生活垃圾管理工作的科技支撑"⟩
theorem rule_97e8557f0368_7 (e : Evidence) (cs : List Claim) :
    review check_97e8557f0368_7 e cs = .matchesText ↔ applies check_97e8557f0368_7 e cs :=
  matches_iff check_97e8557f0368_7 e cs
example : tests check_97e8557f0368_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第五十条（节选）　本市鼓励通过积分兑换、奖励等多种方式，促进养成生活垃圾分类投放的良好行为习惯。
政策表述与方式
-/
def check_97e8557f0368_50 : Rule := ⟨"本市", [.encourage], .method "通过积分兑换、奖励等多种方式", "促进养成生活垃圾分类投放的良好行为习惯"⟩
theorem rule_97e8557f0368_50 (e : Evidence) (cs : List Claim) :
    review check_97e8557f0368_50 e cs = .matchesText ↔ applies check_97e8557f0368_50 e cs :=
  matches_iff check_97e8557f0368_50 e cs
example : tests check_97e8557f0368_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第七条（节选）　本市鼓励发展畜禽养殖保险，建立畜牧业风险防范长效机制。
政策表述与事项
-/
def check_51f6bbf57ecc_7 : Rule := ⟨"本市", [.encourage], .none, "发展畜禽养殖保险，建立畜牧业风险防范长效机制"⟩
theorem rule_51f6bbf57ecc_7 (e : Evidence) (cs : List Claim) :
    review check_51f6bbf57ecc_7 e cs = .matchesText ↔ applies check_51f6bbf57ecc_7 e cs :=
  matches_iff check_51f6bbf57ecc_7 e cs
example : tests check_51f6bbf57ecc_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十三条（节选）　本市支持在医患关系、消费者权益、物业管理、交通事故、劳动争议等矛盾纠纷多发易发领域设立专业性人民调解组织，调解相关领域的矛盾纠纷。
政策表述与事项
-/
def check_2aa8d306f41a_43 : Rule := ⟨"本市", [.support], .none, "在医患关系、消费者权益、物业管理、交通事故、劳动争议等矛盾纠纷多发易发领域设立专业性人民调解组织，调解相关领域的矛盾纠纷"⟩
theorem rule_2aa8d306f41a_43 (e : Evidence) (cs : List Claim) :
    review check_2aa8d306f41a_43 e cs = .matchesText ↔ applies check_2aa8d306f41a_43 e cs :=
  matches_iff check_2aa8d306f41a_43 e cs
example : tests check_2aa8d306f41a_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第八条（节选）　支持中国（天津）自由贸易试验区和天津经济技术开发区、天津港保税区、天津滨海高新技术产业开发区等国家级开发区依照国家授权，在知识产权保护的体制机制、政策措施、公共服务、信用评价等方面进行探索创新。
政策表述与事项
-/
def check_9845eba9a994_8 : Rule := ⟨"", [.support], .none, "中国（天津）自由贸易试验区和天津经济技术开发区、天津港保税区、天津滨海高新技术产业开发区等国家级开发区依照国家授权，在知识产权保护的体制机制、政策措施、公共服务、信用评价等方面进行探索创新"⟩
theorem rule_9845eba9a994_8 (e : Evidence) (cs : List Claim) :
    review check_9845eba9a994_8 e cs = .matchesText ↔ applies check_9845eba9a994_8 e cs :=
  matches_iff check_9845eba9a994_8 e cs
example : tests check_9845eba9a994_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第九条（节选）　支持京津冀企业、科研机构、高等学校等开展知识产权保护互助与协作，推进知识产权服务资源共享，促进知识产权保护与产业发展深度融合。
政策表述与事项
-/
def check_9845eba9a994_9 : Rule := ⟨"", [.support], .none, "京津冀企业、科研机构、高等学校等开展知识产权保护互助与协作，推进知识产权服务资源共享，促进知识产权保护与产业发展深度融合"⟩
theorem rule_9845eba9a994_9 (e : Evidence) (cs : List Claim) :
    review check_9845eba9a994_9 e cs = .matchesText ↔ applies check_9845eba9a994_9 e cs :=
  matches_iff check_9845eba9a994_9 e cs
example : tests check_9845eba9a994_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十条（节选）　鼓励高等学校设置知识产权相关专业或者开设知识产权课程，与企业、科研机构、知识产权服务机构合作培养、培训知识产权事业发展所需人才。
政策表述与事项
-/
def check_9845eba9a994_30 : Rule := ⟨"", [.encourage], .none, "高等学校设置知识产权相关专业或者开设知识产权课程，与企业、科研机构、知识产权服务机构合作培养、培训知识产权事业发展所需人才"⟩
theorem rule_9845eba9a994_30 (e : Evidence) (cs : List Claim) :
    review check_9845eba9a994_30 e cs = .matchesText ↔ applies check_9845eba9a994_30 e cs :=
  matches_iff check_9845eba9a994_30 e cs
example : tests check_9845eba9a994_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十二条（节选）　鼓励公证机构创新公证证明方式，优化服务知识产权保护的公证流程，依托电子签名、数据加密等技术为申请人提供远程公证服务。
政策表述与事项
-/
def check_9845eba9a994_32 : Rule := ⟨"", [.encourage], .none, "公证机构创新公证证明方式，优化服务知识产权保护的公证流程，依托电子签名、数据加密等技术为申请人提供远程公证服务"⟩
theorem rule_9845eba9a994_32 (e : Evidence) (cs : List Claim) :
    review check_9845eba9a994_32 e cs = .matchesText ↔ applies check_9845eba9a994_32 e cs :=
  matches_iff check_9845eba9a994_32 e cs
example : tests check_9845eba9a994_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十三条（节选）　鼓励、支持知识产权志愿者开展知识产权保护宣传、咨询活动，参与知识产权的网络舆情调查、分析等志愿服务。
政策表述与事项
-/
def check_9845eba9a994_33 : Rule := ⟨"", [.encourage, .support], .none, "知识产权志愿者开展知识产权保护宣传、咨询活动，参与知识产权的网络舆情调查、分析等志愿服务"⟩
theorem rule_9845eba9a994_33 (e : Evidence) (cs : List Claim) :
    review check_9845eba9a994_33 e cs = .matchesText ↔ applies check_9845eba9a994_33 e cs :=
  matches_iff check_9845eba9a994_33 e cs
example : tests check_9845eba9a994_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第二十四条（节选）　鼓励规模、先进和集约的石油加工转换方式，提升燃油油品利用效率，减少石油加工转换和油品使用过程中的碳排放。
政策表述与事项
-/
def check_c4127df071bb_24 : Rule := ⟨"", [.encourage], .none, "规模、先进和集约的石油加工转换方式，提升燃油油品利用效率，减少石油加工转换和油品使用过程中的碳排放"⟩
theorem rule_c4127df071bb_24 (e : Evidence) (cs : List Claim) :
    review check_c4127df071bb_24 e cs = .matchesText ↔ applies check_c4127df071bb_24 e cs :=
  matches_iff check_c4127df071bb_24 e cs
example : tests check_c4127df071bb_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十条（节选）　鼓励互联网、大数据等新业态、新技术在交通运输领域中的应用，发展智能交通，提升运输效率和智能化水平。
政策表述与事项
-/
def check_c4127df071bb_30 : Rule := ⟨"", [.encourage], .none, "互联网、大数据等新业态、新技术在交通运输领域中的应用，发展智能交通，提升运输效率和智能化水平"⟩
theorem rule_c4127df071bb_30 (e : Evidence) (cs : List Claim) :
    review check_c4127df071bb_30 e cs = .matchesText ↔ applies check_c4127df071bb_30 e cs :=
  matches_iff check_c4127df071bb_30 e cs
example : tests check_c4127df071bb_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十五条（节选）　鼓励和引导公众购买和使用节能、低碳产品，使用绿色包装和减量包装，节约用水用电，节约使用日常生活用品，减少使用一次性用品。
政策表述与事项
-/
def check_c4127df071bb_35 : Rule := ⟨"", [.encourage, .guide], .none, "公众购买和使用节能、低碳产品，使用绿色包装和减量包装，节约用水用电，节约使用日常生活用品，减少使用一次性用品"⟩
theorem rule_c4127df071bb_35 (e : Evidence) (cs : List Claim) :
    review check_c4127df071bb_35 e cs = .matchesText ↔ applies check_c4127df071bb_35 e cs :=
  matches_iff check_c4127df071bb_35 e cs
example : tests check_c4127df071bb_35 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十二条（节选）　鼓励利用再生水、海水淡化水和海水，采取措施实行多水源优化配置，持续实施企业节水技术改造和农业节水增效，科学合理利用水资源，提高用水效率和效益。
政策表述与事项
-/
def check_c4127df071bb_52 : Rule := ⟨"", [.encourage], .none, "利用再生水、海水淡化水和海水，采取措施实行多水源优化配置，持续实施企业节水技术改造和农业节水增效，科学合理利用水资源，提高用水效率和效益"⟩
theorem rule_c4127df071bb_52 (e : Evidence) (cs : List Claim) :
    review check_c4127df071bb_52 e cs = .matchesText ↔ applies check_c4127df071bb_52 e cs :=
  matches_iff check_c4127df071bb_52 e cs
example : tests check_c4127df071bb_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十八条（节选）　鼓励企业事业单位开展碳汇项目的开发，并通过碳排放权交易实现碳汇项目对替代或者减少碳排放的激励作用。
政策表述与事项
-/
def check_c4127df071bb_58 : Rule := ⟨"", [.encourage], .none, "企业事业单位开展碳汇项目的开发，并通过碳排放权交易实现碳汇项目对替代或者减少碳排放的激励作用"⟩
theorem rule_c4127df071bb_58 (e : Evidence) (cs : List Claim) :
    review check_c4127df071bb_58 e cs = .matchesText ↔ applies check_c4127df071bb_58 e cs :=
  matches_iff check_c4127df071bb_58 e cs
example : tests check_c4127df071bb_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十一条（节选）　鼓励科研机构、高等院校和企业等单位开展碳达峰、碳中和领域应用基础研究，加强节能降碳、碳排放监测和碳汇核算等应用研究，提高科学研究支撑能力。
政策表述与事项
-/
def check_c4127df071bb_61 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校和企业等单位开展碳达峰、碳中和领域应用基础研究，加强节能降碳、碳排放监测和碳汇核算等应用研究，提高科学研究支撑能力"⟩
theorem rule_c4127df071bb_61 (e : Evidence) (cs : List Claim) :
    review check_c4127df071bb_61 e cs = .matchesText ↔ applies check_c4127df071bb_61 e cs :=
  matches_iff check_c4127df071bb_61 e cs
example : tests check_c4127df071bb_61 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十五条（节选）　鼓励信用主体以声明、自愿注册、自主申报等形式，向市信用信息共享平台、信用服务机构、行业协会商会等提供自身市场信用信息，并保证信息合法、真实、完整。
政策表述与事项
-/
def check_3f085cebdfae_15 : Rule := ⟨"", [.encourage], .none, "信用主体以声明、自愿注册、自主申报等形式，向市信用信息共享平台、信用服务机构、行业协会商会等提供自身市场信用信息，并保证信息合法、真实、完整"⟩
theorem rule_3f085cebdfae_15 (e : Evidence) (cs : List Claim) :
    review check_3f085cebdfae_15 e cs = .matchesText ↔ applies check_3f085cebdfae_15 e cs :=
  matches_iff check_3f085cebdfae_15 e cs
example : tests check_3f085cebdfae_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十五条（节选）　鼓励行业协会与依法设立的信用服务机构合作，开展信用评级评价，依据章程对守信主体采取提升会员级别等激励措施，对失信主体采取业内警告、行业内通报批评、公开谴责、取消会员资格等惩戒措施。
政策表述与事项
-/
def check_3f085cebdfae_35 : Rule := ⟨"", [.encourage], .none, "行业协会与依法设立的信用服务机构合作，开展信用评级评价，依据章程对守信主体采取提升会员级别等激励措施，对失信主体采取业内警告、行业内通报批评、公开谴责、取消会员资格等惩戒措施"⟩
theorem rule_3f085cebdfae_35 (e : Evidence) (cs : List Claim) :
    review check_3f085cebdfae_35 e cs = .matchesText ↔ applies check_3f085cebdfae_35 e cs :=
  matches_iff check_3f085cebdfae_35 e cs
example : tests check_3f085cebdfae_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十九条（节选）　鼓励、支持在重点行业引入信用服务机构参与信用监管，为行业信用档案建设、备案、资质准入提供社会信用信息查询和核查服务，提供行业信用状况监测报告、行业信用分析报告等。
政策表述与事项
-/
def check_3f085cebdfae_49 : Rule := ⟨"", [.encourage, .support], .none, "在重点行业引入信用服务机构参与信用监管，为行业信用档案建设、备案、资质准入提供社会信用信息查询和核查服务，提供行业信用状况监测报告、行业信用分析报告等"⟩
theorem rule_3f085cebdfae_49 (e : Evidence) (cs : List Claim) :
    review check_3f085cebdfae_49 e cs = .matchesText ↔ applies check_3f085cebdfae_49 e cs :=
  matches_iff check_3f085cebdfae_49 e cs
example : tests check_3f085cebdfae_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四条（节选）　支持自主创新示范区、自贸试验区制度集成创新，推进自贸试验区与自主创新示范区等功能区开展联动创新。
政策表述与事项
-/
def check_31d3ab42cd18_4 : Rule := ⟨"", [.support], .none, "自主创新示范区、自贸试验区制度集成创新，推进自贸试验区与自主创新示范区等功能区开展联动创新"⟩
theorem rule_31d3ab42cd18_4 (e : Evidence) (cs : List Claim) :
    review check_31d3ab42cd18_4 e cs = .matchesText ↔ applies check_31d3ab42cd18_4 e cs :=
  matches_iff check_31d3ab42cd18_4 e cs
example : tests check_31d3ab42cd18_4 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十三条（节选）　支持开展基础性、前瞻性的科学问题和前沿技术研究，推动边缘学科、交叉学科发展，推动基础科学与应用技术融合创新。
政策表述与事项
-/
def check_31d3ab42cd18_13 : Rule := ⟨"", [.support], .none, "开展基础性、前瞻性的科学问题和前沿技术研究，推动边缘学科、交叉学科发展，推动基础科学与应用技术融合创新"⟩
theorem rule_31d3ab42cd18_13 (e : Evidence) (cs : List Claim) :
    review check_31d3ab42cd18_13 e cs = .matchesText ↔ applies check_31d3ab42cd18_13 e cs :=
  matches_iff check_31d3ab42cd18_13 e cs
example : tests check_31d3ab42cd18_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十四条（节选）　本市鼓励以应用研究带动基础研究，促进基础研究与应用研究、成果转化融通发展，促进创新链产业链深度融合，保障产业链供应链安全。
政策表述与事项
-/
def check_31d3ab42cd18_14 : Rule := ⟨"本市", [.encourage], .none, "以应用研究带动基础研究，促进基础研究与应用研究、成果转化融通发展，促进创新链产业链深度融合，保障产业链供应链安全"⟩
theorem rule_31d3ab42cd18_14 (e : Evidence) (cs : List Claim) :
    review check_31d3ab42cd18_14 e cs = .matchesText ↔ applies check_31d3ab42cd18_14 e cs :=
  matches_iff check_31d3ab42cd18_14 e cs
example : tests check_31d3ab42cd18_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十一条（节选）　本市鼓励设立各类科技成果转化专业服务机构，培育和发展技术交易市场，完善科技成果转化服务体系，推动技术要素市场化流动。
政策表述与事项
-/
def check_31d3ab42cd18_21 : Rule := ⟨"本市", [.encourage], .none, "设立各类科技成果转化专业服务机构，培育和发展技术交易市场，完善科技成果转化服务体系，推动技术要素市场化流动"⟩
theorem rule_31d3ab42cd18_21 (e : Evidence) (cs : List Claim) :
    review check_31d3ab42cd18_21 e cs = .matchesText ↔ applies check_31d3ab42cd18_21 e cs :=
  matches_iff check_31d3ab42cd18_21 e cs
example : tests check_31d3ab42cd18_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十一条（节选）　鼓励科学技术人员依托科学技术成果创办科技型企业，并按照本市有关规定给予资助、奖励或者补贴。
政策表述与事项
-/
def check_31d3ab42cd18_41 : Rule := ⟨"", [.encourage], .none, "科学技术人员依托科学技术成果创办科技型企业，并按照本市有关规定给予资助、奖励或者补贴"⟩
theorem rule_31d3ab42cd18_41 (e : Evidence) (cs : List Claim) :
    review check_31d3ab42cd18_41 e cs = .matchesText ↔ applies check_31d3ab42cd18_41 e cs :=
  matches_iff check_31d3ab42cd18_41 e cs
example : tests check_31d3ab42cd18_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十一条（节选）　鼓励和引导粮食经营者在粮食主产区建立粮源基地，开展优质粮食收购、储存和加工等业务。
政策表述与事项
-/
def check_23a30bbbffe6_41 : Rule := ⟨"", [.encourage, .guide], .none, "粮食经营者在粮食主产区建立粮源基地，开展优质粮食收购、储存和加工等业务"⟩
theorem rule_23a30bbbffe6_41 (e : Evidence) (cs : List Claim) :
    review check_23a30bbbffe6_41 e cs = .matchesText ↔ applies check_23a30bbbffe6_41 e cs :=
  matches_iff check_23a30bbbffe6_41 e cs
example : tests check_23a30bbbffe6_41 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十六条（节选）　支持粮食经营者进行技术改造，推广使用粮食加工新技术、新工艺、新设备，增加优质、营养粮食加工产品供给。
政策表述与事项
-/
def check_23a30bbbffe6_46 : Rule := ⟨"", [.support], .none, "粮食经营者进行技术改造，推广使用粮食加工新技术、新工艺、新设备，增加优质、营养粮食加工产品供给"⟩
theorem rule_23a30bbbffe6_46 (e : Evidence) (cs : List Claim) :
    review check_23a30bbbffe6_46 e cs = .matchesText ↔ applies check_23a30bbbffe6_46 e cs :=
  matches_iff check_23a30bbbffe6_46 e cs
example : tests check_23a30bbbffe6_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第六十条（节选）　鼓励粮食经营者运用先进、高效的粮食储存、运输、加工设施设备，减少粮食损失损耗。
政策表述与事项
-/
def check_23a30bbbffe6_60 : Rule := ⟨"", [.encourage], .none, "粮食经营者运用先进、高效的粮食储存、运输、加工设施设备，减少粮食损失损耗"⟩
theorem rule_23a30bbbffe6_60 (e : Evidence) (cs : List Claim) :
    review check_23a30bbbffe6_60 e cs = .matchesText ↔ applies check_23a30bbbffe6_60 e cs :=
  matches_iff check_23a30bbbffe6_60 e cs
example : tests check_23a30bbbffe6_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十二条（节选）　倡导在红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施开展升国旗仪式、缅怀祭扫、入党入团入队仪式、成人仪式等群众性主题宣传教育活动。
政策表述与事项
-/
def check_73ae437a02ae_32 : Rule := ⟨"", [.advocate], .none, "在红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施开展升国旗仪式、缅怀祭扫、入党入团入队仪式、成人仪式等群众性主题宣传教育活动"⟩
theorem rule_73ae437a02ae_32 (e : Evidence) (cs : List Claim) :
    review check_73ae437a02ae_32 e cs = .matchesText ↔ applies check_73ae437a02ae_32 e cs :=
  matches_iff check_73ae437a02ae_32 e cs
example : tests check_73ae437a02ae_32 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十四条（节选）　鼓励运用网络传播和资源优势，通过数字化、智能化，建设智慧博物馆、网上展馆，打造红色数字家园，生动传播红色文化。
政策表述与事项
-/
def check_73ae437a02ae_34 : Rule := ⟨"", [.encourage], .none, "运用网络传播和资源优势，通过数字化、智能化，建设智慧博物馆、网上展馆，打造红色数字家园，生动传播红色文化"⟩
theorem rule_73ae437a02ae_34 (e : Evidence) (cs : List Claim) :
    review check_73ae437a02ae_34 e cs = .matchesText ↔ applies check_73ae437a02ae_34 e cs :=
  matches_iff check_73ae437a02ae_34 e cs
example : tests check_73ae437a02ae_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十八条（节选）　鼓励和支持自然人、法人和非法人组织运用著作权、专利权、商标权、地理标志等知识产权，保护红色资源以及由其形成的作品、产品和服务，推动红色资源精神内涵的发掘和弘扬。
政策表述与事项
-/
def check_73ae437a02ae_38 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织运用著作权、专利权、商标权、地理标志等知识产权，保护红色资源以及由其形成的作品、产品和服务，推动红色资源精神内涵的发掘和弘扬"⟩
theorem rule_73ae437a02ae_38 (e : Evidence) (cs : List Claim) :
    review check_73ae437a02ae_38 e cs = .matchesText ↔ applies check_73ae437a02ae_38 e cs :=
  matches_iff check_73ae437a02ae_38 e cs
example : tests check_73ae437a02ae_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十条（节选）　鼓励红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施的保护责任人建立红色资源传承弘扬志愿服务队伍，组织开展志愿服务活动。
政策表述与事项
-/
def check_73ae437a02ae_40 : Rule := ⟨"", [.encourage], .none, "红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施的保护责任人建立红色资源传承弘扬志愿服务队伍，组织开展志愿服务活动"⟩
theorem rule_73ae437a02ae_40 (e : Evidence) (cs : List Claim) :
    review check_73ae437a02ae_40 e cs = .matchesText ↔ applies check_73ae437a02ae_40 e cs :=
  matches_iff check_73ae437a02ae_40 e cs
example : tests check_73ae437a02ae_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十条（节选）　鼓励村民委员会、村民对宜林荒山、荒地和村庄周围的空地、村庄内的闲置土地进行绿化，达到规定规模标准的，市和区人民政府给予适当补贴。
政策表述与事项
-/
def check_99faa2112e8c_20 : Rule := ⟨"", [.encourage], .none, "村民委员会、村民对宜林荒山、荒地和村庄周围的空地、村庄内的闲置土地进行绿化，达到规定规模标准的，市和区人民政府给予适当补贴"⟩
theorem rule_99faa2112e8c_20 (e : Evidence) (cs : List Claim) :
    review check_99faa2112e8c_20 e cs = .matchesText ↔ applies check_99faa2112e8c_20 e cs :=
  matches_iff check_99faa2112e8c_20 e cs
example : tests check_99faa2112e8c_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十二条（节选）　本市鼓励和支持盐碱地绿化新技术的开发和推广，引进和培育适宜盐碱地生长的植物品种，开展盐碱地绿化试验示范，提高盐碱地绿化水平。
政策表述与事项
-/
def check_99faa2112e8c_32 : Rule := ⟨"本市", [.encourage, .support], .none, "盐碱地绿化新技术的开发和推广，引进和培育适宜盐碱地生长的植物品种，开展盐碱地绿化试验示范，提高盐碱地绿化水平"⟩
theorem rule_99faa2112e8c_32 (e : Evidence) (cs : List Claim) :
    review check_99faa2112e8c_32 e cs = .matchesText ↔ applies check_99faa2112e8c_32 e cs :=
  matches_iff check_99faa2112e8c_32 e cs
example : tests check_99faa2112e8c_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十条（节选）　本市鼓励以引企驻校、引校进企、校企一体等方式，由职业学校或者实施职业教育的普通高等学校、企业共同建设、使用生产性实训基地。
政策表述与方式
-/
def check_d81165adba48_30 : Rule := ⟨"本市", [.encourage], .method "以引企驻校、引校进企、校企一体等方式", "由职业学校或者实施职业教育的普通高等学校、企业共同建设、使用生产性实训基地"⟩
theorem rule_d81165adba48_30 (e : Evidence) (cs : List Claim) :
    review check_d81165adba48_30 e cs = .matchesText ↔ applies check_d81165adba48_30 e cs :=
  matches_iff check_d81165adba48_30 e cs
example : tests check_d81165adba48_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十二条（节选）　鼓励保险公司完善学生实习责任保险和人身意外伤害保险，探索开发中国特色学徒制保险产品。
政策表述与事项
-/
def check_d81165adba48_32 : Rule := ⟨"", [.encourage], .none, "保险公司完善学生实习责任保险和人身意外伤害保险，探索开发中国特色学徒制保险产品"⟩
theorem rule_d81165adba48_32 (e : Evidence) (cs : List Claim) :
    review check_d81165adba48_32 e cs = .matchesText ↔ applies check_d81165adba48_32 e cs :=
  matches_iff check_d81165adba48_32 e cs
example : tests check_d81165adba48_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十四条（节选）　本市鼓励符合条件的中等职业学校和高等职业学校联合开展人才培养，建立健全职业教育贯通培养机制、一体化教科研机制和专业课程体系、评价体系。
政策表述与资格
-/
def check_8b2b9d4ca953_14 : Rule := ⟨"本市", [.encourage], .qualification "符合条件的", "中等职业学校和高等职业学校联合开展人才培养，建立健全职业教育贯通培养机制、一体化教科研机制和专业课程体系、评价体系"⟩
theorem rule_8b2b9d4ca953_14 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_14 e cs = .matchesText ↔ applies check_8b2b9d4ca953_14 e cs :=
  matches_iff check_8b2b9d4ca953_14 e cs
example : tests check_8b2b9d4ca953_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二十三条（节选）　本市鼓励社会力量参与职业教育办学，发展混合所有制职业学校和职业培训机构。
政策表述与事项
-/
def check_8b2b9d4ca953_23 : Rule := ⟨"本市", [.encourage], .none, "社会力量参与职业教育办学，发展混合所有制职业学校和职业培训机构"⟩
theorem rule_8b2b9d4ca953_23 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_23 e cs = .matchesText ↔ applies check_8b2b9d4ca953_23 e cs :=
  matches_iff check_8b2b9d4ca953_23 e cs
example : tests check_8b2b9d4ca953_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二十六条（节选）　支持有技术技能人才培养能力的企业特别是产教融合型企业与职业学校、职业培训机构开展合作，通过企校双师带徒、工学交替培养等方式对职业学校学生、企业新招用职工、在岗职工和转岗职工进行学徒培训。
政策表述与事项
-/
def check_8b2b9d4ca953_26 : Rule := ⟨"", [.support], .none, "有技术技能人才培养能力的企业特别是产教融合型企业与职业学校、职业培训机构开展合作，通过企校双师带徒、工学交替培养等方式对职业学校学生、企业新招用职工、在岗职工和转岗职工进行学徒培训"⟩
theorem rule_8b2b9d4ca953_26 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_26 e cs = .matchesText ↔ applies check_8b2b9d4ca953_26 e cs :=
  matches_iff check_8b2b9d4ca953_26 e cs
example : tests check_8b2b9d4ca953_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三十条（节选）　市人民政府支持整合优质职业教育资源，建设高水平高等职业学校，稳步开展本科及以上层次职业教育，提升技术技能人才培养层次和水平。
政策表述与事项
-/
def check_8b2b9d4ca953_30 : Rule := ⟨"市人民政府", [.support], .none, "整合优质职业教育资源，建设高水平高等职业学校，稳步开展本科及以上层次职业教育，提升技术技能人才培养层次和水平"⟩
theorem rule_8b2b9d4ca953_30 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_30 e cs = .matchesText ↔ applies check_8b2b9d4ca953_30 e cs :=
  matches_iff check_8b2b9d4ca953_30 e cs
example : tests check_8b2b9d4ca953_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十五条（节选）　支持职业学校与北京市、河北省职业学校共同制定课程标准、开展师资交流，推进人才培养模式改革，共同开展教学研究、科学研究、职业培训。
政策表述与事项
-/
def check_8b2b9d4ca953_45 : Rule := ⟨"", [.support], .none, "职业学校与北京市、河北省职业学校共同制定课程标准、开展师资交流，推进人才培养模式改革，共同开展教学研究、科学研究、职业培训"⟩
theorem rule_8b2b9d4ca953_45 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_45 e cs = .matchesText ↔ applies check_8b2b9d4ca953_45 e cs :=
  matches_iff check_8b2b9d4ca953_45 e cs
example : tests check_8b2b9d4ca953_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十六条（节选）　本市支持职业学校与职业教育先进地区、对口合作交流地区的职业学校开展合作，通过校际互访、人员培训、课程开发、技术服务等多种方式，提升职业教育发展质量和水平。
政策表述与事项
-/
def check_8b2b9d4ca953_46 : Rule := ⟨"本市", [.support], .none, "职业学校与职业教育先进地区、对口合作交流地区的职业学校开展合作，通过校际互访、人员培训、课程开发、技术服务等多种方式，提升职业教育发展质量和水平"⟩
theorem rule_8b2b9d4ca953_46 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_46 e cs = .matchesText ↔ applies check_8b2b9d4ca953_46 e cs :=
  matches_iff check_8b2b9d4ca953_46 e cs
example : tests check_8b2b9d4ca953_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十八条（节选）　本市鼓励开展职业教育中外合作办学，面向本市高端产业需求，与国际优质职业教育资源合作，培养具有国际视野、通晓国际规则、熟悉国际标准、善于跨文化沟通与交流的国际化职业技术技能人才。
政策表述与事项
-/
def check_8b2b9d4ca953_48 : Rule := ⟨"本市", [.encourage], .none, "开展职业教育中外合作办学，面向本市高端产业需求，与国际优质职业教育资源合作，培养具有国际视野、通晓国际规则、熟悉国际标准、善于跨文化沟通与交流的国际化职业技术技能人才"⟩
theorem rule_8b2b9d4ca953_48 (e : Evidence) (cs : List Claim) :
    review check_8b2b9d4ca953_48 e cs = .matchesText ↔ applies check_8b2b9d4ca953_48 e cs :=
  matches_iff check_8b2b9d4ca953_48 e cs
example : tests check_8b2b9d4ca953_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第三十四条（节选）　鼓励采用高新技术，发展高效节水型农业。
政策表述与事项
-/
def check_4d01c3ceb63c_34 : Rule := ⟨"", [.encourage], .none, "采用高新技术，发展高效节水型农业"⟩
theorem rule_4d01c3ceb63c_34 (e : Evidence) (cs : List Claim) :
    review check_4d01c3ceb63c_34 e cs = .matchesText ↔ applies check_4d01c3ceb63c_34 e cs :=
  matches_iff check_4d01c3ceb63c_34 e cs
example : tests check_4d01c3ceb63c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第五十条（节选）　本市鼓励有条件的地区和单位兴建蓄水设施，适时拦蓄雨（雪）、洪、沥水，增加有效水源。
政策表述与资格
-/
def check_4d01c3ceb63c_50 : Rule := ⟨"本市", [.encourage], .qualification "有条件的", "地区和单位兴建蓄水设施，适时拦蓄雨（雪）、洪、沥水，增加有效水源"⟩
theorem rule_4d01c3ceb63c_50 (e : Evidence) (cs : List Claim) :
    review check_4d01c3ceb63c_50 e cs = .matchesText ↔ applies check_4d01c3ceb63c_50 e cs :=
  matches_iff check_4d01c3ceb63c_50 e cs
example : tests check_4d01c3ceb63c_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十三条（节选）　本市鼓励用能单位与同行业的能源效率先进水平指标进行对比，强化节能管理，实施节能技术改造，优化用能结构，提高能源利用效率。
政策表述与事项
-/
def check_bd5974a5473a_33 : Rule := ⟨"本市", [.encourage], .none, "用能单位与同行业的能源效率先进水平指标进行对比，强化节能管理，实施节能技术改造，优化用能结构，提高能源利用效率"⟩
theorem rule_bd5974a5473a_33 (e : Evidence) (cs : List Claim) :
    review check_bd5974a5473a_33 e cs = .matchesText ↔ applies check_bd5974a5473a_33 e cs :=
  matches_iff check_bd5974a5473a_33 e cs
example : tests check_bd5974a5473a_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十五条（节选）　本市鼓励电力企业与用户运用协议避峰等措施限制高峰期电荷，合理调整用电负荷。
政策表述与事项
-/
def check_bd5974a5473a_55 : Rule := ⟨"本市", [.encourage], .none, "电力企业与用户运用协议避峰等措施限制高峰期电荷，合理调整用电负荷"⟩
theorem rule_bd5974a5473a_55 (e : Evidence) (cs : List Claim) :
    review check_bd5974a5473a_55 e cs = .matchesText ↔ applies check_bd5974a5473a_55 e cs :=
  matches_iff check_bd5974a5473a_55 e cs
example : tests check_bd5974a5473a_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十条（节选）　本市鼓励志愿服务组织、志愿者和其他有关人员，在公安机关交通管理部门的组织下，开展协助维护道路交通秩序、宣传道路交通安全法律法规等志愿服务活动。
政策表述与事项
-/
def check_a97898b6f428_20 : Rule := ⟨"本市", [.encourage], .none, "志愿服务组织、志愿者和其他有关人员，在公安机关交通管理部门的组织下，开展协助维护道路交通秩序、宣传道路交通安全法律法规等志愿服务活动"⟩
theorem rule_a97898b6f428_20 (e : Evidence) (cs : List Claim) :
    review check_a97898b6f428_20 e cs = .matchesText ↔ applies check_a97898b6f428_20 e cs :=
  matches_iff check_a97898b6f428_20 e cs
example : tests check_a97898b6f428_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第六条（节选）　本市鼓励开展长城保护的科学研究，推广先进适用的长城保护技术，提高长城保护的科学技术水平。
政策表述与事项
-/
def check_64f87b800f49_6 : Rule := ⟨"本市", [.encourage], .none, "开展长城保护的科学研究，推广先进适用的长城保护技术，提高长城保护的科学技术水平"⟩
theorem rule_64f87b800f49_6 (e : Evidence) (cs : List Claim) :
    review check_64f87b800f49_6 e cs = .matchesText ↔ applies check_64f87b800f49_6 e cs :=
  matches_iff check_64f87b800f49_6 e cs
example : tests check_64f87b800f49_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十九条（节选）　本市鼓励以长城为主题的文学、影视、戏剧、美术、音乐等各类文艺创作，打造具有天津地域特色的长城文化艺术品牌。
政策表述与事项
-/
def check_64f87b800f49_29 : Rule := ⟨"本市", [.encourage], .none, "以长城为主题的文学、影视、戏剧、美术、音乐等各类文艺创作，打造具有天津地域特色的长城文化艺术品牌"⟩
theorem rule_64f87b800f49_29 (e : Evidence) (cs : List Claim) :
    review check_64f87b800f49_29 e cs = .matchesText ↔ applies check_64f87b800f49_29 e cs :=
  matches_iff check_64f87b800f49_29 e cs
example : tests check_64f87b800f49_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第三十条（节选）　本市鼓励和支持依托重要传统节日等，组织举办传统庙会、京东民俗风情表演等传统节庆活动，传承长城文化。
政策表述与事项
-/
def check_64f87b800f49_30 : Rule := ⟨"本市", [.encourage, .support], .none, "依托重要传统节日等，组织举办传统庙会、京东民俗风情表演等传统节庆活动，传承长城文化"⟩
theorem rule_64f87b800f49_30 (e : Evidence) (cs : List Claim) :
    review check_64f87b800f49_30 e cs = .matchesText ↔ applies check_64f87b800f49_30 e cs :=
  matches_iff check_64f87b800f49_30 e cs
example : tests check_64f87b800f49_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第五条（节选）　鼓励组织和个人通过捐赠、志愿服务等方式，参与院前医疗急救服务相关活动。
政策表述与事项
-/
def check_846e66bfed8a_5 : Rule := ⟨"", [.encourage], .none, "组织和个人通过捐赠、志愿服务等方式，参与院前医疗急救服务相关活动"⟩
theorem rule_846e66bfed8a_5 (e : Evidence) (cs : List Claim) :
    review check_846e66bfed8a_5 e cs = .matchesText ↔ applies check_846e66bfed8a_5 e cs :=
  matches_iff check_846e66bfed8a_5 e cs
example : tests check_846e66bfed8a_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第六条（节选）　倡导自救互救理念，加强社会急救能力建设，提升公众急救意识和能力。
政策表述与事项
-/
def check_846e66bfed8a_6 : Rule := ⟨"", [.advocate], .none, "自救互救理念，加强社会急救能力建设，提升公众急救意识和能力"⟩
theorem rule_846e66bfed8a_6 (e : Evidence) (cs : List Claim) :
    review check_846e66bfed8a_6 e cs = .matchesText ↔ applies check_846e66bfed8a_6 e cs :=
  matches_iff check_846e66bfed8a_6 e cs
example : tests check_846e66bfed8a_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十八条（节选）　本市鼓励和支持发挥非物质文化遗产的特殊优势，在充分保护、合理利用的前提下，将非物质文化遗产转化为文化产品和文化服务。
政策表述与事项
-/
def check_15cc1f10c5cf_28 : Rule := ⟨"本市", [.encourage, .support], .none, "发挥非物质文化遗产的特殊优势，在充分保护、合理利用的前提下，将非物质文化遗产转化为文化产品和文化服务"⟩
theorem rule_15cc1f10c5cf_28 (e : Evidence) (cs : List Claim) :
    review check_15cc1f10c5cf_28 e cs = .matchesText ↔ applies check_15cc1f10c5cf_28 e cs :=
  matches_iff check_15cc1f10c5cf_28 e cs
example : tests check_15cc1f10c5cf_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第三十四条（节选）　本市鼓励和支持公民、法人和其他组织依法设立展示、传承场所，宣传、展示非物质文化遗产代表性项目，开展非物质文化遗产代表性项目传承、传播等活动。
政策表述与事项
-/
def check_15cc1f10c5cf_34 : Rule := ⟨"本市", [.encourage, .support], .none, "公民、法人和其他组织依法设立展示、传承场所，宣传、展示非物质文化遗产代表性项目，开展非物质文化遗产代表性项目传承、传播等活动"⟩
theorem rule_15cc1f10c5cf_34 (e : Evidence) (cs : List Claim) :
    review check_15cc1f10c5cf_34 e cs = .matchesText ↔ applies check_15cc1f10c5cf_34 e cs :=
  matches_iff check_15cc1f10c5cf_34 e cs
example : tests check_15cc1f10c5cf_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四十二条（节选）　本市鼓励和支持非物质文化遗产代表性项目的传承人、保护单位通过申请专利、注册商标、申报地理标志、登记版权等方式，对非物质文化遗产代表性项目进行知识产权保护。
政策表述与事项
-/
def check_15cc1f10c5cf_42 : Rule := ⟨"本市", [.encourage, .support], .none, "非物质文化遗产代表性项目的传承人、保护单位通过申请专利、注册商标、申报地理标志、登记版权等方式，对非物质文化遗产代表性项目进行知识产权保护"⟩
theorem rule_15cc1f10c5cf_42 (e : Evidence) (cs : List Claim) :
    review check_15cc1f10c5cf_42 e cs = .matchesText ↔ applies check_15cc1f10c5cf_42 e cs :=
  matches_iff check_15cc1f10c5cf_42 e cs
example : tests check_15cc1f10c5cf_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十二条（节选）　支持各级共产主义青年团组织通过志愿服务队伍和帮扶联系机制，对未成年人开展思想教育、法治宣传、心理疏导和特殊帮扶。
政策表述与事项
-/
def check_7748fcb17c58_22 : Rule := ⟨"", [.support], .none, "各级共产主义青年团组织通过志愿服务队伍和帮扶联系机制，对未成年人开展思想教育、法治宣传、心理疏导和特殊帮扶"⟩
theorem rule_7748fcb17c58_22 (e : Evidence) (cs : List Claim) :
    review check_7748fcb17c58_22 e cs = .matchesText ↔ applies check_7748fcb17c58_22 e cs :=
  matches_iff check_7748fcb17c58_22 e cs
example : tests check_7748fcb17c58_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第二十六条（节选）　倡导餐饮服务提供者通过设立透明式、开放式、视频监控式厨房或者参观通道等形式公开食品加工制作过程，公示食品原料及其来源等信息，接受社会监督。
政策表述与事项
-/
def check_19272fb95564_26 : Rule := ⟨"", [.advocate], .none, "餐饮服务提供者通过设立透明式、开放式、视频监控式厨房或者参观通道等形式公开食品加工制作过程，公示食品原料及其来源等信息，接受社会监督"⟩
theorem rule_19272fb95564_26 (e : Evidence) (cs : List Claim) :
    review check_19272fb95564_26 e cs = .matchesText ↔ applies check_19272fb95564_26 e cs :=
  matches_iff check_19272fb95564_26 e cs
example : tests check_19272fb95564_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第四条（节选）　鼓励和支持国内外经济组织和个人依法投资建设、经营港口，引进先进技术和管理经验。
政策表述与事项
-/
def check_82fe368a224f_4 : Rule := ⟨"", [.encourage, .support], .none, "国内外经济组织和个人依法投资建设、经营港口，引进先进技术和管理经验"⟩
theorem rule_82fe368a224f_4 (e : Evidence) (cs : List Claim) :
    review check_82fe368a224f_4 e cs = .matchesText ↔ applies check_82fe368a224f_4 e cs :=
  matches_iff check_82fe368a224f_4 e cs
example : tests check_82fe368a224f_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十三条（节选）　支持港口经营人使用清洁环保运输方式，优先采用清洁化生产方式，更新改造港口作业机械等设施设备，开展船舶绿色低碳燃料加注业务，扩大港区电能、风能、氢能等新能源应用范围。
政策表述与事项
-/
def check_82fe368a224f_13 : Rule := ⟨"", [.support], .none, "港口经营人使用清洁环保运输方式，优先采用清洁化生产方式，更新改造港口作业机械等设施设备，开展船舶绿色低碳燃料加注业务，扩大港区电能、风能、氢能等新能源应用范围"⟩
theorem rule_82fe368a224f_13 (e : Evidence) (cs : List Claim) :
    review check_82fe368a224f_13 e cs = .matchesText ↔ applies check_82fe368a224f_13 e cs :=
  matches_iff check_82fe368a224f_13 e cs
example : tests check_82fe368a224f_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十六条（节选）　鼓励港口经营人与航运企业拓展港口航线网络，开拓巩固远洋干线，加密近洋航线班次，做强内贸航线，发展环渤海内支线。
政策表述与事项
-/
def check_82fe368a224f_16 : Rule := ⟨"", [.encourage], .none, "港口经营人与航运企业拓展港口航线网络，开拓巩固远洋干线，加密近洋航线班次，做强内贸航线，发展环渤海内支线"⟩
theorem rule_82fe368a224f_16 (e : Evidence) (cs : List Claim) :
    review check_82fe368a224f_16 e cs = .matchesText ↔ applies check_82fe368a224f_16 e cs :=
  matches_iff check_82fe368a224f_16 e cs
example : tests check_82fe368a224f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第十九条（节选）　本市支持天津滨海—中关村科技园高质量发展，复制用好北京中关村改革创新经验，构建类中关村创新创业生态系统，培育创新科技发展空间，打造北京创新资源在天津高质量转化优质承载地。
政策表述与事项
-/
def check_3cc4e70e5bb8_19 : Rule := ⟨"本市", [.support], .none, "天津滨海—中关村科技园高质量发展，复制用好北京中关村改革创新经验，构建类中关村创新创业生态系统，培育创新科技发展空间，打造北京创新资源在天津高质量转化优质承载地"⟩
theorem rule_3cc4e70e5bb8_19 (e : Evidence) (cs : List Claim) :
    review check_3cc4e70e5bb8_19 e cs = .matchesText ↔ applies check_3cc4e70e5bb8_19 e cs :=
  matches_iff check_3cc4e70e5bb8_19 e cs
example : tests check_3cc4e70e5bb8_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十二条（节选）　支持在滨海新区举办购物、文化、创意、设计、运动、动漫、影视、科技、旅游等领域的标志性活动，发展海洋文化体验、海洋休闲运动等亲海消费，培育首发经济、夜间经济，引育电影节、文化节、音乐节、服装节、演唱会等时尚消费活动，激发消费新活力。
政策表述与事项
-/
def check_3cc4e70e5bb8_22 : Rule := ⟨"", [.support], .none, "在滨海新区举办购物、文化、创意、设计、运动、动漫、影视、科技、旅游等领域的标志性活动，发展海洋文化体验、海洋休闲运动等亲海消费，培育首发经济、夜间经济，引育电影节、文化节、音乐节、服装节、演唱会等时尚消费活动，激发消费新活力"⟩
theorem rule_3cc4e70e5bb8_22 (e : Evidence) (cs : List Claim) :
    review check_3cc4e70e5bb8_22 e cs = .matchesText ↔ applies check_3cc4e70e5bb8_22 e cs :=
  matches_iff check_3cc4e70e5bb8_22 e cs
example : tests check_3cc4e70e5bb8_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十六条（节选）　支持滨海新区深化产教融合、科教融汇，加大高技能人才培养和使用力度。
政策表述与事项
-/
def check_3cc4e70e5bb8_26 : Rule := ⟨"", [.support], .none, "滨海新区深化产教融合、科教融汇，加大高技能人才培养和使用力度"⟩
theorem rule_3cc4e70e5bb8_26 (e : Evidence) (cs : List Claim) :
    review check_3cc4e70e5bb8_26 e cs = .matchesText ↔ applies check_3cc4e70e5bb8_26 e cs :=
  matches_iff check_3cc4e70e5bb8_26 e cs
example : tests check_3cc4e70e5bb8_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十八条（节选）　支持滨海新区复制自贸试验区改革开放经验，推动政策互动、优势叠加。
政策表述与事项
-/
def check_3cc4e70e5bb8_38 : Rule := ⟨"", [.support], .none, "滨海新区复制自贸试验区改革开放经验，推动政策互动、优势叠加"⟩
theorem rule_3cc4e70e5bb8_38 (e : Evidence) (cs : List Claim) :
    review check_3cc4e70e5bb8_38 e cs = .matchesText ↔ applies check_3cc4e70e5bb8_38 e cs :=
  matches_iff check_3cc4e70e5bb8_38 e cs
example : tests check_3cc4e70e5bb8_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十五条（节选）　支持滨海新区创新普惠托育服务发展模式，扩大普惠托育服务供给，提升服务可及性。
政策表述与事项
-/
def check_3cc4e70e5bb8_45 : Rule := ⟨"", [.support], .none, "滨海新区创新普惠托育服务发展模式，扩大普惠托育服务供给，提升服务可及性"⟩
theorem rule_3cc4e70e5bb8_45 (e : Evidence) (cs : List Claim) :
    review check_3cc4e70e5bb8_45 e cs = .matchesText ↔ applies check_3cc4e70e5bb8_45 e cs :=
  matches_iff check_3cc4e70e5bb8_45 e cs
example : tests check_3cc4e70e5bb8_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十九条（节选）　支持中新天津生态城建设国家绿色发展示范区，探索开展绿色低碳领域技术研发、标准制定、成果转化、产品应用等活动，推动生产、流通和消费过程实现减量化、再利用、资源化。
政策表述与事项
-/
def check_3cc4e70e5bb8_49 : Rule := ⟨"", [.support], .none, "中新天津生态城建设国家绿色发展示范区，探索开展绿色低碳领域技术研发、标准制定、成果转化、产品应用等活动，推动生产、流通和消费过程实现减量化、再利用、资源化"⟩
theorem rule_3cc4e70e5bb8_49 (e : Evidence) (cs : List Claim) :
    review check_3cc4e70e5bb8_49 e cs = .matchesText ↔ applies check_3cc4e70e5bb8_49 e cs :=
  matches_iff check_3cc4e70e5bb8_49 e cs
example : tests check_3cc4e70e5bb8_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
