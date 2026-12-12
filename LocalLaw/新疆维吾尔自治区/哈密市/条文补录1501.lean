import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第八条（节选）　鼓励志愿者组织和志愿者参与养犬管理和服务活动。
鼓励事项
-/
def check_057c25c95265_8 : Rule := ⟨.encourage, "", none, "志愿者组织和志愿者参与养犬管理和服务活动"⟩
theorem rule_057c25c95265_8 (e : Evidence) (c : Claim) :
    review check_057c25c95265_8 e c = .matchesText ↔ applies check_057c25c95265_8 e c :=
  matches_iff check_057c25c95265_8 e c
example : tests check_057c25c95265_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十一条（节选）　鼓励慈善组织、志愿服务组织等社会组织根据章程参与居家养老服务。
鼓励事项
-/
def check_794d13e6434f_11 : Rule := ⟨.encourage, "", none, "慈善组织、志愿服务组织等社会组织根据章程参与居家养老服务"⟩
theorem rule_794d13e6434f_11 (e : Evidence) (c : Claim) :
    review check_794d13e6434f_11 e c = .matchesText ↔ applies check_794d13e6434f_11 e c :=
  matches_iff check_794d13e6434f_11 e c
example : tests check_794d13e6434f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十五条（节选）　鼓励物业、家政等服务企业为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务。
鼓励事项
-/
def check_794d13e6434f_25 : Rule := ⟨.encourage, "", none, "物业、家政等服务企业为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务"⟩
theorem rule_794d13e6434f_25 (e : Evidence) (c : Claim) :
    review check_794d13e6434f_25 e c = .matchesText ↔ applies check_794d13e6434f_25 e c :=
  matches_iff check_794d13e6434f_25 e c
example : tests check_794d13e6434f_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第九条（节选）　鼓励公民、法人和其他组织参与戈壁生态环境保护工作。
鼓励事项
-/
def check_5fe796f193c5_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与戈壁生态环境保护工作"⟩
theorem rule_5fe796f193c5_9 (e : Evidence) (c : Claim) :
    review check_5fe796f193c5_9 e c = .matchesText ↔ applies check_5fe796f193c5_9 e c :=
  matches_iff check_5fe796f193c5_9 e c
example : tests check_5fe796f193c5_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第二十条（节选）　鼓励具备急救专业资格的公民对急危重患者按照操作规范实施紧急现场救护。
鼓励事项
-/
def check_6dfdd79723ff_20 : Rule := ⟨.encourage, "", none, "具备急救专业资格的公民对急危重患者按照操作规范实施紧急现场救护"⟩
theorem rule_6dfdd79723ff_20 (e : Evidence) (c : Claim) :
    review check_6dfdd79723ff_20 e c = .matchesText ↔ applies check_6dfdd79723ff_20 e c :=
  matches_iff check_6dfdd79723ff_20 e c
example : tests check_6dfdd79723ff_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第二十二条（节选）　鼓励参加志愿服务活动和依法设立志愿服务组织。
鼓励事项
-/
def check_6dfdd79723ff_22 : Rule := ⟨.encourage, "", none, "参加志愿服务活动和依法设立志愿服务组织"⟩
theorem rule_6dfdd79723ff_22 (e : Evidence) (c : Claim) :
    review check_6dfdd79723ff_22 e c = .matchesText ↔ applies check_6dfdd79723ff_22 e c :=
  matches_iff check_6dfdd79723ff_22 e c
example : tests check_6dfdd79723ff_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三十七条（节选）　鼓励单位和个人投资建设分布式城市住宅小区污水处理工程和再生水就地利用设施。
鼓励事项
-/
def check_e74a124d20f1_37 : Rule := ⟨.encourage, "", none, "单位和个人投资建设分布式城市住宅小区污水处理工程和再生水就地利用设施"⟩
theorem rule_e74a124d20f1_37 (e : Evidence) (c : Claim) :
    review check_e74a124d20f1_37 e c = .matchesText ↔ applies check_e74a124d20f1_37 e c :=
  matches_iff check_e74a124d20f1_37 e c
example : tests check_e74a124d20f1_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
