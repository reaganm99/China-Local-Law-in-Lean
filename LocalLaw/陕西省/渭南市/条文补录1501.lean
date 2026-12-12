import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十二条（节选）　支持传统建筑工匠、民间艺人、非物质文化遗产传承人等开展技艺传承活动。
支持事项
-/
def check_6bd8705c5241_32 : Rule := ⟨.support, "", none, "传统建筑工匠、民间艺人、非物质文化遗产传承人等开展技艺传承活动"⟩
theorem rule_6bd8705c5241_32 (e : Evidence) (c : Claim) :
    review check_6bd8705c5241_32 e c = .matchesText ↔ applies check_6bd8705c5241_32 e c :=
  matches_iff check_6bd8705c5241_32 e c
example : tests check_6bd8705c5241_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十条（节选）　鼓励国家机关、企业事业单位和其他组织利用闲置场地建设全民健身场地设施；
鼓励事项
-/
def check_c77e3f17aa62_10 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织利用闲置场地建设全民健身场地设施"⟩
theorem rule_c77e3f17aa62_10 (e : Evidence) (c : Claim) :
    review check_c77e3f17aa62_10 e c = .matchesText ↔ applies check_c77e3f17aa62_10 e c :=
  matches_iff check_c77e3f17aa62_10 e c
example : tests check_c77e3f17aa62_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十五条（节选）　鼓励全民健身活动组织者、健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_c77e3f17aa62_25 : Rule := ⟨.encourage, "", none, "全民健身活动组织者、健身场所管理者依法投保有关责任保险"⟩
theorem rule_c77e3f17aa62_25 (e : Evidence) (c : Claim) :
    review check_c77e3f17aa62_25 e c = .matchesText ↔ applies check_c77e3f17aa62_25 e c :=
  matches_iff check_c77e3f17aa62_25 e c
example : tests check_c77e3f17aa62_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第九条（节选）　鼓励公民、法人和其他组织依法通过捐赠、资助、志愿服务等方式参与北部山区生态环境保护活动。
鼓励事项
-/
def check_0373655375c3_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法通过捐赠、资助、志愿服务等方式参与北部山区生态环境保护活动"⟩
theorem rule_0373655375c3_9 (e : Evidence) (c : Claim) :
    review check_0373655375c3_9 e c = .matchesText ↔ applies check_0373655375c3_9 e c :=
  matches_iff check_0373655375c3_9 e c
example : tests check_0373655375c3_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十条（节选）　鼓励单位和个人自愿捐资或者以其他形式开展公益性治沙活动。
鼓励事项
-/
def check_00025105e10a_10 : Rule := ⟨.encourage, "", none, "单位和个人自愿捐资或者以其他形式开展公益性治沙活动"⟩
theorem rule_00025105e10a_10 (e : Evidence) (c : Claim) :
    review check_00025105e10a_10 e c = .matchesText ↔ applies check_00025105e10a_10 e c :=
  matches_iff check_00025105e10a_10 e c
example : tests check_00025105e10a_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
