import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十二条（节选）　鼓励对产业转移企业由转出地承接地联合给予贷款授信。
鼓励事项
-/
def check_0d0b2a2cfba9_22 : Rule := ⟨.encourage, "", none, "对产业转移企业由转出地承接地联合给予贷款授信"⟩
theorem rule_0d0b2a2cfba9_22 (e : Evidence) (c : Claim) :
    review check_0d0b2a2cfba9_22 e c = .matchesText ↔ applies check_0d0b2a2cfba9_22 e c :=
  matches_iff check_0d0b2a2cfba9_22 e c
example : tests check_0d0b2a2cfba9_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十七条（节选）　鼓励高等院校、职业学校（含技工学校）、科研机构与创新创业主体开展知识产权作价入股、收益分成等合作。
鼓励事项
-/
def check_ca920355f6b8_17 : Rule := ⟨.encourage, "", none, "高等院校、职业学校（含技工学校）、科研机构与创新创业主体开展知识产权作价入股、收益分成等合作"⟩
theorem rule_ca920355f6b8_17 (e : Evidence) (c : Claim) :
    review check_ca920355f6b8_17 e c = .matchesText ↔ applies check_ca920355f6b8_17 e c :=
  matches_iff check_ca920355f6b8_17 e c
example : tests check_ca920355f6b8_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第二十六条（节选）　鼓励机关企业事业单位等主体加大对创新产品的购买力度。
鼓励事项
-/
def check_ca920355f6b8_26 : Rule := ⟨.encourage, "", none, "机关企业事业单位等主体加大对创新产品的购买力度"⟩
theorem rule_ca920355f6b8_26 (e : Evidence) (c : Claim) :
    review check_ca920355f6b8_26 e c = .matchesText ↔ applies check_ca920355f6b8_26 e c :=
  matches_iff check_ca920355f6b8_26 e c
example : tests check_ca920355f6b8_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第九条（节选）　鼓励广播、电视、报刊、网络等大众传播媒体安排市容和环境卫生方面的公益性宣传内容。
鼓励事项
-/
def check_e4f9fb83b21e_9 : Rule := ⟨.encourage, "", none, "广播、电视、报刊、网络等大众传播媒体安排市容和环境卫生方面的公益性宣传内容"⟩
theorem rule_e4f9fb83b21e_9 (e : Evidence) (c : Claim) :
    review check_e4f9fb83b21e_9 e c = .matchesText ↔ applies check_e4f9fb83b21e_9 e c :=
  matches_iff check_e4f9fb83b21e_9 e c
example : tests check_e4f9fb83b21e_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十一条（节选）　鼓励和支持个人、社会公益组织参加市容和环境卫生志愿服务、公益活动。
鼓励与支持事项
-/
def check_e4f9fb83b21e_11 : Rule := ⟨.both, "", none, "个人、社会公益组织参加市容和环境卫生志愿服务、公益活动"⟩
theorem rule_e4f9fb83b21e_11 (e : Evidence) (c : Claim) :
    review check_e4f9fb83b21e_11 e c = .matchesText ↔ applies check_e4f9fb83b21e_11 e c :=
  matches_iff check_e4f9fb83b21e_11 e c
example : tests check_e4f9fb83b21e_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十六条（节选）　鼓励企事业单位、居民小区及个人利用自有土地、地上地下空间建设停车场。
鼓励事项
-/
def check_e4f9fb83b21e_26 : Rule := ⟨.encourage, "", none, "企事业单位、居民小区及个人利用自有土地、地上地下空间建设停车场"⟩
theorem rule_e4f9fb83b21e_26 (e : Evidence) (c : Claim) :
    review check_e4f9fb83b21e_26 e c = .matchesText ↔ applies check_e4f9fb83b21e_26 e c :=
  matches_iff check_e4f9fb83b21e_26 e c
example : tests check_e4f9fb83b21e_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第六条（节选）　鼓励和支持符合条件的客家菜传统制作技艺、民俗申报各级非物质文化遗产代表性项目。
鼓励与支持事项
-/
def check_825d5d748cb5_6 : Rule := ⟨.both, "", some "符合条件的", "客家菜传统制作技艺、民俗申报各级非物质文化遗产代表性项目"⟩
theorem rule_825d5d748cb5_6 (e : Evidence) (c : Claim) :
    review check_825d5d748cb5_6 e c = .matchesText ↔ applies check_825d5d748cb5_6 e c :=
  matches_iff check_825d5d748cb5_6 e c
example : tests check_825d5d748cb5_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第二十条（节选）　鼓励单位和个人充分利用网络直播、短视频等大众传播方式以及博览会、展销会、商超等平台宣传推广客家菜。
鼓励事项
-/
def check_825d5d748cb5_20 : Rule := ⟨.encourage, "", none, "单位和个人充分利用网络直播、短视频等大众传播方式以及博览会、展销会、商超等平台宣传推广客家菜"⟩
theorem rule_825d5d748cb5_20 (e : Evidence) (c : Claim) :
    review check_825d5d748cb5_20 e c = .matchesText ↔ applies check_825d5d748cb5_20 e c :=
  matches_iff check_825d5d748cb5_20 e c
