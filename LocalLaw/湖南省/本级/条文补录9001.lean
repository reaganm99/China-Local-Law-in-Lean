import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文节选
第五条（节选）　鼓励公民、法人和其他组织通过捐赠、赞助、投资、志愿服务等方式支持促进中小学生体育锻炼工作。
列明手段与对应事项核对
-/
def check_62cbda9d1911_5 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过", ["捐赠", "赞助", "投资", "志愿服务"], "方式", "支持促进中小学生体育锻炼工作"⟩
theorem rule_62cbda9d1911_5 (e : Evidence) :
    review check_62cbda9d1911_5 e = .listed ↔ matched check_62cbda9d1911_5 e :=
  listed_iff check_62cbda9d1911_5 e
example : tests check_62cbda9d1911_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四条（节选）　地方立法应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，发挥地方性法规的实施性、补充性、探索性作用，
列明手段与对应事项核对
-/
def check_fc8a9b27dd84_4 : Rule :=
  ⟨"地方立法应当坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止和解释地方性法规"], "形式", "发挥地方性法规的实施性、补充性、探索性作用"⟩
theorem rule_fc8a9b27dd84_4 (e : Evidence) :
    review check_fc8a9b27dd84_4 e = .listed ↔ matched check_fc8a9b27dd84_4 e :=
  listed_iff check_fc8a9b27dd84_4 e
example : tests check_fc8a9b27dd84_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第四十二条（节选）　对本条例实施以前缺乏基本生产条件的农村移民，当地人民政府应当采取依法调整土地、发展养殖业、种植业和工副业等办法，改善移民的基本生产条件，
办理要求中的列举方式核对
-/
def check_154248f7cd84_42 : Rule :=
  ⟨"对本条例实施以前缺乏基本生产条件的农村移民，当地人民政府应当采取", ["依法调整土地", "发展养殖业", "种植业和工副业"], "办法", "改善移民的基本生产条件"⟩
theorem rule_154248f7cd84_42 (e : Evidence) :
    review check_154248f7cd84_42 e = .listed ↔ matched check_154248f7cd84_42 e :=
  listed_iff check_154248f7cd84_42 e
example : tests check_154248f7cd84_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
