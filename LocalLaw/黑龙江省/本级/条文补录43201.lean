import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三十七条（节选）　鼓励数据价值评估机构从实时性、时间跨度、样本覆盖面、完整性、数据种类级别和数据挖掘潜能等方面，探索构建数据资产定价指标体系，推动制定数据价值评估准则。
所在地适用对象与文件或任务的关系
-/
-- 鼓励探索定价指标体系的考虑因素。第一项取「数据价值评估机构」这类主体或条件，第二项取「实时性」这类对应事项。
def listedPair_c60da1b0126d_37 (scope item : String) : Bool :=
  (["数据价值评估机构"] : List String).contains scope && (["实时性", "时间跨度", "样本覆盖面", "完整性", "数据种类级别", "数据挖掘潜能"] : List String).contains item
theorem rule_c60da1b0126d_37 (s i : String) :
    listedPair_c60da1b0126d_37 s i = true ↔ s ∈ (["数据价值评估机构"] : List String) ∧ i ∈ (["实时性", "时间跨度", "样本覆盖面", "完整性", "数据种类级别", "数据挖掘潜能"] : List String) := by
  simp only [listedPair_c60da1b0126d_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c60da1b0126d_37 "数据价值评估机构" "实时性" = true := by decide
example : listedPair_c60da1b0126d_37 "数据价值评估机构" "数据挖掘潜能" = true := by decide
example : listedPair_c60da1b0126d_37 "数据价值评估机构" "未列事项" = false := by decide
example : listedPair_c60da1b0126d_37 "未列对象" "数据挖掘潜能" = false := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十一条（节选）　农村公路养护应当按照技术规范和操作规程进行，做到路基稳定，路面、路肩整洁，构造物完好，排水畅通，并采取综合治理措施保证公路正常、安全使用。
所在地适用对象与文件或任务的关系
-/
-- 仅列养护中的三项要求。第一项取「农村公路养护」这类主体或条件，第二项取「路基稳定」这类对应事项。
def listedPair_9f51e910a6a9_21 (scope item : String) : Bool :=
  (["农村公路养护"] : List String).contains scope && (["路基稳定", "构造物完好", "排水畅通"] : List String).contains item
theorem rule_9f51e910a6a9_21 (s i : String) :
    listedPair_9f51e910a6a9_21 s i = true ↔ s ∈ (["农村公路养护"] : List String) ∧ i ∈ (["路基稳定", "构造物完好", "排水畅通"] : List String) := by
  simp only [listedPair_9f51e910a6a9_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9f51e910a6a9_21 "农村公路养护" "路基稳定" = true := by decide
example : listedPair_9f51e910a6a9_21 "农村公路养护" "排水畅通" = true := by decide
example : listedPair_9f51e910a6a9_21 "农村公路养护" "未列事项" = false := by decide
example : listedPair_9f51e910a6a9_21 "未列对象" "排水畅通" = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十二条（节选）　其他公民结合思想政治教育、拥军优属、征兵、人防战备建设、重大节日、军民共建精神文明活动等接受国防教育。
所在地适用对象与文件或任务的关系
-/
-- 列明结合哪些活动接受国防教育。第一项取「其他公民」这类主体或条件，第二项取「思想政治教育」这类对应事项。
def listedPair_6a34983e078d_12 (scope item : String) : Bool :=
  (["其他公民"] : List String).contains scope && (["思想政治教育", "拥军优属", "征兵", "人防战备建设", "重大节日", "军民共建精神文明活动"] : List String).contains item
theorem rule_6a34983e078d_12 (s i : String) :
    listedPair_6a34983e078d_12 s i = true ↔ s ∈ (["其他公民"] : List String) ∧ i ∈ (["思想政治教育", "拥军优属", "征兵", "人防战备建设", "重大节日", "军民共建精神文明活动"] : List String) := by
  simp only [listedPair_6a34983e078d_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6a34983e078d_12 "其他公民" "思想政治教育" = true := by decide
example : listedPair_6a34983e078d_12 "其他公民" "军民共建精神文明活动" = true := by decide
example : listedPair_6a34983e078d_12 "其他公民" "未列事项" = false := by decide
example : listedPair_6a34983e078d_12 "未列对象" "军民共建精神文明活动" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第七条（节选）　从事实验动物工作的单位应当设立实验动物管理机构，配备专业技术人员，负责对实验动物项目管理和伦理审查工作。
所在地适用对象与文件或任务的关系
-/
-- 核对组织和人员配置义务，伦理审查另计。第一项取「从事实验动物工作的单位」这类主体或条件，第二项取「设立实验动物管理机构」这类对应事项。
def listedPair_ba49bb382bdf_7 (scope item : String) : Bool :=
  (["从事实验动物工作的单位"] : List String).contains scope && (["设立实验动物管理机构", "配备专业技术人员"] : List String).contains item
theorem rule_ba49bb382bdf_7 (s i : String) :
    listedPair_ba49bb382bdf_7 s i = true ↔ s ∈ (["从事实验动物工作的单位"] : List String) ∧ i ∈ (["设立实验动物管理机构", "配备专业技术人员"] : List String) := by
  simp only [listedPair_ba49bb382bdf_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba49bb382bdf_7 "从事实验动物工作的单位" "设立实验动物管理机构" = true := by decide
example : listedPair_ba49bb382bdf_7 "从事实验动物工作的单位" "配备专业技术人员" = true := by decide
example : listedPair_ba49bb382bdf_7 "从事实验动物工作的单位" "未列事项" = false := by decide
example : listedPair_ba49bb382bdf_7 "未列对象" "配备专业技术人员" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第九条（节选）　从事实验动物工作的单位应当组织专业技术人员和技术工人参加与实验动物相关专业的继续教育；
所在地适用对象与文件或任务的关系
-/
-- 限从事实验动物工作的单位应组织参加的相关专业教育。第一项取「专业技术人员」这类主体或条件，第二项取「继续教育」这类对应事项。
def listedPair_ba49bb382bdf_9 (scope item : String) : Bool :=
  (["专业技术人员", "技术工人"] : List String).contains scope && (["继续教育"] : List String).contains item
theorem rule_ba49bb382bdf_9 (s i : String) :
    listedPair_ba49bb382bdf_9 s i = true ↔ s ∈ (["专业技术人员", "技术工人"] : List String) ∧ i ∈ (["继续教育"] : List String) := by
  simp only [listedPair_ba49bb382bdf_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba49bb382bdf_9 "专业技术人员" "继续教育" = true := by decide
example : listedPair_ba49bb382bdf_9 "技术工人" "继续教育" = true := by decide
example : listedPair_ba49bb382bdf_9 "专业技术人员" "未列事项" = false := by decide
example : listedPair_ba49bb382bdf_9 "未列对象" "继续教育" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十一条（节选）　本省实行实验动物许可证制度。实验动物许可证包括实验动物生产许可证和实验动物使用许可证。
所在地适用对象与文件或任务的关系
-/
-- 仅核对本省许可制度中的证件分类。第一项取「实验动物许可证」这类主体或条件，第二项取「实验动物生产许可证」这类对应事项。
def listedPair_ba49bb382bdf_11 (scope item : String) : Bool :=
  (["实验动物许可证"] : List String).contains scope && (["实验动物生产许可证", "实验动物使用许可证"] : List String).contains item
theorem rule_ba49bb382bdf_11 (s i : String) :
    listedPair_ba49bb382bdf_11 s i = true ↔ s ∈ (["实验动物许可证"] : List String) ∧ i ∈ (["实验动物生产许可证", "实验动物使用许可证"] : List String) := by
  simp only [listedPair_ba49bb382bdf_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba49bb382bdf_11 "实验动物许可证" "实验动物生产许可证" = true := by decide
example : listedPair_ba49bb382bdf_11 "实验动物许可证" "实验动物使用许可证" = true := by decide
example : listedPair_ba49bb382bdf_11 "实验动物许可证" "未列事项" = false := by decide
example : listedPair_ba49bb382bdf_11 "未列对象" "实验动物使用许可证" = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十一条（节选）　因采血、输血引起的纠纷，按照国家有关医疗事故处理的规定处理。
所在地适用对象与文件或任务的关系
-/
-- 限由这两类事项引起的纠纷处理依据。第一项取「采血」这类主体或条件，第二项取「国家有关医疗事故处理的规定」这类对应事项。
def listedPair_0bad8bc0616e_31 (scope item : String) : Bool :=
  (["采血", "输血"] : List String).contains scope && (["国家有关医疗事故处理的规定"] : List String).contains item
theorem rule_0bad8bc0616e_31 (s i : String) :
    listedPair_0bad8bc0616e_31 s i = true ↔ s ∈ (["采血", "输血"] : List String) ∧ i ∈ (["国家有关医疗事故处理的规定"] : List String) := by
  simp only [listedPair_0bad8bc0616e_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0bad8bc0616e_31 "采血" "国家有关医疗事故处理的规定" = true := by decide
example : listedPair_0bad8bc0616e_31 "输血" "国家有关医疗事故处理的规定" = true := by decide
example : listedPair_0bad8bc0616e_31 "采血" "未列事项" = false := by decide
example : listedPair_0bad8bc0616e_31 "未列对象" "国家有关医疗事故处理的规定" = false := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十四条（节选）　畜禽屠宰的检疫及其监督，依照《中华人民共和国动物防疫法》和国务院的有关规定执行。
所在地适用对象与文件或任务的关系
-/
-- 限畜禽屠宰检疫及其监督的依据。第一项取「检疫」这类主体或条件，第二项取「《中华人民共和国动物防疫法》」这类对应事项。
def listedPair_3ad135230c5a_24 (scope item : String) : Bool :=
  (["检疫", "监督"] : List String).contains scope && (["《中华人民共和国动物防疫法》", "国务院的有关规定"] : List String).contains item
theorem rule_3ad135230c5a_24 (s i : String) :
    listedPair_3ad135230c5a_24 s i = true ↔ s ∈ (["检疫", "监督"] : List String) ∧ i ∈ (["《中华人民共和国动物防疫法》", "国务院的有关规定"] : List String) := by
  simp only [listedPair_3ad135230c5a_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3ad135230c5a_24 "检疫" "《中华人民共和国动物防疫法》" = true := by decide
example : listedPair_3ad135230c5a_24 "监督" "国务院的有关规定" = true := by decide
example : listedPair_3ad135230c5a_24 "检疫" "未列事项" = false := by decide
example : listedPair_3ad135230c5a_24 "未列对象" "国务院的有关规定" = false := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十九条（节选）　经营者凭动物卫生监督机构出具的动物产品检疫证明、加施的检疫标志和畜禽定点屠宰厂（场）出具的肉品品质检验合格验讫印章、肉品品质检验合格证（标志）销售畜禽产品。
所在地适用对象与文件或任务的关系
-/
-- 限销售畜禽产品，前两项由动物卫生监督机构出具或加施，后两项由定点屠宰厂场出具。第一项取「经营者」这类主体或条件，第二项取「动物产品检疫证明」这类对应事项。
def listedPair_3ad135230c5a_29 (scope item : String) : Bool :=
  (["经营者"] : List String).contains scope && (["动物产品检疫证明", "检疫标志", "肉品品质检验合格验讫印章", "肉品品质检验合格证（标志）"] : List String).contains item
theorem rule_3ad135230c5a_29 (s i : String) :
    listedPair_3ad135230c5a_29 s i = true ↔ s ∈ (["经营者"] : List String) ∧ i ∈ (["动物产品检疫证明", "检疫标志", "肉品品质检验合格验讫印章", "肉品品质检验合格证（标志）"] : List String) := by
  simp only [listedPair_3ad135230c5a_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3ad135230c5a_29 "经营者" "动物产品检疫证明" = true := by decide
example : listedPair_3ad135230c5a_29 "经营者" "肉品品质检验合格证（标志）" = true := by decide
example : listedPair_3ad135230c5a_29 "经营者" "未列事项" = false := by decide
example : listedPair_3ad135230c5a_29 "未列对象" "肉品品质检验合格证（标志）" = false := by decide

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十九条（节选）　用于农作物种植、畜禽饲养、水产养殖、绿色食品生产的种子、种畜、种禽、种苗、食用菌种等，应当是经省级以上品种鉴定机构鉴定的优良品种。
所在地适用对象与文件或任务的关系
-/
-- 限列举的种植、饲养、养殖及绿色食品生产用途。第一项取「种子」这类主体或条件，第二项取「经省级以上品种鉴定机构鉴定的优良品种」这类对应事项。
def listedPair_b37d833d52df_19 (scope item : String) : Bool :=
  (["种子", "种畜", "种禽", "种苗", "食用菌种"] : List String).contains scope && (["经省级以上品种鉴定机构鉴定的优良品种"] : List String).contains item
theorem rule_b37d833d52df_19 (s i : String) :
    listedPair_b37d833d52df_19 s i = true ↔ s ∈ (["种子", "种畜", "种禽", "种苗", "食用菌种"] : List String) ∧ i ∈ (["经省级以上品种鉴定机构鉴定的优良品种"] : List String) := by
  simp only [listedPair_b37d833d52df_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b37d833d52df_19 "种子" "经省级以上品种鉴定机构鉴定的优良品种" = true := by decide
example : listedPair_b37d833d52df_19 "食用菌种" "经省级以上品种鉴定机构鉴定的优良品种" = true := by decide
example : listedPair_b37d833d52df_19 "种子" "未列事项" = false := by decide
example : listedPair_b37d833d52df_19 "未列对象" "经省级以上品种鉴定机构鉴定的优良品种" = false := by decide

end LocalLaw.Supplement
