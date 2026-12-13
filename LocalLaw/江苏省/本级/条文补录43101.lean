import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十二条（节选）　加强动植物检疫工作，防止危险性病、虫、草害的传播和蔓延。
地方机构职责与政策事项的具体对应
-/
-- 核对加强动植物检疫工作须防止的危险性病、虫、草害传播和蔓延两种情形。第一项取「动植物检疫工作」这类主体或条件，第二项取「传播」这类对应事项。
def listedPair_65d92ce3a959_22 (scope item : String) : Bool :=
  (["动植物检疫工作"] : List String).contains scope && (["传播", "蔓延"] : List String).contains item
theorem rule_65d92ce3a959_22 (s i : String) :
    listedPair_65d92ce3a959_22 s i = true ↔ s ∈ (["动植物检疫工作"] : List String) ∧ i ∈ (["传播", "蔓延"] : List String) := by
  simp only [listedPair_65d92ce3a959_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_65d92ce3a959_22 "动植物检疫工作" "传播" = true := by decide
example : listedPair_65d92ce3a959_22 "动植物检疫工作" "蔓延" = true := by decide
example : listedPair_65d92ce3a959_22 "动植物检疫工作" "未列事项" = false := by decide
example : listedPair_65d92ce3a959_22 "未列对象" "蔓延" = false := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十一条（节选）　动物饲养场（养殖小区）和隔离场所，动物屠宰加工厂（场），以及动物和动物产品无害化处理场所，应当符合《中华人民共和国动物防疫法》规定的动物防疫条件，取得动物防疫条件合格证。
地方机构职责与政策事项的具体对应
-/
-- 仅译首句所列场所并列的资格与证书义务，合格与否按外部认定。第一项取「动物饲养场（养殖小区）」这类主体或条件，第二项取「符合《中华人民共和国动物防疫法》规定的动物防疫条件」这类对应事项。
def listedPair_1328765c49c7_11 (scope item : String) : Bool :=
  (["动物饲养场（养殖小区）", "隔离场所", "动物屠宰加工厂（场）", "动物和动物产品无害化处理场所"] : List String).contains scope && (["符合《中华人民共和国动物防疫法》规定的动物防疫条件", "取得动物防疫条件合格证"] : List String).contains item
theorem rule_1328765c49c7_11 (s i : String) :
    listedPair_1328765c49c7_11 s i = true ↔ s ∈ (["动物饲养场（养殖小区）", "隔离场所", "动物屠宰加工厂（场）", "动物和动物产品无害化处理场所"] : List String) ∧ i ∈ (["符合《中华人民共和国动物防疫法》规定的动物防疫条件", "取得动物防疫条件合格证"] : List String) := by
  simp only [listedPair_1328765c49c7_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1328765c49c7_11 "动物饲养场（养殖小区）" "符合《中华人民共和国动物防疫法》规定的动物防疫条件" = true := by decide
example : listedPair_1328765c49c7_11 "动物和动物产品无害化处理场所" "取得动物防疫条件合格证" = true := by decide
example : listedPair_1328765c49c7_11 "动物饲养场（养殖小区）" "未列事项" = false := by decide
example : listedPair_1328765c49c7_11 "未列对象" "取得动物防疫条件合格证" = false := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十六条（节选）　动物饲养场（养殖小区）、动物隔离场所、动物屠宰加工厂（场）、经营动物的集贸市场应当按照重大动物疫情应急预案的要求，制定重大动物疫情应急工作方案，确定重大动物疫情应急预备人员，储备必要的应急处理所需物资。
地方机构职责与政策事项的具体对应
-/
-- 按预案要求核对组织与人员安排。第一项取「动物饲养场（养殖小区）」这类主体或条件，第二项取「制定重大动物疫情应急工作方案」这类对应事项。
def listedPair_1328765c49c7_16 (scope item : String) : Bool :=
  (["动物饲养场（养殖小区）", "动物隔离场所", "动物屠宰加工厂（场）", "经营动物的集贸市场"] : List String).contains scope && (["制定重大动物疫情应急工作方案", "确定重大动物疫情应急预备人员"] : List String).contains item
theorem rule_1328765c49c7_16 (s i : String) :
    listedPair_1328765c49c7_16 s i = true ↔ s ∈ (["动物饲养场（养殖小区）", "动物隔离场所", "动物屠宰加工厂（场）", "经营动物的集贸市场"] : List String) ∧ i ∈ (["制定重大动物疫情应急工作方案", "确定重大动物疫情应急预备人员"] : List String) := by
  simp only [listedPair_1328765c49c7_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1328765c49c7_16 "动物饲养场（养殖小区）" "制定重大动物疫情应急工作方案" = true := by decide
example : listedPair_1328765c49c7_16 "经营动物的集贸市场" "确定重大动物疫情应急预备人员" = true := by decide
example : listedPair_1328765c49c7_16 "动物饲养场（养殖小区）" "未列事项" = false := by decide
example : listedPair_1328765c49c7_16 "未列对象" "确定重大动物疫情应急预备人员" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第一条（节选）　为了预防、控制和消除传染病的发生与流行，保障人体健康，根据《中华人民共和国传染病防治法》（以下简称《传染病防治法》）和《中华人民共和国传染病防治法实施办法》（以下简称《传染病防治法实施办法》）的规定，结合本省实际，制定本实施办法。
地方机构职责与政策事项的具体对应
-/
-- 仅译本实施办法的两项依据与共同立法目的。第一项取「《中华人民共和国传染病防治法》」这类主体或条件，第二项取「保障人体健康」这类对应事项。
def listedPair_2393661c19f3_1 (scope item : String) : Bool :=
  (["《中华人民共和国传染病防治法》", "《中华人民共和国传染病防治法实施办法》"] : List String).contains scope && (["保障人体健康"] : List String).contains item
theorem rule_2393661c19f3_1 (s i : String) :
    listedPair_2393661c19f3_1 s i = true ↔ s ∈ (["《中华人民共和国传染病防治法》", "《中华人民共和国传染病防治法实施办法》"] : List String) ∧ i ∈ (["保障人体健康"] : List String) := by
  simp only [listedPair_2393661c19f3_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2393661c19f3_1 "《中华人民共和国传染病防治法》" "保障人体健康" = true := by decide
example : listedPair_2393661c19f3_1 "《中华人民共和国传染病防治法实施办法》" "保障人体健康" = true := by decide
example : listedPair_2393661c19f3_1 "《中华人民共和国传染病防治法》" "未列事项" = false := by decide
example : listedPair_2393661c19f3_1 "未列对象" "保障人体健康" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第四条（节选）　各级各类卫生防疫机构按照专业分工，承担责任范围内的传染病监测管理工作，并对下级卫生防疫机构进行业务指导。
地方机构职责与政策事项的具体对应
-/
-- 限按专业分工在责任范围内履职。第一项取「各级各类卫生防疫机构」这类主体或条件，第二项取「承担责任范围内的传染病监测管理工作」这类对应事项。
def listedPair_2393661c19f3_4 (scope item : String) : Bool :=
  (["各级各类卫生防疫机构"] : List String).contains scope && (["承担责任范围内的传染病监测管理工作", "对下级卫生防疫机构进行业务指导"] : List String).contains item
theorem rule_2393661c19f3_4 (s i : String) :
    listedPair_2393661c19f3_4 s i = true ↔ s ∈ (["各级各类卫生防疫机构"] : List String) ∧ i ∈ (["承担责任范围内的传染病监测管理工作", "对下级卫生防疫机构进行业务指导"] : List String) := by
  simp only [listedPair_2393661c19f3_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2393661c19f3_4 "各级各类卫生防疫机构" "承担责任范围内的传染病监测管理工作" = true := by decide
example : listedPair_2393661c19f3_4 "各级各类卫生防疫机构" "对下级卫生防疫机构进行业务指导" = true := by decide
example : listedPair_2393661c19f3_4 "各级各类卫生防疫机构" "未列事项" = false := by decide
example : listedPair_2393661c19f3_4 "未列对象" "对下级卫生防疫机构进行业务指导" = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十七条（节选）　本省推进与长江三角洲等区域相关省市林业有害生物防治协作，建立重大林业有害生物防治数据共享机制，开展联合监测、检疫、除治。
地方机构职责与政策事项的具体对应
-/
-- 核对与长江三角洲等区域相关省市协作和数据共享的制度安排。第一项取「本省」这类主体或条件，第二项取「林业有害生物防治协作」这类对应事项。
def listedPair_e69e766c658f_57 (scope item : String) : Bool :=
  (["本省"] : List String).contains scope && (["林业有害生物防治协作", "建立重大林业有害生物防治数据共享机制"] : List String).contains item
theorem rule_e69e766c658f_57 (s i : String) :
    listedPair_e69e766c658f_57 s i = true ↔ s ∈ (["本省"] : List String) ∧ i ∈ (["林业有害生物防治协作", "建立重大林业有害生物防治数据共享机制"] : List String) := by
  simp only [listedPair_e69e766c658f_57, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e69e766c658f_57 "本省" "林业有害生物防治协作" = true := by decide
example : listedPair_e69e766c658f_57 "本省" "建立重大林业有害生物防治数据共享机制" = true := by decide
example : listedPair_e69e766c658f_57 "本省" "未列事项" = false := by decide
example : listedPair_e69e766c658f_57 "未列对象" "建立重大林业有害生物防治数据共享机制" = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第四条（节选）　民兵、预备役工作应当适应新时期军事战略方针的要求，适应社会主义市场经济的需要，坚持平战结合，军民结合，注重质量建设。
地方机构职责与政策事项的具体对应
-/
-- 仅列预备役工作的经济适应与质量建设要求。第一项取「预备役工作」这类主体或条件，第二项取「适应社会主义市场经济的需要」这类对应事项。
def listedPair_3c2745aeaba3_4 (scope item : String) : Bool :=
  (["预备役工作"] : List String).contains scope && (["适应社会主义市场经济的需要", "注重质量建设"] : List String).contains item
theorem rule_3c2745aeaba3_4 (s i : String) :
    listedPair_3c2745aeaba3_4 s i = true ↔ s ∈ (["预备役工作"] : List String) ∧ i ∈ (["适应社会主义市场经济的需要", "注重质量建设"] : List String) := by
  simp only [listedPair_3c2745aeaba3_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3c2745aeaba3_4 "预备役工作" "适应社会主义市场经济的需要" = true := by decide
example : listedPair_3c2745aeaba3_4 "预备役工作" "注重质量建设" = true := by decide
example : listedPair_3c2745aeaba3_4 "预备役工作" "未列事项" = false := by decide
example : listedPair_3c2745aeaba3_4 "未列对象" "注重质量建设" = false := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十五条（节选）　病媒生物预防控制措施应当符合国家、省技术标准和操作规程，保障人身安全，避免和减少环境污染。
地方机构职责与政策事项的具体对应
-/
-- 仅译安全和环保目标。第一项取「病媒生物预防控制措施」这类主体或条件，第二项取「保障人身安全」这类对应事项。
def listedPair_2229c3ad0e74_45 (scope item : String) : Bool :=
  (["病媒生物预防控制措施"] : List String).contains scope && (["保障人身安全", "避免和减少环境污染"] : List String).contains item
theorem rule_2229c3ad0e74_45 (s i : String) :
    listedPair_2229c3ad0e74_45 s i = true ↔ s ∈ (["病媒生物预防控制措施"] : List String) ∧ i ∈ (["保障人身安全", "避免和减少环境污染"] : List String) := by
  simp only [listedPair_2229c3ad0e74_45, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2229c3ad0e74_45 "病媒生物预防控制措施" "保障人身安全" = true := by decide
example : listedPair_2229c3ad0e74_45 "病媒生物预防控制措施" "避免和减少环境污染" = true := by decide
example : listedPair_2229c3ad0e74_45 "病媒生物预防控制措施" "未列事项" = false := by decide
example : listedPair_2229c3ad0e74_45 "未列对象" "避免和减少环境污染" = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第四十七条（节选）　设区的市应当设置或者确定戒毒药物维持治疗机构，县（市）可以根据戒毒工作需要设置或者确定戒毒药物维持治疗机构。
地方机构职责与政策事项的具体对应
-/
-- 设区的市负有安排戒毒药物维持治疗机构的职责，任一所列方式均可，不涉及县级裁量。第一项取「设区的市」这类主体或条件，第二项取「设置」这类对应事项。
def listedPair_e3534dd3b7ce_47 (scope item : String) : Bool :=
  (["设区的市"] : List String).contains scope && (["设置", "确定"] : List String).contains item
theorem rule_e3534dd3b7ce_47 (s i : String) :
    listedPair_e3534dd3b7ce_47 s i = true ↔ s ∈ (["设区的市"] : List String) ∧ i ∈ (["设置", "确定"] : List String) := by
  simp only [listedPair_e3534dd3b7ce_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3534dd3b7ce_47 "设区的市" "设置" = true := by decide
example : listedPair_e3534dd3b7ce_47 "设区的市" "确定" = true := by decide
example : listedPair_e3534dd3b7ce_47 "设区的市" "未列事项" = false := by decide
example : listedPair_e3534dd3b7ce_47 "未列对象" "确定" = false := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五条（节选）　支持省产业技术研究院、省实验室以及省级技术创新中心、产业创新中心、制造业创新中心和工程技术创新平台等成为战略科技力量，与在苏国家实验室、国家科学技术研究开发机构和高水平研究型大学、科技领军企业等国家战略科技力量共同服务国家重大战略需要，全面提升江苏在国家创新体系中的地位。
地方机构职责与政策事项的具体对应
-/
-- 政策支持对象与任务，不认定机构已有相应资格。第一项取「省产业技术研究院」这类主体或条件，第二项取「成为战略科技力量」这类对应事项。
def listedPair_1ee820d50066_5 (scope item : String) : Bool :=
  (["省产业技术研究院", "省实验室", "省级技术创新中心", "产业创新中心", "制造业创新中心", "工程技术创新平台"] : List String).contains scope && (["成为战略科技力量", "共同服务国家重大战略需要"] : List String).contains item
theorem rule_1ee820d50066_5 (s i : String) :
    listedPair_1ee820d50066_5 s i = true ↔ s ∈ (["省产业技术研究院", "省实验室", "省级技术创新中心", "产业创新中心", "制造业创新中心", "工程技术创新平台"] : List String) ∧ i ∈ (["成为战略科技力量", "共同服务国家重大战略需要"] : List String) := by
  simp only [listedPair_1ee820d50066_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ee820d50066_5 "省产业技术研究院" "成为战略科技力量" = true := by decide
example : listedPair_1ee820d50066_5 "工程技术创新平台" "共同服务国家重大战略需要" = true := by decide
example : listedPair_1ee820d50066_5 "省产业技术研究院" "未列事项" = false := by decide
example : listedPair_1ee820d50066_5 "未列对象" "共同服务国家重大战略需要" = false := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第二十六条（节选）　支持企业建立重点实验室、工程（技术）研究中心、企业技术中心、院士工作站、博士后工作站、研究生工作站等企业科学技术研究开发机构。
地方机构职责与政策事项的具体对应
-/
-- 列出支持企业建立的研发机构类型。第一项取「企业」这类主体或条件，第二项取「重点实验室」这类对应事项。
def listedPair_1ee820d50066_26 (scope item : String) : Bool :=
  (["企业"] : List String).contains scope && (["重点实验室", "工程（技术）研究中心", "企业技术中心", "院士工作站", "博士后工作站", "研究生工作站"] : List String).contains item
theorem rule_1ee820d50066_26 (s i : String) :
    listedPair_1ee820d50066_26 s i = true ↔ s ∈ (["企业"] : List String) ∧ i ∈ (["重点实验室", "工程（技术）研究中心", "企业技术中心", "院士工作站", "博士后工作站", "研究生工作站"] : List String) := by
  simp only [listedPair_1ee820d50066_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ee820d50066_26 "企业" "重点实验室" = true := by decide
example : listedPair_1ee820d50066_26 "企业" "研究生工作站" = true := by decide
example : listedPair_1ee820d50066_26 "企业" "未列事项" = false := by decide
example : listedPair_1ee820d50066_26 "未列对象" "研究生工作站" = false := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第六条（节选）　艾滋病病人及病毒感染者的合法权益受法律保护。
地方机构职责与政策事项的具体对应
-/
-- 限本条语境中的艾滋病患者与感染者的权益保护。第一项取「艾滋病病人」这类主体或条件，第二项取「合法权益受法律保护」这类对应事项。
def listedPair_bad29c58b597_6 (scope item : String) : Bool :=
  (["艾滋病病人", "病毒感染者"] : List String).contains scope && (["合法权益受法律保护"] : List String).contains item
theorem rule_bad29c58b597_6 (s i : String) :
    listedPair_bad29c58b597_6 s i = true ↔ s ∈ (["艾滋病病人", "病毒感染者"] : List String) ∧ i ∈ (["合法权益受法律保护"] : List String) := by
  simp only [listedPair_bad29c58b597_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bad29c58b597_6 "艾滋病病人" "合法权益受法律保护" = true := by decide
example : listedPair_bad29c58b597_6 "病毒感染者" "合法权益受法律保护" = true := by decide
example : listedPair_bad29c58b597_6 "艾滋病病人" "未列事项" = false := by decide
example : listedPair_bad29c58b597_6 "未列对象" "合法权益受法律保护" = false := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第二十一条（节选）　出入境检验检疫机构负责对出入境人员及国境口岸相关人员实施艾滋病监测工作。
地方机构职责与政策事项的具体对应
-/
-- 仅核对艾滋病监测职责对应的法定机构。第一项取「出入境人员」这类主体或条件，第二项取「出入境检验检疫机构」这类对应事项。
def listedPair_bad29c58b597_21 (scope item : String) : Bool :=
  (["出入境人员", "国境口岸相关人员"] : List String).contains scope && (["出入境检验检疫机构"] : List String).contains item
theorem rule_bad29c58b597_21 (s i : String) :
    listedPair_bad29c58b597_21 s i = true ↔ s ∈ (["出入境人员", "国境口岸相关人员"] : List String) ∧ i ∈ (["出入境检验检疫机构"] : List String) := by
  simp only [listedPair_bad29c58b597_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bad29c58b597_21 "出入境人员" "出入境检验检疫机构" = true := by decide
example : listedPair_bad29c58b597_21 "国境口岸相关人员" "出入境检验检疫机构" = true := by decide
example : listedPair_bad29c58b597_21 "出入境人员" "未列事项" = false := by decide
example : listedPair_bad29c58b597_21 "未列对象" "出入境检验检疫机构" = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十一条（节选）　行政机关作出行政决定，依法需要听证、招标、拍卖、检验、检测、检疫、勘验、鉴定、专家评审和公示的，所需时间不计算在规定的期限内。
地方机构职责与政策事项的具体对应
-/
-- 限行政机关作出行政决定时依法需要的程序。第一项取「听证」这类主体或条件，第二项取「所需时间不计算在规定的期限内」这类对应事项。
def listedPair_9058c6e11002_51 (scope item : String) : Bool :=
  (["听证", "招标", "拍卖", "检验", "检测", "检疫", "勘验", "鉴定", "专家评审", "公示"] : List String).contains scope && (["所需时间不计算在规定的期限内"] : List String).contains item
theorem rule_9058c6e11002_51 (s i : String) :
    listedPair_9058c6e11002_51 s i = true ↔ s ∈ (["听证", "招标", "拍卖", "检验", "检测", "检疫", "勘验", "鉴定", "专家评审", "公示"] : List String) ∧ i ∈ (["所需时间不计算在规定的期限内"] : List String) := by
  simp only [listedPair_9058c6e11002_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9058c6e11002_51 "听证" "所需时间不计算在规定的期限内" = true := by decide
example : listedPair_9058c6e11002_51 "公示" "所需时间不计算在规定的期限内" = true := by decide
example : listedPair_9058c6e11002_51 "听证" "未列事项" = false := by decide
example : listedPair_9058c6e11002_51 "未列对象" "所需时间不计算在规定的期限内" = false := by decide

end LocalLaw.Supplement
