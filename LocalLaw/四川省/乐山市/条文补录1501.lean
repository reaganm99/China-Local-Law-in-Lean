import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第六条（节选）　鼓励通过社会捐赠、有偿使用、生态保护补偿机制等方式筹集资金用于东风堰遗产保护工作。
鼓励事项
-/
def check_62cc8d957b21_6 : Rule := ⟨.encourage, "", none, "通过社会捐赠、有偿使用、生态保护补偿机制等方式筹集资金用于东风堰遗产保护工作"⟩
theorem rule_62cc8d957b21_6 (e : Evidence) (c : Claim) :
    review check_62cc8d957b21_6 e c = .matchesText ↔ applies check_62cc8d957b21_6 e c :=
  matches_iff check_62cc8d957b21_6 e c
example : tests check_62cc8d957b21_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第十六条（节选）　鼓励将建（构）筑物退让规划道路红线用地与人行道、绿化带进行一体化设计和维护管理。
鼓励事项
-/
def check_df4e2491fc71_16 : Rule := ⟨.encourage, "", none, "将建（构）筑物退让规划道路红线用地与人行道、绿化带进行一体化设计和维护管理"⟩
theorem rule_df4e2491fc71_16 (e : Evidence) (c : Claim) :
    review check_df4e2491fc71_16 e c = .matchesText ↔ applies check_df4e2491fc71_16 e c :=
  matches_iff check_df4e2491fc71_16 e c
example : tests check_df4e2491fc71_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十八条（节选）　鼓励沿街单位向社会公众开放内部厕所。
鼓励事项
-/
def check_2aaf9b5d74ea_18 : Rule := ⟨.encourage, "", none, "沿街单位向社会公众开放内部厕所"⟩
theorem rule_2aaf9b5d74ea_18 (e : Evidence) (c : Claim) :
    review check_2aaf9b5d74ea_18 e c = .matchesText ↔ applies check_2aaf9b5d74ea_18 e c :=
  matches_iff check_2aaf9b5d74ea_18 e c
example : tests check_2aaf9b5d74ea_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十四条（节选）　鼓励机关、企业事业单位停车泊位以多种形式对外开放。
鼓励事项
-/
def check_2aaf9b5d74ea_34 : Rule := ⟨.encourage, "", none, "机关、企业事业单位停车泊位以多种形式对外开放"⟩
theorem rule_2aaf9b5d74ea_34 (e : Evidence) (c : Claim) :
    review check_2aaf9b5d74ea_34 e c = .matchesText ↔ applies check_2aaf9b5d74ea_34 e c :=
  matches_iff check_2aaf9b5d74ea_34 e c
example : tests check_2aaf9b5d74ea_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第七条（节选）　鼓励基层群众性自治组织、社会组织、环境保护志愿者开展扬尘污染防治法律、法规和环境保护知识宣传。
鼓励事项
-/
def check_cedce146adaa_7 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、社会组织、环境保护志愿者开展扬尘污染防治法律、法规和环境保护知识宣传"⟩
theorem rule_cedce146adaa_7 (e : Evidence) (c : Claim) :
    review check_cedce146adaa_7 e c = .matchesText ↔ applies check_cedce146adaa_7 e c :=
  matches_iff check_cedce146adaa_7 e c
example : tests check_cedce146adaa_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第九条（节选）　鼓励单位和个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学、医疗救助等公益活动。
鼓励事项
-/
def check_c7e8ba34d264_9 : Rule := ⟨.encourage, "", none, "单位和个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学、医疗救助等公益活动"⟩
theorem rule_c7e8ba34d264_9 (e : Evidence) (c : Claim) :
    review check_c7e8ba34d264_9 e c = .matchesText ↔ applies check_c7e8ba34d264_9 e c :=
  matches_iff check_c7e8ba34d264_9 e c
example : tests check_c7e8ba34d264_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十九条（节选）　鼓励单位和个人以投入资金、劳动、技术、智力成果等方式参与文明行为促进工作。
鼓励事项
-/
def check_c7e8ba34d264_29 : Rule := ⟨.encourage, "", none, "单位和个人以投入资金、劳动、技术、智力成果等方式参与文明行为促进工作"⟩
theorem rule_c7e8ba34d264_29 (e : Evidence) (c : Claim) :
    review check_c7e8ba34d264_29 e c = .matchesText ↔ applies check_c7e8ba34d264_29 e c :=
  matches_iff check_c7e8ba34d264_29 e c
example : tests check_c7e8ba34d264_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十条（节选）　鼓励采取制取沼气、生产有机肥等方式对畜禽养殖废弃物进行资源化利用。
鼓励事项
-/
def check_5e7772b01814_10 : Rule := ⟨.encourage, "", none, "采取制取沼气、生产有机肥等方式对畜禽养殖废弃物进行资源化利用"⟩
theorem rule_5e7772b01814_10 (e : Evidence) (c : Claim) :
    review check_5e7772b01814_10 e c = .matchesText ↔ applies check_5e7772b01814_10 e c :=
  matches_iff check_5e7772b01814_10 e c
example : tests check_5e7772b01814_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
