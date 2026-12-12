import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十九条（节选）　支持城镇医生、教师、农业科技推广等人员定期下乡服务。
支持事项
-/
def check_a64400ca802b_39 : Rule := ⟨.support, "", none, "城镇医生、教师、农业科技推广等人员定期下乡服务"⟩
theorem rule_a64400ca802b_39 (e : Evidence) (c : Claim) :
    review check_a64400ca802b_39 e c = .matchesText ↔ applies check_a64400ca802b_39 e c :=
  matches_iff check_a64400ca802b_39 e c
example : tests check_a64400ca802b_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第十条（节选）　鼓励社会组织或者个人参与哈达铺红军长征旧址保护及红色文化的宣传教育活动。
鼓励事项
-/
def check_df932d460ccb_10 : Rule := ⟨.encourage, "", none, "社会组织或者个人参与哈达铺红军长征旧址保护及红色文化的宣传教育活动"⟩
theorem rule_df932d460ccb_10 (e : Evidence) (c : Claim) :
    review check_df932d460ccb_10 e c = .matchesText ↔ applies check_df932d460ccb_10 e c :=
  matches_iff check_df932d460ccb_10 e c
example : tests check_df932d460ccb_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十八条（节选）　支持和鼓励将哈达铺红军长征旧址红色文化与其他周边历史文化遗迹、自然景观、非物质文化遗产等资源统筹规划、有效整合、深度融合。
鼓励与支持事项
-/
def check_df932d460ccb_28 : Rule := ⟨.both, "", none, "将哈达铺红军长征旧址红色文化与其他周边历史文化遗迹、自然景观、非物质文化遗产等资源统筹规划、有效整合、深度融合"⟩
theorem rule_df932d460ccb_28 (e : Evidence) (c : Claim) :
    review check_df932d460ccb_28 e c = .matchesText ↔ applies check_df932d460ccb_28 e c :=
  matches_iff check_df932d460ccb_28 e c
example : tests check_df932d460ccb_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十六条（节选）　鼓励单位和个人利用空闲场地、厂区和边角空地等闲置场所设置临时停车场。
鼓励事项
-/
def check_0eab1c420efe_16 : Rule := ⟨.encourage, "", none, "单位和个人利用空闲场地、厂区和边角空地等闲置场所设置临时停车场"⟩
theorem rule_0eab1c420efe_16 (e : Evidence) (c : Claim) :
    review check_0eab1c420efe_16 e c = .matchesText ↔ applies check_0eab1c420efe_16 e c :=
  matches_iff check_0eab1c420efe_16 e c
example : tests check_0eab1c420efe_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第三十三条（节选）　鼓励实行市场调节价的停车场对公众适当减收、免收停车费。
鼓励事项
-/
def check_0eab1c420efe_33 : Rule := ⟨.encourage, "", none, "实行市场调节价的停车场对公众适当减收、免收停车费"⟩
theorem rule_0eab1c420efe_33 (e : Evidence) (c : Claim) :
    review check_0eab1c420efe_33 e c = .matchesText ↔ applies check_0eab1c420efe_33 e c :=
  matches_iff check_0eab1c420efe_33 e c
example : tests check_0eab1c420efe_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第十三条（节选）　鼓励利用雨水、再生水等用于南北两山绿化灌溉。
鼓励事项
-/
def check_2147d27e730c_13 : Rule := ⟨.encourage, "", none, "利用雨水、再生水等用于南北两山绿化灌溉"⟩
theorem rule_2147d27e730c_13 (e : Evidence) (c : Claim) :
    review check_2147d27e730c_13 e c = .matchesText ↔ applies check_2147d27e730c_13 e c :=
  matches_iff check_2147d27e730c_13 e c
example : tests check_2147d27e730c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
