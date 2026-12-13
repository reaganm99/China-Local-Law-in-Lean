import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第二条（节选）　巡游车，是指可在道路上巡游揽客、站点候客或者以电信、互联网等方式预约揽客，
列明手段与对应事项核对
-/
def check_c545c05869d9_2 : Rule :=
  ⟨"巡游车，是指可在道路上巡游揽客、站点候客或者以", ["电信", "互联网"], "方式", "预约揽客"⟩
theorem rule_c545c05869d9_2 (e : Evidence) :
    review check_c545c05869d9_2 e = .listed ↔ matched check_c545c05869d9_2 e :=
  listed_iff check_c545c05869d9_2 e
example : tests check_c545c05869d9_2 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十六条（节选）　（二）在保持原有外观风貌和典型构件的基础上，通过加建、改建、扩建和添加设施等方式适应现代生产生活需要；
列明手段与对应事项核对
-/
def check_25ca18dd5896_36 : Rule :=
  ⟨"（二）在保持原有外观风貌和典型构件的基础上，通过", ["加建", "改建", "扩建和添加设施"], "方式", "适应现代生产生活需要"⟩
theorem rule_25ca18dd5896_36 (e : Evidence) :
    review check_25ca18dd5896_36 e = .listed ↔ matched check_25ca18dd5896_36 e :=
  listed_iff check_25ca18dd5896_36 e
example : tests check_25ca18dd5896_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十九条（节选）　（三）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，
列明手段与对应事项核对
-/
def check_4d56495935c9_29 : Rule :=
  ⟨"（三）雨水年径流总量控制率，是指通过", ["自然与人工强化的渗透", "滞蓄", "净化"], "方式", "控制城市建设下垫面的降雨径流"⟩
theorem rule_4d56495935c9_29 (e : Evidence) :
    review check_4d56495935c9_29 e = .listed ↔ matched check_4d56495935c9_29 e :=
  listed_iff check_4d56495935c9_29 e
example : tests check_4d56495935c9_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
