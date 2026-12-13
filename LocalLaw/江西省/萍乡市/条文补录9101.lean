import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第十三条（节选）　饮用水水源保护范围内的乡（镇）人民政府、县级人民政府自然资源主管部门应当通过编制或者修改乡（镇）国土空间规划和村庄规划等方式，控制准保护区内农村居民建房数量。
义务履行逐份记录核对
-/
def check_14375d131758_13 : Rule :=
  ⟨"饮用水水源保护范围内的乡（镇）人民政府、县级人民政府自然资源主管部门", .duty, "通过编制或者修改乡（镇）国土空间规划和村庄规划等方式，控制准保护区内农村居民建房数量"⟩
theorem rule_14375d131758_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_14375d131758_13 s allSeen xs = positive check_14375d131758_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14375d131758_13 x) ∧
    (review check_14375d131758_13 s allSeen xs = negative check_14375d131758_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14375d131758_13 xs = .no) :=
  ⟨positive_iff check_14375d131758_13 s allSeen xs, negative_iff check_14375d131758_13 s allSeen xs⟩
example : tests check_14375d131758_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第二十九条（节选）　燃气燃烧器具生产单位、销售单位，应当设立或者委托设立售后服务站点，配备经考核合格的燃气燃烧器具安装、维修人员，负责售后安装、维修服务。
义务履行逐份记录核对
-/
def check_481862debaf4_29 : Rule :=
  ⟨"燃气燃烧器具生产单位、销售单位", .duty, "设立或者委托设立售后服务站点，配备经考核合格的燃气燃烧器具安装、维修人员，负责售后安装、维修服务"⟩
theorem rule_481862debaf4_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_481862debaf4_29 s allSeen xs = positive check_481862debaf4_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_481862debaf4_29 x) ∧
    (review check_481862debaf4_29 s allSeen xs = negative check_481862debaf4_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_481862debaf4_29 xs = .no) :=
  ⟨positive_iff check_481862debaf4_29 s allSeen xs, negative_iff check_481862debaf4_29 s allSeen xs⟩
example : tests check_481862debaf4_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
