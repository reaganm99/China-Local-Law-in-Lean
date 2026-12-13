import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第九条（节选）　片区所在设区的市和平潭综合实验区成立片区工作领导小组，负责研究制定促进片区改革创新的政策措施，加强对片区发展中重大问题的协调，统筹推进片区的改革发展工作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对成立工作小组的主体与所设机构。第一项取「片区所在设区的市」这类主体或条件，第二项取「片区工作领导小组」这类对应事项。
def listedPair_8238a70eabf2_9 (scope item : String) : Bool :=
  (["片区所在设区的市", "平潭综合实验区"] : List String).contains scope && (["片区工作领导小组"] : List String).contains item
theorem rule_8238a70eabf2_9 (s i : String) :
    listedPair_8238a70eabf2_9 s i = true ↔ s ∈ (["片区所在设区的市", "平潭综合实验区"] : List String) ∧ i ∈ (["片区工作领导小组"] : List String) := by
  simp only [listedPair_8238a70eabf2_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_9 "片区所在设区的市" "片区工作领导小组" = true := by decide
example : listedPair_8238a70eabf2_9 "平潭综合实验区" "片区工作领导小组" = true := by decide
example : listedPair_8238a70eabf2_9 "片区所在设区的市" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_9 "未列对象" "片区工作领导小组" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十一条（节选）　自贸试验区内深化通关一体化改革，创新通关、查验、税收征管机制，促进区内通关便利，推进自贸试验区与进出境口岸间以及其他海关特殊监管区域货物流转监管制度创新。
区域协作及地方政策中明确对应的对象与事项
-/
-- 通关一体化改革中创新的机制。第一项取「自贸试验区」这类主体或条件，第二项取「通关」这类对应事项。
def listedPair_8238a70eabf2_21 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["通关", "查验", "税收征管"] : List String).contains item
theorem rule_8238a70eabf2_21 (s i : String) :
    listedPair_8238a70eabf2_21 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["通关", "查验", "税收征管"] : List String) := by
  simp only [listedPair_8238a70eabf2_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_21 "自贸试验区" "通关" = true := by decide
example : listedPair_8238a70eabf2_21 "自贸试验区" "税收征管" = true := by decide
example : listedPair_8238a70eabf2_21 "自贸试验区" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_21 "未列对象" "税收征管" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十八条（节选）　自贸试验区在口岸通关、认证认可、标准计量等方面，加强与21世纪海上丝绸之路沿线国家和地区的合作，提升贸易水平。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限与原文沿线地区的合作事项。第一项取「海上丝绸之路沿线国家和地区」这类主体或条件，第二项取「口岸通关」这类对应事项。
def listedPair_8238a70eabf2_28 (scope item : String) : Bool :=
  (["海上丝绸之路沿线国家和地区"] : List String).contains scope && (["口岸通关", "认证认可", "标准计量"] : List String).contains item
theorem rule_8238a70eabf2_28 (s i : String) :
    listedPair_8238a70eabf2_28 s i = true ↔ s ∈ (["海上丝绸之路沿线国家和地区"] : List String) ∧ i ∈ (["口岸通关", "认证认可", "标准计量"] : List String) := by
  simp only [listedPair_8238a70eabf2_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_28 "海上丝绸之路沿线国家和地区" "口岸通关" = true := by decide
example : listedPair_8238a70eabf2_28 "海上丝绸之路沿线国家和地区" "标准计量" = true := by decide
example : listedPair_8238a70eabf2_28 "海上丝绸之路沿线国家和地区" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_28 "未列对象" "标准计量" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十九条（节选）　自贸试验区内创造条件稳步推进人民币资本项目可兑换、利率市场化、人民币跨境使用和外汇管理等方面的改革创新。
区域协作及地方政策中明确对应的对象与事项
-/
-- 创造条件稳步推进的改革事项。第一项取「自贸试验区」这类主体或条件，第二项取「人民币资本项目可兑换」这类对应事项。
def listedPair_8238a70eabf2_29 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["人民币资本项目可兑换", "利率市场化", "人民币跨境使用", "外汇管理"] : List String).contains item
theorem rule_8238a70eabf2_29 (s i : String) :
    listedPair_8238a70eabf2_29 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["人民币资本项目可兑换", "利率市场化", "人民币跨境使用", "外汇管理"] : List String) := by
  simp only [listedPair_8238a70eabf2_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_29 "自贸试验区" "人民币资本项目可兑换" = true := by decide
example : listedPair_8238a70eabf2_29 "自贸试验区" "外汇管理" = true := by decide
example : listedPair_8238a70eabf2_29 "自贸试验区" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_29 "未列对象" "外汇管理" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十二条（节选）　自贸试验区统一内外资融资租赁企业准入标准、设立审批和事中事后监管，支持企业拓展融资租赁经营范围、融资渠道，推进融资租赁证券化，发展工程建设、飞机、船舶等大型设备保税融资租赁，建设区域性融资租赁集聚区。
区域协作及地方政策中明确对应的对象与事项
-/
-- 列出的事项实行内外资统一要求。第一项取「内外资融资租赁企业」这类主体或条件，第二项取「准入标准」这类对应事项。
def listedPair_8238a70eabf2_32 (scope item : String) : Bool :=
  (["内外资融资租赁企业"] : List String).contains scope && (["准入标准", "设立审批", "事中事后监管"] : List String).contains item
theorem rule_8238a70eabf2_32 (s i : String) :
    listedPair_8238a70eabf2_32 s i = true ↔ s ∈ (["内外资融资租赁企业"] : List String) ∧ i ∈ (["准入标准", "设立审批", "事中事后监管"] : List String) := by
  simp only [listedPair_8238a70eabf2_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_32 "内外资融资租赁企业" "准入标准" = true := by decide
example : listedPair_8238a70eabf2_32 "内外资融资租赁企业" "事中事后监管" = true := by decide
example : listedPair_8238a70eabf2_32 "内外资融资租赁企业" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_32 "未列对象" "事中事后监管" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十九条（节选）　自贸试验区推动对台服务贸易自由，在电信和运输服务、商贸服务、建筑业服务、产品认证服务、工程技术服务、专业技术服务等领域对台开放，取消或者放宽对台湾地区企业和居民的资质要求、股权比例限制、经营范围等准入限制措施，推进闽台服务行业管理标准和规则相衔接，促进闽台服务要素便捷流动。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限推动对台服务贸易的明列领域。第一项取「自贸试验区」这类主体或条件，第二项取「电信和运输服务」这类对应事项。
def listedPair_8238a70eabf2_39 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["电信和运输服务", "商贸服务", "建筑业服务", "产品认证服务", "工程技术服务"] : List String).contains item
theorem rule_8238a70eabf2_39 (s i : String) :
    listedPair_8238a70eabf2_39 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["电信和运输服务", "商贸服务", "建筑业服务", "产品认证服务", "工程技术服务"] : List String) := by
  simp only [listedPair_8238a70eabf2_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_39 "自贸试验区" "电信和运输服务" = true := by decide
example : listedPair_8238a70eabf2_39 "自贸试验区" "工程技术服务" = true := by decide
example : listedPair_8238a70eabf2_39 "自贸试验区" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_39 "未列对象" "工程技术服务" = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六十条（节选）　自贸试验区内各类市场主体的平等地位和发展权利受法律保护，在监管、税收和政府采购等方面享有公平待遇。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限区内市场主体享有公平待遇的事项。第一项取「各类市场主体」这类主体或条件，第二项取「监管」这类对应事项。
def listedPair_8238a70eabf2_60 (scope item : String) : Bool :=
  (["各类市场主体"] : List String).contains scope && (["监管", "税收", "政府采购"] : List String).contains item
theorem rule_8238a70eabf2_60 (s i : String) :
    listedPair_8238a70eabf2_60 s i = true ↔ s ∈ (["各类市场主体"] : List String) ∧ i ∈ (["监管", "税收", "政府采购"] : List String) := by
  simp only [listedPair_8238a70eabf2_60, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238a70eabf2_60 "各类市场主体" "监管" = true := by decide
example : listedPair_8238a70eabf2_60 "各类市场主体" "政府采购" = true := by decide
example : listedPair_8238a70eabf2_60 "各类市场主体" "未列事项" = false := by decide
example : listedPair_8238a70eabf2_60 "未列对象" "政府采购" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第六条（节选）　实验区借鉴境内外有关市场运行、城市发展、社会管理等方面的国际通行规则，营造国际化、市场化、法治化的开放开发环境，建设法治之区。
区域协作及地方政策中明确对应的对象与事项
-/
-- 借鉴国际通行规则的领域。第一项取「实验区」这类主体或条件，第二项取「市场运行」这类对应事项。
def listedPair_f566009be44a_6 (scope item : String) : Bool :=
  (["实验区"] : List String).contains scope && (["市场运行", "城市发展", "社会管理"] : List String).contains item
theorem rule_f566009be44a_6 (s i : String) :
    listedPair_f566009be44a_6 s i = true ↔ s ∈ (["实验区"] : List String) ∧ i ∈ (["市场运行", "城市发展", "社会管理"] : List String) := by
  simp only [listedPair_f566009be44a_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_6 "实验区" "市场运行" = true := by decide
example : listedPair_f566009be44a_6 "实验区" "社会管理" = true := by decide
example : listedPair_f566009be44a_6 "实验区" "未列事项" = false := by decide
example : listedPair_f566009be44a_6 "未列对象" "社会管理" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十一条（节选）　实验区设立由台湾地区和其他境内外相关团体、知名人士、专家学者等组成的顾问机构，为重大决策事项提供咨询。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对组成实验区顾问机构的主体类别。第一项取「相关团体」这类主体或条件，第二项取「顾问机构」这类对应事项。
def listedPair_f566009be44a_11 (scope item : String) : Bool :=
  (["相关团体", "知名人士", "专家学者"] : List String).contains scope && (["顾问机构"] : List String).contains item
theorem rule_f566009be44a_11 (s i : String) :
    listedPair_f566009be44a_11 s i = true ↔ s ∈ (["相关团体", "知名人士", "专家学者"] : List String) ∧ i ∈ (["顾问机构"] : List String) := by
  simp only [listedPair_f566009be44a_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_11 "相关团体" "顾问机构" = true := by decide
example : listedPair_f566009be44a_11 "专家学者" "顾问机构" = true := by decide
example : listedPair_f566009be44a_11 "相关团体" "未列事项" = false := by decide
example : listedPair_f566009be44a_11 "未列对象" "顾问机构" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十六条（节选）　发挥实验区与周边主要海港、空港枢纽的联动作用，加强与区外航运产业集聚区协同发展，培育新型航运业态，完善航运服务发展环境。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对联动的周边主要枢纽。第一项取「实验区」这类主体或条件，第二项取「海港」这类对应事项。
def listedPair_f566009be44a_26 (scope item : String) : Bool :=
  (["实验区"] : List String).contains scope && (["海港", "空港"] : List String).contains item
theorem rule_f566009be44a_26 (s i : String) :
    listedPair_f566009be44a_26 s i = true ↔ s ∈ (["实验区"] : List String) ∧ i ∈ (["海港", "空港"] : List String) := by
  simp only [listedPair_f566009be44a_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_26 "实验区" "海港" = true := by decide
example : listedPair_f566009be44a_26 "实验区" "空港" = true := by decide
example : listedPair_f566009be44a_26 "实验区" "未列事项" = false := by decide
example : listedPair_f566009be44a_26 "未列对象" "空港" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十四条（节选）　实验区创新投融资体制机制，构建多元化的投融资体系，保障重点建设项目和产业发展的资金需求。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对资金需求保障范围。第一项取「实验区」这类主体或条件，第二项取「重点建设项目」这类对应事项。
def listedPair_f566009be44a_34 (scope item : String) : Bool :=
  (["实验区"] : List String).contains scope && (["重点建设项目", "产业发展"] : List String).contains item
theorem rule_f566009be44a_34 (s i : String) :
    listedPair_f566009be44a_34 s i = true ↔ s ∈ (["实验区"] : List String) ∧ i ∈ (["重点建设项目", "产业发展"] : List String) := by
  simp only [listedPair_f566009be44a_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_34 "实验区" "重点建设项目" = true := by decide
example : listedPair_f566009be44a_34 "实验区" "产业发展" = true := by decide
example : listedPair_f566009be44a_34 "实验区" "未列事项" = false := by decide
example : listedPair_f566009be44a_34 "未列对象" "产业发展" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十八条（节选）　实验区探索两岸金融机构准入、金融业务、金融市场、金融产品等方面合作的具体途径，拓展两岸金融合作领域。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限实验区探索的金融合作领域。第一项取「两岸」这类主体或条件，第二项取「金融机构准入」这类对应事项。
def listedPair_f566009be44a_38 (scope item : String) : Bool :=
  (["两岸"] : List String).contains scope && (["金融机构准入", "金融业务", "金融市场", "金融产品"] : List String).contains item
theorem rule_f566009be44a_38 (s i : String) :
    listedPair_f566009be44a_38 s i = true ↔ s ∈ (["两岸"] : List String) ∧ i ∈ (["金融机构准入", "金融业务", "金融市场", "金融产品"] : List String) := by
  simp only [listedPair_f566009be44a_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_38 "两岸" "金融机构准入" = true := by decide
example : listedPair_f566009be44a_38 "两岸" "金融产品" = true := by decide
example : listedPair_f566009be44a_38 "两岸" "未列事项" = false := by decide
example : listedPair_f566009be44a_38 "未列对象" "金融产品" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十九条（节选）　加强实验区文化遗产保护，支持实验区与台湾地区开展民间信仰、族谱对接、寻根之旅等多种形式的民间文化交往交流，弘扬中华优秀传统文化，发展相关的文化业态。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限实验区支持的民间文化交往方式。第一项取「台湾地区」这类主体或条件，第二项取「民间信仰」这类对应事项。
def listedPair_f566009be44a_49 (scope item : String) : Bool :=
  (["台湾地区"] : List String).contains scope && (["民间信仰", "族谱对接", "寻根之旅"] : List String).contains item
theorem rule_f566009be44a_49 (s i : String) :
    listedPair_f566009be44a_49 s i = true ↔ s ∈ (["台湾地区"] : List String) ∧ i ∈ (["民间信仰", "族谱对接", "寻根之旅"] : List String) := by
  simp only [listedPair_f566009be44a_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_49 "台湾地区" "民间信仰" = true := by decide
example : listedPair_f566009be44a_49 "台湾地区" "寻根之旅" = true := by decide
example : listedPair_f566009be44a_49 "台湾地区" "未列事项" = false := by decide
example : listedPair_f566009be44a_49 "未列对象" "寻根之旅" = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十六条（节选）　实验区推进与台湾地区、境外其他国家和地区环境保护交流合作，积极引进台湾地区和其他境外资金、环境保护技术和管理机制。
区域协作及地方政策中明确对应的对象与事项
-/
-- 实验区推进交流合作的地区和领域。第一项取「台湾地区」这类主体或条件，第二项取「环境保护」这类对应事项。
def listedPair_f566009be44a_56 (scope item : String) : Bool :=
  (["台湾地区", "境外其他国家和地区"] : List String).contains scope && (["环境保护"] : List String).contains item
theorem rule_f566009be44a_56 (s i : String) :
    listedPair_f566009be44a_56 s i = true ↔ s ∈ (["台湾地区", "境外其他国家和地区"] : List String) ∧ i ∈ (["环境保护"] : List String) := by
  simp only [listedPair_f566009be44a_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_56 "台湾地区" "环境保护" = true := by decide
example : listedPair_f566009be44a_56 "境外其他国家和地区" "环境保护" = true := by decide
example : listedPair_f566009be44a_56 "台湾地区" "未列事项" = false := by decide
example : listedPair_f566009be44a_56 "未列对象" "环境保护" = false := by decide

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
原文节选
第二条（节选）　实验区人大工委是省人大常委会派出机构，对省人大常委会负责并报告工作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对派出机关和报告对象。第一项取「实验区人大工委」这类主体或条件，第二项取「省人大常委会」这类对应事项。
def listedPair_9ebf55f3f669_2 (scope item : String) : Bool :=
  (["实验区人大工委"] : List String).contains scope && (["省人大常委会"] : List String).contains item
theorem rule_9ebf55f3f669_2 (s i : String) :
    listedPair_9ebf55f3f669_2 s i = true ↔ s ∈ (["实验区人大工委"] : List String) ∧ i ∈ (["省人大常委会"] : List String) := by
  simp only [listedPair_9ebf55f3f669_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9ebf55f3f669_2 "实验区人大工委" "省人大常委会" = true := by decide
example : listedPair_9ebf55f3f669_2 "实验区人大工委" "省人大常委会" = true := by decide
example : listedPair_9ebf55f3f669_2 "实验区人大工委" "未列事项" = false := by decide
example : listedPair_9ebf55f3f669_2 "未列对象" "省人大常委会" = false := by decide

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
原文节选
第七条（节选）　实验区人大工委的工作经费列入实验区财政预算。
区域协作及地方政策中明确对应的对象与事项
-/
-- 工作经费列入的预算。第一项取「实验区人大工委」这类主体或条件，第二项取「实验区财政预算」这类对应事项。
def listedPair_9ebf55f3f669_7 (scope item : String) : Bool :=
  (["实验区人大工委"] : List String).contains scope && (["实验区财政预算"] : List String).contains item
theorem rule_9ebf55f3f669_7 (s i : String) :
    listedPair_9ebf55f3f669_7 s i = true ↔ s ∈ (["实验区人大工委"] : List String) ∧ i ∈ (["实验区财政预算"] : List String) := by
  simp only [listedPair_9ebf55f3f669_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9ebf55f3f669_7 "实验区人大工委" "实验区财政预算" = true := by decide
example : listedPair_9ebf55f3f669_7 "实验区人大工委" "实验区财政预算" = true := by decide
example : listedPair_9ebf55f3f669_7 "实验区人大工委" "未列事项" = false := by decide
example : listedPair_9ebf55f3f669_7 "未列对象" "实验区财政预算" = false := by decide

end LocalLaw.Supplement
