import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第七条（节选）　鼓励企业、学校、科研机构及相关行业协会商会等参与冰雪产业发展的相关活动。
鼓励事项
-/
def check_da4e42fac18c_7 : Rule := ⟨.encourage, "", none, "企业、学校、科研机构及相关行业协会商会等参与冰雪产业发展的相关活动"⟩
theorem rule_da4e42fac18c_7 (e : Evidence) (c : Claim) :
    review check_da4e42fac18c_7 e c = .matchesText ↔ applies check_da4e42fac18c_7 e c :=
  matches_iff check_da4e42fac18c_7 e c
example : tests check_da4e42fac18c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第七条（节选）　鼓励支持公民、法人和其他组织等各类主体参与城乡社区治理。
鼓励与支持事项
-/
def check_81363e7a7b78_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织等各类主体参与城乡社区治理"⟩
theorem rule_81363e7a7b78_7 (e : Evidence) (c : Claim) :
    review check_81363e7a7b78_7 e c = .matchesText ↔ applies check_81363e7a7b78_7 e c :=
  matches_iff check_81363e7a7b78_7 e c
example : tests check_81363e7a7b78_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十九条（节选）　鼓励支持各类组织和个人为居（村）民提供公益服务。
鼓励与支持事项
-/
def check_81363e7a7b78_29 : Rule := ⟨.both, "", none, "各类组织和个人为居（村）民提供公益服务"⟩
theorem rule_81363e7a7b78_29 (e : Evidence) (c : Claim) :
    review check_81363e7a7b78_29 e c = .matchesText ↔ applies check_81363e7a7b78_29 e c :=
  matches_iff check_81363e7a7b78_29 e c
example : tests check_81363e7a7b78_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十二条（节选）　鼓励物业服务人以及其他企业发展居家和社区养老服务。
鼓励事项
-/
def check_81363e7a7b78_32 : Rule := ⟨.encourage, "", none, "物业服务人以及其他企业发展居家和社区养老服务"⟩
theorem rule_81363e7a7b78_32 (e : Evidence) (c : Claim) :
    review check_81363e7a7b78_32 e c = .matchesText ↔ applies check_81363e7a7b78_32 e c :=
  matches_iff check_81363e7a7b78_32 e c
example : tests check_81363e7a7b78_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十七条（节选）　鼓励支持社会组织和个人通过慈善捐赠等方式投向城乡社区治理领域。
鼓励与支持事项
-/
def check_81363e7a7b78_37 : Rule := ⟨.both, "", none, "社会组织和个人通过慈善捐赠等方式投向城乡社区治理领域"⟩
theorem rule_81363e7a7b78_37 (e : Evidence) (c : Claim) :
    review check_81363e7a7b78_37 e c = .matchesText ↔ applies check_81363e7a7b78_37 e c :=
  matches_iff check_81363e7a7b78_37 e c
example : tests check_81363e7a7b78_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十八条（节选）　鼓励建筑外立面使用安全、环保、节能的新技术、新材料、新工艺。
鼓励事项
-/
def check_6e7b49deac7d_18 : Rule := ⟨.encourage, "", none, "建筑外立面使用安全、环保、节能的新技术、新材料、新工艺"⟩
theorem rule_6e7b49deac7d_18 (e : Evidence) (c : Claim) :
    review check_6e7b49deac7d_18 e c = .matchesText ↔ applies check_6e7b49deac7d_18 e c :=
  matches_iff check_6e7b49deac7d_18 e c
example : tests check_6e7b49deac7d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十七条（节选）　鼓励在行道树下建设具有雨水收集功能的植物种植池。
鼓励事项
-/
def check_d5bbabc1c327_17 : Rule := ⟨.encourage, "", none, "在行道树下建设具有雨水收集功能的植物种植池"⟩
theorem rule_d5bbabc1c327_17 (e : Evidence) (c : Claim) :
    review check_d5bbabc1c327_17 e c = .matchesText ↔ applies check_d5bbabc1c327_17 e c :=
  matches_iff check_d5bbabc1c327_17 e c
example : tests check_d5bbabc1c327_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十条（节选）　鼓励和支持公民参加志愿服务活动、依法成立志愿服务队伍。
鼓励与支持事项
-/
def check_4bd7faafca9d_20 : Rule := ⟨.both, "", none, "公民参加志愿服务活动、依法成立志愿服务队伍"⟩
theorem rule_4bd7faafca9d_20 (e : Evidence) (c : Claim) :
    review check_4bd7faafca9d_20 e c = .matchesText ↔ applies check_4bd7faafca9d_20 e c :=
  matches_iff check_4bd7faafca9d_20 e c
example : tests check_4bd7faafca9d_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十条（节选）　鼓励公民依法开展文明行为宣传和不文明行为劝导等活动。
鼓励事项
-/
def check_4bd7faafca9d_30 : Rule := ⟨.encourage, "", none, "公民依法开展文明行为宣传和不文明行为劝导等活动"⟩
theorem rule_4bd7faafca9d_30 (e : Evidence) (c : Claim) :
    review check_4bd7faafca9d_30 e c = .matchesText ↔ applies check_4bd7faafca9d_30 e c :=
  matches_iff check_4bd7faafca9d_30 e c
example : tests check_4bd7faafca9d_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二十八条（节选）　支持柞蚕行业协会、加工企业制定和申报行业标准、企业标准。
支持事项
-/
def check_70e8aa592c56_28 : Rule := ⟨.support, "", none, "柞蚕行业协会、加工企业制定和申报行业标准、企业标准"⟩
theorem rule_70e8aa592c56_28 (e : Evidence) (c : Claim) :
    review check_70e8aa592c56_28 e c = .matchesText ↔ applies check_70e8aa592c56_28 e c :=
  matches_iff check_70e8aa592c56_28 e c
example : tests check_70e8aa592c56_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第二十六条（节选）　鼓励和支持东丰梅花鹿历史文化遗址、遗产的保护传承和活化利用。
鼓励与支持事项
-/
def check_4376fc22870e_26 : Rule := ⟨.both, "", none, "东丰梅花鹿历史文化遗址、遗产的保护传承和活化利用"⟩
theorem rule_4376fc22870e_26 (e : Evidence) (c : Claim) :
    review check_4376fc22870e_26 e c = .matchesText ↔ applies check_4376fc22870e_26 e c :=
  matches_iff check_4376fc22870e_26 e c
example : tests check_4376fc22870e_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第二十七条（节选）　鼓励申请加入国家、省非物质文化遗产名录。
鼓励事项
-/
def check_4376fc22870e_27 : Rule := ⟨.encourage, "", none, "申请加入国家、省非物质文化遗产名录"⟩
theorem rule_4376fc22870e_27 (e : Evidence) (c : Claim) :
    review check_4376fc22870e_27 e c = .matchesText ↔ applies check_4376fc22870e_27 e c :=
  matches_iff check_4376fc22870e_27 e c
example : tests check_4376fc22870e_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