example : tests check_825d5d748cb5_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十三条（节选）　鼓励吸引社会资本参与海绵城市建设运营。
鼓励事项
-/
def check_28e0f18d3994_23 : Rule := ⟨.encourage, "", none, "吸引社会资本参与海绵城市建设运营"⟩
theorem rule_28e0f18d3994_23 (e : Evidence) (c : Claim) :
    review check_28e0f18d3994_23 e c = .matchesText ↔ applies check_28e0f18d3994_23 e c :=
  matches_iff check_28e0f18d3994_23 e c
example : tests check_28e0f18d3994_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十四条（节选）　鼓励社会各界开展与红色资源有关的理论研究、学术交流以及文化创意产品的研究开发。
鼓励事项
-/
def check_dc5c40e35aa3_34 : Rule := ⟨.encourage, "", none, "社会各界开展与红色资源有关的理论研究、学术交流以及文化创意产品的研究开发"⟩
theorem rule_dc5c40e35aa3_34 (e : Evidence) (c : Claim) :
    review check_dc5c40e35aa3_34 e c = .matchesText ↔ applies check_dc5c40e35aa3_34 e c :=
  matches_iff check_dc5c40e35aa3_34 e c
example : tests check_dc5c40e35aa3_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第八条（节选）　鼓励保险机构开发青少年足球人身意外伤害保险、足球场地设施财产保险等多样化保险产品。
鼓励事项
-/
def check_3a98f472df22_8 : Rule := ⟨.encourage, "", none, "保险机构开发青少年足球人身意外伤害保险、足球场地设施财产保险等多样化保险产品"⟩
theorem rule_3a98f472df22_8 (e : Evidence) (c : Claim) :
    review check_3a98f472df22_8 e c = .matchesText ↔ applies check_3a98f472df22_8 e c :=
  matches_iff check_3a98f472df22_8 e c
example : tests check_3a98f472df22_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十四条（节选）　支持高等院校体育学院（足球学院）的足球专业学生到中小学校顶岗实习。
支持事项
-/
def check_3a98f472df22_24 : Rule := ⟨.support, "", none, "高等院校体育学院（足球学院）的足球专业学生到中小学校顶岗实习"⟩
theorem rule_3a98f472df22_24 (e : Evidence) (c : Claim) :
    review check_3a98f472df22_24 e c = .matchesText ↔ applies check_3a98f472df22_24 e c :=
  matches_iff check_3a98f472df22_24 e c
example : tests check_3a98f472df22_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十八条（节选）　支持国家机关、人民团体、企业事业单位和其他社会组织等主体举办机关杯赛、企业杯赛、行业杯赛、校友杯赛、村（居）杯赛等赛事或者组建足球队参赛。
支持事项
-/
def check_3a98f472df22_28 : Rule := ⟨.support, "", none, "国家机关、人民团体、企业事业单位和其他社会组织等主体举办机关杯赛、企业杯赛、行业杯赛、校友杯赛、村（居）杯赛等赛事或者组建足球队参赛"⟩
theorem rule_3a98f472df22_28 (e : Evidence) (c : Claim) :
    review check_3a98f472df22_28 e c = .matchesText ↔ applies check_3a98f472df22_28 e c :=
  matches_iff check_3a98f472df22_28 e c
example : tests check_3a98f472df22_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十条（节选）　支持传统媒体、融媒体对青少年足球等赛事进行赛前预热、赛事直播、赛后报道的全过程宣传。
支持事项
-/
def check_3a98f472df22_30 : Rule := ⟨.support, "", none, "传统媒体、融媒体对青少年足球等赛事进行赛前预热、赛事直播、赛后报道的全过程宣传"⟩
theorem rule_3a98f472df22_30 (e : Evidence) (c : Claim) :
    review check_3a98f472df22_30 e c = .matchesText ↔ applies check_3a98f472df22_30 e c :=
  matches_iff check_3a98f472df22_30 e c
example : tests check_3a98f472df22_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十二条（节选）　鼓励幼儿园设置三人制以上足球场地或者足球角落。
鼓励事项
-/
def check_3a98f472df22_32 : Rule := ⟨.encourage, "", none, "幼儿园设置三人制以上足球场地或者足球角落"⟩
theorem rule_3a98f472df22_32 (e : Evidence) (c : Claim) :
    review check_3a98f472df22_32 e c = .matchesText ↔ applies check_3a98f472df22_32 e c :=
  matches_iff check_3a98f472df22_32 e c
example : tests check_3a98f472df22_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第四十二条（节选）　支持企业等各类经营主体开发具有客家文化特色的足球文创产品。
支持事项
-/
def check_3a98f472df22_42 : Rule := ⟨.support, "", none, "企业等各类经营主体开发具有客家文化特色的足球文创产品"⟩
theorem rule_3a98f472df22_42 (e : Evidence) (c : Claim) :
    review check_3a98f472df22_42 e c = .matchesText ↔ applies check_3a98f472df22_42 e c :=
  matches_iff check_3a98f472df22_42 e c
example : tests check_3a98f472df22_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
