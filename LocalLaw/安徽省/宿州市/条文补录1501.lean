import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第十九条（节选）　鼓励村（居）民委员会制定防止餐饮浪费的具体措施并依法纳入村规民约。
鼓励事项
-/
def check_a359bb679691_19 : Rule := ⟨.encourage, "", none, "村（居）民委员会制定防止餐饮浪费的具体措施并依法纳入村规民约"⟩
theorem rule_a359bb679691_19 (e : Evidence) (c : Claim) :
    review check_a359bb679691_19 e c = .matchesText ↔ applies check_a359bb679691_19 e c :=
  matches_iff check_a359bb679691_19 e c
example : tests check_a359bb679691_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十七条（节选）　鼓励单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_194f2de6a466_17 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_194f2de6a466_17 (e : Evidence) (c : Claim) :
    review check_194f2de6a466_17 e c = .matchesText ↔ applies check_194f2de6a466_17 e c :=
  matches_iff check_194f2de6a466_17 e c
example : tests check_194f2de6a466_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十四条（节选）　鼓励在淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动。
鼓励事项
-/
def check_194f2de6a466_24 : Rule := ⟨.encourage, "", none, "在淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动"⟩
theorem rule_194f2de6a466_24 (e : Evidence) (c : Claim) :
    review check_194f2de6a466_24 e c = .matchesText ↔ applies check_194f2de6a466_24 e c :=
  matches_iff check_194f2de6a466_24 e c
example : tests check_194f2de6a466_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十七条（节选）　鼓励文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色文化主题文艺作品创作、展演展映等活动。
鼓励事项
-/
def check_194f2de6a466_27 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色文化主题文艺作品创作、展演展映等活动"⟩
theorem rule_194f2de6a466_27 (e : Evidence) (c : Claim) :
    review check_194f2de6a466_27 e c = .matchesText ↔ applies check_194f2de6a466_27 e c :=
  matches_iff check_194f2de6a466_27 e c
example : tests check_194f2de6a466_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十八条（节选）　鼓励档案馆、博物馆、纪念馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位开展专题展览、公益讲座、媒体宣传、阅读推广等传承弘扬活动。
鼓励事项
-/
def check_194f2de6a466_28 : Rule := ⟨.encourage, "", none, "档案馆、博物馆、纪念馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位开展专题展览、公益讲座、媒体宣传、阅读推广等传承弘扬活动"⟩
theorem rule_194f2de6a466_28 (e : Evidence) (c : Claim) :
    review check_194f2de6a466_28 e c = .matchesText ↔ applies check_194f2de6a466_28 e c :=
  matches_iff check_194f2de6a466_28 e c
example : tests check_194f2de6a466_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十条（节选）　鼓励淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建。
鼓励事项
-/
def check_194f2de6a466_30 : Rule := ⟨.encourage, "", none, "淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、群团组织、企业事业单位、基层群众性自治组织、驻地部队等开展合作共建"⟩
theorem rule_194f2de6a466_30 (e : Evidence) (c : Claim) :
    review check_194f2de6a466_30 e c = .matchesText ↔ applies check_194f2de6a466_30 e c :=
  matches_iff check_194f2de6a466_30 e c
example : tests check_194f2de6a466_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第十一条（节选）　鼓励和支持砀山酥梨生产者采用减肥减药、有机肥替代化肥、畜禽粪污资源化利用等绿色生产技术。
鼓励与支持事项
-/
def check_e0b3d5aa808d_11 : Rule := ⟨.both, "", none, "砀山酥梨生产者采用减肥减药、有机肥替代化肥、畜禽粪污资源化利用等绿色生产技术"⟩
theorem rule_e0b3d5aa808d_11 (e : Evidence) (c : Claim) :
    review check_e0b3d5aa808d_11 e c = .matchesText ↔ applies check_e0b3d5aa808d_11 e c :=
  matches_iff check_e0b3d5aa808d_11 e c
example : tests check_e0b3d5aa808d_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第六条（节选）　鼓励和支持符离集烧鸡生产经营主体按照符离集烧鸡国家标准、团体标准、地理标志产品保护要求确定的原料、工艺等生产符离集烧鸡。
鼓励与支持事项
-/
def check_0f1cb2e3f6ed_6 : Rule := ⟨.both, "", none, "符离集烧鸡生产经营主体按照符离集烧鸡国家标准、团体标准、地理标志产品保护要求确定的原料、工艺等生产符离集烧鸡"⟩
theorem rule_0f1cb2e3f6ed_6 (e : Evidence) (c : Claim) :
    review check_0f1cb2e3f6ed_6 e c = .matchesText ↔ applies check_0f1cb2e3f6ed_6 e c :=
  matches_iff check_0f1cb2e3f6ed_6 e c
example : tests check_0f1cb2e3f6ed_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第八条（节选）　鼓励和支持符离集烧鸡生产经营主体将符离集烧鸡传统制作工艺与现代食品生产工艺合理结合。
鼓励与支持事项
-/
def check_0f1cb2e3f6ed_8 : Rule := ⟨.both, "", none, "符离集烧鸡生产经营主体将符离集烧鸡传统制作工艺与现代食品生产工艺合理结合"⟩
theorem rule_0f1cb2e3f6ed_8 (e : Evidence) (c : Claim) :
    review check_0f1cb2e3f6ed_8 e c = .matchesText ↔ applies check_0f1cb2e3f6ed_8 e c :=
  matches_iff check_0f1cb2e3f6ed_8 e c
example : tests check_0f1cb2e3f6ed_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
