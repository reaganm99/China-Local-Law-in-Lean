import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十七条（节选）　市、县（市、区）公共图书馆应当发挥全民阅读主阵地作用，通过提供文献信息查询、借阅和公共设施开放等服务，举办公益性讲座、培训、展览等活动，
列明手段与对应事项核对
-/
def check_0c6c2b6f14c4_37 : Rule :=
  ⟨"市、县（市、区）公共图书馆应当发挥全民阅读主阵地作用，通过", ["提供文献信息查询", "借阅和公共设施开放"], "服务", "举办公益性讲座、培训、展览等活动"⟩
theorem rule_0c6c2b6f14c4_37 (e : Evidence) :
    review check_0c6c2b6f14c4_37 e = .listed ↔ matched check_0c6c2b6f14c4_37 e :=
  listed_iff check_0c6c2b6f14c4_37 e
example : tests check_0c6c2b6f14c4_37 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文节选
第二条（节选）　巡游出租汽车，是指在道路上巡游揽客、站点候客或者以电信、互联网等方式预约揽客，
列明手段与对应事项核对
-/
def check_d84e3e4c5e29_2 : Rule :=
  ⟨"巡游出租汽车，是指在道路上巡游揽客、站点候客或者以", ["电信", "互联网"], "方式", "预约揽客"⟩
theorem rule_d84e3e4c5e29_2 (e : Evidence) :
    review check_d84e3e4c5e29_2 e = .listed ↔ matched check_d84e3e4c5e29_2 e :=
  listed_iff check_d84e3e4c5e29_2 e
example : tests check_d84e3e4c5e29_2 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
