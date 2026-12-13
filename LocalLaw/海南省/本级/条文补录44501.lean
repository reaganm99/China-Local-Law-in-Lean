import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十四条（节选）　鼓励和支持建设南繁国家实验室、南繁科技城、南繁国际种业贸易中心等高端南繁产业研发与贸易组织，推动种业创新、资源集聚，促进南繁产业化、市场化、专业化、集约化、国际化发展。
行政主体与所列义务或权限的对应范围
-/
-- 仅列鼓励建设的研发与贸易组织和共同政策目的。第一项取「南繁国家实验室」这类主体或条件，第二项取「种业创新」这类对应事项。
def listedPair_d9e6a14006ed_44 (scope item : String) : Bool :=
  (["南繁国家实验室", "南繁科技城", "南繁国际种业贸易中心"] : List String).contains scope && (["种业创新", "资源集聚"] : List String).contains item
theorem rule_d9e6a14006ed_44 (s i : String) :
    listedPair_d9e6a14006ed_44 s i = true ↔ s ∈ (["南繁国家实验室", "南繁科技城", "南繁国际种业贸易中心"] : List String) ∧ i ∈ (["种业创新", "资源集聚"] : List String) := by
  simp only [listedPair_d9e6a14006ed_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9e6a14006ed_44 "南繁国家实验室" "种业创新" = true := by decide
example : listedPair_d9e6a14006ed_44 "南繁国际种业贸易中心" "资源集聚" = true := by decide
example : listedPair_d9e6a14006ed_44 "南繁国家实验室" "未列事项" = false := by decide
example : listedPair_d9e6a14006ed_44 "未列对象" "资源集聚" = false := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四条（节选）　驻琼人民解放军和人民武装警察部队按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》选举产生出席不设区的市、市辖区、县、自治县人民代表大会的代表。
行政主体与所列义务或权限的对应范围
-/
-- 限驻琼部队按所引办法选举出席相应地方人民代表大会的代表。第一项取「驻琼人民解放军」这类主体或条件，第二项取「不设区的市」这类对应事项。
def listedPair_0c99e12c1a6d_4 (scope item : String) : Bool :=
  (["驻琼人民解放军", "人民武装警察部队"] : List String).contains scope && (["不设区的市", "市辖区", "县", "自治县"] : List String).contains item
theorem rule_0c99e12c1a6d_4 (s i : String) :
    listedPair_0c99e12c1a6d_4 s i = true ↔ s ∈ (["驻琼人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["不设区的市", "市辖区", "县", "自治县"] : List String) := by
  simp only [listedPair_0c99e12c1a6d_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0c99e12c1a6d_4 "驻琼人民解放军" "不设区的市" = true := by decide
example : listedPair_0c99e12c1a6d_4 "人民武装警察部队" "自治县" = true := by decide
example : listedPair_0c99e12c1a6d_4 "驻琼人民解放军" "未列事项" = false := by decide
example : listedPair_0c99e12c1a6d_4 "未列对象" "自治县" = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十四条（节选）　驻琼人民解放军、人民武装警察部队应当支持并指导驻地开展国防教育。
行政主体与所列义务或权限的对应范围
-/
-- 限驻琼部队对驻地国防教育的职责。第一项取「驻琼人民解放军」这类主体或条件，第二项取「支持」这类对应事项。
def listedPair_40bead4a1e9c_14 (scope item : String) : Bool :=
  (["驻琼人民解放军", "人民武装警察部队"] : List String).contains scope && (["支持", "指导"] : List String).contains item
theorem rule_40bead4a1e9c_14 (s i : String) :
    listedPair_40bead4a1e9c_14 s i = true ↔ s ∈ (["驻琼人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["支持", "指导"] : List String) := by
  simp only [listedPair_40bead4a1e9c_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_40bead4a1e9c_14 "驻琼人民解放军" "支持" = true := by decide
example : listedPair_40bead4a1e9c_14 "人民武装警察部队" "指导" = true := by decide
example : listedPair_40bead4a1e9c_14 "驻琼人民解放军" "未列事项" = false := by decide
example : listedPair_40bead4a1e9c_14 "未列对象" "指导" = false := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十九条（节选）　军事系统的无线电监督管理，按照国家和军队有关规定执行。
行政主体与所列义务或权限的对应范围
-/
-- 仅核对所适用规定的来源。第一项取「军事系统的无线电监督管理」这类主体或条件，第二项取「国家」这类对应事项。
def listedPair_f42452526143_59 (scope item : String) : Bool :=
  (["军事系统的无线电监督管理"] : List String).contains scope && (["国家", "军队"] : List String).contains item
theorem rule_f42452526143_59 (s i : String) :
    listedPair_f42452526143_59 s i = true ↔ s ∈ (["军事系统的无线电监督管理"] : List String) ∧ i ∈ (["国家", "军队"] : List String) := by
  simp only [listedPair_f42452526143_59, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f42452526143_59 "军事系统的无线电监督管理" "国家" = true := by decide
example : listedPair_f42452526143_59 "军事系统的无线电监督管理" "军队" = true := by decide
example : listedPair_f42452526143_59 "军事系统的无线电监督管理" "未列事项" = false := by decide
example : listedPair_f42452526143_59 "未列对象" "军队" = false := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十五条（节选）　林木种子生产应当执行种子生产技术规程、种子标准和种子检验、检疫规程。
行政主体与所列义务或权限的对应范围
-/
-- 只列首句的部分法定依据，其余检验检疫规程另计。第一项取「林木种子生产」这类主体或条件，第二项取「种子生产技术规程」这类对应事项。
def listedPair_b74b4ce88ee8_25 (scope item : String) : Bool :=
  (["林木种子生产"] : List String).contains scope && (["种子生产技术规程", "种子标准"] : List String).contains item
theorem rule_b74b4ce88ee8_25 (s i : String) :
    listedPair_b74b4ce88ee8_25 s i = true ↔ s ∈ (["林木种子生产"] : List String) ∧ i ∈ (["种子生产技术规程", "种子标准"] : List String) := by
  simp only [listedPair_b74b4ce88ee8_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b74b4ce88ee8_25 "林木种子生产" "种子生产技术规程" = true := by decide
example : listedPair_b74b4ce88ee8_25 "林木种子生产" "种子标准" = true := by decide
example : listedPair_b74b4ce88ee8_25 "林木种子生产" "未列事项" = false := by decide
example : listedPair_b74b4ce88ee8_25 "未列对象" "种子标准" = false := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十九条（节选）　自然保护区、风景名胜区和森林公园、重点生态公益林区等应当根据森林防火工作需要，加强森林防火基础设施建设，配备必要的森林防火设备。
行政主体与所列义务或权限的对应范围
-/
-- 根据森林防火工作需要所负的两项保障责任。第一项取「自然保护区」这类主体或条件，第二项取「加强森林防火基础设施建设」这类对应事项。
def listedPair_e9152350f818_29 (scope item : String) : Bool :=
  (["自然保护区", "风景名胜区", "森林公园", "重点生态公益林区"] : List String).contains scope && (["加强森林防火基础设施建设", "配备必要的森林防火设备"] : List String).contains item
theorem rule_e9152350f818_29 (s i : String) :
    listedPair_e9152350f818_29 s i = true ↔ s ∈ (["自然保护区", "风景名胜区", "森林公园", "重点生态公益林区"] : List String) ∧ i ∈ (["加强森林防火基础设施建设", "配备必要的森林防火设备"] : List String) := by
  simp only [listedPair_e9152350f818_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e9152350f818_29 "自然保护区" "加强森林防火基础设施建设" = true := by decide
example : listedPair_e9152350f818_29 "重点生态公益林区" "配备必要的森林防火设备" = true := by decide
example : listedPair_e9152350f818_29 "自然保护区" "未列事项" = false := by decide
example : listedPair_e9152350f818_29 "未列对象" "配备必要的森林防火设备" = false := by decide

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十一条（节选）　公共场所、场站码头、公共交通工具在疫情防控期间应当落实日常清洁、通风消毒等卫生措施。
行政主体与所列义务或权限的对应范围
-/
-- 限疫情防控期间的场所卫生责任。第一项取「公共场所」这类主体或条件，第二项取「日常清洁」这类对应事项。
def listedPair_1e8dbf9f5a46_21 (scope item : String) : Bool :=
  (["公共场所", "场站码头", "公共交通工具"] : List String).contains scope && (["日常清洁", "通风消毒"] : List String).contains item
theorem rule_1e8dbf9f5a46_21 (s i : String) :
    listedPair_1e8dbf9f5a46_21 s i = true ↔ s ∈ (["公共场所", "场站码头", "公共交通工具"] : List String) ∧ i ∈ (["日常清洁", "通风消毒"] : List String) := by
  simp only [listedPair_1e8dbf9f5a46_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e8dbf9f5a46_21 "公共场所" "日常清洁" = true := by decide
example : listedPair_1e8dbf9f5a46_21 "公共交通工具" "通风消毒" = true := by decide
example : listedPair_1e8dbf9f5a46_21 "公共场所" "未列事项" = false := by decide
example : listedPair_1e8dbf9f5a46_21 "未列对象" "通风消毒" = false := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十六条（节选）　驻本省的人民解放军、人民武装警察部队应当加强对官兵的法制教育，增强维护社会治安的责任感，协助地方政府做好社会治安综合治理工作，开展军、警、民治安联防和军、警、民共建文明单位活动，维护社会治安。
行政主体与所列义务或权限的对应范围
-/
-- 仅查驻本省部队的法制教育与协助职责。第一项取「人民解放军」这类主体或条件，第二项取「加强对官兵的法制教育」这类对应事项。
def listedPair_87004d71769d_26 (scope item : String) : Bool :=
  (["人民解放军", "人民武装警察部队"] : List String).contains scope && (["加强对官兵的法制教育", "协助地方政府做好社会治安综合治理工作"] : List String).contains item
theorem rule_87004d71769d_26 (s i : String) :
    listedPair_87004d71769d_26 s i = true ↔ s ∈ (["人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["加强对官兵的法制教育", "协助地方政府做好社会治安综合治理工作"] : List String) := by
  simp only [listedPair_87004d71769d_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_87004d71769d_26 "人民解放军" "加强对官兵的法制教育" = true := by decide
example : listedPair_87004d71769d_26 "人民武装警察部队" "协助地方政府做好社会治安综合治理工作" = true := by decide
example : listedPair_87004d71769d_26 "人民解放军" "未列事项" = false := by decide
example : listedPair_87004d71769d_26 "未列对象" "协助地方政府做好社会治安综合治理工作" = false := by decide

end LocalLaw.Supplement
