import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十三条（节选）　（二）采取防渗漏、防流失、防扬尘等措施，设置符合要求的挡风抑尘墙（网），
列明手段与对应事项核对
-/
def check_685506ab50f3_43 : Rule :=
  ⟨"（二）采取", ["防渗漏", "防流失", "防扬尘"], "措施", "设置符合要求的挡风抑尘墙（网）"⟩
theorem rule_685506ab50f3_43 (e : Evidence) :
    review check_685506ab50f3_43 e = .listed ↔ matched check_685506ab50f3_43 e :=
  listed_iff check_685506ab50f3_43 e
example : tests check_685506ab50f3_43 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十九条（节选）　居民小区以及车站、机场、商业综合体、大中型超市、集(农)贸市场、公园广场、旅游景区、宾馆、影剧院等公共场所的责任单位,应当通过健康教育宣传栏、多媒体屏幕等方式开展健康知识宣传。
办理要求中的列举方式核对
-/
def check_b79d3df4ead1_19 : Rule :=
  ⟨"居民小区以及车站、机场、商业综合体、大中型超市、集(农)贸市场、公园广场、旅游景区、宾馆、影剧院等公共场所的责任单位,应当通过", ["健康教育宣传栏", "多媒体屏幕"], "方式", "开展健康知识宣传"⟩
theorem rule_b79d3df4ead1_19 (e : Evidence) :
    review check_b79d3df4ead1_19 e = .listed ↔ matched check_b79d3df4ead1_19 e :=
  listed_iff check_b79d3df4ead1_19 e
example : tests check_b79d3df4ead1_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
