import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十八条（节选）　鼓励发掘、收集、整理、研究和利用与历史文化名城相关的历史沿革、风物特产、传统地名、环境风貌、民风民俗等文化遗产资源。
鼓励事项
-/
def check_44cd8f29d895_38 : Rule := ⟨.encourage, "", none, "发掘、收集、整理、研究和利用与历史文化名城相关的历史沿革、风物特产、传统地名、环境风貌、民风民俗等文化遗产资源"⟩
theorem rule_44cd8f29d895_38 (e : Evidence) (c : Claim) :
    review check_44cd8f29d895_38 e c = .matchesText ↔ applies check_44cd8f29d895_38 e c :=
  matches_iff check_44cd8f29d895_38 e c
example : tests check_44cd8f29d895_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第七条（节选）　支持法律规定的机关和有关组织依法提起凤凰山公园生态环境保护、红色文化保护等方面的公益诉讼。
支持事项
-/
def check_7f17e2c29315_7 : Rule := ⟨.support, "", none, "法律规定的机关和有关组织依法提起凤凰山公园生态环境保护、红色文化保护等方面的公益诉讼"⟩
theorem rule_7f17e2c29315_7 (e : Evidence) (c : Claim) :
    review check_7f17e2c29315_7 e c = .matchesText ↔ applies check_7f17e2c29315_7 e c :=
  matches_iff check_7f17e2c29315_7 e c
example : tests check_7f17e2c29315_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第八条（节选）　鼓励公职人员、教育工作者、社会公众人物在制止餐饮浪费中发挥表率作用。
鼓励事项
-/
def check_ae4a7c487d4c_8 : Rule := ⟨.encourage, "", none, "公职人员、教育工作者、社会公众人物在制止餐饮浪费中发挥表率作用"⟩
theorem rule_ae4a7c487d4c_8 (e : Evidence) (c : Claim) :
    review check_ae4a7c487d4c_8 e c = .matchesText ↔ applies check_ae4a7c487d4c_8 e c :=
  matches_iff check_ae4a7c487d4c_8 e c
example : tests check_ae4a7c487d4c_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第六条（节选）　支持法律规定的机关和有关组织依法提起城市绿化方面的公益诉讼。
支持事项
-/
def check_1ee5a8e4eebe_6 : Rule := ⟨.support, "", none, "法律规定的机关和有关组织依法提起城市绿化方面的公益诉讼"⟩
theorem rule_1ee5a8e4eebe_6 (e : Evidence) (c : Claim) :
    review check_1ee5a8e4eebe_6 e c = .matchesText ↔ applies check_1ee5a8e4eebe_6 e c :=
  matches_iff check_1ee5a8e4eebe_6 e c
example : tests check_1ee5a8e4eebe_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第二十二条（节选）　鼓励桥梁绿化、水体绿化、墙体绿化、护坡绿化、屋顶绿化等多种形式的立体绿化。
鼓励事项
-/
def check_1ee5a8e4eebe_22 : Rule := ⟨.encourage, "", none, "桥梁绿化、水体绿化、墙体绿化、护坡绿化、屋顶绿化等多种形式的立体绿化"⟩
theorem rule_1ee5a8e4eebe_22 (e : Evidence) (c : Claim) :
    review check_1ee5a8e4eebe_22 e c = .matchesText ↔ applies check_1ee5a8e4eebe_22 e c :=
  matches_iff check_1ee5a8e4eebe_22 e c
example : tests check_1ee5a8e4eebe_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十三条（节选）　鼓励单位和个人依法将闲置的房屋、场地和设施用于开展居家养老服务。
鼓励事项
-/
def check_512b1c21eed5_13 : Rule := ⟨.encourage, "", none, "单位和个人依法将闲置的房屋、场地和设施用于开展居家养老服务"⟩
theorem rule_512b1c21eed5_13 (e : Evidence) (c : Claim) :
    review check_512b1c21eed5_13 e c = .matchesText ↔ applies check_512b1c21eed5_13 e c :=
  matches_iff check_512b1c21eed5_13 e c
example : tests check_512b1c21eed5_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十三条（节选）　鼓励和支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式。
鼓励与支持事项
-/
def check_512b1c21eed5_23 : Rule := ⟨.both, "", none, "发展邻里互助、亲友相助、志愿服务等互助养老服务模式"⟩
theorem rule_512b1c21eed5_23 (e : Evidence) (c : Claim) :
    review check_512b1c21eed5_23 e c = .matchesText ↔ applies check_512b1c21eed5_23 e c :=
  matches_iff check_512b1c21eed5_23 e c
