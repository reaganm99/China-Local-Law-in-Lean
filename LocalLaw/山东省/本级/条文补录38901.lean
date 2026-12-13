import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第四条（节选）　农业技术推广应面向农村，因地制宜，服务于农业生产；应讲求经济效益、社会效益和生态效益。
地方职责、权利范围及政策适用事项
-/
-- 核对推广工作所应讲求的三类效益。第一项取「农业技术推广」这类主体或条件，第二项取「经济效益」这类对应事项。
def listedPair_207bebde888f_4 (scope item : String) : Bool :=
  (["农业技术推广"] : List String).contains scope && (["经济效益", "社会效益", "生态效益"] : List String).contains item
theorem rule_207bebde888f_4 (s i : String) :
    listedPair_207bebde888f_4 s i = true ↔ s ∈ (["农业技术推广"] : List String) ∧ i ∈ (["经济效益", "社会效益", "生态效益"] : List String) := by
  simp only [listedPair_207bebde888f_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_207bebde888f_4 "农业技术推广" "经济效益" = true := by decide
example : listedPair_207bebde888f_4 "农业技术推广" "生态效益" = true := by decide
example : listedPair_207bebde888f_4 "农业技术推广" "未列事项" = false := by decide
example : listedPair_207bebde888f_4 "未列对象" "生态效益" = false := by decide

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十条（节选）　在基本农田保护区内不得实施下列行为：\(一）建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物以及排放、倾倒污染物或者其他破坏基本农田的活动；
地方职责、权利范围及政策适用事项
-/
-- 仅核判断第一项列出的部分禁止行为。第一项取「基本农田保护区」这类主体或条件，第二项取「建窑」这类对应事项。
def listedPair_8b9c7bb76098_20 (scope item : String) : Bool :=
  (["基本农田保护区"] : List String).contains scope && (["建窑", "建房", "建坟", "挖砂", "采石", "采矿", "取土", "堆放固体废弃物"] : List String).contains item
theorem rule_8b9c7bb76098_20 (s i : String) :
    listedPair_8b9c7bb76098_20 s i = true ↔ s ∈ (["基本农田保护区"] : List String) ∧ i ∈ (["建窑", "建房", "建坟", "挖砂", "采石", "采矿", "取土", "堆放固体废弃物"] : List String) := by
  simp only [listedPair_8b9c7bb76098_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8b9c7bb76098_20 "基本农田保护区" "建窑" = true := by decide
example : listedPair_8b9c7bb76098_20 "基本农田保护区" "堆放固体废弃物" = true := by decide
example : listedPair_8b9c7bb76098_20 "基本农田保护区" "未列事项" = false := by decide
example : listedPair_8b9c7bb76098_20 "未列对象" "堆放固体废弃物" = false := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十一条（节选）　对生活无着的流散残疾人，由社会救助管理部门给予照料服务、急病救治、身份查询、协助返回、寻亲安置等救助。
地方职责、权利范围及政策适用事项
-/
-- 限社会救助管理部门对特定对象应给予的救助。第一项取「生活无着的流散残疾人」这类主体或条件，第二项取「照料服务」这类对应事项。
def listedPair_e6aa27b1e2a6_51 (scope item : String) : Bool :=
  (["生活无着的流散残疾人"] : List String).contains scope && (["照料服务", "急病救治", "身份查询", "协助返回", "寻亲安置"] : List String).contains item
theorem rule_e6aa27b1e2a6_51 (s i : String) :
    listedPair_e6aa27b1e2a6_51 s i = true ↔ s ∈ (["生活无着的流散残疾人"] : List String) ∧ i ∈ (["照料服务", "急病救治", "身份查询", "协助返回", "寻亲安置"] : List String) := by
  simp only [listedPair_e6aa27b1e2a6_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e6aa27b1e2a6_51 "生活无着的流散残疾人" "照料服务" = true := by decide
example : listedPair_e6aa27b1e2a6_51 "生活无着的流散残疾人" "寻亲安置" = true := by decide
example : listedPair_e6aa27b1e2a6_51 "生活无着的流散残疾人" "未列事项" = false := by decide
example : listedPair_e6aa27b1e2a6_51 "未列对象" "寻亲安置" = false := by decide

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第六条（节选）　归侨、侨眷权益保护工作应当遵循一视同仁、不得歧视和根据特点、适当照顾的原则。
地方职责、权利范围及政策适用事项
-/
-- 核对权益保护工作应当遵循的明示原则。第一项取「归侨」这类主体或条件，第二项取「一视同仁」这类对应事项。
def listedPair_91da483a32ec_6 (scope item : String) : Bool :=
  (["归侨", "侨眷"] : List String).contains scope && (["一视同仁", "不得歧视", "根据特点", "适当照顾"] : List String).contains item
theorem rule_91da483a32ec_6 (s i : String) :
    listedPair_91da483a32ec_6 s i = true ↔ s ∈ (["归侨", "侨眷"] : List String) ∧ i ∈ (["一视同仁", "不得歧视", "根据特点", "适当照顾"] : List String) := by
  simp only [listedPair_91da483a32ec_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_91da483a32ec_6 "归侨" "一视同仁" = true := by decide
example : listedPair_91da483a32ec_6 "侨眷" "适当照顾" = true := by decide
example : listedPair_91da483a32ec_6 "归侨" "未列事项" = false := by decide
example : listedPair_91da483a32ec_6 "未列对象" "适当照顾" = false := by decide

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三条（节选）　数字经济发展遵循创新引领、融合发展，应用牵引、数据驱动，公平竞争、产业集聚，普惠共享、安全有序的原则。
地方职责、权利范围及政策适用事项
-/
-- 核对原文并列的发展原则。第一项取「数字经济发展」这类主体或条件，第二项取「创新引领」这类对应事项。
def listedPair_81e5af9cff7a_3 (scope item : String) : Bool :=
  (["数字经济发展"] : List String).contains scope && (["创新引领", "融合发展", "应用牵引", "数据驱动", "公平竞争", "产业集聚", "普惠共享", "安全有序"] : List String).contains item
theorem rule_81e5af9cff7a_3 (s i : String) :
    listedPair_81e5af9cff7a_3 s i = true ↔ s ∈ (["数字经济发展"] : List String) ∧ i ∈ (["创新引领", "融合发展", "应用牵引", "数据驱动", "公平竞争", "产业集聚", "普惠共享", "安全有序"] : List String) := by
  simp only [listedPair_81e5af9cff7a_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_81e5af9cff7a_3 "数字经济发展" "创新引领" = true := by decide
example : listedPair_81e5af9cff7a_3 "数字经济发展" "安全有序" = true := by decide
example : listedPair_81e5af9cff7a_3 "数字经济发展" "未列事项" = false := by decide
example : listedPair_81e5af9cff7a_3 "未列对象" "安全有序" = false := by decide

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十七条（节选）　社区矫正机构、受委托的司法所可以根据社区矫正对象的年龄、健康状况、劳动能力和个人特长等实际情况，按照符合社会公共利益的原则，组织社区矫正对象参加义务劳动、社区服务、环境保护、扶危济困等公益活动，培养其社会责任感，促使其积极回馈社会，帮助其修复社会关系。
地方职责、权利范围及政策适用事项
-/
-- 核对依法组织公益活动时可考虑的事实要素。第一项取「社区矫正机构」这类主体或条件，第二项取「年龄」这类对应事项。
def listedPair_510e976a94a3_27 (scope item : String) : Bool :=
  (["社区矫正机构", "受委托的司法所"] : List String).contains scope && (["年龄", "健康状况", "劳动能力", "个人特长"] : List String).contains item
theorem rule_510e976a94a3_27 (s i : String) :
    listedPair_510e976a94a3_27 s i = true ↔ s ∈ (["社区矫正机构", "受委托的司法所"] : List String) ∧ i ∈ (["年龄", "健康状况", "劳动能力", "个人特长"] : List String) := by
  simp only [listedPair_510e976a94a3_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_510e976a94a3_27 "社区矫正机构" "年龄" = true := by decide
example : listedPair_510e976a94a3_27 "受委托的司法所" "个人特长" = true := by decide
example : listedPair_510e976a94a3_27 "社区矫正机构" "未列事项" = false := by decide
example : listedPair_510e976a94a3_27 "未列对象" "个人特长" = false := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十七条（节选）　本条例所称河道管理范围，有堤防的河段为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防以及护堤地；
地方职责、权利范围及政策适用事项
-/
-- 限两岸堤防之间的列举范围，滩地包括可耕地。第一项取「有堤防的河段」这类主体或条件，第二项取「水域」这类对应事项。
def listedPair_538932b88f87_17 (scope item : String) : Bool :=
  (["有堤防的河段"] : List String).contains scope && (["水域", "沙洲", "滩地", "行洪区"] : List String).contains item
theorem rule_538932b88f87_17 (s i : String) :
    listedPair_538932b88f87_17 s i = true ↔ s ∈ (["有堤防的河段"] : List String) ∧ i ∈ (["水域", "沙洲", "滩地", "行洪区"] : List String) := by
  simp only [listedPair_538932b88f87_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_538932b88f87_17 "有堤防的河段" "水域" = true := by decide
example : listedPair_538932b88f87_17 "有堤防的河段" "行洪区" = true := by decide
example : listedPair_538932b88f87_17 "有堤防的河段" "未列事项" = false := by decide
example : listedPair_538932b88f87_17 "未列对象" "行洪区" = false := by decide

end LocalLaw.Supplement
