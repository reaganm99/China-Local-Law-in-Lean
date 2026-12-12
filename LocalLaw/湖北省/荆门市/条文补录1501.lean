import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十三条（节选）　鼓励餐饮服务业经营者使用天然气、液化石油气、电等清洁能源。
鼓励事项
-/
def check_0369012b6af4_33 : Rule := ⟨.encourage, "", none, "餐饮服务业经营者使用天然气、液化石油气、电等清洁能源"⟩
theorem rule_0369012b6af4_33 (e : Evidence) (c : Claim) :
    review check_0369012b6af4_33 e c = .matchesText ↔ applies check_0369012b6af4_33 e c :=
  matches_iff check_0369012b6af4_33 e c
example : tests check_0369012b6af4_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第九条（节选）　鼓励在居民公约、村规民约中约定保护非物质文化遗产的内容。
鼓励事项
-/
def check_06aadd6bd363_9 : Rule := ⟨.encourage, "", none, "在居民公约、村规民约中约定保护非物质文化遗产的内容"⟩
theorem rule_06aadd6bd363_9 (e : Evidence) (c : Claim) :
    review check_06aadd6bd363_9 e c = .matchesText ↔ applies check_06aadd6bd363_9 e c :=
  matches_iff check_06aadd6bd363_9 e c
example : tests check_06aadd6bd363_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十八条（节选）　鼓励在居民公约、村规民约、管理规约、社会团体章程、行业协会章程中约定文明行为规范内容。
鼓励事项
-/
def check_9d27e3a0d5f8_28 : Rule := ⟨.encourage, "", none, "在居民公约、村规民约、管理规约、社会团体章程、行业协会章程中约定文明行为规范内容"⟩
theorem rule_9d27e3a0d5f8_28 (e : Evidence) (c : Claim) :
    review check_9d27e3a0d5f8_28 e c = .matchesText ↔ applies check_9d27e3a0d5f8_28 e c :=
  matches_iff check_9d27e3a0d5f8_28 e c
example : tests check_9d27e3a0d5f8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十一条（节选）　鼓励国家机关、企业事业单位、群团组织、基层群众性自治组织等为志愿服务组织、志愿者开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_9d27e3a0d5f8_31 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、群团组织、基层群众性自治组织等为志愿服务组织、志愿者开展志愿服务提供场所和其他便利条件"⟩
theorem rule_9d27e3a0d5f8_31 (e : Evidence) (c : Claim) :
    review check_9d27e3a0d5f8_31 e c = .matchesText ↔ applies check_9d27e3a0d5f8_31 e c :=
  matches_iff check_9d27e3a0d5f8_31 e c
example : tests check_9d27e3a0d5f8_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十八条（节选）　鼓励社会资本参与既有住宅加装电梯项目。
鼓励事项
-/
def check_4f107cc1857d_28 : Rule := ⟨.encourage, "", none, "社会资本参与既有住宅加装电梯项目"⟩
theorem rule_4f107cc1857d_28 (e : Evidence) (c : Claim) :
    review check_4f107cc1857d_28 e c = .matchesText ↔ applies check_4f107cc1857d_28 e c :=
  matches_iff check_4f107cc1857d_28 e c
example : tests check_4f107cc1857d_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
