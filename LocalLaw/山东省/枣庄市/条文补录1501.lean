import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第二十六条（节选）　鼓励和支持保险机构根据企业技术改造的需要开发保险品种。
鼓励与支持事项
-/
def check_0d83127593f6_26 : Rule := ⟨.both, "", none, "保险机构根据企业技术改造的需要开发保险品种"⟩
theorem rule_0d83127593f6_26 (e : Evidence) (c : Claim) :
    review check_0d83127593f6_26 e c = .matchesText ↔ applies check_0d83127593f6_26 e c :=
  matches_iff check_0d83127593f6_26 e c
example : tests check_0d83127593f6_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十三条（节选）　鼓励和支持传统建筑工匠开展技艺传承活动。
鼓励与支持事项
-/
def check_0d3a89d2005b_23 : Rule := ⟨.both, "", none, "传统建筑工匠开展技艺传承活动"⟩
theorem rule_0d3a89d2005b_23 (e : Evidence) (c : Claim) :
    review check_0d3a89d2005b_23 e c = .matchesText ↔ applies check_0d3a89d2005b_23 e c :=
  matches_iff check_0d3a89d2005b_23 e c
example : tests check_0d3a89d2005b_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十一条（节选）　鼓励在停车供需矛盾突出的区域建设停车楼、机械式立体停车场等集约化停车设施。
鼓励事项
-/
def check_69a74300a38c_11 : Rule := ⟨.encourage, "", none, "在停车供需矛盾突出的区域建设停车楼、机械式立体停车场等集约化停车设施"⟩
theorem rule_69a74300a38c_11 (e : Evidence) (c : Claim) :
    review check_69a74300a38c_11 e c = .matchesText ↔ applies check_69a74300a38c_11 e c :=
  matches_iff check_69a74300a38c_11 e c
example : tests check_69a74300a38c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第二十二条（节选）　鼓励机关事业单位的停车场向社会错时免费开放。
鼓励事项
-/
def check_69a74300a38c_22 : Rule := ⟨.encourage, "", none, "机关事业单位的停车场向社会错时免费开放"⟩
theorem rule_69a74300a38c_22 (e : Evidence) (c : Claim) :
    review check_69a74300a38c_22 e c = .matchesText ↔ applies check_69a74300a38c_22 e c :=
  matches_iff check_69a74300a38c_22 e c
example : tests check_69a74300a38c_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第十四条（节选）　鼓励社会力量捐资保护、认养古树名木。
鼓励事项
-/
def check_2063620f0223_14 : Rule := ⟨.encourage, "", none, "社会力量捐资保护、认养古树名木"⟩
theorem rule_2063620f0223_14 (e : Evidence) (c : Claim) :
    review check_2063620f0223_14 e c = .matchesText ↔ applies check_2063620f0223_14 e c :=
  matches_iff check_2063620f0223_14 e c
example : tests check_2063620f0223_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第四条（节选）　鼓励相关村民委员会、居民委员会将大运河文化遗产保护事项纳入村规民约、居民公约。
鼓励事项
-/
def check_fbddfb168f8a_4 : Rule := ⟨.encourage, "", none, "相关村民委员会、居民委员会将大运河文化遗产保护事项纳入村规民约、居民公约"⟩
theorem rule_fbddfb168f8a_4 (e : Evidence) (c : Claim) :
    review check_fbddfb168f8a_4 e c = .matchesText ↔ applies check_fbddfb168f8a_4 e c :=
  matches_iff check_fbddfb168f8a_4 e c
example : tests check_fbddfb168f8a_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第八条（节选）　鼓励开展大运河文化遗产保护志愿服务活动。
鼓励事项
-/
def check_fbddfb168f8a_8 : Rule := ⟨.encourage, "", none, "开展大运河文化遗产保护志愿服务活动"⟩
theorem rule_fbddfb168f8a_8 (e : Evidence) (c : Claim) :
    review check_fbddfb168f8a_8 e c = .matchesText ↔ applies check_fbddfb168f8a_8 e c :=
  matches_iff check_fbddfb168f8a_8 e c
example : tests check_fbddfb168f8a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十七条（节选）　鼓励将具有大运河文化遗产特色的经典性元素、标志性符号合理应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名。
鼓励事项
-/
def check_fbddfb168f8a_37 : Rule := ⟨.encourage, "", none, "将具有大运河文化遗产特色的经典性元素、标志性符号合理应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名"⟩
theorem rule_fbddfb168f8a_37 (e : Evidence) (c : Claim) :
    review check_fbddfb168f8a_37 e c = .matchesText ↔ applies check_fbddfb168f8a_37 e c :=
  matches_iff check_fbddfb168f8a_37 e c
example : tests check_fbddfb168f8a_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十二条（节选）　鼓励和支持制定行业优质服务标准。
鼓励与支持事项
-/
def check_47f0f1481999_22 : Rule := ⟨.both, "", none, "制定行业优质服务标准"⟩
theorem rule_47f0f1481999_22 (e : Evidence) (c : Claim) :
    review check_47f0f1481999_22 e c = .matchesText ↔ applies check_47f0f1481999_22 e c :=
  matches_iff check_47f0f1481999_22 e c
