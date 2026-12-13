import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十三条（节选）　具有独立利用价值的特定空间以及码头、油库等其他建筑物、构筑物所有权的登记，按照房屋所有权登记有关规定办理。
地方办理机关、事项与适用对象
-/
-- 仅核对所有权登记参照的规定。第一项取「具有独立利用价值的特定空间」这类主体或条件，第二项取「房屋所有权登记」这类对应事项。
def listedPair_4b6702646b86_43 (scope item : String) : Bool :=
  (["具有独立利用价值的特定空间", "码头", "油库"] : List String).contains scope && (["房屋所有权登记"] : List String).contains item
theorem rule_4b6702646b86_43 (s i : String) :
    listedPair_4b6702646b86_43 s i = true ↔ s ∈ (["具有独立利用价值的特定空间", "码头", "油库"] : List String) ∧ i ∈ (["房屋所有权登记"] : List String) := by
  simp only [listedPair_4b6702646b86_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4b6702646b86_43 "具有独立利用价值的特定空间" "房屋所有权登记" = true := by decide
example : listedPair_4b6702646b86_43 "油库" "房屋所有权登记" = true := by decide
example : listedPair_4b6702646b86_43 "具有独立利用价值的特定空间" "未列事项" = false := by decide
example : listedPair_4b6702646b86_43 "未列对象" "房屋所有权登记" = false := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十一条（节选）　建设、勘察、设计、施工、监理、试验检测等单位委托咨询服务单位提供质量和安全生产技术、管理等咨询服务的，咨询服务单位对出具的咨询服务成果承担相应责任。
地方办理机关、事项与适用对象
-/
-- 给定质量和安全生产咨询委托，受托方对其出具的成果承担相应责任。第一项取「建设」这类主体或条件，第二项取「咨询服务单位」这类对应事项。
def listedPair_9b3bd28c1598_21 (scope item : String) : Bool :=
  (["建设", "勘察", "设计", "施工", "监理", "试验检测"] : List String).contains scope && (["咨询服务单位"] : List String).contains item
theorem rule_9b3bd28c1598_21 (s i : String) :
    listedPair_9b3bd28c1598_21 s i = true ↔ s ∈ (["建设", "勘察", "设计", "施工", "监理", "试验检测"] : List String) ∧ i ∈ (["咨询服务单位"] : List String) := by
  simp only [listedPair_9b3bd28c1598_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9b3bd28c1598_21 "建设" "咨询服务单位" = true := by decide
example : listedPair_9b3bd28c1598_21 "试验检测" "咨询服务单位" = true := by decide
example : listedPair_9b3bd28c1598_21 "建设" "未列事项" = false := by decide
example : listedPair_9b3bd28c1598_21 "未列对象" "咨询服务单位" = false := by decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第四条（节选）　认真研究处理代表建议、批评和意见并负责答复，是有关机关、组织的法定职责和应尽义务。
地方办理机关、事项与适用对象
-/
-- 核对代表建议、批评和意见的两项法定职责。第一项取「有关机关」这类主体或条件，第二项取「研究处理」这类对应事项。
def listedPair_dc69ed600c13_4 (scope item : String) : Bool :=
  (["有关机关", "组织"] : List String).contains scope && (["研究处理", "答复"] : List String).contains item
theorem rule_dc69ed600c13_4 (s i : String) :
    listedPair_dc69ed600c13_4 s i = true ↔ s ∈ (["有关机关", "组织"] : List String) ∧ i ∈ (["研究处理", "答复"] : List String) := by
  simp only [listedPair_dc69ed600c13_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dc69ed600c13_4 "有关机关" "研究处理" = true := by decide
example : listedPair_dc69ed600c13_4 "组织" "答复" = true := by decide
example : listedPair_dc69ed600c13_4 "有关机关" "未列事项" = false := by decide
example : listedPair_dc69ed600c13_4 "未列对象" "答复" = false := by decide

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十八条（节选）　鼓励、引导和支持相关协会、学会、基金会等社会组织，参与公共文化服务，为公共文化服务提供法律、政策、金融、技术、管理和市场信息等方面的支持。
地方办理机关、事项与适用对象
-/
-- 限鼓励参与公共文化服务的社会组织和支持领域。第一项取「相关协会」这类主体或条件，第二项取「法律」这类对应事项。
def listedPair_17f09cc88a5e_38 (scope item : String) : Bool :=
  (["相关协会", "学会", "基金会"] : List String).contains scope && (["法律", "政策", "金融", "技术", "管理", "市场信息"] : List String).contains item
theorem rule_17f09cc88a5e_38 (s i : String) :
    listedPair_17f09cc88a5e_38 s i = true ↔ s ∈ (["相关协会", "学会", "基金会"] : List String) ∧ i ∈ (["法律", "政策", "金融", "技术", "管理", "市场信息"] : List String) := by
  simp only [listedPair_17f09cc88a5e_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_17f09cc88a5e_38 "相关协会" "法律" = true := by decide
example : listedPair_17f09cc88a5e_38 "基金会" "市场信息" = true := by decide
example : listedPair_17f09cc88a5e_38 "相关协会" "未列事项" = false := by decide
example : listedPair_17f09cc88a5e_38 "未列对象" "市场信息" = false := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十三条（节选）　村（社区）股份经济合作社章程除载明本条例第八条所列各事项外，还应当载明股份设置及量化配置、单个农户家庭持有股份的最高比例、治理结构及制度、股份权能、股份转让办法等事项。
地方办理机关、事项与适用对象
-/
-- 限第八条以外应当载明的事项，逐项检查。第一项取「股份经济合作社章程」这类主体或条件，第二项取「股份设置及量化配置」这类对应事项。
def listedPair_59d375b99fa9_43 (scope item : String) : Bool :=
  (["股份经济合作社章程"] : List String).contains scope && (["股份设置及量化配置", "单个农户家庭持有股份的最高比例", "治理结构及制度", "股份权能", "股份转让办法"] : List String).contains item
theorem rule_59d375b99fa9_43 (s i : String) :
    listedPair_59d375b99fa9_43 s i = true ↔ s ∈ (["股份经济合作社章程"] : List String) ∧ i ∈ (["股份设置及量化配置", "单个农户家庭持有股份的最高比例", "治理结构及制度", "股份权能", "股份转让办法"] : List String) := by
  simp only [listedPair_59d375b99fa9_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_59d375b99fa9_43 "股份经济合作社章程" "股份设置及量化配置" = true := by decide
example : listedPair_59d375b99fa9_43 "股份经济合作社章程" "股份转让办法" = true := by decide
example : listedPair_59d375b99fa9_43 "股份经济合作社章程" "未列事项" = false := by decide
example : listedPair_59d375b99fa9_43 "未列对象" "股份转让办法" = false := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第九条（节选）　建立与长江三角洲及其他相邻区域土壤污染防治联动工作机制，开展土壤污染预防、风险管控和修复、执法、应急处置等领域的合作。
地方办理机关、事项与适用对象
-/
-- 核对土壤污染防治联动地区和合作领域。第一项取「长江三角洲」这类主体或条件，第二项取「土壤污染预防」这类对应事项。
def listedPair_0a2b1f5bf235_9 (scope item : String) : Bool :=
  (["长江三角洲", "其他相邻区域"] : List String).contains scope && (["土壤污染预防", "风险管控和修复", "执法", "应急处置"] : List String).contains item
theorem rule_0a2b1f5bf235_9 (s i : String) :
    listedPair_0a2b1f5bf235_9 s i = true ↔ s ∈ (["长江三角洲", "其他相邻区域"] : List String) ∧ i ∈ (["土壤污染预防", "风险管控和修复", "执法", "应急处置"] : List String) := by
  simp only [listedPair_0a2b1f5bf235_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a2b1f5bf235_9 "长江三角洲" "土壤污染预防" = true := by decide
example : listedPair_0a2b1f5bf235_9 "其他相邻区域" "应急处置" = true := by decide
example : listedPair_0a2b1f5bf235_9 "长江三角洲" "未列事项" = false := by decide
example : listedPair_0a2b1f5bf235_9 "未列对象" "应急处置" = false := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第六十四条（节选）　设区的市、县（市）人民政府根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。
地方办理机关、事项与适用对象
-/
-- 限地方政府按本地实际情况确定限制或禁止的权限。第一项取「设区的市」这类主体或条件，第二项取「时间」这类对应事项。
def listedPair_30fd59594ff7_64 (scope item : String) : Bool :=
  (["设区的市", "县（市）"] : List String).contains scope && (["时间", "地点", "种类"] : List String).contains item
theorem rule_30fd59594ff7_64 (s i : String) :
    listedPair_30fd59594ff7_64 s i = true ↔ s ∈ (["设区的市", "县（市）"] : List String) ∧ i ∈ (["时间", "地点", "种类"] : List String) := by
  simp only [listedPair_30fd59594ff7_64, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_30fd59594ff7_64 "设区的市" "时间" = true := by decide
example : listedPair_30fd59594ff7_64 "县（市）" "种类" = true := by decide
example : listedPair_30fd59594ff7_64 "设区的市" "未列事项" = false := by decide
example : listedPair_30fd59594ff7_64 "未列对象" "种类" = false := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第七十六条（节选）　本条例所称的小型、微型企业，按照国家有关中小企业划型标准执行。
地方办理机关、事项与适用对象
-/
-- 两类企业适用的划型标准。第一项取「小型」这类主体或条件，第二项取「国家有关中小企业划型标准」这类对应事项。
def listedPair_003a0d56f5bc_76 (scope item : String) : Bool :=
  (["小型", "微型"] : List String).contains scope && (["国家有关中小企业划型标准"] : List String).contains item
theorem rule_003a0d56f5bc_76 (s i : String) :
    listedPair_003a0d56f5bc_76 s i = true ↔ s ∈ (["小型", "微型"] : List String) ∧ i ∈ (["国家有关中小企业划型标准"] : List String) := by
  simp only [listedPair_003a0d56f5bc_76, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_003a0d56f5bc_76 "小型" "国家有关中小企业划型标准" = true := by decide
example : listedPair_003a0d56f5bc_76 "微型" "国家有关中小企业划型标准" = true := by decide
example : listedPair_003a0d56f5bc_76 "小型" "未列事项" = false := by decide
example : listedPair_003a0d56f5bc_76 "未列对象" "国家有关中小企业划型标准" = false := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第三十一条（节选）　本办法规定的罚没收入上缴国库。
地方办理机关、事项与适用对象
-/
-- 限本办法项下的上缴收入与归集去向。第一项取「罚没收入」这类主体或条件，第二项取「国库」这类对应事项。
def listedPair_25d9b6c42f86_31 (scope item : String) : Bool :=
  (["罚没收入"] : List String).contains scope && (["国库"] : List String).contains item
theorem rule_25d9b6c42f86_31 (s i : String) :
    listedPair_25d9b6c42f86_31 s i = true ↔ s ∈ (["罚没收入"] : List String) ∧ i ∈ (["国库"] : List String) := by
  simp only [listedPair_25d9b6c42f86_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_25d9b6c42f86_31 "罚没收入" "国库" = true := by decide
example : listedPair_25d9b6c42f86_31 "罚没收入" "国库" = true := by decide
example : listedPair_25d9b6c42f86_31 "罚没收入" "未列事项" = false := by decide
example : listedPair_25d9b6c42f86_31 "未列对象" "国库" = false := by decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第五条（节选）　集会、游行、示威的主管机关，是集会、游行、示威举行地的县（市）公安局、城市公安分局；
地方办理机关、事项与适用对象
-/
-- 仅核一般情形下举行地的主管机关类型，跨域路线另核。第一项取「集会」这类主体或条件，第二项取「县（市）公安局」这类对应事项。
def listedPair_222e627e9f62_5 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["县（市）公安局", "城市公安分局"] : List String).contains item
theorem rule_222e627e9f62_5 (s i : String) :
    listedPair_222e627e9f62_5 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["县（市）公安局", "城市公安分局"] : List String) := by
  simp only [listedPair_222e627e9f62_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_222e627e9f62_5 "集会" "县（市）公安局" = true := by decide
example : listedPair_222e627e9f62_5 "示威" "城市公安分局" = true := by decide
example : listedPair_222e627e9f62_5 "集会" "未列事项" = false := by decide
example : listedPair_222e627e9f62_5 "未列对象" "城市公安分局" = false := by decide

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十四条（节选）　人大街道工委向常务委员会报告工作。
地方办理机关、事项与适用对象
-/
-- 限工作报告的提交对象。第一项取「人大街道工委」这类主体或条件，第二项取「常务委员会」这类对应事项。
def listedPair_123c48696ff8_14 (scope item : String) : Bool :=
  (["人大街道工委"] : List String).contains scope && (["常务委员会"] : List String).contains item
theorem rule_123c48696ff8_14 (s i : String) :
    listedPair_123c48696ff8_14 s i = true ↔ s ∈ (["人大街道工委"] : List String) ∧ i ∈ (["常务委员会"] : List String) := by
  simp only [listedPair_123c48696ff8_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_123c48696ff8_14 "人大街道工委" "常务委员会" = true := by decide
example : listedPair_123c48696ff8_14 "人大街道工委" "常务委员会" = true := by decide
example : listedPair_123c48696ff8_14 "人大街道工委" "未列事项" = false := by decide
example : listedPair_123c48696ff8_14 "未列对象" "常务委员会" = false := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第八条（节选）　本省与长三角等区域其他省市在检验检测资质许可、监管执法、信用管理、风险防控、应急处置等方面加强合作，共同构建数据共享、结果互认、执法联动的检验检测监管体系。
地方办理机关、事项与适用对象
-/
-- 核对本省检验检测监管体系的合作领域。第一项取「长三角等区域其他省市」这类主体或条件，第二项取「检验检测资质许可」这类对应事项。
def listedPair_b8e7e3acf88d_8 (scope item : String) : Bool :=
  (["长三角等区域其他省市"] : List String).contains scope && (["检验检测资质许可", "监管执法", "信用管理", "风险防控", "应急处置"] : List String).contains item
theorem rule_b8e7e3acf88d_8 (s i : String) :
    listedPair_b8e7e3acf88d_8 s i = true ↔ s ∈ (["长三角等区域其他省市"] : List String) ∧ i ∈ (["检验检测资质许可", "监管执法", "信用管理", "风险防控", "应急处置"] : List String) := by
  simp only [listedPair_b8e7e3acf88d_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b8e7e3acf88d_8 "长三角等区域其他省市" "检验检测资质许可" = true := by decide
example : listedPair_b8e7e3acf88d_8 "长三角等区域其他省市" "应急处置" = true := by decide
example : listedPair_b8e7e3acf88d_8 "长三角等区域其他省市" "未列事项" = false := by decide
example : listedPair_b8e7e3acf88d_8 "未列对象" "应急处置" = false := by decide

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三条（节选）　本条例所称海洋经济，包括海洋产业和海洋相关产业，是指开发、利用和保护海洋的各类产业活动以及以各种投入产出为纽带、与海洋产业构成技术经济联系的生产和服务活动。
地方办理机关、事项与适用对象
-/
-- 核对概念中的两类产业，具体经济联系另核。第一项取「海洋经济」这类主体或条件，第二项取「海洋产业」这类对应事项。
def listedPair_0a7fe08d0cdf_3 (scope item : String) : Bool :=
  (["海洋经济"] : List String).contains scope && (["海洋产业", "海洋相关产业"] : List String).contains item
theorem rule_0a7fe08d0cdf_3 (s i : String) :
    listedPair_0a7fe08d0cdf_3 s i = true ↔ s ∈ (["海洋经济"] : List String) ∧ i ∈ (["海洋产业", "海洋相关产业"] : List String) := by
  simp only [listedPair_0a7fe08d0cdf_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a7fe08d0cdf_3 "海洋经济" "海洋产业" = true := by decide
example : listedPair_0a7fe08d0cdf_3 "海洋经济" "海洋相关产业" = true := by decide
example : listedPair_0a7fe08d0cdf_3 "海洋经济" "未列事项" = false := by decide
example : listedPair_0a7fe08d0cdf_3 "未列对象" "海洋相关产业" = false := by decide

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第八条（节选）　地方各级社会治安综合治理委员会和社会治安综合治理领导小组的办事机构，负责处理社会治安综合治理的日常工作。
地方办理机关、事项与适用对象
-/
-- 限定原文两类组织的日常事务承办层次。第一项取「社会治安综合治理委员会」这类主体或条件，第二项取「办事机构」这类对应事项。
def listedPair_04dab6aed38c_8 (scope item : String) : Bool :=
  (["社会治安综合治理委员会", "社会治安综合治理领导小组"] : List String).contains scope && (["办事机构"] : List String).contains item
theorem rule_04dab6aed38c_8 (s i : String) :
    listedPair_04dab6aed38c_8 s i = true ↔ s ∈ (["社会治安综合治理委员会", "社会治安综合治理领导小组"] : List String) ∧ i ∈ (["办事机构"] : List String) := by
  simp only [listedPair_04dab6aed38c_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_04dab6aed38c_8 "社会治安综合治理委员会" "办事机构" = true := by decide
example : listedPair_04dab6aed38c_8 "社会治安综合治理领导小组" "办事机构" = true := by decide
example : listedPair_04dab6aed38c_8 "社会治安综合治理委员会" "未列事项" = false := by decide
example : listedPair_04dab6aed38c_8 "未列对象" "办事机构" = false := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第四十六条（节选）　鼓励种子生产经营者依法自愿成立种子行业协会，加强行业自律管理，维护成员合法权益，建设种业信息交流、科研联合攻关、品种联合试验等平台，为成员和行业发展提供技术培训、信用建设、市场营销和咨询等服务。
地方办理机关、事项与适用对象
-/
-- 限鼓励依法自愿成立的行业组织及其发起主体。第一项取「种子生产经营者」这类主体或条件，第二项取「种子行业协会」这类对应事项。
def listedPair_29db3561825c_46 (scope item : String) : Bool :=
  (["种子生产经营者"] : List String).contains scope && (["种子行业协会"] : List String).contains item
theorem rule_29db3561825c_46 (s i : String) :
    listedPair_29db3561825c_46 s i = true ↔ s ∈ (["种子生产经营者"] : List String) ∧ i ∈ (["种子行业协会"] : List String) := by
  simp only [listedPair_29db3561825c_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_29db3561825c_46 "种子生产经营者" "种子行业协会" = true := by decide
example : listedPair_29db3561825c_46 "种子生产经营者" "种子行业协会" = true := by decide
example : listedPair_29db3561825c_46 "种子生产经营者" "未列事项" = false := by decide
example : listedPair_29db3561825c_46 "未列对象" "种子行业协会" = false := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第六十二条（节选）　大豆、油料和食用植物油的收购、销售、储存、运输和加工等经营活动，适用本条例除第十条第二款以外的规定。
地方办理机关、事项与适用对象
-/
-- 限第十条第二款以外的规定适用的明列经营范围。第一项取「大豆」这类主体或条件，第二项取「收购」这类对应事项。
def listedPair_41ab8e815aa6_62 (scope item : String) : Bool :=
  (["大豆", "油料", "食用植物油"] : List String).contains scope && (["收购", "销售", "储存", "运输", "加工"] : List String).contains item
theorem rule_41ab8e815aa6_62 (s i : String) :
    listedPair_41ab8e815aa6_62 s i = true ↔ s ∈ (["大豆", "油料", "食用植物油"] : List String) ∧ i ∈ (["收购", "销售", "储存", "运输", "加工"] : List String) := by
  simp only [listedPair_41ab8e815aa6_62, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_41ab8e815aa6_62 "大豆" "收购" = true := by decide
example : listedPair_41ab8e815aa6_62 "食用植物油" "加工" = true := by decide
example : listedPair_41ab8e815aa6_62 "大豆" "未列事项" = false := by decide
example : listedPair_41ab8e815aa6_62 "未列对象" "加工" = false := by decide

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第四十九条（节选）　支持构建政府、软件企业、社会多方协同的数据安全和网络安全治理模式，推广网络安全保险，加强软件源代码检测和安全漏洞管理，保障产业安全发展。
地方办理机关、事项与适用对象
-/
-- 仅核对鼓励协同治理的主体与治理领域。第一项取「政府」这类主体或条件，第二项取「数据安全」这类对应事项。
def listedPair_07f71b14e6f5_49 (scope item : String) : Bool :=
  (["政府", "软件企业", "社会"] : List String).contains scope && (["数据安全", "网络安全"] : List String).contains item
theorem rule_07f71b14e6f5_49 (s i : String) :
    listedPair_07f71b14e6f5_49 s i = true ↔ s ∈ (["政府", "软件企业", "社会"] : List String) ∧ i ∈ (["数据安全", "网络安全"] : List String) := by
  simp only [listedPair_07f71b14e6f5_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_07f71b14e6f5_49 "政府" "数据安全" = true := by decide
example : listedPair_07f71b14e6f5_49 "社会" "网络安全" = true := by decide
example : listedPair_07f71b14e6f5_49 "政府" "未列事项" = false := by decide
example : listedPair_07f71b14e6f5_49 "未列对象" "网络安全" = false := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十七条（节选）　本条例所称道路交通安全设施，包括交通信号灯、交通标志、交通标线、交通监控设施、交通隔离设施、减速设施、行人过街设施和专用供电设施。
地方办理机关、事项与适用对象
-/
-- 列出设施定义中明确包含的前三类。第一项取「道路交通安全设施」这类主体或条件，第二项取「交通信号灯」这类对应事项。
def listedPair_ea992f929534_87 (scope item : String) : Bool :=
  (["道路交通安全设施"] : List String).contains scope && (["交通信号灯", "交通标志", "交通标线"] : List String).contains item
theorem rule_ea992f929534_87 (s i : String) :
    listedPair_ea992f929534_87 s i = true ↔ s ∈ (["道路交通安全设施"] : List String) ∧ i ∈ (["交通信号灯", "交通标志", "交通标线"] : List String) := by
  simp only [listedPair_ea992f929534_87, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea992f929534_87 "道路交通安全设施" "交通信号灯" = true := by decide
example : listedPair_ea992f929534_87 "道路交通安全设施" "交通标线" = true := by decide
example : listedPair_ea992f929534_87 "道路交通安全设施" "未列事项" = false := by decide
example : listedPair_ea992f929534_87 "未列对象" "交通标线" = false := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十三条（节选）　禁止伪造、变造、买卖、转让、租借特许猎捕证、特许捕捉证、狩猎证、人工繁育许可证及专用标识，出售、购买、利用国家重点保护野生动物及其制品的批准文件，或者允许进出口证明书、进出口等批准文件。
地方办理机关、事项与适用对象
-/
-- 仅判给定行为与凭证组合是否落入首项禁令。第一项取「伪造」这类主体或条件，第二项取「特许猎捕证」这类对应事项。
def listedPair_cb938474e9d3_33 (scope item : String) : Bool :=
  (["伪造", "变造", "买卖", "转让", "租借"] : List String).contains scope && (["特许猎捕证", "特许捕捉证", "狩猎证", "人工繁育许可证", "专用标识"] : List String).contains item
theorem rule_cb938474e9d3_33 (s i : String) :
    listedPair_cb938474e9d3_33 s i = true ↔ s ∈ (["伪造", "变造", "买卖", "转让", "租借"] : List String) ∧ i ∈ (["特许猎捕证", "特许捕捉证", "狩猎证", "人工繁育许可证", "专用标识"] : List String) := by
  simp only [listedPair_cb938474e9d3_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb938474e9d3_33 "伪造" "特许猎捕证" = true := by decide
example : listedPair_cb938474e9d3_33 "租借" "专用标识" = true := by decide
example : listedPair_cb938474e9d3_33 "伪造" "未列事项" = false := by decide
example : listedPair_cb938474e9d3_33 "未列对象" "专用标识" = false := by decide

end LocalLaw.Supplement
