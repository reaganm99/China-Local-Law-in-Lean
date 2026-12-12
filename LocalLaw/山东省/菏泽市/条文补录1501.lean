import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第十条（节选）　鼓励诉求人实名表达诉求。
鼓励事项
-/
def check_53de64e33115_10 : Rule := ⟨.encourage, "", none, "诉求人实名表达诉求"⟩
theorem rule_53de64e33115_10 (e : Evidence) (c : Claim) :
    review check_53de64e33115_10 e c = .matchesText ↔ applies check_53de64e33115_10 e c :=
  matches_iff check_53de64e33115_10 e c
example : tests check_53de64e33115_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第七条（节选）　鼓励志愿者组织、企事业单位和公民个人参与养犬宣传教育和监督活动。
鼓励事项
-/
def check_617c9c77aa82_7 : Rule := ⟨.encourage, "", none, "志愿者组织、企事业单位和公民个人参与养犬宣传教育和监督活动"⟩
theorem rule_617c9c77aa82_7 (e : Evidence) (c : Claim) :
    review check_617c9c77aa82_7 e c = .matchesText ↔ applies check_617c9c77aa82_7 e c :=
  matches_iff check_617c9c77aa82_7 e c
example : tests check_617c9c77aa82_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十七条（节选）　鼓励对符合建筑规范和安全要求的建筑物、构筑物以及其他场所实施立体绿化。
鼓励事项
-/
def check_599dd72c644a_17 : Rule := ⟨.encourage, "", none, "对符合建筑规范和安全要求的建筑物、构筑物以及其他场所实施立体绿化"⟩
theorem rule_599dd72c644a_17 (e : Evidence) (c : Claim) :
    review check_599dd72c644a_17 e c = .matchesText ↔ applies check_599dd72c644a_17 e c :=
  matches_iff check_599dd72c644a_17 e c
example : tests check_599dd72c644a_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十七条（节选）　鼓励商业服务窗口单位、宾馆饭店以及机关、其他企业事业单位附设的内部厕所在工作（营业）时间免费对外开放。
鼓励事项
-/
def check_8a8b041c14cb_37 : Rule := ⟨.encourage, "", none, "商业服务窗口单位、宾馆饭店以及机关、其他企业事业单位附设的内部厕所在工作（营业）时间免费对外开放"⟩
theorem rule_8a8b041c14cb_37 (e : Evidence) (c : Claim) :
    review check_8a8b041c14cb_37 e c = .matchesText ↔ applies check_8a8b041c14cb_37 e c :=
  matches_iff check_8a8b041c14cb_37 e c
example : tests check_8a8b041c14cb_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第二十五条（节选）　鼓励、支持对现有燃煤机组进行超低排放改造。
鼓励与支持事项
-/
def check_27cc98f88101_25 : Rule := ⟨.both, "", none, "对现有燃煤机组进行超低排放改造"⟩
theorem rule_27cc98f88101_25 (e : Evidence) (c : Claim) :
    review check_27cc98f88101_25 e c = .matchesText ↔ applies check_27cc98f88101_25 e c :=
  matches_iff check_27cc98f88101_25 e c
example : tests check_27cc98f88101_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十五条（节选）　鼓励、支持民用交通使用新能源和清洁能源机动车。
鼓励与支持事项
-/
def check_27cc98f88101_35 : Rule := ⟨.both, "", none, "民用交通使用新能源和清洁能源机动车"⟩
theorem rule_27cc98f88101_35 (e : Evidence) (c : Claim) :
    review check_27cc98f88101_35 e c = .matchesText ↔ applies check_27cc98f88101_35 e c :=
  matches_iff check_27cc98f88101_35 e c
example : tests check_27cc98f88101_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十六条（节选）　鼓励、支持高油耗、高排放机动车船、非道路移动机械提前报废。
鼓励与支持事项
-/
def check_27cc98f88101_36 : Rule := ⟨.both, "", none, "高油耗、高排放机动车船、非道路移动机械提前报废"⟩
theorem rule_27cc98f88101_36 (e : Evidence) (c : Claim) :
    review check_27cc98f88101_36 e c = .matchesText ↔ applies check_27cc98f88101_36 e c :=
  matches_iff check_27cc98f88101_36 e c
example : tests check_27cc98f88101_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十四条（节选）　鼓励旅游经营者建立和利用电子商务平台开展宣传、查询、预订、支付、评价等在线服务。
鼓励事项
-/
def check_309a301c4f9c_24 : Rule := ⟨.encourage, "", none, "旅游经营者建立和利用电子商务平台开展宣传、查询、预订、支付、评价等在线服务"⟩
theorem rule_309a301c4f9c_24 (e : Evidence) (c : Claim) :
    review check_309a301c4f9c_24 e c = .matchesText ↔ applies check_309a301c4f9c_24 e c :=
  matches_iff check_309a301c4f9c_24 e c
example : tests check_309a301c4f9c_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第八条（节选）　鼓励支持单位和个人对牡丹新品种依法申请植物新品种权。
鼓励与支持事项
-/
def check_9b63ffe859fa_8 : Rule := ⟨.both, "", none, "单位和个人对牡丹新品种依法申请植物新品种权"⟩
theorem rule_9b63ffe859fa_8 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_8 e c = .matchesText ↔ applies check_9b63ffe859fa_8 e c :=
  matches_iff check_9b63ffe859fa_8 e c
