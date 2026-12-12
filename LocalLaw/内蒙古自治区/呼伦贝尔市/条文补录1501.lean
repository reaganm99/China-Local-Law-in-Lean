import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六十一条（节选）　鼓励嘎查村实施民生实事项目嘎查村（居）民代表票决制。
鼓励事项
-/
def check_23f7c63f326b_61 : Rule := ⟨.encourage, "", none, "嘎查村实施民生实事项目嘎查村（居）民代表票决制"⟩
theorem rule_23f7c63f326b_61 (e : Evidence) (c : Claim) :
    review check_23f7c63f326b_61 e c = .matchesText ↔ applies check_23f7c63f326b_61 e c :=
  matches_iff check_23f7c63f326b_61 e c
example : tests check_23f7c63f326b_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六十四条（节选）　鼓励建设嘎查村史馆。
鼓励事项
-/
def check_23f7c63f326b_64 : Rule := ⟨.encourage, "", none, "建设嘎查村史馆"⟩
theorem rule_23f7c63f326b_64 (e : Evidence) (c : Claim) :
    review check_23f7c63f326b_64 e c = .matchesText ↔ applies check_23f7c63f326b_64 e c :=
  matches_iff check_23f7c63f326b_64 e c
example : tests check_23f7c63f326b_64 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第九条（节选）　鼓励科研机构、高等院校、企业及其他组织和个人开展有关历史建筑保护的科学研究和技术创新。
鼓励事项
-/
def check_52afc730ab25_9 : Rule := ⟨.encourage, "", none, "科研机构、高等院校、企业及其他组织和个人开展有关历史建筑保护的科学研究和技术创新"⟩
theorem rule_52afc730ab25_9 (e : Evidence) (c : Claim) :
    review check_52afc730ab25_9 e c = .matchesText ↔ applies check_52afc730ab25_9 e c :=
  matches_iff check_52afc730ab25_9 e c
example : tests check_52afc730ab25_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第十八条（节选）　鼓励露天停车场绿化、屋顶绿化、墙体绿化等多种形式的绿化。
鼓励事项
-/
def check_716b915a4f5e_18 : Rule := ⟨.encourage, "", none, "露天停车场绿化、屋顶绿化、墙体绿化等多种形式的绿化"⟩
theorem rule_716b915a4f5e_18 (e : Evidence) (c : Claim) :
    review check_716b915a4f5e_18 e c = .matchesText ↔ applies check_716b915a4f5e_18 e c :=
  matches_iff check_716b915a4f5e_18 e c
example : tests check_716b915a4f5e_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十一条（节选）　鼓励单位和个人对正在实施见义勇为的人员予以援助和保护。
鼓励事项
-/
def check_f609c299a580_21 : Rule := ⟨.encourage, "", none, "单位和个人对正在实施见义勇为的人员予以援助和保护"⟩
theorem rule_f609c299a580_21 (e : Evidence) (c : Claim) :
    review check_f609c299a580_21 e c = .matchesText ↔ applies check_f609c299a580_21 e c :=
  matches_iff check_f609c299a580_21 e c
example : tests check_f609c299a580_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十二条（节选）　鼓励有关单位和其他组织为开展慈善公益活动提供场所和其他便利条件。
鼓励事项
-/
def check_f609c299a580_22 : Rule := ⟨.encourage, "", none, "有关单位和其他组织为开展慈善公益活动提供场所和其他便利条件"⟩
theorem rule_f609c299a580_22 (e : Evidence) (c : Claim) :
    review check_f609c299a580_22 e c = .matchesText ↔ applies check_f609c299a580_22 e c :=
  matches_iff check_f609c299a580_22 e c
example : tests check_f609c299a580_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十三条（节选）　鼓励有关单位和其他组织为开展志愿服务活动提供场所和其他便利条件。
鼓励事项
-/
def check_f609c299a580_23 : Rule := ⟨.encourage, "", none, "有关单位和其他组织为开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_f609c299a580_23 (e : Evidence) (c : Claim) :
    review check_f609c299a580_23 e c = .matchesText ↔ applies check_f609c299a580_23 e c :=
  matches_iff check_f609c299a580_23 e c
example : tests check_f609c299a580_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第八条（节选）　鼓励电梯生产、经营、使用、维护保养、检验、检测等单位投保电梯安全责任保险。
鼓励事项
-/
def check_cfd7fc1dd184_8 : Rule := ⟨.encourage, "", none, "电梯生产、经营、使用、维护保养、检验、检测等单位投保电梯安全责任保险"⟩
theorem rule_cfd7fc1dd184_8 (e : Evidence) (c : Claim) :
    review check_cfd7fc1dd184_8 e c = .matchesText ↔ applies check_cfd7fc1dd184_8 e c :=
  matches_iff check_cfd7fc1dd184_8 e c
example : tests check_cfd7fc1dd184_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
