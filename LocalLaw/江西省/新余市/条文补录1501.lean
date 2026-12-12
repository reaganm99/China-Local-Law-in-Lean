import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十六条（节选）　鼓励在仙女湖行驶的机动船舶采用清洁能源为动力源。
鼓励事项
-/
def check_2b5c4e9dd3b9_16 : Rule := ⟨.encourage, "", none, "在仙女湖行驶的机动船舶采用清洁能源为动力源"⟩
theorem rule_2b5c4e9dd3b9_16 (e : Evidence) (c : Claim) :
    review check_2b5c4e9dd3b9_16 e c = .matchesText ↔ applies check_2b5c4e9dd3b9_16 e c :=
  matches_iff check_2b5c4e9dd3b9_16 e c
example : tests check_2b5c4e9dd3b9_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第二十四条（节选）　鼓励养犬人投保犬只责任保险。
鼓励事项
-/
def check_c14790ea3bc6_24 : Rule := ⟨.encourage, "", none, "养犬人投保犬只责任保险"⟩
theorem rule_c14790ea3bc6_24 (e : Evidence) (c : Claim) :
    review check_c14790ea3bc6_24 e c = .matchesText ↔ applies check_c14790ea3bc6_24 e c :=
  matches_iff check_c14790ea3bc6_24 e c
example : tests check_c14790ea3bc6_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十六条（节选）　鼓励农村村民理事会通过村规民约参与农村房屋建设自治管理。
鼓励事项
-/
def check_62e80ebdc2cd_26 : Rule := ⟨.encourage, "", none, "农村村民理事会通过村规民约参与农村房屋建设自治管理"⟩
theorem rule_62e80ebdc2cd_26 (e : Evidence) (c : Claim) :
    review check_62e80ebdc2cd_26 e c = .matchesText ↔ applies check_62e80ebdc2cd_26 e c :=
  matches_iff check_62e80ebdc2cd_26 e c
example : tests check_62e80ebdc2cd_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十七条（节选）　鼓励建房户和施工企业或者个人为建筑施工人员购买意外伤害险等商业保险。
鼓励事项
-/
def check_62e80ebdc2cd_27 : Rule := ⟨.encourage, "", none, "建房户和施工企业或者个人为建筑施工人员购买意外伤害险等商业保险"⟩
theorem rule_62e80ebdc2cd_27 (e : Evidence) (c : Claim) :
    review check_62e80ebdc2cd_27 e c = .matchesText ↔ applies check_62e80ebdc2cd_27 e c :=
  matches_iff check_62e80ebdc2cd_27 e c
example : tests check_62e80ebdc2cd_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十八条（节选）　鼓励机关、团体、企业事业单位和其他组织开展无烟机关、无烟医院、无烟学校等无烟环境建设。
鼓励事项
-/
def check_433548f44201_18 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织开展无烟机关、无烟医院、无烟学校等无烟环境建设"⟩
theorem rule_433548f44201_18 (e : Evidence) (c : Claim) :
    review check_433548f44201_18 e c = .matchesText ↔ applies check_433548f44201_18 e c :=
  matches_iff check_433548f44201_18 e c
example : tests check_433548f44201_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第七条（节选）　鼓励村民自治组织将有关畜禽养殖行为、数量和废弃物处置等内容纳入村规民约。
鼓励事项
-/
def check_bbfb52fcf1b7_7 : Rule := ⟨.encourage, "", none, "村民自治组织将有关畜禽养殖行为、数量和废弃物处置等内容纳入村规民约"⟩
theorem rule_bbfb52fcf1b7_7 (e : Evidence) (c : Claim) :
    review check_bbfb52fcf1b7_7 e c = .matchesText ↔ applies check_bbfb52fcf1b7_7 e c :=
  matches_iff check_bbfb52fcf1b7_7 e c
example : tests check_bbfb52fcf1b7_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第八条（节选）　鼓励自然人、法人和其他组织向颐养之家捐赠或者提供志愿服务。
鼓励事项
-/
def check_0ea7872f2569_8 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织向颐养之家捐赠或者提供志愿服务"⟩
theorem rule_0ea7872f2569_8 (e : Evidence) (c : Claim) :
    review check_0ea7872f2569_8 e c = .matchesText ↔ applies check_0ea7872f2569_8 e c :=
  matches_iff check_0ea7872f2569_8 e c
example : tests check_0ea7872f2569_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