example : tests check_47f0f1481999_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十条（节选）　鼓励公民对不文明行为进行劝导。
鼓励事项
-/
def check_47f0f1481999_30 : Rule := ⟨.encourage, "", none, "公民对不文明行为进行劝导"⟩
theorem rule_47f0f1481999_30 (e : Evidence) (c : Claim) :
    review check_47f0f1481999_30 e c = .matchesText ↔ applies check_47f0f1481999_30 e c :=
  matches_iff check_47f0f1481999_30 e c
example : tests check_47f0f1481999_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十一条（节选）　鼓励电梯生产、使用、维护保养等单位和检验、检测机构投保电梯安全责任保险。
鼓励事项
-/
def check_89b9dfa76827_11 : Rule := ⟨.encourage, "", none, "电梯生产、使用、维护保养等单位和检验、检测机构投保电梯安全责任保险"⟩
theorem rule_89b9dfa76827_11 (e : Evidence) (c : Claim) :
    review check_89b9dfa76827_11 e c = .matchesText ↔ applies check_89b9dfa76827_11 e c :=
  matches_iff check_89b9dfa76827_11 e c
example : tests check_89b9dfa76827_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第二十条（节选）　鼓励支持住宅小区电梯配备视频监控设施。
鼓励与支持事项
-/
def check_89b9dfa76827_20 : Rule := ⟨.both, "", none, "住宅小区电梯配备视频监控设施"⟩
theorem rule_89b9dfa76827_20 (e : Evidence) (c : Claim) :
    review check_89b9dfa76827_20 e c = .matchesText ↔ applies check_89b9dfa76827_20 e c :=
  matches_iff check_89b9dfa76827_20 e c
example : tests check_89b9dfa76827_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第十二条（节选）　鼓励将石榴树作为景观树在城市出入口、景区、公园、绿化带、住宅小区、办公区等区域种植。
鼓励事项
-/
def check_48e95e2d42da_12 : Rule := ⟨.encourage, "", none, "将石榴树作为景观树在城市出入口、景区、公园、绿化带、住宅小区、办公区等区域种植"⟩
theorem rule_48e95e2d42da_12 (e : Evidence) (c : Claim) :
    review check_48e95e2d42da_12 e c = .matchesText ↔ applies check_48e95e2d42da_12 e c :=
  matches_iff check_48e95e2d42da_12 e c
example : tests check_48e95e2d42da_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十五条（节选）　鼓励有条件的博物馆、文化馆等开设石榴专题展览。
鼓励事项
-/
def check_48e95e2d42da_35 : Rule := ⟨.encourage, "", some "有条件的", "博物馆、文化馆等开设石榴专题展览"⟩
theorem rule_48e95e2d42da_35 (e : Evidence) (c : Claim) :
    review check_48e95e2d42da_35 e c = .matchesText ↔ applies check_48e95e2d42da_35 e c :=
  matches_iff check_48e95e2d42da_35 e c
example : tests check_48e95e2d42da_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十一条（节选）　鼓励单位和个人以投资融资、土地流转、企业联合等方式参与石榴产业发展。
鼓励事项
-/
def check_48e95e2d42da_41 : Rule := ⟨.encourage, "", none, "单位和个人以投资融资、土地流转、企业联合等方式参与石榴产业发展"⟩
theorem rule_48e95e2d42da_41 (e : Evidence) (c : Claim) :
    review check_48e95e2d42da_41 e c = .matchesText ↔ applies check_48e95e2d42da_41 e c :=
  matches_iff check_48e95e2d42da_41 e c
example : tests check_48e95e2d42da_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第八条（节选）　鼓励社会力量通过捐赠等方式参与网格化服务管理工作。
鼓励事项
-/
def check_6cfade724379_8 : Rule := ⟨.encourage, "", none, "社会力量通过捐赠等方式参与网格化服务管理工作"⟩
theorem rule_6cfade724379_8 (e : Evidence) (c : Claim) :
    review check_6cfade724379_8 e c = .matchesText ↔ applies check_6cfade724379_8 e c :=
  matches_iff check_6cfade724379_8 e c
example : tests check_6cfade724379_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十四条（节选）　鼓励锂电企业开展锂电产品检验检测以及认证平台建设。
鼓励事项
-/
def check_b0b9e1d36b95_14 : Rule := ⟨.encourage, "", none, "锂电企业开展锂电产品检验检测以及认证平台建设"⟩
theorem rule_b0b9e1d36b95_14 (e : Evidence) (c : Claim) :
    review check_b0b9e1d36b95_14 e c = .matchesText ↔ applies check_b0b9e1d36b95_14 e c :=
  matches_iff check_b0b9e1d36b95_14 e c
example : tests check_b0b9e1d36b95_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十三条（节选）　鼓励金融机构为锂电企业提供以应收账款、知识产权、订单、仓单、存货、机器设备等权利或者动产为担保品的担保融资。
鼓励事项
-/
def check_b0b9e1d36b95_33 : Rule := ⟨.encourage, "", none, "金融机构为锂电企业提供以应收账款、知识产权、订单、仓单、存货、机器设备等权利或者动产为担保品的担保融资"⟩
theorem rule_b0b9e1d36b95_33 (e : Evidence) (c : Claim) :
    review check_b0b9e1d36b95_33 e c = .matchesText ↔ applies check_b0b9e1d36b95_33 e c :=
  matches_iff check_b0b9e1d36b95_33 e c
example : tests check_b0b9e1d36b95_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
