import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第十条（节选）　鼓励监护人接送学生时采取远端停车、即停即走的方式接送学生。
鼓励事项
-/
def check_c9327c69fa52_10 : Rule := ⟨.encourage, "", none, "监护人接送学生时采取远端停车、即停即走的方式接送学生"⟩
theorem rule_c9327c69fa52_10 (e : Evidence) (c : Claim) :
    review check_c9327c69fa52_10 e c = .matchesText ↔ applies check_c9327c69fa52_10 e c :=
  matches_iff check_c9327c69fa52_10 e c
example : tests check_c9327c69fa52_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十条（节选）　支持企业承接研究开发机构、高等院校等单位的科技成果并实施转化。
支持事项
-/
def check_736701d5a470_20 : Rule := ⟨.support, "", none, "企业承接研究开发机构、高等院校等单位的科技成果并实施转化"⟩
theorem rule_736701d5a470_20 (e : Evidence) (c : Claim) :
    review check_736701d5a470_20 e c = .matchesText ↔ applies check_736701d5a470_20 e c :=
  matches_iff check_736701d5a470_20 e c
example : tests check_736701d5a470_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第八条（节选）　鼓励相关行业协会、动物保护组织等社会团体和志愿者参与养犬管理活动。
鼓励事项
-/
def check_8c3326efec32_8 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织等社会团体和志愿者参与养犬管理活动"⟩
theorem rule_8c3326efec32_8 (e : Evidence) (c : Claim) :
    review check_8c3326efec32_8 e c = .matchesText ↔ applies check_8c3326efec32_8 e c :=
  matches_iff check_8c3326efec32_8 e c
example : tests check_8c3326efec32_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第十条（节选）　鼓励养犬人对犬只终生饲养。
鼓励事项
-/
def check_8c3326efec32_10 : Rule := ⟨.encourage, "", none, "养犬人对犬只终生饲养"⟩
theorem rule_8c3326efec32_10 (e : Evidence) (c : Claim) :
    review check_8c3326efec32_10 e c = .matchesText ↔ applies check_8c3326efec32_10 e c :=
  matches_iff check_8c3326efec32_10 e c
example : tests check_8c3326efec32_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第七条（节选）　鼓励公民、法人和其他组织以捐赠、资助、提供服务等方式参与大佛寺石窟的保护。
鼓励事项
-/
def check_09534db470f8_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以捐赠、资助、提供服务等方式参与大佛寺石窟的保护"⟩
theorem rule_09534db470f8_7 (e : Evidence) (c : Claim) :
    review check_09534db470f8_7 e c = .matchesText ↔ applies check_09534db470f8_7 e c :=
  matches_iff check_09534db470f8_7 e c
example : tests check_09534db470f8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第三十三条（节选）　鼓励社会组织、学校和个人开展旧家电、衣物、书籍等生活用品的捐赠、交换以及其他资源循环利用的活动。
鼓励事项
-/
def check_ae5fe15a34b6_33 : Rule := ⟨.encourage, "", none, "社会组织、学校和个人开展旧家电、衣物、书籍等生活用品的捐赠、交换以及其他资源循环利用的活动"⟩
theorem rule_ae5fe15a34b6_33 (e : Evidence) (c : Claim) :
    review check_ae5fe15a34b6_33 e c = .matchesText ↔ applies check_ae5fe15a34b6_33 e c :=
  matches_iff check_ae5fe15a34b6_33 e c
example : tests check_ae5fe15a34b6_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第八条（节选）　鼓励将秸秆露天焚烧管理和综合利用的内容纳入村规民约和居民公约。
鼓励事项
-/
def check_c3614a2155ae_8 : Rule := ⟨.encourage, "", none, "将秸秆露天焚烧管理和综合利用的内容纳入村规民约和居民公约"⟩
theorem rule_c3614a2155ae_8 (e : Evidence) (c : Claim) :
    review check_c3614a2155ae_8 e c = .matchesText ↔ applies check_c3614a2155ae_8 e c :=
  matches_iff check_c3614a2155ae_8 e c
example : tests check_c3614a2155ae_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第二十条（节选）　鼓励社会力量以市场化方式参与非物质文化遗产保护、保存和开发利用。
鼓励事项
-/
def check_f014826b5d4c_20 : Rule := ⟨.encourage, "", none, "社会力量以市场化方式参与非物质文化遗产保护、保存和开发利用"⟩
theorem rule_f014826b5d4c_20 (e : Evidence) (c : Claim) :
    review check_f014826b5d4c_20 e c = .matchesText ↔ applies check_f014826b5d4c_20 e c :=
  matches_iff check_f014826b5d4c_20 e c
example : tests check_f014826b5d4c_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
