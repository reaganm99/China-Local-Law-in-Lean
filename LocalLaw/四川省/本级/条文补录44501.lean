import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十六条（节选）　人工繁育国家重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物以及省重点保护野生动物的，其场所、设施、技术等应当符合有关标准和防疫要求，并按照相关规定建立物种系谱、繁育档案和个体数据，保证动物来源合法，可追溯。
行政主体与所列义务或权限的对应范围
-/
-- 人工繁育上述保护动物时应按规定建立的溯源资料。第一项取「国家重点保护野生动物」这类主体或条件，第二项取「物种系谱」这类对应事项。
def listedPair_03e2e02345c9_26 (scope item : String) : Bool :=
  (["国家重点保护野生动物", "省重点保护野生动物"] : List String).contains scope && (["物种系谱", "繁育档案", "个体数据"] : List String).contains item
theorem rule_03e2e02345c9_26 (s i : String) :
    listedPair_03e2e02345c9_26 s i = true ↔ s ∈ (["国家重点保护野生动物", "省重点保护野生动物"] : List String) ∧ i ∈ (["物种系谱", "繁育档案", "个体数据"] : List String) := by
  simp only [listedPair_03e2e02345c9_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_03e2e02345c9_26 "国家重点保护野生动物" "物种系谱" = true := by decide
example : listedPair_03e2e02345c9_26 "省重点保护野生动物" "个体数据" = true := by decide
example : listedPair_03e2e02345c9_26 "国家重点保护野生动物" "未列事项" = false := by decide
example : listedPair_03e2e02345c9_26 "未列对象" "个体数据" = false := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第八条（节选）　农药生产企业、农药经营者、专业化病虫害防治服务组织等行业的协会应当宣传普及农药管理知识，提供行业相关信息、技术、安全用药培训等服务。
行政主体与所列义务或权限的对应范围
-/
-- 只译相应行业协会宣传管理知识并提供信息服务的责任，义务主体为协会。第一项取「农药生产企业」这类主体或条件，第二项取「宣传普及农药管理知识」这类对应事项。
def listedPair_feb8921bf9fd_8 (scope item : String) : Bool :=
  (["农药生产企业", "农药经营者", "专业化病虫害防治服务组织"] : List String).contains scope && (["宣传普及农药管理知识", "行业相关信息"] : List String).contains item
theorem rule_feb8921bf9fd_8 (s i : String) :
    listedPair_feb8921bf9fd_8 s i = true ↔ s ∈ (["农药生产企业", "农药经营者", "专业化病虫害防治服务组织"] : List String) ∧ i ∈ (["宣传普及农药管理知识", "行业相关信息"] : List String) := by
  simp only [listedPair_feb8921bf9fd_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_feb8921bf9fd_8 "农药生产企业" "宣传普及农药管理知识" = true := by decide
example : listedPair_feb8921bf9fd_8 "专业化病虫害防治服务组织" "行业相关信息" = true := by decide
example : listedPair_feb8921bf9fd_8 "农药生产企业" "未列事项" = false := by decide
example : listedPair_feb8921bf9fd_8 "未列对象" "行业相关信息" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第四条（节选）　各级植物检疫机构根据工作需要，可以建立健全植物检疫实验室或检验室，配备必要的检验、监测设备。
行政主体与所列义务或权限的对应范围
-/
-- 限按工作需要可以建立健全的机构设施类别。第一项取「各级植物检疫机构」这类主体或条件，第二项取「植物检疫实验室」这类对应事项。
def listedPair_e3255757ff90_4 (scope item : String) : Bool :=
  (["各级植物检疫机构"] : List String).contains scope && (["植物检疫实验室", "检验室"] : List String).contains item
theorem rule_e3255757ff90_4 (s i : String) :
    listedPair_e3255757ff90_4 s i = true ↔ s ∈ (["各级植物检疫机构"] : List String) ∧ i ∈ (["植物检疫实验室", "检验室"] : List String) := by
  simp only [listedPair_e3255757ff90_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_4 "各级植物检疫机构" "植物检疫实验室" = true := by decide
example : listedPair_e3255757ff90_4 "各级植物检疫机构" "检验室" = true := by decide
example : listedPair_e3255757ff90_4 "各级植物检疫机构" "未列事项" = false := by decide
example : listedPair_e3255757ff90_4 "未列对象" "检验室" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第七条（节选）　各级植物检疫机构，应对本地区的种子、苗木和其他繁殖材料的繁育单位和应施检疫的植物、植物产品的生产、经营单位进行植物检疫登记。
行政主体与所列义务或权限的对应范围
-/
-- 限各级植物检疫机构对本地区列举材料繁育单位的登记职责。第一项取「种子」这类主体或条件，第二项取「植物检疫登记」这类对应事项。
def listedPair_e3255757ff90_7 (scope item : String) : Bool :=
  (["种子", "苗木", "其他繁殖材料"] : List String).contains scope && (["植物检疫登记"] : List String).contains item
theorem rule_e3255757ff90_7 (s i : String) :
    listedPair_e3255757ff90_7 s i = true ↔ s ∈ (["种子", "苗木", "其他繁殖材料"] : List String) ∧ i ∈ (["植物检疫登记"] : List String) := by
  simp only [listedPair_e3255757ff90_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_7 "种子" "植物检疫登记" = true := by decide
example : listedPair_e3255757ff90_7 "其他繁殖材料" "植物检疫登记" = true := by decide
example : listedPair_e3255757ff90_7 "种子" "未列事项" = false := by decide
example : listedPair_e3255757ff90_7 "未列对象" "植物检疫登记" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第八条（节选）　植物检疫对象和应施检疫的植物、植物产品名单内的检疫分工，按国务院《植物检疫条例》的规定执行。
行政主体与所列义务或权限的对应范围
-/
-- 只译所列名单内检疫分工的依据。第一项取「植物检疫对象」这类主体或条件，第二项取「国务院《植物检疫条例》」这类对应事项。
def listedPair_e3255757ff90_8 (scope item : String) : Bool :=
  (["植物检疫对象", "应施检疫的植物"] : List String).contains scope && (["国务院《植物检疫条例》"] : List String).contains item
theorem rule_e3255757ff90_8 (s i : String) :
    listedPair_e3255757ff90_8 s i = true ↔ s ∈ (["植物检疫对象", "应施检疫的植物"] : List String) ∧ i ∈ (["国务院《植物检疫条例》"] : List String) := by
  simp only [listedPair_e3255757ff90_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_8 "植物检疫对象" "国务院《植物检疫条例》" = true := by decide
example : listedPair_e3255757ff90_8 "应施检疫的植物" "国务院《植物检疫条例》" = true := by decide
example : listedPair_e3255757ff90_8 "植物检疫对象" "未列事项" = false := by decide
example : listedPair_e3255757ff90_8 "未列对象" "国务院《植物检疫条例》" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十四条（节选）　省内调运应施检疫的植物、植物产品，由县级以上植物检疫机构检疫。
行政主体与所列义务或权限的对应范围
-/
-- 仅核对在省内调运应施检疫对象的管辖机关。第一项取「植物」这类主体或条件，第二项取「县级以上植物检疫机构」这类对应事项。
def listedPair_e3255757ff90_24 (scope item : String) : Bool :=
  (["植物", "植物产品"] : List String).contains scope && (["县级以上植物检疫机构"] : List String).contains item
theorem rule_e3255757ff90_24 (s i : String) :
    listedPair_e3255757ff90_24 s i = true ↔ s ∈ (["植物", "植物产品"] : List String) ∧ i ∈ (["县级以上植物检疫机构"] : List String) := by
  simp only [listedPair_e3255757ff90_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_24 "植物" "县级以上植物检疫机构" = true := by decide
example : listedPair_e3255757ff90_24 "植物产品" "县级以上植物检疫机构" = true := by decide
example : listedPair_e3255757ff90_24 "植物" "未列事项" = false := by decide
example : listedPair_e3255757ff90_24 "未列对象" "县级以上植物检疫机构" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第三十二条（节选）　对可能被检疫对象污染的包装材料、运载工具、场地、仓库等应实施检疫；
行政主体与所列义务或权限的对应范围
-/
-- 限可能受到检疫对象污染的情形，是否存在该可能性取外部判断。第一项取「包装材料」这类主体或条件，第二项取「应实施检疫」这类对应事项。
def listedPair_e3255757ff90_32 (scope item : String) : Bool :=
  (["包装材料", "运载工具", "场地", "仓库"] : List String).contains scope && (["应实施检疫"] : List String).contains item
theorem rule_e3255757ff90_32 (s i : String) :
    listedPair_e3255757ff90_32 s i = true ↔ s ∈ (["包装材料", "运载工具", "场地", "仓库"] : List String) ∧ i ∈ (["应实施检疫"] : List String) := by
  simp only [listedPair_e3255757ff90_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_32 "包装材料" "应实施检疫" = true := by decide
example : listedPair_e3255757ff90_32 "仓库" "应实施检疫" = true := by decide
example : listedPair_e3255757ff90_32 "包装材料" "未列事项" = false := by decide
example : listedPair_e3255757ff90_32 "未列对象" "应实施检疫" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第四十二条（节选）　进出境植物的检疫，按照《中华人民共和国进出境动植物检疫法》及其实施条例的规定执行。
行政主体与所列义务或权限的对应范围
-/
-- 仅译本地条文指定适用的文件。第一项取「进出境植物的检疫」这类主体或条件，第二项取「《中华人民共和国进出境动植物检疫法》」这类对应事项。
def listedPair_e3255757ff90_42 (scope item : String) : Bool :=
  (["进出境植物的检疫"] : List String).contains scope && (["《中华人民共和国进出境动植物检疫法》", "实施条例"] : List String).contains item
theorem rule_e3255757ff90_42 (s i : String) :
    listedPair_e3255757ff90_42 s i = true ↔ s ∈ (["进出境植物的检疫"] : List String) ∧ i ∈ (["《中华人民共和国进出境动植物检疫法》", "实施条例"] : List String) := by
  simp only [listedPair_e3255757ff90_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3255757ff90_42 "进出境植物的检疫" "《中华人民共和国进出境动植物检疫法》" = true := by decide
example : listedPair_e3255757ff90_42 "进出境植物的检疫" "实施条例" = true := by decide
example : listedPair_e3255757ff90_42 "进出境植物的检疫" "未列事项" = false := by decide
example : listedPair_e3255757ff90_42 "未列对象" "实施条例" = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十六条（节选）　生产、销售、使用放射性同位素和射线装置的单位应当建立辐射监测制度，组织对从业人员个人辐射剂量、工作场所及周围环境进行监测，并建立相应档案。
行政主体与所列义务或权限的对应范围
-/
-- 限涉及放射性同位素和射线装置的单位，仅译制度和记录义务。第一项取「生产」这类主体或条件，第二项取「建立辐射监测制度」这类对应事项。
def listedPair_a693e8884dc3_16 (scope item : String) : Bool :=
  (["生产", "销售", "使用"] : List String).contains scope && (["建立辐射监测制度", "建立相应档案"] : List String).contains item
theorem rule_a693e8884dc3_16 (s i : String) :
    listedPair_a693e8884dc3_16 s i = true ↔ s ∈ (["生产", "销售", "使用"] : List String) ∧ i ∈ (["建立辐射监测制度", "建立相应档案"] : List String) := by
  simp only [listedPair_a693e8884dc3_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a693e8884dc3_16 "生产" "建立辐射监测制度" = true := by decide
example : listedPair_a693e8884dc3_16 "使用" "建立相应档案" = true := by decide
example : listedPair_a693e8884dc3_16 "生产" "未列事项" = false := by decide
example : listedPair_a693e8884dc3_16 "未列对象" "建立相应档案" = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二十七条（节选）　使用工业废渣、石材加工的建筑材料和装饰材料应当符合国家建筑材料放射性核素控制标准。
行政主体与所列义务或权限的对应范围
-/
-- 仅译使用工业废渣或石材加工的两类材料对应的法定标准。第一项取「建筑材料」这类主体或条件，第二项取「国家建筑材料放射性核素控制标准」这类对应事项。
def listedPair_a693e8884dc3_27 (scope item : String) : Bool :=
  (["建筑材料", "装饰材料"] : List String).contains scope && (["国家建筑材料放射性核素控制标准"] : List String).contains item
theorem rule_a693e8884dc3_27 (s i : String) :
    listedPair_a693e8884dc3_27 s i = true ↔ s ∈ (["建筑材料", "装饰材料"] : List String) ∧ i ∈ (["国家建筑材料放射性核素控制标准"] : List String) := by
  simp only [listedPair_a693e8884dc3_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a693e8884dc3_27 "建筑材料" "国家建筑材料放射性核素控制标准" = true := by decide
example : listedPair_a693e8884dc3_27 "装饰材料" "国家建筑材料放射性核素控制标准" = true := by decide
example : listedPair_a693e8884dc3_27 "建筑材料" "未列事项" = false := by decide
example : listedPair_a693e8884dc3_27 "未列对象" "国家建筑材料放射性核素控制标准" = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十条（节选）　放射性固体废物处置设施和铀（钍）矿的尾矿库等依法退役后，运行管理单位应当按规定对退役后的场所进行安全监护、监测，确保辐射环境安全。
行政主体与所列义务或权限的对应范围
-/
-- 限所列场所依法退役后按规定承担的管理职责。第一项取「运行管理单位」这类主体或条件，第二项取「安全监护」这类对应事项。
def listedPair_a693e8884dc3_30 (scope item : String) : Bool :=
  (["运行管理单位"] : List String).contains scope && (["安全监护", "监测"] : List String).contains item
theorem rule_a693e8884dc3_30 (s i : String) :
    listedPair_a693e8884dc3_30 s i = true ↔ s ∈ (["运行管理单位"] : List String) ∧ i ∈ (["安全监护", "监测"] : List String) := by
  simp only [listedPair_a693e8884dc3_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a693e8884dc3_30 "运行管理单位" "安全监护" = true := by decide
example : listedPair_a693e8884dc3_30 "运行管理单位" "监测" = true := by decide
example : listedPair_a693e8884dc3_30 "运行管理单位" "未列事项" = false := by decide
example : listedPair_a693e8884dc3_30 "未列对象" "监测" = false := by decide

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十八条（节选）　三江新区应当推动国家级和省级重点实验室、技术创新中心、新兴产业创新中心、制造业创新中心等科技创新平台的布局建设，依托相关科技创新中心和园区打造科技创新体集群。
行政主体与所列义务或权限的对应范围
-/
-- 仅核对新区应推动布局建设的创新平台类别。第一项取「三江新区」这类主体或条件，第二项取「国家级和省级重点实验室」这类对应事项。
def listedPair_0f9fd624a703_18 (scope item : String) : Bool :=
  (["三江新区"] : List String).contains scope && (["国家级和省级重点实验室", "技术创新中心", "新兴产业创新中心", "制造业创新中心"] : List String).contains item
theorem rule_0f9fd624a703_18 (s i : String) :
    listedPair_0f9fd624a703_18 s i = true ↔ s ∈ (["三江新区"] : List String) ∧ i ∈ (["国家级和省级重点实验室", "技术创新中心", "新兴产业创新中心", "制造业创新中心"] : List String) := by
  simp only [listedPair_0f9fd624a703_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0f9fd624a703_18 "三江新区" "国家级和省级重点实验室" = true := by decide
example : listedPair_0f9fd624a703_18 "三江新区" "制造业创新中心" = true := by decide
example : listedPair_0f9fd624a703_18 "三江新区" "未列事项" = false := by decide
example : listedPair_0f9fd624a703_18 "未列对象" "制造业创新中心" = false := by decide

end LocalLaw.Supplement
