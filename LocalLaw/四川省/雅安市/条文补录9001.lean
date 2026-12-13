import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十二条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划等形式，加强对全市立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_6a796ffe9ec2_12 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "加强对全市立法工作的统筹安排"⟩
theorem rule_6a796ffe9ec2_12 (e : Evidence) :
    review check_6a796ffe9ec2_12 e = .listed ↔ matched check_6a796ffe9ec2_12 e :=
  listed_iff check_6a796ffe9ec2_12 e
example : tests check_6a796ffe9ec2_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十条（节选）　鼓励单位和个人以提供资金、技术、人力资源、场所和媒介资源等方式支持文明行为促进活动。
列明手段与对应事项核对
-/
def check_b9cd9e1204d7_20 : Rule :=
  ⟨"鼓励单位和个人以", ["提供资金", "技术", "人力资源", "场所和媒介资源"], "方式", "支持文明行为促进活动"⟩
theorem rule_b9cd9e1204d7_20 (e : Evidence) :
    review check_b9cd9e1204d7_20 e = .listed ↔ matched check_b9cd9e1204d7_20 e :=
  listed_iff check_b9cd9e1204d7_20 e
example : tests check_b9cd9e1204d7_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
