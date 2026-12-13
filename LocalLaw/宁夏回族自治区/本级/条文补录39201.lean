import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十三条（节选）　对符合规定标准的住房困难的最低生活保障对象、分散供养特困人员、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象，通过配租公共租赁住房、发放住房租赁补贴、农村危房改造等方式，给予住房救助。
地方制度涉及的职责范围与受益对象
-/
-- 核对符合规定住房困难标准的对象及救助形式，具体采用何种措施另核。第一项取「最低生活保障对象」这类主体或条件，第二项取「配租公共租赁住房」这类对应事项。
def listedPair_719fa6e5c2d3_33 (scope item : String) : Bool :=
  (["最低生活保障对象", "分散供养特困人员", "最低生活保障边缘家庭", "刚性支出困难家庭", "防止返贫监测对象"] : List String).contains scope && (["配租公共租赁住房", "发放住房租赁补贴", "农村危房改造"] : List String).contains item
theorem rule_719fa6e5c2d3_33 (s i : String) :
    listedPair_719fa6e5c2d3_33 s i = true ↔ s ∈ (["最低生活保障对象", "分散供养特困人员", "最低生活保障边缘家庭", "刚性支出困难家庭", "防止返贫监测对象"] : List String) ∧ i ∈ (["配租公共租赁住房", "发放住房租赁补贴", "农村危房改造"] : List String) := by
  simp only [listedPair_719fa6e5c2d3_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_719fa6e5c2d3_33 "最低生活保障对象" "配租公共租赁住房" = true := by decide
example : listedPair_719fa6e5c2d3_33 "防止返贫监测对象" "农村危房改造" = true := by decide
example : listedPair_719fa6e5c2d3_33 "最低生活保障对象" "未列事项" = false := by decide
example : listedPair_719fa6e5c2d3_33 "未列对象" "农村危房改造" = false := by decide

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十五条（节选）　宁夏商检机构根据出口商品生产企业的申请，在企业中推行ISO9000系列标准，对其质量体系进行评审、认证工作。
地方制度涉及的职责范围与受益对象
-/
-- 限本地商检机构根据申请对企业质量体系开展的工作。第一项取「出口商品生产企业」这类主体或条件，第二项取「评审」这类对应事项。
def listedPair_f48e19602511_35 (scope item : String) : Bool :=
  (["出口商品生产企业"] : List String).contains scope && (["评审", "认证"] : List String).contains item
theorem rule_f48e19602511_35 (s i : String) :
    listedPair_f48e19602511_35 s i = true ↔ s ∈ (["出口商品生产企业"] : List String) ∧ i ∈ (["评审", "认证"] : List String) := by
  simp only [listedPair_f48e19602511_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f48e19602511_35 "出口商品生产企业" "评审" = true := by decide
example : listedPair_f48e19602511_35 "出口商品生产企业" "认证" = true := by decide
example : listedPair_f48e19602511_35 "出口商品生产企业" "未列事项" = false := by decide
example : listedPair_f48e19602511_35 "未列对象" "认证" = false := by decide

end LocalLaw.Supplement
