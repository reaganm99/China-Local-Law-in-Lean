import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第四条（节选）　常委会组成人员要强化党的创新理论武装，深入学习习近平新时代中国特色社会主义思想，特别是将学习贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想作为必修课和基本功，不断提升政治站位和理论水平。
所在地适用对象与文件或任务的关系
-/
-- 仅核对本条列为必修课和基本功的学习事项。第一项取「常委会组成人员」这类主体或条件，第二项取「习近平法治思想」这类对应事项。
def listedPair_f9c75906eda6_4 (scope item : String) : Bool :=
  (["常委会组成人员"] : List String).contains scope && (["习近平法治思想", "习近平总书记关于坚持和完善人民代表大会制度的重要思想"] : List String).contains item
theorem rule_f9c75906eda6_4 (s i : String) :
    listedPair_f9c75906eda6_4 s i = true ↔ s ∈ (["常委会组成人员"] : List String) ∧ i ∈ (["习近平法治思想", "习近平总书记关于坚持和完善人民代表大会制度的重要思想"] : List String) := by
  simp only [listedPair_f9c75906eda6_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c75906eda6_4 "常委会组成人员" "习近平法治思想" = true := by decide
example : listedPair_f9c75906eda6_4 "常委会组成人员" "习近平总书记关于坚持和完善人民代表大会制度的重要思想" = true := by decide
example : listedPair_f9c75906eda6_4 "常委会组成人员" "未列事项" = false := by decide
example : listedPair_f9c75906eda6_4 "未列对象" "习近平总书记关于坚持和完善人民代表大会制度的重要思想" = false := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四条（节选）　工资集体协商是调整和确定企业收入分配制度和分配标准等工资事项的基本形式。
所在地适用对象与文件或任务的关系
-/
-- 核对作为调整和确定企业工资事项基本形式的集体协商。第一项取「工资集体协商」这类主体或条件，第二项取「企业收入分配制度」这类对应事项。
def listedPair_044effc70ce4_4 (scope item : String) : Bool :=
  (["工资集体协商"] : List String).contains scope && (["企业收入分配制度", "分配标准"] : List String).contains item
theorem rule_044effc70ce4_4 (s i : String) :
    listedPair_044effc70ce4_4 s i = true ↔ s ∈ (["工资集体协商"] : List String) ∧ i ∈ (["企业收入分配制度", "分配标准"] : List String) := by
  simp only [listedPair_044effc70ce4_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_044effc70ce4_4 "工资集体协商" "企业收入分配制度" = true := by decide
example : listedPair_044effc70ce4_4 "工资集体协商" "分配标准" = true := by decide
example : listedPair_044effc70ce4_4 "工资集体协商" "未列事项" = false := by decide
example : listedPair_044effc70ce4_4 "未列对象" "分配标准" = false := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十一条（节选）　生产种子应当执行种子生产技术操作规程和种子检验、检疫规程，保证种子符合净度、纯度、发芽率等质量要求和检疫要求。
所在地适用对象与文件或任务的关系
-/
-- 仅核对法定质量要求的列举项目。第一项取「生产种子」这类主体或条件，第二项取「净度」这类对应事项。
def listedPair_77ac511e913e_31 (scope item : String) : Bool :=
  (["生产种子"] : List String).contains scope && (["净度", "纯度", "发芽率"] : List String).contains item
theorem rule_77ac511e913e_31 (s i : String) :
    listedPair_77ac511e913e_31 s i = true ↔ s ∈ (["生产种子"] : List String) ∧ i ∈ (["净度", "纯度", "发芽率"] : List String) := by
  simp only [listedPair_77ac511e913e_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_77ac511e913e_31 "生产种子" "净度" = true := by decide
example : listedPair_77ac511e913e_31 "生产种子" "发芽率" = true := by decide
example : listedPair_77ac511e913e_31 "生产种子" "未列事项" = false := by decide
example : listedPair_77ac511e913e_31 "未列对象" "发芽率" = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第八条（节选）　军事机关负责民兵、预备役人员的国防教育工作，协调驻地部队、军事院校参与当地的国防教育，为当地开展国防教育活动提供师资、场地以及其他便利条件。
所在地适用对象与文件或任务的关系
-/
-- 核对国防教育工作的对象及负责机关。第一项取「民兵」这类主体或条件，第二项取「军事机关」这类对应事项。
def listedPair_d7341324dec9_8 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["军事机关"] : List String).contains item
theorem rule_d7341324dec9_8 (s i : String) :
    listedPair_d7341324dec9_8 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["军事机关"] : List String) := by
  simp only [listedPair_d7341324dec9_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d7341324dec9_8 "民兵" "军事机关" = true := by decide
example : listedPair_d7341324dec9_8 "预备役人员" "军事机关" = true := by decide
example : listedPair_d7341324dec9_8 "民兵" "未列事项" = false := by decide
example : listedPair_d7341324dec9_8 "未列对象" "军事机关" = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十八条（节选）　人民防空战备仓库用地属于国防用地，其设备、设施属国防资产，不得侵占和破坏。
所在地适用对象与文件或任务的关系
-/
-- 仅核对人民防空战备仓库有关资产的归类。第一项取「设备」这类主体或条件，第二项取「国防资产」这类对应事项。
def listedPair_1ad0fbf75278_18 (scope item : String) : Bool :=
  (["设备", "设施"] : List String).contains scope && (["国防资产"] : List String).contains item
theorem rule_1ad0fbf75278_18 (s i : String) :
    listedPair_1ad0fbf75278_18 s i = true ↔ s ∈ (["设备", "设施"] : List String) ∧ i ∈ (["国防资产"] : List String) := by
  simp only [listedPair_1ad0fbf75278_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ad0fbf75278_18 "设备" "国防资产" = true := by decide
example : listedPair_1ad0fbf75278_18 "设施" "国防资产" = true := by decide
example : listedPair_1ad0fbf75278_18 "设备" "未列事项" = false := by decide
example : listedPair_1ad0fbf75278_18 "未列对象" "国防资产" = false := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第四十三条（节选）　依法核定作为文物保护的建筑物、抢险救灾和其他临时性房屋建筑、农民自建低层住宅、涉及保密、军事等国家规定工程的建筑市场活动，以及既有住宅室内装饰装修等活动不适用本条例。
所在地适用对象与文件或任务的关系
-/
-- 限各项相应的建筑市场或装修活动。第一项取「依法核定作为文物保护的建筑物」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_251b2e9bf458_43 (scope item : String) : Bool :=
  (["依法核定作为文物保护的建筑物", "农民自建低层住宅", "既有住宅室内装饰装修"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_251b2e9bf458_43 (s i : String) :
    listedPair_251b2e9bf458_43 s i = true ↔ s ∈ (["依法核定作为文物保护的建筑物", "农民自建低层住宅", "既有住宅室内装饰装修"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_251b2e9bf458_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_251b2e9bf458_43 "依法核定作为文物保护的建筑物" "不适用本条例" = true := by decide
example : listedPair_251b2e9bf458_43 "既有住宅室内装饰装修" "不适用本条例" = true := by decide
example : listedPair_251b2e9bf458_43 "依法核定作为文物保护的建筑物" "未列事项" = false := by decide
example : listedPair_251b2e9bf458_43 "未列对象" "不适用本条例" = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第六条（节选）　国有林保护中心、国有林业局、森林经营局和具有森林管理职能的自然保护地等单位，负责本经营管理区域的林业有害生物防治工作，建立健全森防检疫机构，由其履行第五条第一款规定的森防检疫机构的职责。
所在地适用对象与文件或任务的关系
-/
-- 限这些单位经营管理区域的工作和机构职责。第一项取「国有林保护中心」这类主体或条件，第二项取「负责本经营管理区域的林业有害生物防治工作」这类对应事项。
def listedPair_49e360636412_6 (scope item : String) : Bool :=
  (["国有林保护中心", "国有林业局", "森林经营局", "具有森林管理职能的自然保护地"] : List String).contains scope && (["负责本经营管理区域的林业有害生物防治工作", "建立健全森防检疫机构"] : List String).contains item
theorem rule_49e360636412_6 (s i : String) :
    listedPair_49e360636412_6 s i = true ↔ s ∈ (["国有林保护中心", "国有林业局", "森林经营局", "具有森林管理职能的自然保护地"] : List String) ∧ i ∈ (["负责本经营管理区域的林业有害生物防治工作", "建立健全森防检疫机构"] : List String) := by
  simp only [listedPair_49e360636412_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_49e360636412_6 "国有林保护中心" "负责本经营管理区域的林业有害生物防治工作" = true := by decide
example : listedPair_49e360636412_6 "具有森林管理职能的自然保护地" "建立健全森防检疫机构" = true := by decide
example : listedPair_49e360636412_6 "国有林保护中心" "未列事项" = false := by decide
example : listedPair_49e360636412_6 "未列对象" "建立健全森防检疫机构" = false := by decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十三条（节选）　具备开放条件的旧址、遗址、纪念设施，党史馆、军事馆、档案馆、博物馆、方志馆、纪念馆、美术馆、图书馆等收藏研究单位，应当按照有关规定，免费或者优惠向社会公众开放，并利用收藏的红色资源，为公众提供陈列展览、展示体验、公益讲解等服务，开展公益讲座、媒体宣传、阅读推广等传承弘扬活动。
所在地适用对象与文件或任务的关系
-/
-- 限具备开放条件并利用所藏红色资源面向公众的服务。第一项取「党史馆」这类主体或条件，第二项取「陈列展览」这类对应事项。
def listedPair_72d025b3457e_33 (scope item : String) : Bool :=
  (["党史馆", "军事馆", "档案馆", "博物馆", "方志馆", "纪念馆", "美术馆", "图书馆"] : List String).contains scope && (["陈列展览", "展示体验", "公益讲解"] : List String).contains item
theorem rule_72d025b3457e_33 (s i : String) :
    listedPair_72d025b3457e_33 s i = true ↔ s ∈ (["党史馆", "军事馆", "档案馆", "博物馆", "方志馆", "纪念馆", "美术馆", "图书馆"] : List String) ∧ i ∈ (["陈列展览", "展示体验", "公益讲解"] : List String) := by
  simp only [listedPair_72d025b3457e_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_72d025b3457e_33 "党史馆" "陈列展览" = true := by decide
example : listedPair_72d025b3457e_33 "图书馆" "公益讲解" = true := by decide
example : listedPair_72d025b3457e_33 "党史馆" "未列事项" = false := by decide
example : listedPair_72d025b3457e_33 "未列对象" "公益讲解" = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二条（节选）　本条例所称辐射是指放射性辐射和电磁辐射。
所在地适用对象与文件或任务的关系
-/
-- 核对本条例首句的定义范围。第一项取「辐射」这类主体或条件，第二项取「放射性辐射」这类对应事项。
def listedPair_480a04fad682_2 (scope item : String) : Bool :=
  (["辐射"] : List String).contains scope && (["放射性辐射", "电磁辐射"] : List String).contains item
theorem rule_480a04fad682_2 (s i : String) :
    listedPair_480a04fad682_2 s i = true ↔ s ∈ (["辐射"] : List String) ∧ i ∈ (["放射性辐射", "电磁辐射"] : List String) := by
  simp only [listedPair_480a04fad682_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_480a04fad682_2 "辐射" "放射性辐射" = true := by decide
example : listedPair_480a04fad682_2 "辐射" "电磁辐射" = true := by decide
example : listedPair_480a04fad682_2 "辐射" "未列事项" = false := by decide
example : listedPair_480a04fad682_2 "未列对象" "电磁辐射" = false := by decide

end LocalLaw.Supplement
