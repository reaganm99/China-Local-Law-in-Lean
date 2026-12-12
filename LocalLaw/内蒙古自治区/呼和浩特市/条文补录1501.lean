import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四条（节选）　鼓励业主委员会或者物业管理委员会、物业服务人中的党员担任社区党组织兼职委员；
鼓励事项
-/
def check_09efb66b2d87_4 : Rule := ⟨.encourage, "", none, "业主委员会或者物业管理委员会、物业服务人中的党员担任社区党组织兼职委员"⟩
theorem rule_09efb66b2d87_4 (e : Evidence) (c : Claim) :
    review check_09efb66b2d87_4 e c = .matchesText ↔ applies check_09efb66b2d87_4 e c :=
  matches_iff check_09efb66b2d87_4 e c
example : tests check_09efb66b2d87_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二十三条（节选）　鼓励和支持推荐业主中的中国共产党党员、人大代表、政协委员以及有相应管理经验的人成为业主委员会委员候选人。
鼓励与支持事项
-/
def check_09efb66b2d87_23 : Rule := ⟨.both, "", none, "推荐业主中的中国共产党党员、人大代表、政协委员以及有相应管理经验的人成为业主委员会委员候选人"⟩
theorem rule_09efb66b2d87_23 (e : Evidence) (c : Claim) :
    review check_09efb66b2d87_23 e c = .matchesText ↔ applies check_09efb66b2d87_23 e c :=
  matches_iff check_09efb66b2d87_23 e c
example : tests check_09efb66b2d87_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十二条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_56534298c201_12 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_56534298c201_12 (e : Evidence) (c : Claim) :
    review check_56534298c201_12 e c = .matchesText ↔ applies check_56534298c201_12 e c :=
  matches_iff check_56534298c201_12 e c
example : tests check_56534298c201_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十三条（节选）　鼓励公民、法人和养犬协会、动物保护组织等社会团体以及动物诊疗机构参与犬只的收留、领养。
鼓励事项
-/
def check_56534298c201_13 : Rule := ⟨.encourage, "", none, "公民、法人和养犬协会、动物保护组织等社会团体以及动物诊疗机构参与犬只的收留、领养"⟩
theorem rule_56534298c201_13 (e : Evidence) (c : Claim) :
    review check_56534298c201_13 e c = .matchesText ↔ applies check_56534298c201_13 e c :=
  matches_iff check_56534298c201_13 e c
example : tests check_56534298c201_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十条（节选）　鼓励博物馆多渠道筹措资金发展博物馆事业。
鼓励事项
-/
def check_088866b86a31_30 : Rule := ⟨.encourage, "", none, "博物馆多渠道筹措资金发展博物馆事业"⟩
theorem rule_088866b86a31_30 (e : Evidence) (c : Claim) :
    review check_088866b86a31_30 e c = .matchesText ↔ applies check_088866b86a31_30 e c :=
  matches_iff check_088866b86a31_30 e c
example : tests check_088866b86a31_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第八条（节选）　鼓励企业事业单位、社会团体以及其他社会组织和公民等社会力量参与古树名木保护工作。
鼓励事项
-/
def check_0f193815e908_8 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体以及其他社会组织和公民等社会力量参与古树名木保护工作"⟩
theorem rule_0f193815e908_8 (e : Evidence) (c : Claim) :
    review check_0f193815e908_8 e c = .matchesText ↔ applies check_0f193815e908_8 e c :=
  matches_iff check_0f193815e908_8 e c
example : tests check_0f193815e908_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
原文节选
第二十条（节选）　鼓励和支持相关部门利用各种广告设施发布国防教育公益广告。
鼓励与支持事项
-/
def check_e3b179dc95d2_20 : Rule := ⟨.both, "", none, "相关部门利用各种广告设施发布国防教育公益广告"⟩
theorem rule_e3b179dc95d2_20 (e : Evidence) (c : Claim) :
    review check_e3b179dc95d2_20 e c = .matchesText ↔ applies check_e3b179dc95d2_20 e c :=
  matches_iff check_e3b179dc95d2_20 e c
