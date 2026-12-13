import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六十条（节选）　按照优化完善区域功能结构、提升城市空间环境品质、循序渐进的更新理念，通过增加公共绿地、改善交通条件、增强综合服务设施能力等方式，创造便利宜居社区生活圈。
列明手段与对应事项核对
-/
def check_a10de80f26eb_60 : Rule :=
  ⟨"按照优化完善区域功能结构、提升城市空间环境品质、循序渐进的更新理念，通过", ["增加公共绿地", "改善交通条件", "增强综合服务设施能力"], "方式", "创造便利宜居社区生活圈"⟩
theorem rule_a10de80f26eb_60 (e : Evidence) :
    review check_a10de80f26eb_60 e = .listed ↔ matched check_a10de80f26eb_60 e :=
  listed_iff check_a10de80f26eb_60 e
example : tests check_a10de80f26eb_60 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十条（节选）　（三）采取场所密闭、喷洒除臭剂等措施，降低畜禽养殖噪声、恶臭气体对周边环境的影响；
列明手段与对应事项核对
-/
def check_2ee7efad73e6_20 : Rule :=
  ⟨"（三）采取", ["场所密闭", "喷洒除臭剂"], "措施", "降低畜禽养殖噪声、恶臭气体对周边环境的影响"⟩
theorem rule_2ee7efad73e6_20 (e : Evidence) :
    review check_2ee7efad73e6_20 e = .listed ↔ matched check_2ee7efad73e6_20 e :=
  listed_iff check_2ee7efad73e6_20 e
example : tests check_2ee7efad73e6_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
