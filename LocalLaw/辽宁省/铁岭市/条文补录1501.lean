import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第二十四条（节选）　鼓励社会资本投资建设、改造、经营公共停车场。
鼓励事项
-/
def check_b2fa615ae99b_24 : Rule := ⟨.encourage, "", none, "社会资本投资建设、改造、经营公共停车场"⟩
theorem rule_b2fa615ae99b_24 (e : Evidence) (c : Claim) :
    review check_b2fa615ae99b_24 e c = .matchesText ↔ applies check_b2fa615ae99b_24 e c :=
  matches_iff check_b2fa615ae99b_24 e c
example : tests check_b2fa615ae99b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十七条（节选）　支持利用煤电企业自有灰场区域规划建设光伏项目。
支持事项
-/
def check_4799a4c8793f_17 : Rule := ⟨.support, "", none, "利用煤电企业自有灰场区域规划建设光伏项目"⟩
theorem rule_4799a4c8793f_17 (e : Evidence) (c : Claim) :
    review check_4799a4c8793f_17 e c = .matchesText ↔ applies check_4799a4c8793f_17 e c :=
  matches_iff check_4799a4c8793f_17 e c
example : tests check_4799a4c8793f_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第六条（节选）　鼓励公民、法人和其他组织依法参加气象灾害灾情收集与报告、防御知识宣传、防灾避灾等志愿服务活动。
鼓励事项
-/
def check_fb081004fcea_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法参加气象灾害灾情收集与报告、防御知识宣传、防灾避灾等志愿服务活动"⟩
theorem rule_fb081004fcea_6 (e : Evidence) (c : Claim) :
    review check_fb081004fcea_6 e c = .matchesText ↔ applies check_fb081004fcea_6 e c :=
  matches_iff check_fb081004fcea_6 e c
example : tests check_fb081004fcea_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第八条（节选）　鼓励和支持保险机构开发各类气象灾害保险产品。
鼓励与支持事项
-/
def check_fb081004fcea_8 : Rule := ⟨.both, "", none, "保险机构开发各类气象灾害保险产品"⟩
theorem rule_fb081004fcea_8 (e : Evidence) (c : Claim) :
    review check_fb081004fcea_8 e c = .matchesText ↔ applies check_fb081004fcea_8 e c :=
  matches_iff check_fb081004fcea_8 e c
example : tests check_fb081004fcea_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第十四条（节选）　鼓励电动车所有人或者使用人投保车辆第三者责任保险、驾乘人员人身意外伤害保险和车辆盗抢险等相关保险。
鼓励事项
-/
def check_9eb4f95aee79_14 : Rule := ⟨.encourage, "", none, "电动车所有人或者使用人投保车辆第三者责任保险、驾乘人员人身意外伤害保险和车辆盗抢险等相关保险"⟩
theorem rule_9eb4f95aee79_14 (e : Evidence) (c : Claim) :
    review check_9eb4f95aee79_14 e c = .matchesText ↔ applies check_9eb4f95aee79_14 e c :=
  matches_iff check_9eb4f95aee79_14 e c
example : tests check_9eb4f95aee79_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第六条（节选）　鼓励将畜禽养殖污染防治有关内容纳入村规民约、居民公约。
鼓励事项
-/
def check_94e0c61a0ba0_6 : Rule := ⟨.encourage, "", none, "将畜禽养殖污染防治有关内容纳入村规民约、居民公约"⟩
theorem rule_94e0c61a0ba0_6 (e : Evidence) (c : Claim) :
    review check_94e0c61a0ba0_6 e c = .matchesText ↔ applies check_94e0c61a0ba0_6 e c :=
  matches_iff check_94e0c61a0ba0_6 e c
example : tests check_94e0c61a0ba0_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