example : tests check_e3b179dc95d2_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第二十八条（节选）　鼓励有关部门、单位和个人积极参与历史地名的研究、保护和宣传工作。
鼓励事项
-/
def check_9eac690d36ba_28 : Rule := ⟨.encourage, "", none, "有关部门、单位和个人积极参与历史地名的研究、保护和宣传工作"⟩
theorem rule_9eac690d36ba_28 (e : Evidence) (c : Claim) :
    review check_9eac690d36ba_28 e c = .matchesText ↔ applies check_9eac690d36ba_28 e c :=
  matches_iff check_9eac690d36ba_28 e c
example : tests check_9eac690d36ba_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第五十四条（节选）　鼓励供水企业对新建二次供水设施统建统管。
鼓励事项
-/
def check_b3d531296679_54 : Rule := ⟨.encourage, "", none, "供水企业对新建二次供水设施统建统管"⟩
theorem rule_b3d531296679_54 (e : Evidence) (c : Claim) :
    review check_b3d531296679_54 e c = .matchesText ↔ applies check_b3d531296679_54 e c :=
  matches_iff check_b3d531296679_54 e c
example : tests check_b3d531296679_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十九条（节选）　鼓励发展垂直绿化、平台绿化等多种形式的立体绿化。
鼓励事项
-/
def check_e4c762e9c138_19 : Rule := ⟨.encourage, "", none, "发展垂直绿化、平台绿化等多种形式的立体绿化"⟩
theorem rule_e4c762e9c138_19 (e : Evidence) (c : Claim) :
    review check_e4c762e9c138_19 e c = .matchesText ↔ applies check_e4c762e9c138_19 e c :=
  matches_iff check_e4c762e9c138_19 e c
example : tests check_e4c762e9c138_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第二十四条（节选）　鼓励优先使用节能环保型和新能源非道路移动机械。
鼓励事项
-/
def check_27e40f54ab2c_24 : Rule := ⟨.encourage, "", none, "优先使用节能环保型和新能源非道路移动机械"⟩
theorem rule_27e40f54ab2c_24 (e : Evidence) (c : Claim) :
    review check_27e40f54ab2c_24 e c = .matchesText ↔ applies check_27e40f54ab2c_24 e c :=
  matches_iff check_27e40f54ab2c_24 e c
example : tests check_27e40f54ab2c_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四条（节选）　鼓励劳动者自主创业、自谋职业。
鼓励事项
-/
def check_b867e2a67988_4 : Rule := ⟨.encourage, "", none, "劳动者自主创业、自谋职业"⟩
theorem rule_b867e2a67988_4 (e : Evidence) (c : Claim) :
    review check_b867e2a67988_4 e c = .matchesText ↔ applies check_b867e2a67988_4 e c :=
  matches_iff check_b867e2a67988_4 e c
example : tests check_b867e2a67988_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十七条（节选）　鼓励招标人采用评定分离方式确定中标人。
鼓励事项
-/
def check_ec59706402f5_37 : Rule := ⟨.encourage, "", none, "招标人采用评定分离方式确定中标人"⟩
theorem rule_ec59706402f5_37 (e : Evidence) (c : Claim) :
    review check_ec59706402f5_37 e c = .matchesText ↔ applies check_ec59706402f5_37 e c :=
  matches_iff check_ec59706402f5_37 e c
example : tests check_ec59706402f5_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三十二条（节选）　鼓励自媒体刊发、传播积极向上的文明用语、视频等宣传品。
鼓励事项
-/
def check_693b3424b1c4_32 : Rule := ⟨.encourage, "", none, "自媒体刊发、传播积极向上的文明用语、视频等宣传品"⟩
theorem rule_693b3424b1c4_32 (e : Evidence) (c : Claim) :
    review check_693b3424b1c4_32 e c = .matchesText ↔ applies check_693b3424b1c4_32 e c :=
  matches_iff check_693b3424b1c4_32 e c
example : tests check_693b3424b1c4_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第七条（节选）　鼓励社会力量建设气象科普场馆和设施。
鼓励事项
-/
def check_0b71e1d3bd4a_7 : Rule := ⟨.encourage, "", none, "社会力量建设气象科普场馆和设施"⟩
theorem rule_0b71e1d3bd4a_7 (e : Evidence) (c : Claim) :
    review check_0b71e1d3bd4a_7 e c = .matchesText ↔ applies check_0b71e1d3bd4a_7 e c :=
  matches_iff check_0b71e1d3bd4a_7 e c
