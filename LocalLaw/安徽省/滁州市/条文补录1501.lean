import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十四条（节选）　鼓励和支持依托自然生态、历史人文、特色产业、现代农业等打造文旅特色镇村。
鼓励与支持事项
-/
def check_6aea984817b4_14 : Rule := ⟨.both, "", none, "依托自然生态、历史人文、特色产业、现代农业等打造文旅特色镇村"⟩
theorem rule_6aea984817b4_14 (e : Evidence) (c : Claim) :
    review check_6aea984817b4_14 e c = .matchesText ↔ applies check_6aea984817b4_14 e c :=
  matches_iff check_6aea984817b4_14 e c
example : tests check_6aea984817b4_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十八条（节选）　鼓励国家机关、企事业单位、社会团体依法采购乡村旅游经营者提供的交通、住宿、餐饮、会务和职工疗休养等服务。
鼓励事项
-/
def check_6aea984817b4_18 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会团体依法采购乡村旅游经营者提供的交通、住宿、餐饮、会务和职工疗休养等服务"⟩
theorem rule_6aea984817b4_18 (e : Evidence) (c : Claim) :
    review check_6aea984817b4_18 e c = .matchesText ↔ applies check_6aea984817b4_18 e c :=
  matches_iff check_6aea984817b4_18 e c
example : tests check_6aea984817b4_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十一条（节选）　支持市场主体与高等院校、研究开发机构联合引进和培养高层次人才。
支持事项
-/
def check_3a4a2cfe2c46_11 : Rule := ⟨.support, "", none, "市场主体与高等院校、研究开发机构联合引进和培养高层次人才"⟩
theorem rule_3a4a2cfe2c46_11 (e : Evidence) (c : Claim) :
    review check_3a4a2cfe2c46_11 e c = .matchesText ↔ applies check_3a4a2cfe2c46_11 e c :=
  matches_iff check_3a4a2cfe2c46_11 e c
example : tests check_3a4a2cfe2c46_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第十四条（节选）　鼓励居（村）民委员会成员、中共党员、人大代表、政协委员以及具备专业知识的业主依法参选业主委员会委员。
鼓励事项
-/
def check_a25b383dc692_14 : Rule := ⟨.encourage, "", none, "居（村）民委员会成员、中共党员、人大代表、政协委员以及具备专业知识的业主依法参选业主委员会委员"⟩
theorem rule_a25b383dc692_14 (e : Evidence) (c : Claim) :
    review check_a25b383dc692_14 e c = .matchesText ↔ applies check_a25b383dc692_14 e c :=
  matches_iff check_a25b383dc692_14 e c
example : tests check_a25b383dc692_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三十五条（节选）　鼓励建设单位、业主大会选聘物业服务人时将物业服务人信用状况纳入选聘条件。
鼓励事项
-/
def check_a25b383dc692_35 : Rule := ⟨.encourage, "", none, "建设单位、业主大会选聘物业服务人时将物业服务人信用状况纳入选聘条件"⟩
theorem rule_a25b383dc692_35 (e : Evidence) (c : Claim) :
    review check_a25b383dc692_35 e c = .matchesText ↔ applies check_a25b383dc692_35 e c :=
  matches_iff check_a25b383dc692_35 e c
example : tests check_a25b383dc692_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十二条（节选）　支持企业开展废旧产品集约化回收利用。
支持事项
-/
def check_b70f48f99b83_12 : Rule := ⟨.support, "", none, "企业开展废旧产品集约化回收利用"⟩
theorem rule_b70f48f99b83_12 (e : Evidence) (c : Claim) :
    review check_b70f48f99b83_12 e c = .matchesText ↔ applies check_b70f48f99b83_12 e c :=
  matches_iff check_b70f48f99b83_12 e c
example : tests check_b70f48f99b83_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十一条（节选）　鼓励企业在生产制造过程中优先使用光伏发电等绿色电力。
鼓励事项
-/
def check_b70f48f99b83_21 : Rule := ⟨.encourage, "", none, "企业在生产制造过程中优先使用光伏发电等绿色电力"⟩
theorem rule_b70f48f99b83_21 (e : Evidence) (c : Claim) :
    review check_b70f48f99b83_21 e c = .matchesText ↔ applies check_b70f48f99b83_21 e c :=
  matches_iff check_b70f48f99b83_21 e c
example : tests check_b70f48f99b83_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十二条（节选）　鼓励购售电公司为企业提供绿色电力交易服务。
鼓励事项
-/
def check_b70f48f99b83_22 : Rule := ⟨.encourage, "", none, "购售电公司为企业提供绿色电力交易服务"⟩
theorem rule_b70f48f99b83_22 (e : Evidence) (c : Claim) :
    review check_b70f48f99b83_22 e c = .matchesText ↔ applies check_b70f48f99b83_22 e c :=
  matches_iff check_b70f48f99b83_22 e c
example : tests check_b70f48f99b83_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十六条（节选）　鼓励用人单位在同等条件下优先招录、聘用道德模范、身边好人、优秀志愿者等先进人物。
鼓励事项
-/
def check_1b32cbeff3d9_26 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先招录、聘用道德模范、身边好人、优秀志愿者等先进人物"⟩
theorem rule_1b32cbeff3d9_26 (e : Evidence) (c : Claim) :
    review check_1b32cbeff3d9_26 e c = .matchesText ↔ applies check_1b32cbeff3d9_26 e c :=
  matches_iff check_1b32cbeff3d9_26 e c
example : tests check_1b32cbeff3d9_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第十一条（节选）　鼓励和支持餐厨垃圾产生者安装油水分离等设施设备。
鼓励与支持事项
-/
def check_c34574dd3030_11 : Rule := ⟨.both, "", none, "餐厨垃圾产生者安装油水分离等设施设备"⟩
theorem rule_c34574dd3030_11 (e : Evidence) (c : Claim) :
    review check_c34574dd3030_11 e c = .matchesText ↔ applies check_c34574dd3030_11 e c :=
  matches_iff check_c34574dd3030_11 e c
example : tests check_c34574dd3030_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
