import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第十条（节选）　鼓励生产者、销售者采取以销定收、包片回收、以旧换新等方式回收利用废旧农用地膜；
鼓励事项
-/
def check_148dcd7dba67_10 : Rule := ⟨.encourage, "", none, "生产者、销售者采取以销定收、包片回收、以旧换新等方式回收利用废旧农用地膜"⟩
theorem rule_148dcd7dba67_10 (e : Evidence) (c : Claim) :
    review check_148dcd7dba67_10 e c = .matchesText ↔ applies check_148dcd7dba67_10 e c :=
  matches_iff check_148dcd7dba67_10 e c
example : tests check_148dcd7dba67_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十九条（节选）　鼓励单位、业主、物业服务企业将自用排水设施委托给公共排水设施运行维护单位进行管理。
鼓励事项
-/
def check_b81ffa0b4bf9_29 : Rule := ⟨.encourage, "", none, "单位、业主、物业服务企业将自用排水设施委托给公共排水设施运行维护单位进行管理"⟩
theorem rule_b81ffa0b4bf9_29 (e : Evidence) (c : Claim) :
    review check_b81ffa0b4bf9_29 e c = .matchesText ↔ applies check_b81ffa0b4bf9_29 e c :=
  matches_iff check_b81ffa0b4bf9_29 e c
example : tests check_b81ffa0b4bf9_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十九条（节选）　鼓励、支持自然人、法人和非法人组织依法有序参与志愿服务等活动。
鼓励与支持事项
-/
def check_aaaf00b61ab1_19 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织依法有序参与志愿服务等活动"⟩
theorem rule_aaaf00b61ab1_19 (e : Evidence) (c : Claim) :
    review check_aaaf00b61ab1_19 e c = .matchesText ↔ applies check_aaaf00b61ab1_19 e c :=
  matches_iff check_aaaf00b61ab1_19 e c
example : tests check_aaaf00b61ab1_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第十六条（节选）　鼓励、支持在沙化土地治理中选择其他先锋植物种替代沙蒿种子。
鼓励与支持事项
-/
def check_9fc27101db85_16 : Rule := ⟨.both, "", none, "在沙化土地治理中选择其他先锋植物种替代沙蒿种子"⟩
theorem rule_9fc27101db85_16 (e : Evidence) (c : Claim) :
    review check_9fc27101db85_16 e c = .matchesText ↔ applies check_9fc27101db85_16 e c :=
  matches_iff check_9fc27101db85_16 e c
example : tests check_9fc27101db85_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第二十三条（节选）　鼓励自然人、法人和非法人组织为嘎查村民委员会、居民委员会推进移风易俗捐款、捐物。
鼓励事项
-/
def check_bb92fda25d60_23 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织为嘎查村民委员会、居民委员会推进移风易俗捐款、捐物"⟩
theorem rule_bb92fda25d60_23 (e : Evidence) (c : Claim) :
    review check_bb92fda25d60_23 e c = .matchesText ↔ applies check_bb92fda25d60_23 e c :=
  matches_iff check_bb92fda25d60_23 e c
example : tests check_bb92fda25d60_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十四条（节选）　鼓励和支持高等学校、科研机构、企业、行业协会、养殖者开展肉牛品种性能测定、选种选育、品种改良及繁育技术研究。
鼓励与支持事项
-/
def check_0c2dd2b2e6f6_14 : Rule := ⟨.both, "", none, "高等学校、科研机构、企业、行业协会、养殖者开展肉牛品种性能测定、选种选育、品种改良及繁育技术研究"⟩
theorem rule_0c2dd2b2e6f6_14 (e : Evidence) (c : Claim) :
    review check_0c2dd2b2e6f6_14 e c = .matchesText ↔ applies check_0c2dd2b2e6f6_14 e c :=
  matches_iff check_0c2dd2b2e6f6_14 e c
example : tests check_0c2dd2b2e6f6_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第十一条（节选）　鼓励、支持公民、法人和其他组织通过捐赠、捐助等方式参与蒙医正骨保护。
鼓励与支持事项
-/
def check_79a6c54cd685_11 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过捐赠、捐助等方式参与蒙医正骨保护"⟩
theorem rule_79a6c54cd685_11 (e : Evidence) (c : Claim) :
    review check_79a6c54cd685_11 e c = .matchesText ↔ applies check_79a6c54cd685_11 e c :=
  matches_iff check_79a6c54cd685_11 e c
example : tests check_79a6c54cd685_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第十二条（节选）　鼓励、支持蒙医正骨医疗机构、科研院所、中高等院校、企业开展生产教学科研合作。
鼓励与支持事项
-/
def check_79a6c54cd685_12 : Rule := ⟨.both, "", none, "蒙医正骨医疗机构、科研院所、中高等院校、企业开展生产教学科研合作"⟩
theorem rule_79a6c54cd685_12 (e : Evidence) (c : Claim) :
    review check_79a6c54cd685_12 e c = .matchesText ↔ applies check_79a6c54cd685_12 e c :=
  matches_iff check_79a6c54cd685_12 e c
example : tests check_79a6c54cd685_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第八条（节选）　鼓励和支持蒙古族音乐类非物质文化遗产项目传承、传播和利用。
鼓励与支持事项
-/
def check_66e3dd7090ab_8 : Rule := ⟨.both, "", none, "蒙古族音乐类非物质文化遗产项目传承、传播和利用"⟩
theorem rule_66e3dd7090ab_8 (e : Evidence) (c : Claim) :
    review check_66e3dd7090ab_8 e c = .matchesText ↔ applies check_66e3dd7090ab_8 e c :=
  matches_iff check_66e3dd7090ab_8 e c
example : tests check_66e3dd7090ab_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第六条（节选）　鼓励将饮用水水源保护纳入村（居）规民约。
鼓励事项
-/
def check_93acefba464f_6 : Rule := ⟨.encourage, "", none, "将饮用水水源保护纳入村（居）规民约"⟩
theorem rule_93acefba464f_6 (e : Evidence) (c : Claim) :
    review check_93acefba464f_6 e c = .matchesText ↔ applies check_93acefba464f_6 e c :=
  matches_iff check_93acefba464f_6 e c
example : tests check_93acefba464f_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