example : tests check_0b71e1d3bd4a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十八条（节选）　鼓励利用无人机开展人工增雨、气象灾害调查评估、卫星遥感地面验证、应急处置调度等气象服务。
鼓励事项
-/
def check_0b71e1d3bd4a_18 : Rule := ⟨.encourage, "", none, "利用无人机开展人工增雨、气象灾害调查评估、卫星遥感地面验证、应急处置调度等气象服务"⟩
theorem rule_0b71e1d3bd4a_18 (e : Evidence) (c : Claim) :
    review check_0b71e1d3bd4a_18 e c = .matchesText ↔ applies check_0b71e1d3bd4a_18 e c :=
  matches_iff check_0b71e1d3bd4a_18 e c
example : tests check_0b71e1d3bd4a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十四条（节选）　鼓励机关、团体、企业、事业等单位及物业服务人减免本单位人员和服务对象电动自行车充电费用。
鼓励事项
-/
def check_fd4f3347fa18_14 : Rule := ⟨.encourage, "", none, "机关、团体、企业、事业等单位及物业服务人减免本单位人员和服务对象电动自行车充电费用"⟩
theorem rule_fd4f3347fa18_14 (e : Evidence) (c : Claim) :
    review check_fd4f3347fa18_14 e c = .matchesText ↔ applies check_fd4f3347fa18_14 e c :=
  matches_iff check_fd4f3347fa18_14 e c
example : tests check_fd4f3347fa18_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十五条（节选）　鼓励建筑产权单位、使用单位、管理单位和物业服务人按照有关技术标准设置电动自行车停放、充电场所。
鼓励事项
-/
def check_fd4f3347fa18_15 : Rule := ⟨.encourage, "", none, "建筑产权单位、使用单位、管理单位和物业服务人按照有关技术标准设置电动自行车停放、充电场所"⟩
theorem rule_fd4f3347fa18_15 (e : Evidence) (c : Claim) :
    review check_fd4f3347fa18_15 e c = .matchesText ↔ applies check_fd4f3347fa18_15 e c :=
  matches_iff check_fd4f3347fa18_15 e c
example : tests check_fd4f3347fa18_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十六条（节选）　鼓励电动自行车生产者、销售者采取以旧换新等方式回收废旧电动自行车。
鼓励事项
-/
def check_fd4f3347fa18_16 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新等方式回收废旧电动自行车"⟩
theorem rule_fd4f3347fa18_16 (e : Evidence) (c : Claim) :
    review check_fd4f3347fa18_16 e c = .matchesText ↔ applies check_fd4f3347fa18_16 e c :=
  matches_iff check_fd4f3347fa18_16 e c
example : tests check_fd4f3347fa18_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第二十一条（节选）　鼓励采用信息化、智能化物联网技术实现电动自行车数字化管理。
鼓励事项
-/
def check_fd4f3347fa18_21 : Rule := ⟨.encourage, "", none, "采用信息化、智能化物联网技术实现电动自行车数字化管理"⟩
theorem rule_fd4f3347fa18_21 (e : Evidence) (c : Claim) :
    review check_fd4f3347fa18_21 e c = .matchesText ↔ applies check_fd4f3347fa18_21 e c :=
  matches_iff check_fd4f3347fa18_21 e c
example : tests check_fd4f3347fa18_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十一条（节选）　鼓励和支持基层人民调解委员会聘任退休党员、政法工作者、教师以及优秀基层干部、退役军人和法律经济等领域的专家担任人民调解员。
鼓励与支持事项
-/
def check_926fa9078f70_41 : Rule := ⟨.both, "", none, "基层人民调解委员会聘任退休党员、政法工作者、教师以及优秀基层干部、退役军人和法律经济等领域的专家担任人民调解员"⟩
theorem rule_926fa9078f70_41 (e : Evidence) (c : Claim) :
    review check_926fa9078f70_41 e c = .matchesText ↔ applies check_926fa9078f70_41 e c :=
  matches_iff check_926fa9078f70_41 e c
