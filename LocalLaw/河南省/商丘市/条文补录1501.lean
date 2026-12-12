import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第八条（节选）　鼓励采取企业自筹、社会融资等多种方式筹集城市供水设施建设、更新改造资金。
鼓励事项
-/
def check_ec39fe8976c3_8 : Rule := ⟨.encourage, "", none, "采取企业自筹、社会融资等多种方式筹集城市供水设施建设、更新改造资金"⟩
theorem rule_ec39fe8976c3_8 (e : Evidence) (c : Claim) :
    review check_ec39fe8976c3_8 e c = .matchesText ↔ applies check_ec39fe8976c3_8 e c :=
  matches_iff check_ec39fe8976c3_8 e c
example : tests check_ec39fe8976c3_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十一条（节选）　鼓励新建、改建居民住宅区采用互联网、物联网等信息化、智能化技术提升居民住宅区消防安全管理水平。
鼓励事项
-/
def check_a8c97fc4fc55_21 : Rule := ⟨.encourage, "", none, "新建、改建居民住宅区采用互联网、物联网等信息化、智能化技术提升居民住宅区消防安全管理水平"⟩
theorem rule_a8c97fc4fc55_21 (e : Evidence) (c : Claim) :
    review check_a8c97fc4fc55_21 e c = .matchesText ↔ applies check_a8c97fc4fc55_21 e c :=
  matches_iff check_a8c97fc4fc55_21 e c
example : tests check_a8c97fc4fc55_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第六条（节选）　鼓励公益性社会组织和志愿者队伍等社会力量有序参与气象灾害防御知识宣传、应急演练、灾情收集、灾害救援等活动。
鼓励事项
-/
def check_ee5e55183f5b_6 : Rule := ⟨.encourage, "", none, "公益性社会组织和志愿者队伍等社会力量有序参与气象灾害防御知识宣传、应急演练、灾情收集、灾害救援等活动"⟩
theorem rule_ee5e55183f5b_6 (e : Evidence) (c : Claim) :
    review check_ee5e55183f5b_6 e c = .matchesText ↔ applies check_ee5e55183f5b_6 e c :=
  matches_iff check_ee5e55183f5b_6 e c
example : tests check_ee5e55183f5b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十七条（节选）　鼓励单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_797cf8e6ff6f_17 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_797cf8e6ff6f_17 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_17 e c = .matchesText ↔ applies check_797cf8e6ff6f_17 e c :=
  matches_iff check_797cf8e6ff6f_17 e c
example : tests check_797cf8e6ff6f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十五条（节选）　鼓励在淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动。
鼓励事项
-/
def check_797cf8e6ff6f_25 : Rule := ⟨.encourage, "", none, "在淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动"⟩
theorem rule_797cf8e6ff6f_25 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_25 e c = .matchesText ↔ applies check_797cf8e6ff6f_25 e c :=
  matches_iff check_797cf8e6ff6f_25 e c
example : tests check_797cf8e6ff6f_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十七条（节选）　鼓励文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色主题文艺作品创作、展演展映等活动。
鼓励事项
-/
def check_797cf8e6ff6f_27 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色主题文艺作品创作、展演展映等活动"⟩
theorem rule_797cf8e6ff6f_27 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_27 e c = .matchesText ↔ applies check_797cf8e6ff6f_27 e c :=
  matches_iff check_797cf8e6ff6f_27 e c
example : tests check_797cf8e6ff6f_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十八条（节选）　鼓励档案馆、博物馆、纪念馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位开展专题展览、公益讲座、媒体宣传、阅读推广等传承弘扬活动。
鼓励事项
-/
def check_797cf8e6ff6f_28 : Rule := ⟨.encourage, "", none, "档案馆、博物馆、纪念馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位开展专题展览、公益讲座、媒体宣传、阅读推广等传承弘扬活动"⟩
theorem rule_797cf8e6ff6f_28 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_28 e c = .matchesText ↔ applies check_797cf8e6ff6f_28 e c :=
  matches_iff check_797cf8e6ff6f_28 e c
example : tests check_797cf8e6ff6f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十条（节选）　鼓励淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建。
鼓励事项
-/
def check_797cf8e6ff6f_30 : Rule := ⟨.encourage, "", none, "淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建"⟩
theorem rule_797cf8e6ff6f_30 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_30 e c = .matchesText ↔ applies check_797cf8e6ff6f_30 e c :=
  matches_iff check_797cf8e6ff6f_30 e c
example : tests check_797cf8e6ff6f_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第七条（节选）　鼓励、支持单位和个人以宣传教育、志愿服务、捐赠等形式开展或者参与黄河故道湿地保护活动。
鼓励与支持事项
-/
def check_7594c013bc0d_7 : Rule := ⟨.both, "", none, "单位和个人以宣传教育、志愿服务、捐赠等形式开展或者参与黄河故道湿地保护活动"⟩
theorem rule_7594c013bc0d_7 (e : Evidence) (c : Claim) :
    review check_7594c013bc0d_7 e c = .matchesText ↔ applies check_7594c013bc0d_7 e c :=
  matches_iff check_7594c013bc0d_7 e c
example : tests check_7594c013bc0d_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第五条（节选）　鼓励、支持单位和个人以志愿服务、捐赠和投资等形式参与黄河故道生态林的建设与保护。
鼓励与支持事项
-/
def check_aba14773c211_5 : Rule := ⟨.both, "", none, "单位和个人以志愿服务、捐赠和投资等形式参与黄河故道生态林的建设与保护"⟩
theorem rule_aba14773c211_5 (e : Evidence) (c : Claim) :
    review check_aba14773c211_5 e c = .matchesText ↔ applies check_aba14773c211_5 e c :=
  matches_iff check_aba14773c211_5 e c
example : tests check_aba14773c211_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
