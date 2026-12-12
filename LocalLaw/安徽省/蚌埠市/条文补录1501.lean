import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第十六条（节选）　鼓励符合条件的中国共产党党员、人大代表、政协委员、社区工作者等参选业主委员会成员。
鼓励事项
-/
def check_95f0f617c283_16 : Rule := ⟨.encourage, "", some "符合条件的", "中国共产党党员、人大代表、政协委员、社区工作者等参选业主委员会成员"⟩
theorem rule_95f0f617c283_16 (e : Evidence) (c : Claim) :
    review check_95f0f617c283_16 e c = .matchesText ↔ applies check_95f0f617c283_16 e c :=
  matches_iff check_95f0f617c283_16 e c
example : tests check_95f0f617c283_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十四条（节选）　鼓励社会资本投资建设公共停车设施。
鼓励事项
-/
def check_ee42c72bc1f9_14 : Rule := ⟨.encourage, "", none, "社会资本投资建设公共停车设施"⟩
theorem rule_ee42c72bc1f9_14 (e : Evidence) (c : Claim) :
    review check_ee42c72bc1f9_14 e c = .matchesText ↔ applies check_ee42c72bc1f9_14 e c :=
  matches_iff check_ee42c72bc1f9_14 e c
example : tests check_ee42c72bc1f9_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第十八条（节选）　鼓励公众、新闻媒体、社会组织等对公共资源交易活动进行监督。
鼓励事项
-/
def check_394f4cc1c28f_18 : Rule := ⟨.encourage, "", none, "公众、新闻媒体、社会组织等对公共资源交易活动进行监督"⟩
theorem rule_394f4cc1c28f_18 (e : Evidence) (c : Claim) :
    review check_394f4cc1c28f_18 e c = .matchesText ↔ applies check_394f4cc1c28f_18 e c :=
  matches_iff check_394f4cc1c28f_18 e c
example : tests check_394f4cc1c28f_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十三条（节选）　鼓励依法设立的相关行业协会、动物保护组织积极参与犬只收留活动。
鼓励事项
-/
def check_43cdc5e12ee2_23 : Rule := ⟨.encourage, "", none, "依法设立的相关行业协会、动物保护组织积极参与犬只收留活动"⟩
theorem rule_43cdc5e12ee2_23 (e : Evidence) (c : Claim) :
    review check_43cdc5e12ee2_23 e c = .matchesText ↔ applies check_43cdc5e12ee2_23 e c :=
  matches_iff check_43cdc5e12ee2_23 e c
example : tests check_43cdc5e12ee2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第九条（节选）　鼓励社会组织和志愿者开展生活垃圾分类的宣传、示范等活动。
鼓励事项
-/
def check_d3ef94b8b963_9 : Rule := ⟨.encourage, "", none, "社会组织和志愿者开展生活垃圾分类的宣传、示范等活动"⟩
theorem rule_d3ef94b8b963_9 (e : Evidence) (c : Claim) :
    review check_d3ef94b8b963_9 e c = .matchesText ↔ applies check_d3ef94b8b963_9 e c :=
  matches_iff check_d3ef94b8b963_9 e c
example : tests check_d3ef94b8b963_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十八条（节选）　鼓励农贸市场、标准化菜场配置生活垃圾就地处理设施。
鼓励事项
-/
def check_d3ef94b8b963_18 : Rule := ⟨.encourage, "", none, "农贸市场、标准化菜场配置生活垃圾就地处理设施"⟩
theorem rule_d3ef94b8b963_18 (e : Evidence) (c : Claim) :
    review check_d3ef94b8b963_18 e c = .matchesText ↔ applies check_d3ef94b8b963_18 e c :=
  matches_iff check_d3ef94b8b963_18 e c
example : tests check_d3ef94b8b963_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第十六条（节选）　鼓励有条件的单位向社会提供经营性停车服务。
鼓励事项
-/
def check_06a49b6dc57f_16 : Rule := ⟨.encourage, "", some "有条件的", "单位向社会提供经营性停车服务"⟩
theorem rule_06a49b6dc57f_16 (e : Evidence) (c : Claim) :
    review check_06a49b6dc57f_16 e c = .matchesText ↔ applies check_06a49b6dc57f_16 e c :=
  matches_iff check_06a49b6dc57f_16 e c
