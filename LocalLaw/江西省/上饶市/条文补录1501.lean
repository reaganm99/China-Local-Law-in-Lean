import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第五条（节选）　鼓励社会力量以捐赠等方式参与公共体育设施建设和维修。
鼓励事项
-/
def check_1d4c3836d242_5 : Rule := ⟨.encourage, "", none, "社会力量以捐赠等方式参与公共体育设施建设和维修"⟩
theorem rule_1d4c3836d242_5 (e : Evidence) (c : Claim) :
    review check_1d4c3836d242_5 e c = .matchesText ↔ applies check_1d4c3836d242_5 e c :=
  matches_iff check_1d4c3836d242_5 e c
example : tests check_1d4c3836d242_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第十五条（节选）　鼓励公共体育设施管理单位为公共体育设施的开放办理公众责任险等有关责任保险。
鼓励事项
-/
def check_1d4c3836d242_15 : Rule := ⟨.encourage, "", none, "公共体育设施管理单位为公共体育设施的开放办理公众责任险等有关责任保险"⟩
theorem rule_1d4c3836d242_15 (e : Evidence) (c : Claim) :
    review check_1d4c3836d242_15 e c = .matchesText ↔ applies check_1d4c3836d242_15 e c :=
  matches_iff check_1d4c3836d242_15 e c
example : tests check_1d4c3836d242_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第六条（节选）　鼓励单位和个人以捐赠、出资以及提供实物、技术和服务等方式参与历史建筑的保护。
鼓励事项
-/
def check_1df13cb0f7ea_6 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、出资以及提供实物、技术和服务等方式参与历史建筑的保护"⟩
theorem rule_1df13cb0f7ea_6 (e : Evidence) (c : Claim) :
    review check_1df13cb0f7ea_6 e c = .matchesText ↔ applies check_1df13cb0f7ea_6 e c :=
  matches_iff check_1df13cb0f7ea_6 e c
example : tests check_1df13cb0f7ea_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第二十条（节选）　鼓励青少年宫、工人文化宫、老年人活动中心、村（社区）活动中心开展弋阳腔演出、交流活动。
鼓励事项
-/
def check_40f0c8934f18_20 : Rule := ⟨.encourage, "", none, "青少年宫、工人文化宫、老年人活动中心、村（社区）活动中心开展弋阳腔演出、交流活动"⟩
theorem rule_40f0c8934f18_20 (e : Evidence) (c : Claim) :
    review check_40f0c8934f18_20 e c = .matchesText ↔ applies check_40f0c8934f18_20 e c :=
  matches_iff check_40f0c8934f18_20 e c
example : tests check_40f0c8934f18_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第二十一条（节选）　鼓励公民、法人和其他组织通过微电影、短视频和网络直播等方式宣传推广弋阳腔。
鼓励事项
-/
def check_40f0c8934f18_21 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过微电影、短视频和网络直播等方式宣传推广弋阳腔"⟩
theorem rule_40f0c8934f18_21 (e : Evidence) (c : Claim) :
    review check_40f0c8934f18_21 e c = .matchesText ↔ applies check_40f0c8934f18_21 e c :=
  matches_iff check_40f0c8934f18_21 e c
example : tests check_40f0c8934f18_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第十三条（节选）　鼓励和支持社会资本采取自主投资、与政府合作、公益参与等模式参与矿区生态修复与利用。
鼓励与支持事项
-/
def check_b3860ac16f17_13 : Rule := ⟨.both, "", none, "社会资本采取自主投资、与政府合作、公益参与等模式参与矿区生态修复与利用"⟩
theorem rule_b3860ac16f17_13 (e : Evidence) (c : Claim) :
    review check_b3860ac16f17_13 e c = .matchesText ↔ applies check_b3860ac16f17_13 e c :=
  matches_iff check_b3860ac16f17_13 e c
example : tests check_b3860ac16f17_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第三十一条（节选）　鼓励和支持社会资本参与公共停车设施建设。
鼓励与支持事项
-/
def check_5d7f81370d13_31 : Rule := ⟨.both, "", none, "社会资本参与公共停车设施建设"⟩
theorem rule_5d7f81370d13_31 (e : Evidence) (c : Claim) :
    review check_5d7f81370d13_31 e c = .matchesText ↔ applies check_5d7f81370d13_31 e c :=
  matches_iff check_5d7f81370d13_31 e c
example : tests check_5d7f81370d13_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第四十一条（节选）　鼓励电动自行车、残疾人机动轮椅车所有人、使用人投保人身意外伤害险和第三者责任险等保险。
鼓励事项
-/
def check_5d7f81370d13_41 : Rule := ⟨.encourage, "", none, "电动自行车、残疾人机动轮椅车所有人、使用人投保人身意外伤害险和第三者责任险等保险"⟩
theorem rule_5d7f81370d13_41 (e : Evidence) (c : Claim) :
    review check_5d7f81370d13_41 e c = .matchesText ↔ applies check_5d7f81370d13_41 e c :=
  matches_iff check_5d7f81370d13_41 e c
example : tests check_5d7f81370d13_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
