import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十二条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_6debdb6cee23_12 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_6debdb6cee23_12 (e : Evidence) :
    review check_6debdb6cee23_12 e = .listed ↔ matched check_6debdb6cee23_12 e :=
  listed_iff check_6debdb6cee23_12 e
example : tests check_6debdb6cee23_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十三条（节选）　市、县级人民政府相关部门根据需要通过提供场地、经费资助等方式，支持制茶大师、非物质文化遗产代表性项目的保护单位和代表性传承人开展传承、传播活动。
列明手段与对应事项核对
-/
def check_e092c89d0bea_13 : Rule :=
  ⟨"市、县级人民政府相关部门根据需要通过", ["提供场地", "经费资助"], "方式", "支持制茶大师、非物质文化遗产代表性项目的保护单位和代表性传承人开展传承、传播活动"⟩
theorem rule_e092c89d0bea_13 (e : Evidence) :
    review check_e092c89d0bea_13 e = .listed ↔ matched check_e092c89d0bea_13 e :=
  listed_iff check_e092c89d0bea_13 e
example : tests check_e092c89d0bea_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
