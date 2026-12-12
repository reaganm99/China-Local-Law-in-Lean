import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十二条（节选）　鼓励社会力量参与引才工作。
鼓励事项
-/
def check_cb17a89e187d_12 : Rule := ⟨.encourage, "", none, "社会力量参与引才工作"⟩
theorem rule_cb17a89e187d_12 (e : Evidence) (c : Claim) :
    review check_cb17a89e187d_12 e c = .matchesText ↔ applies check_cb17a89e187d_12 e c :=
  matches_iff check_cb17a89e187d_12 e c
example : tests check_cb17a89e187d_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十三条（节选）　鼓励企业事业单位根据自身发展需求自主开展人才需求预测。
鼓励事项
-/
def check_cb17a89e187d_13 : Rule := ⟨.encourage, "", none, "企业事业单位根据自身发展需求自主开展人才需求预测"⟩
theorem rule_cb17a89e187d_13 (e : Evidence) (c : Claim) :
    review check_cb17a89e187d_13 e c = .matchesText ↔ applies check_cb17a89e187d_13 e c :=
  matches_iff check_cb17a89e187d_13 e c
example : tests check_cb17a89e187d_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第八条（节选）　鼓励有条件的民营经济组织建立完善中国特色现代企业制度。
鼓励事项
-/
def check_f29c50d73e8b_8 : Rule := ⟨.encourage, "", some "有条件的", "民营经济组织建立完善中国特色现代企业制度"⟩
theorem rule_f29c50d73e8b_8 (e : Evidence) (c : Claim) :
    review check_f29c50d73e8b_8 e c = .matchesText ↔ applies check_f29c50d73e8b_8 e c :=
  matches_iff check_f29c50d73e8b_8 e c
example : tests check_f29c50d73e8b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十八条（节选）　支持符合条件的民营经济组织通过发行股票、债券等方式平等获得直接融资。
支持事项
-/
def check_f29c50d73e8b_18 : Rule := ⟨.support, "", some "符合条件的", "民营经济组织通过发行股票、债券等方式平等获得直接融资"⟩
theorem rule_f29c50d73e8b_18 (e : Evidence) (c : Claim) :
    review check_f29c50d73e8b_18 e c = .matchesText ↔ applies check_f29c50d73e8b_18 e c :=
  matches_iff check_f29c50d73e8b_18 e c
example : tests check_f29c50d73e8b_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十三条（节选）　鼓励行政机关向行业协会、商会购买服务。
鼓励事项
-/
def check_f29c50d73e8b_23 : Rule := ⟨.encourage, "", none, "行政机关向行业协会、商会购买服务"⟩
theorem rule_f29c50d73e8b_23 (e : Evidence) (c : Claim) :
    review check_f29c50d73e8b_23 e c = .matchesText ↔ applies check_f29c50d73e8b_23 e c :=
  matches_iff check_f29c50d73e8b_23 e c
example : tests check_f29c50d73e8b_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十四条（节选）　鼓励注册成立个体工商户和小型微型民营企业。
鼓励事项
-/
def check_f29c50d73e8b_24 : Rule := ⟨.encourage, "", none, "注册成立个体工商户和小型微型民营企业"⟩
theorem rule_f29c50d73e8b_24 (e : Evidence) (c : Claim) :
    review check_f29c50d73e8b_24 e c = .matchesText ↔ applies check_f29c50d73e8b_24 e c :=
  matches_iff check_f29c50d73e8b_24 e c
example : tests check_f29c50d73e8b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第三十七条（节选）　支持医疗机构设立养老机构或者开展养老服务。
支持事项
-/
def check_55da72512b7b_37 : Rule := ⟨.support, "", none, "医疗机构设立养老机构或者开展养老服务"⟩
theorem rule_55da72512b7b_37 (e : Evidence) (c : Claim) :
    review check_55da72512b7b_37 e c = .matchesText ↔ applies check_55da72512b7b_37 e c :=
  matches_iff check_55da72512b7b_37 e c
example : tests check_55da72512b7b_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十八条（节选）　支持国有资本投资智慧养老、康复辅助器具、老年用品制造等领域。
支持事项
-/
def check_55da72512b7b_48 : Rule := ⟨.support, "", none, "国有资本投资智慧养老、康复辅助器具、老年用品制造等领域"⟩
theorem rule_55da72512b7b_48 (e : Evidence) (c : Claim) :
    review check_55da72512b7b_48 e c = .matchesText ↔ applies check_55da72512b7b_48 e c :=
  matches_iff check_55da72512b7b_48 e c
example : tests check_55da72512b7b_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十条（节选）　鼓励支持开发适合老年人需求的照护机器人、康复辅助器具、智能家居、智慧健康等产品。
鼓励与支持事项
-/
def check_55da72512b7b_50 : Rule := ⟨.both, "", none, "开发适合老年人需求的照护机器人、康复辅助器具、智能家居、智慧健康等产品"⟩
theorem rule_55da72512b7b_50 (e : Evidence) (c : Claim) :
    review check_55da72512b7b_50 e c = .matchesText ↔ applies check_55da72512b7b_50 e c :=
  matches_iff check_55da72512b7b_50 e c
