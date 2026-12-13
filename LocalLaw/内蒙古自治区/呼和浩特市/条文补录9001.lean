import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五十三条（节选）　常务委员会通过建立基层联系点、代表联络站等方式，密切同人民群众的联系，
列明手段与对应事项核对
-/
def check_1e6d29cf4ee6_53 : Rule :=
  ⟨"常务委员会通过", ["建立基层联系点", "代表联络站"], "方式", "密切同人民群众的联系"⟩
theorem rule_1e6d29cf4ee6_53 (e : Evidence) :
    review check_1e6d29cf4ee6_53 e = .listed ↔ matched check_1e6d29cf4ee6_53 e :=
  listed_iff check_1e6d29cf4ee6_53 e
example : tests check_1e6d29cf4ee6_53 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十五条（节选）　博物馆可以通过区域协同创新、跨界合作、互联网传播等方式，举办陈列展览、社会教育、特色人文等活动，
可选手段及所属事项核对
-/
def check_088866b86a31_25 : Rule :=
  ⟨"博物馆可以通过", ["区域协同创新", "跨界合作", "互联网传播"], "方式", "举办陈列展览、社会教育、特色人文等活动"⟩
theorem rule_088866b86a31_25 (e : Evidence) :
    review check_088866b86a31_25 e = .listed ↔ matched check_088866b86a31_25 e :=
  listed_iff check_088866b86a31_25 e
example : tests check_088866b86a31_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第九条（节选）　诉求人为了维护自身、他人正当权益或者公共利益，可以通过语音、文字、图片、视频等形式，依法就经济发展、城市建设、文化建设、社会治理、生态环境保护等领域的公共管理、公共服务方面相关问题和民生需求提出诉求。
可选手段及所属事项核对
-/
def check_31938b23826a_9 : Rule :=
  ⟨"诉求人为了维护自身、他人正当权益或者公共利益，可以通过", ["语音", "文字", "图片", "视频"], "形式", "依法就经济发展、城市建设、文化建设、社会治理、生态环境保护等领域的公共管理、公共服务方面相关问题和民生需求提出诉求"⟩
theorem rule_31938b23826a_9 (e : Evidence) :
    review check_31938b23826a_9 e = .listed ↔ matched check_31938b23826a_9 e :=
  listed_iff check_31938b23826a_9 e
example : tests check_31938b23826a_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十条（节选）　诉求人的诉求由接诉即办平台通过12345热线电话、门户网站、移动客户端、微信公众号等渠道提供统一在线受理服务。
列明手段与对应事项核对
-/
def check_31938b23826a_10 : Rule :=
  ⟨"诉求人的诉求由接诉即办平台通过", ["12345热线电话", "门户网站", "移动客户端", "微信公众号"], "渠道", "提供统一在线受理服务"⟩
theorem rule_31938b23826a_10 (e : Evidence) :
    review check_31938b23826a_10 e = .listed ↔ matched check_31938b23826a_10 e :=
  listed_iff check_31938b23826a_10 e
example : tests check_31938b23826a_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
