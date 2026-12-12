import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第二十二条（节选）　鼓励单位和居民小区向社会开放停车场所。
鼓励事项
-/
def check_44fc5c5e9d0f_22 : Rule := ⟨.encourage, "", none, "单位和居民小区向社会开放停车场所"⟩
theorem rule_44fc5c5e9d0f_22 (e : Evidence) (c : Claim) :
    review check_44fc5c5e9d0f_22 e c = .matchesText ↔ applies check_44fc5c5e9d0f_22 e c :=
  matches_iff check_44fc5c5e9d0f_22 e c
example : tests check_44fc5c5e9d0f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十九条（节选）　鼓励物流基地、物流集散中心和商品批发市场使用新能源和清洁能源物流配送车辆。
鼓励事项
-/
def check_2f28138581ab_19 : Rule := ⟨.encourage, "", none, "物流基地、物流集散中心和商品批发市场使用新能源和清洁能源物流配送车辆"⟩
theorem rule_2f28138581ab_19 (e : Evidence) (c : Claim) :
    review check_2f28138581ab_19 e c = .matchesText ↔ applies check_2f28138581ab_19 e c :=
  matches_iff check_2f28138581ab_19 e c
example : tests check_2f28138581ab_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十七条（节选）　鼓励国家机关、企业事业单位、社会团体、其他组织和个人为志愿服务等公益活动提供场所和其他便利条件。
鼓励事项
-/
def check_75944c281c74_37 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体、其他组织和个人为志愿服务等公益活动提供场所和其他便利条件"⟩
theorem rule_75944c281c74_37 (e : Evidence) (c : Claim) :
    review check_75944c281c74_37 e c = .matchesText ↔ applies check_75944c281c74_37 e c :=
  matches_iff check_75944c281c74_37 e c
example : tests check_75944c281c74_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十八条（节选）　鼓励用人单位在招聘录用、职位晋升、待遇激励等方面将文明行为记录作为重要参考。
鼓励事项
-/
def check_75944c281c74_38 : Rule := ⟨.encourage, "", none, "用人单位在招聘录用、职位晋升、待遇激励等方面将文明行为记录作为重要参考"⟩
theorem rule_75944c281c74_38 (e : Evidence) (c : Claim) :
    review check_75944c281c74_38 e c = .matchesText ↔ applies check_75944c281c74_38 e c :=
  matches_iff check_75944c281c74_38 e c
example : tests check_75944c281c74_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第十六条（节选）　鼓励具有工程、评估、法律、会计等专业知识的业主参选业主委员会委员。
鼓励事项
-/
def check_aaa98b92eee5_16 : Rule := ⟨.encourage, "", none, "具有工程、评估、法律、会计等专业知识的业主参选业主委员会委员"⟩
theorem rule_aaa98b92eee5_16 (e : Evidence) (c : Claim) :
    review check_aaa98b92eee5_16 e c = .matchesText ↔ applies check_aaa98b92eee5_16 e c :=
  matches_iff check_aaa98b92eee5_16 e c
example : tests check_aaa98b92eee5_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十八条（节选）　鼓励机关、企事业单位等将闲置资产提供给社区使用。
鼓励事项
-/
def check_62f0ed91e0b8_18 : Rule := ⟨.encourage, "", none, "机关、企事业单位等将闲置资产提供给社区使用"⟩
theorem rule_62f0ed91e0b8_18 (e : Evidence) (c : Claim) :
    review check_62f0ed91e0b8_18 e c = .matchesText ↔ applies check_62f0ed91e0b8_18 e c :=
  matches_iff check_62f0ed91e0b8_18 e c
example : tests check_62f0ed91e0b8_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十八条（节选）　鼓励和支持绵竹年画企业和个人参加国内外工艺美术、文化艺术博览会等经济文化交流活动。
鼓励与支持事项
-/
def check_2ce8be850ce8_18 : Rule := ⟨.both, "", none, "绵竹年画企业和个人参加国内外工艺美术、文化艺术博览会等经济文化交流活动"⟩
theorem rule_2ce8be850ce8_18 (e : Evidence) (c : Claim) :
    review check_2ce8be850ce8_18 e c = .matchesText ↔ applies check_2ce8be850ce8_18 e c :=
  matches_iff check_2ce8be850ce8_18 e c
example : tests check_2ce8be850ce8_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
