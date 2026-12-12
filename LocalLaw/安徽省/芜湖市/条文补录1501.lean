import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第六条（节选）　鼓励养犬协会、动物保护组织等社会组织依法参与养犬管理活动。
鼓励事项
-/
def check_4442d830991b_6 : Rule := ⟨.encourage, "", none, "养犬协会、动物保护组织等社会组织依法参与养犬管理活动"⟩
theorem rule_4442d830991b_6 (e : Evidence) (c : Claim) :
    review check_4442d830991b_6 e c = .matchesText ↔ applies check_4442d830991b_6 e c :=
  matches_iff check_4442d830991b_6 e c
example : tests check_4442d830991b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十六条（节选）　支持利用临街建筑后退红线区域增设停车场和停车泊位。
支持事项
-/
def check_f4b7ae0af577_26 : Rule := ⟨.support, "", none, "利用临街建筑后退红线区域增设停车场和停车泊位"⟩
theorem rule_f4b7ae0af577_26 (e : Evidence) (c : Claim) :
    review check_f4b7ae0af577_26 e c = .matchesText ↔ applies check_f4b7ae0af577_26 e c :=
  matches_iff check_f4b7ae0af577_26 e c
example : tests check_f4b7ae0af577_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第七条（节选）　鼓励企业事业单位、社会组织和个人参与居家养老服务。
鼓励事项
-/
def check_1904fff16654_7 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人参与居家养老服务"⟩
theorem rule_1904fff16654_7 (e : Evidence) (c : Claim) :
    review check_1904fff16654_7 e c = .matchesText ↔ applies check_1904fff16654_7 e c :=
  matches_iff check_1904fff16654_7 e c
example : tests check_1904fff16654_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第八条（节选）　鼓励建设适合老年人休憩的社区公园。
鼓励事项
-/
def check_1904fff16654_8 : Rule := ⟨.encourage, "", none, "建设适合老年人休憩的社区公园"⟩
theorem rule_1904fff16654_8 (e : Evidence) (c : Claim) :
    review check_1904fff16654_8 e c = .matchesText ↔ applies check_1904fff16654_8 e c :=
  matches_iff check_1904fff16654_8 e c
example : tests check_1904fff16654_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十条（节选）　鼓励企业事业单位、社会组织和个人将闲置的场所、设施用于开展居家养老服务。
鼓励事项
-/
def check_1904fff16654_10 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人将闲置的场所、设施用于开展居家养老服务"⟩
theorem rule_1904fff16654_10 (e : Evidence) (c : Claim) :
    review check_1904fff16654_10 e c = .matchesText ↔ applies check_1904fff16654_10 e c :=
  matches_iff check_1904fff16654_10 e c
example : tests check_1904fff16654_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十七条（节选）　支持物业服务企业开展居家养老服务。
支持事项
-/
def check_1904fff16654_17 : Rule := ⟨.support, "", none, "物业服务企业开展居家养老服务"⟩
theorem rule_1904fff16654_17 (e : Evidence) (c : Claim) :
    review check_1904fff16654_17 e c = .matchesText ↔ applies check_1904fff16654_17 e c :=
  matches_iff check_1904fff16654_17 e c
example : tests check_1904fff16654_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十九条（节选）　鼓励和支持高等院校、中等职业学校和职业培训机构开设居家养老服务相关专业。
鼓励与支持事项
-/
def check_1904fff16654_19 : Rule := ⟨.both, "", none, "高等院校、中等职业学校和职业培训机构开设居家养老服务相关专业"⟩
theorem rule_1904fff16654_19 (e : Evidence) (c : Claim) :
    review check_1904fff16654_19 e c = .matchesText ↔ applies check_1904fff16654_19 e c :=
  matches_iff check_1904fff16654_19 e c
example : tests check_1904fff16654_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十一条（节选）　鼓励和支持居家养老服务机构投保雇主责任险和养老责任险。
鼓励与支持事项
-/
def check_1904fff16654_21 : Rule := ⟨.both, "", none, "居家养老服务机构投保雇主责任险和养老责任险"⟩
theorem rule_1904fff16654_21 (e : Evidence) (c : Claim) :
    review check_1904fff16654_21 e c = .matchesText ↔ applies check_1904fff16654_21 e c :=
  matches_iff check_1904fff16654_21 e c