example : tests check_9b63ffe859fa_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第九条（节选）　鼓励引导在沿黄公路、国有林地、城市出入口、绿化带、公园、绿地等区域种植牡丹。
鼓励事项
-/
def check_9b63ffe859fa_9 : Rule := ⟨.encourage, "", none, "引导在沿黄公路、国有林地、城市出入口、绿化带、公园、绿地等区域种植牡丹"⟩
theorem rule_9b63ffe859fa_9 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_9 e c = .matchesText ↔ applies check_9b63ffe859fa_9 e c :=
  matches_iff check_9b63ffe859fa_9 e c
example : tests check_9b63ffe859fa_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十六条（节选）　鼓励牡丹生产经营主体制作销售催花牡丹、鲜切花牡丹、盆栽牡丹等产品。
鼓励事项
-/
def check_9b63ffe859fa_16 : Rule := ⟨.encourage, "", none, "牡丹生产经营主体制作销售催花牡丹、鲜切花牡丹、盆栽牡丹等产品"⟩
theorem rule_9b63ffe859fa_16 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_16 e c = .matchesText ↔ applies check_9b63ffe859fa_16 e c :=
  matches_iff check_9b63ffe859fa_16 e c
example : tests check_9b63ffe859fa_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十八条（节选）　鼓励支持开发主题演艺、文化研学、生态观光和旅游康养等牡丹特色旅游产品。
鼓励与支持事项
-/
def check_9b63ffe859fa_18 : Rule := ⟨.both, "", none, "开发主题演艺、文化研学、生态观光和旅游康养等牡丹特色旅游产品"⟩
theorem rule_9b63ffe859fa_18 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_18 e c = .matchesText ↔ applies check_9b63ffe859fa_18 e c :=
  matches_iff check_9b63ffe859fa_18 e c
example : tests check_9b63ffe859fa_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十四条（节选）　鼓励支持高等学校、科研院所等事业单位、社会团体以及牡丹生产经营主体参与制定牡丹产业有关的国家标准、行业标准和地方标准。
鼓励与支持事项
-/
def check_9b63ffe859fa_24 : Rule := ⟨.both, "", none, "高等学校、科研院所等事业单位、社会团体以及牡丹生产经营主体参与制定牡丹产业有关的国家标准、行业标准和地方标准"⟩
theorem rule_9b63ffe859fa_24 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_24 e c = .matchesText ↔ applies check_9b63ffe859fa_24 e c :=
  matches_iff check_9b63ffe859fa_24 e c
example : tests check_9b63ffe859fa_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十九条（节选）　鼓励引导社会资本以自主投资、联营合作等多种方式参与牡丹产业发展。
鼓励事项
-/
def check_9b63ffe859fa_39 : Rule := ⟨.encourage, "", none, "引导社会资本以自主投资、联营合作等多种方式参与牡丹产业发展"⟩
theorem rule_9b63ffe859fa_39 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_39 e c = .matchesText ↔ applies check_9b63ffe859fa_39 e c :=
  matches_iff check_9b63ffe859fa_39 e c
example : tests check_9b63ffe859fa_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第四十三条（节选）　鼓励金融机构开发适合牡丹产业发展的金融产品。
鼓励事项
-/
def check_9b63ffe859fa_43 : Rule := ⟨.encourage, "", none, "金融机构开发适合牡丹产业发展的金融产品"⟩
theorem rule_9b63ffe859fa_43 (e : Evidence) (c : Claim) :
    review check_9b63ffe859fa_43 e c = .matchesText ↔ applies check_9b63ffe859fa_43 e c :=
  matches_iff check_9b63ffe859fa_43 e c
example : tests check_9b63ffe859fa_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第七条（节选）　鼓励和支持非物质文化遗产保护单位、代表性传承人走进机关、乡村、社区、学校、企业、单位传播非物质文化遗产知识。
鼓励与支持事项
-/
def check_051a3892848a_7 : Rule := ⟨.both, "", none, "非物质文化遗产保护单位、代表性传承人走进机关、乡村、社区、学校、企业、单位传播非物质文化遗产知识"⟩
theorem rule_051a3892848a_7 (e : Evidence) (c : Claim) :
    review check_051a3892848a_7 e c = .matchesText ↔ applies check_051a3892848a_7 e c :=
  matches_iff check_051a3892848a_7 e c
example : tests check_051a3892848a_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第六条（节选）　鼓励支持社会资本参与餐厨废弃物收集运输体系和处置设施建设与运营。
鼓励与支持事项
-/
def check_e7f621587c86_6 : Rule := ⟨.both, "", none, "社会资本参与餐厨废弃物收集运输体系和处置设施建设与运营"⟩
theorem rule_e7f621587c86_6 (e : Evidence) (c : Claim) :
    review check_e7f621587c86_6 e c = .matchesText ↔ applies check_e7f621587c86_6 e c :=
  matches_iff check_e7f621587c86_6 e c
example : tests check_e7f621587c86_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