example : tests check_512b1c21eed5_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第三十二条（节选）　鼓励和支持法律规定的机关和有关组织通过环境公益诉讼对市辖区集中式饮用水水源保护工作实施监督。
鼓励与支持事项
-/
def check_45ea263bbe27_32 : Rule := ⟨.both, "", none, "法律规定的机关和有关组织通过环境公益诉讼对市辖区集中式饮用水水源保护工作实施监督"⟩
theorem rule_45ea263bbe27_32 (e : Evidence) (c : Claim) :
    review check_45ea263bbe27_32 e c = .matchesText ↔ applies check_45ea263bbe27_32 e c :=
  matches_iff check_45ea263bbe27_32 e c
example : tests check_45ea263bbe27_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第八条（节选）　鼓励和支持法律规定的机关和组织对破坏海龙屯遗址、资源、环境等行为提起公益诉讼。
鼓励与支持事项
-/
def check_8fba0bbacc4f_8 : Rule := ⟨.both, "", none, "法律规定的机关和组织对破坏海龙屯遗址、资源、环境等行为提起公益诉讼"⟩
theorem rule_8fba0bbacc4f_8 (e : Evidence) (c : Claim) :
    review check_8fba0bbacc4f_8 e c = .matchesText ↔ applies check_8fba0bbacc4f_8 e c :=
  matches_iff check_8fba0bbacc4f_8 e c
example : tests check_8fba0bbacc4f_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十四条（节选）　支持种子企业培育具有自主知识产权的优良品种。
支持事项
-/
def check_6e353f3c5383_24 : Rule := ⟨.support, "", none, "种子企业培育具有自主知识产权的优良品种"⟩
theorem rule_6e353f3c5383_24 (e : Evidence) (c : Claim) :
    review check_6e353f3c5383_24 e c = .matchesText ↔ applies check_6e353f3c5383_24 e c :=
  matches_iff check_6e353f3c5383_24 e c
example : tests check_6e353f3c5383_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十八条（节选）　鼓励合理利用红色文化遗存。
鼓励事项
-/
def check_450d4ff73c7e_18 : Rule := ⟨.encourage, "", none, "合理利用红色文化遗存"⟩
theorem rule_450d4ff73c7e_18 (e : Evidence) (c : Claim) :
    review check_450d4ff73c7e_18 e c = .matchesText ↔ applies check_450d4ff73c7e_18 e c :=
  matches_iff check_450d4ff73c7e_18 e c
example : tests check_450d4ff73c7e_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第九条（节选）　鼓励和支持红高粱协会、商会等社会团体协调相关市场主体共同制定满足市场和创新需要的团体标准。
鼓励与支持事项
-/
def check_784c67c78cf2_9 : Rule := ⟨.both, "", none, "红高粱协会、商会等社会团体协调相关市场主体共同制定满足市场和创新需要的团体标准"⟩
theorem rule_784c67c78cf2_9 (e : Evidence) (c : Claim) :
    review check_784c67c78cf2_9 e c = .matchesText ↔ applies check_784c67c78cf2_9 e c :=
  matches_iff check_784c67c78cf2_9 e c
example : tests check_784c67c78cf2_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十条（节选）　鼓励和支持红高粱保护机构、行业协会和企业申请红高粱有关集体商标、证明商标。
鼓励与支持事项
-/
def check_784c67c78cf2_10 : Rule := ⟨.both, "", none, "红高粱保护机构、行业协会和企业申请红高粱有关集体商标、证明商标"⟩
theorem rule_784c67c78cf2_10 (e : Evidence) (c : Claim) :
    review check_784c67c78cf2_10 e c = .matchesText ↔ applies check_784c67c78cf2_10 e c :=
  matches_iff check_784c67c78cf2_10 e c
example : tests check_784c67c78cf2_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十一条（节选）　鼓励和支持企业、科研机构、高等院校等单位和个人开展新品种选育研究工作。
鼓励与支持事项
-/
def check_784c67c78cf2_11 : Rule := ⟨.both, "", none, "企业、科研机构、高等院校等单位和个人开展新品种选育研究工作"⟩
theorem rule_784c67c78cf2_11 (e : Evidence) (c : Claim) :
    review check_784c67c78cf2_11 e c = .matchesText ↔ applies check_784c67c78cf2_11 e c :=
  matches_iff check_784c67c78cf2_11 e c
example : tests check_784c67c78cf2_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
