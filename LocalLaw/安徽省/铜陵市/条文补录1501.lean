import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第十三条（节选）　支持符合条件的既有住宅加装电梯。
支持事项
-/
def check_4863eca0bb04_13 : Rule := ⟨.support, "", some "符合条件的", "既有住宅加装电梯"⟩
theorem rule_4863eca0bb04_13 (e : Evidence) (c : Claim) :
    review check_4863eca0bb04_13 e c = .matchesText ↔ applies check_4863eca0bb04_13 e c :=
  matches_iff check_4863eca0bb04_13 e c
example : tests check_4863eca0bb04_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十七条（节选）　鼓励采用适当方式发展垂直绿化、屋顶绿化等多种形式的立体绿化。
鼓励事项
-/
def check_118ab32d3244_17 : Rule := ⟨.encourage, "", none, "采用适当方式发展垂直绿化、屋顶绿化等多种形式的立体绿化"⟩
theorem rule_118ab32d3244_17 (e : Evidence) (c : Claim) :
    review check_118ab32d3244_17 e c = .matchesText ↔ applies check_118ab32d3244_17 e c :=
  matches_iff check_118ab32d3244_17 e c
example : tests check_118ab32d3244_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十七条（节选）　鼓励单位和个人以捐赠财产和提供服务等方式开展慈善活动。
鼓励事项
-/
def check_96e99a09e514_17 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠财产和提供服务等方式开展慈善活动"⟩
theorem rule_96e99a09e514_17 (e : Evidence) (c : Claim) :
    review check_96e99a09e514_17 e c = .matchesText ↔ applies check_96e99a09e514_17 e c :=
  matches_iff check_96e99a09e514_17 e c
example : tests check_96e99a09e514_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十八条（节选）　鼓励公民参加志愿服务组织和志愿服务活动。
鼓励事项
-/
def check_96e99a09e514_18 : Rule := ⟨.encourage, "", none, "公民参加志愿服务组织和志愿服务活动"⟩
theorem rule_96e99a09e514_18 (e : Evidence) (c : Claim) :
    review check_96e99a09e514_18 e c = .matchesText ↔ applies check_96e99a09e514_18 e c :=
  matches_iff check_96e99a09e514_18 e c
example : tests check_96e99a09e514_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十一条（节选）　鼓励企业、社会组织对其职工、会员的文明行为予以表彰奖励。
鼓励事项
-/
def check_96e99a09e514_21 : Rule := ⟨.encourage, "", none, "企业、社会组织对其职工、会员的文明行为予以表彰奖励"⟩
theorem rule_96e99a09e514_21 (e : Evidence) (c : Claim) :
    review check_96e99a09e514_21 e c = .matchesText ↔ applies check_96e99a09e514_21 e c :=
  matches_iff check_96e99a09e514_21 e c
example : tests check_96e99a09e514_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十五条（节选）　鼓励用人单位在同等条件下优先录用获得表彰的道德模范、身边好人、优秀志愿者等先进人物。
鼓励事项
-/
def check_96e99a09e514_25 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先录用获得表彰的道德模范、身边好人、优秀志愿者等先进人物"⟩
theorem rule_96e99a09e514_25 (e : Evidence) (c : Claim) :
    review check_96e99a09e514_25 e c = .matchesText ↔ applies check_96e99a09e514_25 e c :=
  matches_iff check_96e99a09e514_25 e c
example : tests check_96e99a09e514_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十六条（节选）　鼓励国家机关、人民团体、企事业单位、基层群众性自治组织以及其他组织将文明行为规范纳入本单位入职培训、岗位培训内容。
鼓励事项
-/
def check_96e99a09e514_26 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企事业单位、基层群众性自治组织以及其他组织将文明行为规范纳入本单位入职培训、岗位培训内容"⟩
theorem rule_96e99a09e514_26 (e : Evidence) (c : Claim) :
    review check_96e99a09e514_26 e c = .matchesText ↔ applies check_96e99a09e514_26 e c :=
  matches_iff check_96e99a09e514_26 e c
