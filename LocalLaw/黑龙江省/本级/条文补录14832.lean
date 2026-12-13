import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十六条（节选）　生产经营绿色食品，应当在其包装物上注明采用的产品标准，符合以产品说明、实物样品等方式表明的质量状况。
列明手段与对应事项核对
-/
def check_b37d833d52df_26 : Rule :=
  ⟨"生产经营绿色食品，应当在其包装物上注明采用的产品标准，符合以", ["产品说明", "实物样品"], "方式", "表明的质量状况"⟩
theorem rule_b37d833d52df_26 (e : Evidence) :
    review check_b37d833d52df_26 e = .listed ↔ matched check_b37d833d52df_26 e :=
  listed_iff check_b37d833d52df_26 e
example : tests check_b37d833d52df_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
