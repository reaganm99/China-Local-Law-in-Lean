import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第七条（节选）　鼓励开展维护停车秩序的志愿者活动。
鼓励事项
-/
def check_5ddcb8b48d9d_7 : Rule := ⟨.encourage, "", none, "开展维护停车秩序的志愿者活动"⟩
theorem rule_5ddcb8b48d9d_7 (e : Evidence) (c : Claim) :
    review check_5ddcb8b48d9d_7 e c = .matchesText ↔ applies check_5ddcb8b48d9d_7 e c :=
  matches_iff check_5ddcb8b48d9d_7 e c
example : tests check_5ddcb8b48d9d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十九条（节选）　鼓励社会资本投资建设、改造、经营公共停车场。
鼓励事项
-/
def check_5ddcb8b48d9d_19 : Rule := ⟨.encourage, "", none, "社会资本投资建设、改造、经营公共停车场"⟩
theorem rule_5ddcb8b48d9d_19 (e : Evidence) (c : Claim) :
    review check_5ddcb8b48d9d_19 e c = .matchesText ↔ applies check_5ddcb8b48d9d_19 e c :=
  matches_iff check_5ddcb8b48d9d_19 e c
example : tests check_5ddcb8b48d9d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第三十八条（节选）　鼓励志愿服务组织和志愿者参与生活垃圾管理工作的宣传、示范和监督。
鼓励事项
-/
def check_9309fe406a6e_38 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者参与生活垃圾管理工作的宣传、示范和监督"⟩
theorem rule_9309fe406a6e_38 (e : Evidence) (c : Claim) :
    review check_9309fe406a6e_38 e c = .matchesText ↔ applies check_9309fe406a6e_38 e c :=
  matches_iff check_9309fe406a6e_38 e c
example : tests check_9309fe406a6e_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第十二条（节选）　鼓励电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_0e10219e9434_12 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车"⟩
theorem rule_0e10219e9434_12 (e : Evidence) (c : Claim) :
    review check_0e10219e9434_12 e c = .matchesText ↔ applies check_0e10219e9434_12 e c :=
  matches_iff check_0e10219e9434_12 e c
example : tests check_0e10219e9434_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第二十六条（节选）　鼓励电动自行车所有人投保第三者责任险、人身意外伤害险等相关保险。
鼓励事项
-/
def check_0e10219e9434_26 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、人身意外伤害险等相关保险"⟩
theorem rule_0e10219e9434_26 (e : Evidence) (c : Claim) :
    review check_0e10219e9434_26 e c = .matchesText ↔ applies check_0e10219e9434_26 e c :=
  matches_iff check_0e10219e9434_26 e c
example : tests check_0e10219e9434_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十二条（节选）　鼓励、支持畜禽养殖场、养殖专业户和散养户通过沼气生产、沼气发电等方式对畜禽养殖废弃物进行能源化利用。
鼓励与支持事项
-/
def check_52fbd9d273eb_22 : Rule := ⟨.both, "", none, "畜禽养殖场、养殖专业户和散养户通过沼气生产、沼气发电等方式对畜禽养殖废弃物进行能源化利用"⟩
theorem rule_52fbd9d273eb_22 (e : Evidence) (c : Claim) :
    review check_52fbd9d273eb_22 e c = .matchesText ↔ applies check_52fbd9d273eb_22 e c :=
  matches_iff check_52fbd9d273eb_22 e c
example : tests check_52fbd9d273eb_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