example : tests check_96e99a09e514_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第六条（节选）　鼓励涉及管线迁移改造的公用企事业单位按照不超过成本价的标准收取相关费用。
鼓励事项
-/
def check_39a349172ede_6 : Rule := ⟨.encourage, "", none, "涉及管线迁移改造的公用企事业单位按照不超过成本价的标准收取相关费用"⟩
theorem rule_39a349172ede_6 (e : Evidence) (c : Claim) :
    review check_39a349172ede_6 e c = .matchesText ↔ applies check_39a349172ede_6 e c :=
  matches_iff check_39a349172ede_6 e c
example : tests check_39a349172ede_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十八条（节选）　鼓励加装电梯的业主安装电梯智能阻车系统。
鼓励事项
-/
def check_39a349172ede_18 : Rule := ⟨.encourage, "", none, "加装电梯的业主安装电梯智能阻车系统"⟩
theorem rule_39a349172ede_18 (e : Evidence) (c : Claim) :
    review check_39a349172ede_18 e c = .matchesText ↔ applies check_39a349172ede_18 e c :=
  matches_iff check_39a349172ede_18 e c
example : tests check_39a349172ede_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十三条（节选）　鼓励仓储物流、港口码头、出租汽车经营企业优先选用新能源动力的机动车和非道路移动机械。
鼓励事项
-/
def check_d9ed3b481b33_13 : Rule := ⟨.encourage, "", none, "仓储物流、港口码头、出租汽车经营企业优先选用新能源动力的机动车和非道路移动机械"⟩
theorem rule_d9ed3b481b33_13 (e : Evidence) (c : Claim) :
    review check_d9ed3b481b33_13 e c = .matchesText ↔ applies check_d9ed3b481b33_13 e c :=
  matches_iff check_d9ed3b481b33_13 e c
example : tests check_d9ed3b481b33_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十七条（节选）　鼓励企业、社会团体节约使用和重复利用办公用品。
鼓励事项
-/
def check_31ab88d00845_17 : Rule := ⟨.encourage, "", none, "企业、社会团体节约使用和重复利用办公用品"⟩
theorem rule_31ab88d00845_17 (e : Evidence) (c : Claim) :
    review check_31ab88d00845_17 e c = .matchesText ↔ applies check_31ab88d00845_17 e c :=
  matches_iff check_31ab88d00845_17 e c
example : tests check_31ab88d00845_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十一条（节选）　鼓励生活垃圾处置服务单位采用高于国家标准或者行业标准的先进处理技术。
鼓励事项
-/
def check_31ab88d00845_31 : Rule := ⟨.encourage, "", none, "生活垃圾处置服务单位采用高于国家标准或者行业标准的先进处理技术"⟩
theorem rule_31ab88d00845_31 (e : Evidence) (c : Claim) :
    review check_31ab88d00845_31 e c = .matchesText ↔ applies check_31ab88d00845_31 e c :=
  matches_iff check_31ab88d00845_31 e c
example : tests check_31ab88d00845_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产保护工作。
鼓励与支持事项
-/
def check_474061609a1e_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与非物质文化遗产保护工作"⟩
theorem rule_474061609a1e_6 (e : Evidence) (c : Claim) :
    review check_474061609a1e_6 e c = .matchesText ↔ applies check_474061609a1e_6 e c :=
  matches_iff check_474061609a1e_6 e c
example : tests check_474061609a1e_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十四条（节选）　鼓励保护单位、代表性传承人设置向社会公众开放的专门展示、体验场所。
鼓励事项
-/
def check_474061609a1e_14 : Rule := ⟨.encourage, "", none, "保护单位、代表性传承人设置向社会公众开放的专门展示、体验场所"⟩
theorem rule_474061609a1e_14 (e : Evidence) (c : Claim) :
    review check_474061609a1e_14 e c = .matchesText ↔ applies check_474061609a1e_14 e c :=
  matches_iff check_474061609a1e_14 e c
example : tests check_474061609a1e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
