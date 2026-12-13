import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十三条（节选）　市、县（区）人民政府应当利用淮北好人馆、公园、广场等公共场所和设施，作为各级道德模范、身边好人等宣传教育活动基地，并可以通过设立荣誉墙、刻铭树碑等形式，表彰和纪念文明行为模范人物。
可选手段及所属事项核对
-/
def check_b46706248e9c_23 : Rule :=
  ⟨"市、县（区）人民政府应当利用淮北好人馆、公园、广场等公共场所和设施，作为各级道德模范、身边好人等宣传教育活动基地，并可以通过", ["设立荣誉墙", "刻铭树碑"], "形式", "表彰和纪念文明行为模范人物"⟩
theorem rule_b46706248e9c_23 (e : Evidence) :
    review check_b46706248e9c_23 e = .listed ↔ matched check_b46706248e9c_23 e :=
  listed_iff check_b46706248e9c_23 e
example : tests check_b46706248e9c_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十五条（节选）　广播、电视、报刊、网站等媒体应当坚持正确舆论导向，通过新闻报道、专题宣传、发布公益广告等方式，讲好淮海战役红色故事，
列明手段与对应事项核对
-/
def check_d47625cdd606_25 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当坚持正确舆论导向，通过", ["新闻报道", "专题宣传", "发布公益广告"], "方式", "讲好淮海战役红色故事"⟩
theorem rule_d47625cdd606_25 (e : Evidence) :
    review check_d47625cdd606_25 e = .listed ↔ matched check_d47625cdd606_25 e :=
  listed_iff check_d47625cdd606_25 e
example : tests check_d47625cdd606_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