example : tests check_1904fff16654_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第八条（节选）　鼓励设计单位、建设单位和施工单位采用装配式建造方式。
鼓励事项
-/
def check_307eb7b3cb39_8 : Rule := ⟨.encourage, "", none, "设计单位、建设单位和施工单位采用装配式建造方式"⟩
theorem rule_307eb7b3cb39_8 (e : Evidence) (c : Claim) :
    review check_307eb7b3cb39_8 e c = .matchesText ↔ applies check_307eb7b3cb39_8 e c :=
  matches_iff check_307eb7b3cb39_8 e c
example : tests check_307eb7b3cb39_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第二十一条（节选）　鼓励再生资源回收利用企业和其他企业使用建筑垃圾作为原料。
鼓励事项
-/
def check_307eb7b3cb39_21 : Rule := ⟨.encourage, "", none, "再生资源回收利用企业和其他企业使用建筑垃圾作为原料"⟩
theorem rule_307eb7b3cb39_21 (e : Evidence) (c : Claim) :
    review check_307eb7b3cb39_21 e c = .matchesText ↔ applies check_307eb7b3cb39_21 e c :=
  matches_iff check_307eb7b3cb39_21 e c
example : tests check_307eb7b3cb39_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第七条（节选）　鼓励公民、群团组织、企业事业单位和其他社会组织参与文明行为促进活动。
鼓励事项
-/
def check_aa450d498e0e_7 : Rule := ⟨.encourage, "", none, "公民、群团组织、企业事业单位和其他社会组织参与文明行为促进活动"⟩
theorem rule_aa450d498e0e_7 (e : Evidence) (c : Claim) :
    review check_aa450d498e0e_7 e c = .matchesText ↔ applies check_aa450d498e0e_7 e c :=
  matches_iff check_aa450d498e0e_7 e c
example : tests check_aa450d498e0e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十一条（节选）　鼓励国家机关、群团组织、企业事业单位和其他社会组织利用本单位场所、设施设立公益服务点。
鼓励事项
-/
def check_aa450d498e0e_11 : Rule := ⟨.encourage, "", none, "国家机关、群团组织、企业事业单位和其他社会组织利用本单位场所、设施设立公益服务点"⟩
theorem rule_aa450d498e0e_11 (e : Evidence) (c : Claim) :
    review check_aa450d498e0e_11 e c = .matchesText ↔ applies check_aa450d498e0e_11 e c :=
  matches_iff check_aa450d498e0e_11 e c
example : tests check_aa450d498e0e_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十二条（节选）　鼓励在商场、大型超市、客运火车站、客运汽车站、民用机场、客运码头、风景区等经营服务场所内配备母婴室和急救设施。
鼓励事项
-/
def check_aa450d498e0e_12 : Rule := ⟨.encourage, "", none, "在商场、大型超市、客运火车站、客运汽车站、民用机场、客运码头、风景区等经营服务场所内配备母婴室和急救设施"⟩
theorem rule_aa450d498e0e_12 (e : Evidence) (c : Claim) :
    review check_aa450d498e0e_12 e c = .matchesText ↔ applies check_aa450d498e0e_12 e c :=
  matches_iff check_aa450d498e0e_12 e c
example : tests check_aa450d498e0e_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十三条（节选）　鼓励餐饮服务单位提供公筷、公勺。
鼓励事项
-/
def check_aa450d498e0e_13 : Rule := ⟨.encourage, "", none, "餐饮服务单位提供公筷、公勺"⟩
theorem rule_aa450d498e0e_13 (e : Evidence) (c : Claim) :
    review check_aa450d498e0e_13 e c = .matchesText ↔ applies check_aa450d498e0e_13 e c :=
  matches_iff check_aa450d498e0e_13 e c
example : tests check_aa450d498e0e_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十条（节选）　鼓励开展群众性精神文明创建活动。
鼓励事项
-/
def check_aa450d498e0e_20 : Rule := ⟨.encourage, "", none, "开展群众性精神文明创建活动"⟩
theorem rule_aa450d498e0e_20 (e : Evidence) (c : Claim) :
    review check_aa450d498e0e_20 e c = .matchesText ↔ applies check_aa450d498e0e_20 e c :=
  matches_iff check_aa450d498e0e_20 e c
example : tests check_aa450d498e0e_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十四条（节选）　鼓励、支持河道生态治理方面的科学技术研究、推广和应用；
鼓励与支持事项
-/
def check_f9994dfa1545_14 : Rule := ⟨.both, "", none, "河道生态治理方面的科学技术研究、推广和应用"⟩
theorem rule_f9994dfa1545_14 (e : Evidence) (c : Claim) :
    review check_f9994dfa1545_14 e c = .matchesText ↔ applies check_f9994dfa1545_14 e c :=
  matches_iff check_f9994dfa1545_14 e c
example : tests check_f9994dfa1545_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