example : tests check_55da72512b7b_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第七条（节选）　鼓励城市供水和节约用水技术的研发应用和推广。
鼓励事项
-/
def check_32a51c9df1f8_7 : Rule := ⟨.encourage, "", none, "城市供水和节约用水技术的研发应用和推广"⟩
theorem rule_32a51c9df1f8_7 (e : Evidence) (c : Claim) :
    review check_32a51c9df1f8_7 e c = .matchesText ↔ applies check_32a51c9df1f8_7 e c :=
  matches_iff check_32a51c9df1f8_7 e c
example : tests check_32a51c9df1f8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第五十三条（节选）　鼓励建设项目配套建设再生水回用设施。
鼓励事项
-/
def check_32a51c9df1f8_53 : Rule := ⟨.encourage, "", none, "建设项目配套建设再生水回用设施"⟩
theorem rule_32a51c9df1f8_53 (e : Evidence) (c : Claim) :
    review check_32a51c9df1f8_53 e c = .matchesText ↔ applies check_32a51c9df1f8_53 e c :=
  matches_iff check_32a51c9df1f8_53 e c
example : tests check_32a51c9df1f8_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第七条（节选）　鼓励商场、宾馆、医院、学校等场所采用清洁高效供热方式。
鼓励事项
-/
def check_1c75d3640d9e_7 : Rule := ⟨.encourage, "", none, "商场、宾馆、医院、学校等场所采用清洁高效供热方式"⟩
theorem rule_1c75d3640d9e_7 (e : Evidence) (c : Claim) :
    review check_1c75d3640d9e_7 e c = .matchesText ↔ applies check_1c75d3640d9e_7 e c :=
  matches_iff check_1c75d3640d9e_7 e c
example : tests check_1c75d3640d9e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第二十五条（节选）　鼓励单位和个人投资建设环境卫生设施。
鼓励事项
-/
def check_b26aa68bdaf5_25 : Rule := ⟨.encourage, "", none, "单位和个人投资建设环境卫生设施"⟩
theorem rule_b26aa68bdaf5_25 (e : Evidence) (c : Claim) :
    review check_b26aa68bdaf5_25 e c = .matchesText ↔ applies check_b26aa68bdaf5_25 e c :=
  matches_iff check_b26aa68bdaf5_25 e c
example : tests check_b26aa68bdaf5_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十三条（节选）　鼓励企业和社会组织对职工、成员弘扬雷锋精神等文明行为进行表彰奖励。
鼓励事项
-/
def check_1af973c245bb_23 : Rule := ⟨.encourage, "", none, "企业和社会组织对职工、成员弘扬雷锋精神等文明行为进行表彰奖励"⟩
theorem rule_1af973c245bb_23 (e : Evidence) (c : Claim) :
    review check_1af973c245bb_23 e c = .matchesText ↔ applies check_1af973c245bb_23 e c :=
  matches_iff check_1af973c245bb_23 e c
example : tests check_1af973c245bb_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十九条（节选）　鼓励有条件的工业集聚区设置应急事故水池或预处理设施。
鼓励事项
-/
def check_9fe317f3f6e9_19 : Rule := ⟨.encourage, "", some "有条件的", "工业集聚区设置应急事故水池或预处理设施"⟩
theorem rule_9fe317f3f6e9_19 (e : Evidence) (c : Claim) :
    review check_9fe317f3f6e9_19 e c = .matchesText ↔ applies check_9fe317f3f6e9_19 e c :=
  matches_iff check_9fe317f3f6e9_19 e c
example : tests check_9fe317f3f6e9_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十一条（节选）　鼓励和支持物业服务人为老旧住宅区提供公益性物业服务。
鼓励与支持事项
-/
def check_c3e7ee6c0924_51 : Rule := ⟨.both, "", none, "物业服务人为老旧住宅区提供公益性物业服务"⟩
theorem rule_c3e7ee6c0924_51 (e : Evidence) (c : Claim) :
    review check_c3e7ee6c0924_51 e c = .matchesText ↔ applies check_c3e7ee6c0924_51 e c :=
  matches_iff check_c3e7ee6c0924_51 e c
example : tests check_c3e7ee6c0924_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十七条（节选）　鼓励、支持有条件的代表性传承人、保护单位等参与开发文化旅游、乡村旅游项目。
鼓励与支持事项
-/
def check_343f08b9059a_17 : Rule := ⟨.both, "", some "有条件的", "代表性传承人、保护单位等参与开发文化旅游、乡村旅游项目"⟩
theorem rule_343f08b9059a_17 (e : Evidence) (c : Claim) :
    review check_343f08b9059a_17 e c = .matchesText ↔ applies check_343f08b9059a_17 e c :=
  matches_iff check_343f08b9059a_17 e c
example : tests check_343f08b9059a_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
