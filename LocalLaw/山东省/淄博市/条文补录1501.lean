import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第十五条（节选）　鼓励养犬人为饲养的犬只实施绝育。
鼓励事项
-/
def check_6b7c0005acd7_15 : Rule := ⟨.encourage, "", none, "养犬人为饲养的犬只实施绝育"⟩
theorem rule_6b7c0005acd7_15 (e : Evidence) (c : Claim) :
    review check_6b7c0005acd7_15 e c = .matchesText ↔ applies check_6b7c0005acd7_15 e c :=
  matches_iff check_6b7c0005acd7_15 e c
example : tests check_6b7c0005acd7_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第九条（节选）　鼓励采用先进技术对地下管线进行标识、定位和探测。
鼓励事项
-/
def check_c7fd25d443ef_9 : Rule := ⟨.encourage, "", none, "采用先进技术对地下管线进行标识、定位和探测"⟩
theorem rule_c7fd25d443ef_9 (e : Evidence) (c : Claim) :
    review check_c7fd25d443ef_9 e c = .matchesText ↔ applies check_c7fd25d443ef_9 e c :=
  matches_iff check_c7fd25d443ef_9 e c
example : tests check_c7fd25d443ef_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三十九条（节选）　鼓励入廊管线产权单位、管理单位优先参与管廊投资建设和运营管理。
鼓励事项
-/
def check_c7fd25d443ef_39 : Rule := ⟨.encourage, "", none, "入廊管线产权单位、管理单位优先参与管廊投资建设和运营管理"⟩
theorem rule_c7fd25d443ef_39 (e : Evidence) (c : Claim) :
    review check_c7fd25d443ef_39 e c = .matchesText ↔ applies check_c7fd25d443ef_39 e c :=
  matches_iff check_c7fd25d443ef_39 e c
example : tests check_c7fd25d443ef_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第十九条（节选）　鼓励单位和个人向方志馆捐赠地方史志文献。
鼓励事项
-/
def check_8b1025dee55c_19 : Rule := ⟨.encourage, "", none, "单位和个人向方志馆捐赠地方史志文献"⟩
theorem rule_8b1025dee55c_19 (e : Evidence) (c : Claim) :
    review check_8b1025dee55c_19 e c = .matchesText ↔ applies check_8b1025dee55c_19 e c :=
  matches_iff check_8b1025dee55c_19 e c
example : tests check_8b1025dee55c_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十四条（节选）　支持具备资质的各类经营主体参与老年助餐服务。
支持事项
-/
def check_027ede070cb1_24 : Rule := ⟨.support, "", none, "具备资质的各类经营主体参与老年助餐服务"⟩
theorem rule_027ede070cb1_24 (e : Evidence) (c : Claim) :
    review check_027ede070cb1_24 e c = .matchesText ↔ applies check_027ede070cb1_24 e c :=
  matches_iff check_027ede070cb1_24 e c
example : tests check_027ede070cb1_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十条（节选）　鼓励专业性能源管理单位参与城市道路照明设施管理。
鼓励事项
-/
def check_a706f4520460_30 : Rule := ⟨.encourage, "", none, "专业性能源管理单位参与城市道路照明设施管理"⟩
theorem rule_a706f4520460_30 (e : Evidence) (c : Claim) :
    review check_a706f4520460_30 e c = .matchesText ↔ applies check_a706f4520460_30 e c :=
  matches_iff check_a706f4520460_30 e c
example : tests check_a706f4520460_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十四条（节选）　鼓励社会组织、个人对志愿服务组织和志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_f9c9473f78d8_24 : Rule := ⟨.encourage, "", none, "社会组织、个人对志愿服务组织和志愿服务活动进行捐赠、资助"⟩
theorem rule_f9c9473f78d8_24 (e : Evidence) (c : Claim) :
    review check_f9c9473f78d8_24 e c = .matchesText ↔ applies check_f9c9473f78d8_24 e c :=
  matches_iff check_f9c9473f78d8_24 e c
example : tests check_f9c9473f78d8_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十一条（节选）　鼓励房地产开发企业设立物业质量保修金或者投保房屋质量责任保险。
鼓励事项
-/
def check_a18af50f8859_31 : Rule := ⟨.encourage, "", none, "房地产开发企业设立物业质量保修金或者投保房屋质量责任保险"⟩
theorem rule_a18af50f8859_31 (e : Evidence) (c : Claim) :
    review check_a18af50f8859_31 e c = .matchesText ↔ applies check_a18af50f8859_31 e c :=
  matches_iff check_a18af50f8859_31 e c