example : tests check_926fa9078f70_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十四条（节选）　鼓励共产党员、人大代表、政协委员、共青团员参加村（社区）志愿服务。
鼓励事项
-/
def check_926fa9078f70_54 : Rule := ⟨.encourage, "", none, "共产党员、人大代表、政协委员、共青团员参加村（社区）志愿服务"⟩
theorem rule_926fa9078f70_54 (e : Evidence) (c : Claim) :
    review check_926fa9078f70_54 e c = .matchesText ↔ applies check_926fa9078f70_54 e c :=
  matches_iff check_926fa9078f70_54 e c
example : tests check_926fa9078f70_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十二条（节选）　本市鼓励科学技术人员深入基层从事技术开发、转化、推广等科学技术活动。
鼓励事项
-/
def check_adc4bb2b4d44_22 : Rule := ⟨.encourage, "本市", none, "科学技术人员深入基层从事技术开发、转化、推广等科学技术活动"⟩
theorem rule_adc4bb2b4d44_22 (e : Evidence) (c : Claim) :
    review check_adc4bb2b4d44_22 e c = .matchesText ↔ applies check_adc4bb2b4d44_22 e c :=
  matches_iff check_adc4bb2b4d44_22 e c
example : tests check_adc4bb2b4d44_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十四条（节选）　鼓励农村集体经济组织、新型农业经营主体和个人建设集雨水窖、水池、塘坝等蓄水工程。
鼓励事项
-/
def check_f1a076bad943_24 : Rule := ⟨.encourage, "", none, "农村集体经济组织、新型农业经营主体和个人建设集雨水窖、水池、塘坝等蓄水工程"⟩
theorem rule_f1a076bad943_24 (e : Evidence) (c : Claim) :
    review check_f1a076bad943_24 e c = .matchesText ↔ applies check_f1a076bad943_24 e c :=
  matches_iff check_f1a076bad943_24 e c
example : tests check_f1a076bad943_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第七条（节选）　鼓励自然人、法人和其他组织依法通过捐赠、资助、志愿服务等方式参与文化轴带保护工作。
鼓励事项
-/
def check_81a747b44da5_7 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织依法通过捐赠、资助、志愿服务等方式参与文化轴带保护工作"⟩
theorem rule_81a747b44da5_7 (e : Evidence) (c : Claim) :
    review check_81a747b44da5_7 e c = .matchesText ↔ applies check_81a747b44da5_7 e c :=
  matches_iff check_81a747b44da5_7 e c
example : tests check_81a747b44da5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二十一条（节选）　鼓励自然人、法人和其他组织参与开发具有特色的文化产品和公共文化服务。
鼓励事项
-/
def check_81a747b44da5_21 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织参与开发具有特色的文化产品和公共文化服务"⟩
theorem rule_81a747b44da5_21 (e : Evidence) (c : Claim) :
    review check_81a747b44da5_21 e c = .matchesText ↔ applies check_81a747b44da5_21 e c :=
  matches_iff check_81a747b44da5_21 e c
example : tests check_81a747b44da5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第二十四条（节选）　鼓励公民参与学习和掌握医疗急救知识与技能。
鼓励事项
-/
def check_46212efc5109_24 : Rule := ⟨.encourage, "", none, "公民参与学习和掌握医疗急救知识与技能"⟩
theorem rule_46212efc5109_24 (e : Evidence) (c : Claim) :
    review check_46212efc5109_24 e c = .matchesText ↔ applies check_46212efc5109_24 e c :=
  matches_iff check_46212efc5109_24 e c
example : tests check_46212efc5109_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十一条（节选）　鼓励社会资本参与投资建设开发区公共服务、基础设施、特色产业园等项目。
鼓励事项
-/
def check_0cf026b22bab_21 : Rule := ⟨.encourage, "", none, "社会资本参与投资建设开发区公共服务、基础设施、特色产业园等项目"⟩
theorem rule_0cf026b22bab_21 (e : Evidence) (c : Claim) :
    review check_0cf026b22bab_21 e c = .matchesText ↔ applies check_0cf026b22bab_21 e c :=
  matches_iff check_0cf026b22bab_21 e c
example : tests check_0cf026b22bab_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
