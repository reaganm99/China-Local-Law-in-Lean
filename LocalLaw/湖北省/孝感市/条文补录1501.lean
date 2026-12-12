import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十二条（节选）　鼓励非公共停车场向社会开放。
鼓励事项
-/
def check_43dd72750018_42 : Rule := ⟨.encourage, "", none, "非公共停车场向社会开放"⟩
theorem rule_43dd72750018_42 (e : Evidence) (c : Claim) :
    review check_43dd72750018_42 e c = .matchesText ↔ applies check_43dd72750018_42 e c :=
  matches_iff check_43dd72750018_42 e c
example : tests check_43dd72750018_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第二十八条（节选）　鼓励单位和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品。
鼓励事项
-/
def check_f8042fac423a_28 : Rule := ⟨.encourage, "", none, "单位和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品"⟩
theorem rule_f8042fac423a_28 (e : Evidence) (c : Claim) :
    review check_f8042fac423a_28 e c = .matchesText ↔ applies check_f8042fac423a_28 e c :=
  matches_iff check_f8042fac423a_28 e c
example : tests check_f8042fac423a_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第十条（节选）　鼓励电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_7637e0731276_10 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车"⟩
theorem rule_7637e0731276_10 (e : Evidence) (c : Claim) :
    review check_7637e0731276_10 e c = .matchesText ↔ applies check_7637e0731276_10 e c :=
  matches_iff check_7637e0731276_10 e c
example : tests check_7637e0731276_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十条（节选）　鼓励电动自行车所有人投保第三者责任险、驾乘人员人身意外伤害险及相关商业保险。
鼓励事项
-/
def check_7637e0731276_20 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、驾乘人员人身意外伤害险及相关商业保险"⟩
theorem rule_7637e0731276_20 (e : Evidence) (c : Claim) :
    review check_7637e0731276_20 e c = .matchesText ↔ applies check_7637e0731276_20 e c :=
  matches_iff check_7637e0731276_20 e c
example : tests check_7637e0731276_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第十一条（节选）　鼓励和支持孝感麻糖米酒传统制作技艺非物质文化遗产代表性项目的保护单位组织开展传统技艺传承培训和技能实践教学活动。
鼓励与支持事项
-/
def check_7a7881f19f3e_11 : Rule := ⟨.both, "", none, "孝感麻糖米酒传统制作技艺非物质文化遗产代表性项目的保护单位组织开展传统技艺传承培训和技能实践教学活动"⟩
theorem rule_7a7881f19f3e_11 (e : Evidence) (c : Claim) :
    review check_7a7881f19f3e_11 e c = .matchesText ↔ applies check_7a7881f19f3e_11 e c :=
  matches_iff check_7a7881f19f3e_11 e c
example : tests check_7a7881f19f3e_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第十七条（节选）　鼓励和支持孝感麻糖米酒生产经营者、行业协会制定和实施严于孝感麻糖米酒食品安全地方标准的企业标准、团体标准。
鼓励与支持事项
-/
def check_7a7881f19f3e_17 : Rule := ⟨.both, "", none, "孝感麻糖米酒生产经营者、行业协会制定和实施严于孝感麻糖米酒食品安全地方标准的企业标准、团体标准"⟩
theorem rule_7a7881f19f3e_17 (e : Evidence) (c : Claim) :
    review check_7a7881f19f3e_17 e c = .matchesText ↔ applies check_7a7881f19f3e_17 e c :=
  matches_iff check_7a7881f19f3e_17 e c
example : tests check_7a7881f19f3e_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
