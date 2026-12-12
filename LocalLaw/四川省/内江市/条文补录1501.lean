import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十二条（节选）　鼓励市场主体依照相关规定结合自身需要选择长期租赁、先租后让、弹性年期出让等用地方式。
鼓励事项
-/
def check_8dd29563165c_22 : Rule := ⟨.encourage, "", none, "市场主体依照相关规定结合自身需要选择长期租赁、先租后让、弹性年期出让等用地方式"⟩
theorem rule_8dd29563165c_22 (e : Evidence) (c : Claim) :
    review check_8dd29563165c_22 e c = .matchesText ↔ applies check_8dd29563165c_22 e c :=
  matches_iff check_8dd29563165c_22 e c
example : tests check_8dd29563165c_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第六条（节选）　鼓励、支持单位和个人向需要帮助的环卫工人提供便利服务。
鼓励与支持事项
-/
def check_3a2a65458642_6 : Rule := ⟨.both, "", none, "单位和个人向需要帮助的环卫工人提供便利服务"⟩
theorem rule_3a2a65458642_6 (e : Evidence) (c : Claim) :
    review check_3a2a65458642_6 e c = .matchesText ↔ applies check_3a2a65458642_6 e c :=
  matches_iff check_3a2a65458642_6 e c
example : tests check_3a2a65458642_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十九条（节选）　鼓励社会资本从事大件垃圾的回收再利用。
鼓励事项
-/
def check_3a2a65458642_19 : Rule := ⟨.encourage, "", none, "社会资本从事大件垃圾的回收再利用"⟩
theorem rule_3a2a65458642_19 (e : Evidence) (c : Claim) :
    review check_3a2a65458642_19 e c = .matchesText ↔ applies check_3a2a65458642_19 e c :=
  matches_iff check_3a2a65458642_19 e c
example : tests check_3a2a65458642_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十二条（节选）　鼓励公民注册成为志愿者。
鼓励事项
-/
def check_7f85c67e7fd1_22 : Rule := ⟨.encourage, "", none, "公民注册成为志愿者"⟩
theorem rule_7f85c67e7fd1_22 (e : Evidence) (c : Claim) :
    review check_7f85c67e7fd1_22 e c = .matchesText ↔ applies check_7f85c67e7fd1_22 e c :=
  matches_iff check_7f85c67e7fd1_22 e c
example : tests check_7f85c67e7fd1_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第九条（节选）　鼓励社会资本参与生活垃圾收集、运输、处理设施的建设和运营。
鼓励事项
-/
def check_d0bb90d4f38e_9 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾收集、运输、处理设施的建设和运营"⟩
theorem rule_d0bb90d4f38e_9 (e : Evidence) (c : Claim) :
    review check_d0bb90d4f38e_9 e c = .matchesText ↔ applies check_d0bb90d4f38e_9 e c :=
  matches_iff check_d0bb90d4f38e_9 e c
example : tests check_d0bb90d4f38e_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