example : tests check_a18af50f8859_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十八条（节选）　鼓励非国有博物馆、纪念馆、展览馆免费向社会开放。
鼓励事项
-/
def check_da961abc1585_28 : Rule := ⟨.encourage, "", none, "非国有博物馆、纪念馆、展览馆免费向社会开放"⟩
theorem rule_da961abc1585_28 (e : Evidence) (c : Claim) :
    review check_da961abc1585_28 e c = .matchesText ↔ applies check_da961abc1585_28 e c :=
  matches_iff check_da961abc1585_28 e c
example : tests check_da961abc1585_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第六条（节选）　鼓励物业服务人加入行业协会。
鼓励事项
-/
def check_a19fcb1ab656_6 : Rule := ⟨.encourage, "", none, "物业服务人加入行业协会"⟩
theorem rule_a19fcb1ab656_6 (e : Evidence) (c : Claim) :
    review check_a19fcb1ab656_6 e c = .matchesText ↔ applies check_a19fcb1ab656_6 e c :=
  matches_iff check_a19fcb1ab656_6 e c
example : tests check_a19fcb1ab656_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第六条（节选）　鼓励电梯生产、使用管理、维护保养和检验检测机构等单位投保电梯安全责任保险。
鼓励事项
-/
def check_67190466cbb5_6 : Rule := ⟨.encourage, "", none, "电梯生产、使用管理、维护保养和检验检测机构等单位投保电梯安全责任保险"⟩
theorem rule_67190466cbb5_6 (e : Evidence) (c : Claim) :
    review check_67190466cbb5_6 e c = .matchesText ↔ applies check_67190466cbb5_6 e c :=
  matches_iff check_67190466cbb5_6 e c
example : tests check_67190466cbb5_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第七条（节选）　鼓励电梯生产、使用管理、维护保养和检验检测机构等单位运用信息化技术对电梯安全运行、维护保养等实施管理和服务。
鼓励事项
-/
def check_67190466cbb5_7 : Rule := ⟨.encourage, "", none, "电梯生产、使用管理、维护保养和检验检测机构等单位运用信息化技术对电梯安全运行、维护保养等实施管理和服务"⟩
theorem rule_67190466cbb5_7 (e : Evidence) (c : Claim) :
    review check_67190466cbb5_7 e c = .matchesText ↔ applies check_67190466cbb5_7 e c :=
  matches_iff check_67190466cbb5_7 e c
example : tests check_67190466cbb5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十一条（节选）　鼓励住宅电梯配备视频监控设施。
鼓励事项
-/
def check_67190466cbb5_11 : Rule := ⟨.encourage, "", none, "住宅电梯配备视频监控设施"⟩
theorem rule_67190466cbb5_11 (e : Evidence) (c : Claim) :
    review check_67190466cbb5_11 e c = .matchesText ↔ applies check_67190466cbb5_11 e c :=
  matches_iff check_67190466cbb5_11 e c
example : tests check_67190466cbb5_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十五条（节选）　鼓励当事人优先通过协商自行达成和解；
鼓励事项
-/
def check_20d9fd2edc59_25 : Rule := ⟨.encourage, "", none, "当事人优先通过协商自行达成和解"⟩
theorem rule_20d9fd2edc59_25 (e : Evidence) (c : Claim) :
    review check_20d9fd2edc59_25 e c = .matchesText ↔ applies check_20d9fd2edc59_25 e c :=
  matches_iff check_20d9fd2edc59_25 e c
example : tests check_20d9fd2edc59_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十八条（节选）　鼓励支持行业性、专业性调解组织和社会工作服务机构以及心理健康服务、社会帮扶、公益服务等社会力量入驻社会治安综合治理中心。
鼓励与支持事项
-/
def check_20d9fd2edc59_38 : Rule := ⟨.both, "", none, "行业性、专业性调解组织和社会工作服务机构以及心理健康服务、社会帮扶、公益服务等社会力量入驻社会治安综合治理中心"⟩
theorem rule_20d9fd2edc59_38 (e : Evidence) (c : Claim) :
    review check_20d9fd2edc59_38 e c = .matchesText ↔ applies check_20d9fd2edc59_38 e c :=
  matches_iff check_20d9fd2edc59_38 e c
example : tests check_20d9fd2edc59_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二十一条（节选）　鼓励社会力量投资建设具有陶瓷琉璃文化特色的博物馆、展览馆、研学基地、主题酒店等。
鼓励事项
-/
def check_d51f1da6bd51_21 : Rule := ⟨.encourage, "", none, "社会力量投资建设具有陶瓷琉璃文化特色的博物馆、展览馆、研学基地、主题酒店等"⟩
theorem rule_d51f1da6bd51_21 (e : Evidence) (c : Claim) :
    review check_d51f1da6bd51_21 e c = .matchesText ↔ applies check_d51f1da6bd51_21 e c :=
  matches_iff check_d51f1da6bd51_21 e c
example : tests check_d51f1da6bd51_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
