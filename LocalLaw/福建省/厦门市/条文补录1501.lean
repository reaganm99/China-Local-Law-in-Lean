import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第七条（节选）　鼓励国内外企业和其他组织以及个人投资建设市政工程设施。
鼓励事项
-/
def check_18b1a9e58074_7 : Rule := ⟨.encourage, "", none, "国内外企业和其他组织以及个人投资建设市政工程设施"⟩
theorem rule_18b1a9e58074_7 (e : Evidence) (c : Claim) :
    review check_18b1a9e58074_7 e c = .matchesText ↔ applies check_18b1a9e58074_7 e c :=
  matches_iff check_18b1a9e58074_7 e c
example : tests check_18b1a9e58074_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十四条（节选）　鼓励建设单位、施工单位优先采用建筑垃圾资源化处理产品。
鼓励事项
-/
def check_993539fdd7ec_24 : Rule := ⟨.encourage, "", none, "建设单位、施工单位优先采用建筑垃圾资源化处理产品"⟩
theorem rule_993539fdd7ec_24 (e : Evidence) (c : Claim) :
    review check_993539fdd7ec_24 e c = .matchesText ↔ applies check_993539fdd7ec_24 e c :=
  matches_iff check_993539fdd7ec_24 e c
example : tests check_993539fdd7ec_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第五十六条（节选）　鼓励基层群众性自治组织在村规民约、居民公约等制度中规定生态环境保护有关内容。
鼓励事项
-/
def check_993539fdd7ec_56 : Rule := ⟨.encourage, "", none, "基层群众性自治组织在村规民约、居民公约等制度中规定生态环境保护有关内容"⟩
theorem rule_993539fdd7ec_56 (e : Evidence) (c : Claim) :
    review check_993539fdd7ec_56 e c = .matchesText ↔ applies check_993539fdd7ec_56 e c :=
  matches_iff check_993539fdd7ec_56 e c
example : tests check_993539fdd7ec_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十六条（节选）　鼓励厦门老字号传统技艺申报列入非物质文化遗产代表性项目名录。
鼓励事项
-/
def check_43d34c56fa59_16 : Rule := ⟨.encourage, "", none, "厦门老字号传统技艺申报列入非物质文化遗产代表性项目名录"⟩
theorem rule_43d34c56fa59_16 (e : Evidence) (c : Claim) :
    review check_43d34c56fa59_16 e c = .matchesText ↔ applies check_43d34c56fa59_16 e c :=
  matches_iff check_43d34c56fa59_16 e c
example : tests check_43d34c56fa59_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十一条（节选）　支持厦门老字号加强传承人、技术骨干等专业人才培养。
支持事项
-/
def check_43d34c56fa59_21 : Rule := ⟨.support, "", none, "厦门老字号加强传承人、技术骨干等专业人才培养"⟩
theorem rule_43d34c56fa59_21 (e : Evidence) (c : Claim) :
    review check_43d34c56fa59_21 e c = .matchesText ↔ applies check_43d34c56fa59_21 e c :=
  matches_iff check_43d34c56fa59_21 e c
example : tests check_43d34c56fa59_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