example : tests check_06a49b6dc57f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第六条（节选）　鼓励组织和个人通过捐赠、志愿服务等方式参与大遗址保护以及文物征集。
鼓励事项
-/
def check_6d5f6a366d15_6 : Rule := ⟨.encourage, "", none, "组织和个人通过捐赠、志愿服务等方式参与大遗址保护以及文物征集"⟩
theorem rule_6d5f6a366d15_6 (e : Evidence) (c : Claim) :
    review check_6d5f6a366d15_6 e c = .matchesText ↔ applies check_6d5f6a366d15_6 e c :=
  matches_iff check_6d5f6a366d15_6 e c
example : tests check_6d5f6a366d15_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十一条（节选）　支持物业服务企业、家政服务企业开展物业、家政和养老相结合的居家养老服务。
支持事项
-/
def check_6bc60f43a4a2_11 : Rule := ⟨.support, "", none, "物业服务企业、家政服务企业开展物业、家政和养老相结合的居家养老服务"⟩
theorem rule_6bc60f43a4a2_11 (e : Evidence) (c : Claim) :
    review check_6bc60f43a4a2_11 e c = .matchesText ↔ applies check_6bc60f43a4a2_11 e c :=
  matches_iff check_6bc60f43a4a2_11 e c
example : tests check_6bc60f43a4a2_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十六条（节选）　鼓励将闲置的老年人辅助器具供有需求的老年人使用。
鼓励事项
-/
def check_6bc60f43a4a2_16 : Rule := ⟨.encourage, "", none, "将闲置的老年人辅助器具供有需求的老年人使用"⟩
theorem rule_6bc60f43a4a2_16 (e : Evidence) (c : Claim) :
    review check_6bc60f43a4a2_16 e c = .matchesText ↔ applies check_6bc60f43a4a2_16 e c :=
  matches_iff check_6bc60f43a4a2_16 e c
example : tests check_6bc60f43a4a2_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十二条（节选）　鼓励企事业单位、基层群众自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_21fdee3ac3dc_32 : Rule := ⟨.encourage, "", none, "企事业单位、基层群众自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_21fdee3ac3dc_32 (e : Evidence) (c : Claim) :
    review check_21fdee3ac3dc_32 e c = .matchesText ↔ applies check_21fdee3ac3dc_32 e c :=
  matches_iff check_21fdee3ac3dc_32 e c
example : tests check_21fdee3ac3dc_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十五条（节选）　鼓励企业和其他单位优先聘用、录用先进模范人物。
鼓励事项
-/
def check_21fdee3ac3dc_35 : Rule := ⟨.encourage, "", none, "企业和其他单位优先聘用、录用先进模范人物"⟩
theorem rule_21fdee3ac3dc_35 (e : Evidence) (c : Claim) :
    review check_21fdee3ac3dc_35 e c = .matchesText ↔ applies check_21fdee3ac3dc_35 e c :=
  matches_iff check_21fdee3ac3dc_35 e c
example : tests check_21fdee3ac3dc_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第三十条（节选）　鼓励乡镇卫生院、社区卫生服务中心（站）等基层医疗卫生机构协助开展院前医疗急救。
鼓励事项
-/
def check_58d3bbc0e1b1_30 : Rule := ⟨.encourage, "", none, "乡镇卫生院、社区卫生服务中心（站）等基层医疗卫生机构协助开展院前医疗急救"⟩
theorem rule_58d3bbc0e1b1_30 (e : Evidence) (c : Claim) :
    review check_58d3bbc0e1b1_30 e c = .matchesText ↔ applies check_58d3bbc0e1b1_30 e c :=
  matches_iff check_58d3bbc0e1b1_30 e c
example : tests check_58d3bbc0e1b1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十八条（节选）　支持具备一定技能的代表性传承人参评市级技能大师工作室。
支持事项
-/
def check_c1217b4f2188_18 : Rule := ⟨.support, "", none, "具备一定技能的代表性传承人参评市级技能大师工作室"⟩
theorem rule_c1217b4f2188_18 (e : Evidence) (c : Claim) :
    review check_c1217b4f2188_18 e c = .matchesText ↔ applies check_c1217b4f2188_18 e c :=
  matches_iff check_c1217b4f2188_18 e c
example : tests check_c1217b4f2188_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
