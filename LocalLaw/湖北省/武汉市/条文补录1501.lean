import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十四条（节选）　支持通过兼并、收购、重组、联盟等方式培育有核心产品、成长性好、竞争力强的经营性人力资源服务机构。
支持事项
-/
def check_c217686a9158_14 : Rule := ⟨.support, "", none, "通过兼并、收购、重组、联盟等方式培育有核心产品、成长性好、竞争力强的经营性人力资源服务机构"⟩
theorem rule_c217686a9158_14 (e : Evidence) (c : Claim) :
    review check_c217686a9158_14 e c = .matchesText ↔ applies check_c217686a9158_14 e c :=
  matches_iff check_c217686a9158_14 e c
example : tests check_c217686a9158_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十九条（节选）　支持举办国际性人力资源发展论坛、博览会、展会等活动。
支持事项
-/
def check_c217686a9158_19 : Rule := ⟨.support, "", none, "举办国际性人力资源发展论坛、博览会、展会等活动"⟩
theorem rule_c217686a9158_19 (e : Evidence) (c : Claim) :
    review check_c217686a9158_19 e c = .matchesText ↔ applies check_c217686a9158_19 e c :=
  matches_iff check_c217686a9158_19 e c
example : tests check_c217686a9158_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三十七条（节选）　鼓励将闲置的商业办公用房、工业厂房等非住宅房屋依法改建为租赁住房。
鼓励事项
-/
def check_6d3113ccfabc_37 : Rule := ⟨.encourage, "", none, "将闲置的商业办公用房、工业厂房等非住宅房屋依法改建为租赁住房"⟩
theorem rule_6d3113ccfabc_37 (e : Evidence) (c : Claim) :
    review check_6d3113ccfabc_37 e c = .matchesText ↔ applies check_6d3113ccfabc_37 e c :=
  matches_iff check_6d3113ccfabc_37 e c
example : tests check_6d3113ccfabc_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三十八条（节选）　鼓励出租人、承租人投保租赁住房财产保险、人身意外保险。
鼓励事项
-/
def check_6d3113ccfabc_38 : Rule := ⟨.encourage, "", none, "出租人、承租人投保租赁住房财产保险、人身意外保险"⟩
theorem rule_6d3113ccfabc_38 (e : Evidence) (c : Claim) :
    review check_6d3113ccfabc_38 e c = .matchesText ↔ applies check_6d3113ccfabc_38 e c :=
  matches_iff check_6d3113ccfabc_38 e c
example : tests check_6d3113ccfabc_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第五十条（节选）　鼓励建设单位委托供水单位统一建设二次供水设施。
鼓励事项
-/
def check_91bbf04d9f30_50 : Rule := ⟨.encourage, "", none, "建设单位委托供水单位统一建设二次供水设施"⟩
theorem rule_91bbf04d9f30_50 (e : Evidence) (c : Claim) :
    review check_91bbf04d9f30_50 e c = .matchesText ↔ applies check_91bbf04d9f30_50 e c :=
  matches_iff check_91bbf04d9f30_50 e c
example : tests check_91bbf04d9f30_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第四条（节选）　鼓励和支持国内外单位和个人来本市实施科技成果转化。
鼓励与支持事项
-/
def check_ce65f8a77d3f_4 : Rule := ⟨.both, "", none, "国内外单位和个人来本市实施科技成果转化"⟩
theorem rule_ce65f8a77d3f_4 (e : Evidence) (c : Claim) :
    review check_ce65f8a77d3f_4 e c = .matchesText ↔ applies check_ce65f8a77d3f_4 e c :=
  matches_iff check_ce65f8a77d3f_4 e c
example : tests check_ce65f8a77d3f_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十一条（节选）　鼓励研究开发机构、院校和生产企业联合开发新产品；
鼓励事项
-/
def check_ce65f8a77d3f_11 : Rule := ⟨.encourage, "", none, "研究开发机构、院校和生产企业联合开发新产品"⟩
theorem rule_ce65f8a77d3f_11 (e : Evidence) (c : Claim) :
    review check_ce65f8a77d3f_11 e c = .matchesText ↔ applies check_ce65f8a77d3f_11 e c :=
  matches_iff check_ce65f8a77d3f_11 e c
example : tests check_ce65f8a77d3f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十九条（节选）　鼓励企业增加用于科技成果购买、中试及商品化等科技成果转化活动的费用。
鼓励事项
-/
def check_ce65f8a77d3f_19 : Rule := ⟨.encourage, "", none, "企业增加用于科技成果购买、中试及商品化等科技成果转化活动的费用"⟩
theorem rule_ce65f8a77d3f_19 (e : Evidence) (c : Claim) :
    review check_ce65f8a77d3f_19 e c = .matchesText ↔ applies check_ce65f8a77d3f_19 e c :=
  matches_iff check_ce65f8a77d3f_19 e c
example : tests check_ce65f8a77d3f_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第九条（节选）　鼓励优先采购革命老区农产品。
鼓励事项
-/
def check_c3fad2fc045b_9 : Rule := ⟨.encourage, "", none, "优先采购革命老区农产品"⟩
theorem rule_c3fad2fc045b_9 (e : Evidence) (c : Claim) :
    review check_c3fad2fc045b_9 e c = .matchesText ↔ applies check_c3fad2fc045b_9 e c :=
  matches_iff check_c3fad2fc045b_9 e c
example : tests check_c3fad2fc045b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十一条（节选）　支持符合条件的涉农企业发行债券；
支持事项
-/
def check_c3fad2fc045b_21 : Rule := ⟨.support, "", some "符合条件的", "涉农企业发行债券"⟩
theorem rule_c3fad2fc045b_21 (e : Evidence) (c : Claim) :
    review check_c3fad2fc045b_21 e c = .matchesText ↔ applies check_c3fad2fc045b_21 e c :=
  matches_iff check_c3fad2fc045b_21 e c
example : tests check_c3fad2fc045b_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十三条（节选）　支持利用集体建设用地和闲置的农民房屋、校舍、厂房、公共设施等资源建设养老服务设施。
支持事项
-/
def check_44df46b30abd_13 : Rule := ⟨.support, "", none, "利用集体建设用地和闲置的农民房屋、校舍、厂房、公共设施等资源建设养老服务设施"⟩
theorem rule_44df46b30abd_13 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_13 e c = .matchesText ↔ applies check_44df46b30abd_13 e c :=
  matches_iff check_44df46b30abd_13 e c
example : tests check_44df46b30abd_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十三条（节选）　支持老年人家庭进行日常生活设施适老化改造。
支持事项
-/
def check_44df46b30abd_23 : Rule := ⟨.support, "", none, "老年人家庭进行日常生活设施适老化改造"⟩
theorem rule_44df46b30abd_23 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_23 e c = .matchesText ↔ applies check_44df46b30abd_23 e c :=
  matches_iff check_44df46b30abd_23 e c
example : tests check_44df46b30abd_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十四条（节选）　鼓励物业服务企业、家政企业等为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务。
鼓励事项
-/
def check_44df46b30abd_24 : Rule := ⟨.encourage, "", none, "物业服务企业、家政企业等为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务"⟩
theorem rule_44df46b30abd_24 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_24 e c = .matchesText ↔ applies check_44df46b30abd_24 e c :=
  matches_iff check_44df46b30abd_24 e c
example : tests check_44df46b30abd_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十九条（节选）　鼓励国家机关、人民团体、企业事业单位的食堂为老年人提供社区助餐服务。
鼓励事项
-/
def check_44df46b30abd_29 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企业事业单位的食堂为老年人提供社区助餐服务"⟩
theorem rule_44df46b30abd_29 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_29 e c = .matchesText ↔ applies check_44df46b30abd_29 e c :=
  matches_iff check_44df46b30abd_29 e c
example : tests check_44df46b30abd_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十一条（节选）　支持社会力量建设或者运营集合居住、生活照料、医疗照护等功能的养老社区。
支持事项
-/
def check_44df46b30abd_31 : Rule := ⟨.support, "", none, "社会力量建设或者运营集合居住、生活照料、医疗照护等功能的养老社区"⟩
theorem rule_44df46b30abd_31 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_31 e c = .matchesText ↔ applies check_44df46b30abd_31 e c :=
  matches_iff check_44df46b30abd_31 e c
example : tests check_44df46b30abd_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十二条（节选）　支持企业开展康复辅助器具社区租赁服务。
支持事项
-/
def check_44df46b30abd_32 : Rule := ⟨.support, "", none, "企业开展康复辅助器具社区租赁服务"⟩
theorem rule_44df46b30abd_32 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_32 e c = .matchesText ↔ applies check_44df46b30abd_32 e c :=
  matches_iff check_44df46b30abd_32 e c
example : tests check_44df46b30abd_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十五条（节选）　鼓励养老服务设施与医疗设施邻近或者同址设置。
鼓励事项
-/
def check_44df46b30abd_45 : Rule := ⟨.encourage, "", none, "养老服务设施与医疗设施邻近或者同址设置"⟩
theorem rule_44df46b30abd_45 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_45 e c = .matchesText ↔ applies check_44df46b30abd_45 e c :=
  matches_iff check_44df46b30abd_45 e c
example : tests check_44df46b30abd_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第六十四条（节选）　支持优秀养老护理员按照国家和省规定参加有关荣誉评选。
支持事项
-/
def check_44df46b30abd_64 : Rule := ⟨.support, "", none, "优秀养老护理员按照国家和省规定参加有关荣誉评选"⟩
theorem rule_44df46b30abd_64 (e : Evidence) (c : Claim) :
    review check_44df46b30abd_64 e c = .matchesText ↔ applies check_44df46b30abd_64 e c :=
  matches_iff check_44df46b30abd_64 e c
example : tests check_44df46b30abd_64 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第十二条（节选）　鼓励农业机械作业者跨行政区域开展农业机械作业服务。
鼓励事项
-/
def check_e964c7842c5b_12 : Rule := ⟨.encourage, "", none, "农业机械作业者跨行政区域开展农业机械作业服务"⟩
theorem rule_e964c7842c5b_12 (e : Evidence) (c : Claim) :
    review check_e964c7842c5b_12 e c = .matchesText ↔ applies check_e964c7842c5b_12 e c :=
  matches_iff check_e964c7842c5b_12 e c
example : tests check_e964c7842c5b_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十五条（节选）　鼓励探索推进危旧房合作化改造。
鼓励事项
-/
def check_88e8154fb0b1_25 : Rule := ⟨.encourage, "", none, "探索推进危旧房合作化改造"⟩
theorem rule_88e8154fb0b1_25 (e : Evidence) (c : Claim) :
    review check_88e8154fb0b1_25 e c = .matchesText ↔ applies check_88e8154fb0b1_25 e c :=
  matches_iff check_88e8154fb0b1_25 e c
example : tests check_88e8154fb0b1_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十八条（节选）　支持符合条件的市场主体在多层次资本市场开展融资活动。
支持事项
-/
def check_88e8154fb0b1_48 : Rule := ⟨.support, "", some "符合条件的", "市场主体在多层次资本市场开展融资活动"⟩
theorem rule_88e8154fb0b1_48 (e : Evidence) (c : Claim) :
    review check_88e8154fb0b1_48 e c = .matchesText ↔ applies check_88e8154fb0b1_48 e c :=
  matches_iff check_88e8154fb0b1_48 e c
example : tests check_88e8154fb0b1_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第五条（节选）　鼓励和支持公道正派、群众认可的社会人士和其他社会力量依法参与纠纷化解。
鼓励与支持事项
-/
def check_a15f76180be2_5 : Rule := ⟨.both, "", none, "公道正派、群众认可的社会人士和其他社会力量依法参与纠纷化解"⟩
theorem rule_a15f76180be2_5 (e : Evidence) (c : Claim) :
    review check_a15f76180be2_5 e c = .matchesText ↔ applies check_a15f76180be2_5 e c :=
  matches_iff check_a15f76180be2_5 e c
example : tests check_a15f76180be2_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十条（节选）　鼓励纠纷化解组织发展专业化调解员队伍。
鼓励事项
-/
def check_a15f76180be2_40 : Rule := ⟨.encourage, "", none, "纠纷化解组织发展专业化调解员队伍"⟩
theorem rule_a15f76180be2_40 (e : Evidence) (c : Claim) :
    review check_a15f76180be2_40 e c = .matchesText ↔ applies check_a15f76180be2_40 e c :=
  matches_iff check_a15f76180be2_40 e c
example : tests check_a15f76180be2_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十三条（节选）　鼓励律师协会、律师事务所建立律师调解员队伍。
鼓励事项
-/
def check_a15f76180be2_43 : Rule := ⟨.encourage, "", none, "律师协会、律师事务所建立律师调解员队伍"⟩
theorem rule_a15f76180be2_43 (e : Evidence) (c : Claim) :
    review check_a15f76180be2_43 e c = .matchesText ↔ applies check_a15f76180be2_43 e c :=
  matches_iff check_a15f76180be2_43 e c
example : tests check_a15f76180be2_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十条（节选）　鼓励中小企业依法开展多种形式的互助性融资担保。
鼓励事项
-/
def check_c73a0e131120_10 : Rule := ⟨.encourage, "", none, "中小企业依法开展多种形式的互助性融资担保"⟩
theorem rule_c73a0e131120_10 (e : Evidence) (c : Claim) :
    review check_c73a0e131120_10 e c = .matchesText ↔ applies check_c73a0e131120_10 e c :=
  matches_iff check_c73a0e131120_10 e c
example : tests check_c73a0e131120_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十条（节选）　鼓励和支持社会公益组织和志愿者开展促进循环经济发展的公益活动。
鼓励与支持事项
-/
def check_f13be06f7fe1_10 : Rule := ⟨.both, "", none, "社会公益组织和志愿者开展促进循环经济发展的公益活动"⟩
theorem rule_f13be06f7fe1_10 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_10 e c = .matchesText ↔ applies check_f13be06f7fe1_10 e c :=
  matches_iff check_f13be06f7fe1_10 e c
example : tests check_f13be06f7fe1_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十六条（节选）　鼓励对核定的节能量、二氧化碳减排量和污染物减排量实行有偿交易。
鼓励事项
-/
def check_f13be06f7fe1_16 : Rule := ⟨.encourage, "", none, "对核定的节能量、二氧化碳减排量和污染物减排量实行有偿交易"⟩
theorem rule_f13be06f7fe1_16 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_16 e c = .matchesText ↔ applies check_f13be06f7fe1_16 e c :=
  matches_iff check_f13be06f7fe1_16 e c
example : tests check_f13be06f7fe1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十五条（节选）　鼓励居民使用节能灯具。
鼓励事项
-/
def check_f13be06f7fe1_25 : Rule := ⟨.encourage, "", none, "居民使用节能灯具"⟩
theorem rule_f13be06f7fe1_25 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_25 e c = .matchesText ↔ applies check_f13be06f7fe1_25 e c :=
  matches_iff check_f13be06f7fe1_25 e c
example : tests check_f13be06f7fe1_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十六条（节选）　鼓励购买使用节能环保型汽车。
鼓励事项
-/
def check_f13be06f7fe1_26 : Rule := ⟨.encourage, "", none, "购买使用节能环保型汽车"⟩
theorem rule_f13be06f7fe1_26 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_26 e c = .matchesText ↔ applies check_f13be06f7fe1_26 e c :=
  matches_iff check_f13be06f7fe1_26 e c
example : tests check_f13be06f7fe1_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十二条（节选）　支持再制造产业的发展。
支持事项
-/
def check_f13be06f7fe1_32 : Rule := ⟨.support, "", none, "再制造产业的发展"⟩
theorem rule_f13be06f7fe1_32 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_32 e c = .matchesText ↔ applies check_f13be06f7fe1_32 e c :=
  matches_iff check_f13be06f7fe1_32 e c
example : tests check_f13be06f7fe1_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十六条（节选）　鼓励和支持企业将污泥、淤泥无害化处理后进行资源化利用。
鼓励与支持事项
-/
def check_f13be06f7fe1_36 : Rule := ⟨.both, "", none, "企业将污泥、淤泥无害化处理后进行资源化利用"⟩
theorem rule_f13be06f7fe1_36 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_36 e c = .matchesText ↔ applies check_f13be06f7fe1_36 e c :=
  matches_iff check_f13be06f7fe1_36 e c
example : tests check_f13be06f7fe1_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十七条（节选）　鼓励和支持已有产业园区进行循环化改造。
鼓励与支持事项
-/
def check_f13be06f7fe1_47 : Rule := ⟨.both, "", none, "已有产业园区进行循环化改造"⟩
theorem rule_f13be06f7fe1_47 (e : Evidence) (c : Claim) :
    review check_f13be06f7fe1_47 e c = .matchesText ↔ applies check_f13be06f7fe1_47 e c :=
  matches_iff check_f13be06f7fe1_47 e c
example : tests check_f13be06f7fe1_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第八条（节选）　鼓励社会组织和个人捐赠财产资助残疾人事业。
鼓励事项
-/
def check_088f7da97324_8 : Rule := ⟨.encourage, "", none, "社会组织和个人捐赠财产资助残疾人事业"⟩
theorem rule_088f7da97324_8 (e : Evidence) (c : Claim) :
    review check_088f7da97324_8 e c = .matchesText ↔ applies check_088f7da97324_8 e c :=
  matches_iff check_088f7da97324_8 e c
example : tests check_088f7da97324_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十二条（节选）　鼓励残疾人自愿组织起来从业或者自谋职业。
鼓励事项
-/
def check_088f7da97324_32 : Rule := ⟨.encourage, "", none, "残疾人自愿组织起来从业或者自谋职业"⟩
theorem rule_088f7da97324_32 (e : Evidence) (c : Claim) :
    review check_088f7da97324_32 e c = .matchesText ↔ applies check_088f7da97324_32 e c :=
  matches_iff check_088f7da97324_32 e c
example : tests check_088f7da97324_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第七条（节选）　鼓励支持街道、乡（镇）、社区和学校、医疗机构、企业等单位建立红十字会基层组织。
鼓励与支持事项
-/
def check_40b5b63a820c_7 : Rule := ⟨.both, "", none, "街道、乡（镇）、社区和学校、医疗机构、企业等单位建立红十字会基层组织"⟩
theorem rule_40b5b63a820c_7 (e : Evidence) (c : Claim) :
    review check_40b5b63a820c_7 e c = .matchesText ↔ applies check_40b5b63a820c_7 e c :=
  matches_iff check_40b5b63a820c_7 e c
example : tests check_40b5b63a820c_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第五条（节选）　鼓励客运出租汽车行业规模化、集约化、公司化发展。
鼓励事项
-/
def check_4def67cc9945_5 : Rule := ⟨.encourage, "", none, "客运出租汽车行业规模化、集约化、公司化发展"⟩
theorem rule_4def67cc9945_5 (e : Evidence) (c : Claim) :
    review check_4def67cc9945_5 e c = .matchesText ↔ applies check_4def67cc9945_5 e c :=
  matches_iff check_4def67cc9945_5 e c
example : tests check_4def67cc9945_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第四十二条（节选）　鼓励社会资金投资建设环境卫生设施。
鼓励事项
-/
def check_9ac0f760eb03_42 : Rule := ⟨.encourage, "", none, "社会资金投资建设环境卫生设施"⟩
theorem rule_9ac0f760eb03_42 (e : Evidence) (c : Claim) :
    review check_9ac0f760eb03_42 e c = .matchesText ↔ applies check_9ac0f760eb03_42 e c :=
  matches_iff check_9ac0f760eb03_42 e c
example : tests check_9ac0f760eb03_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十二条（节选）　本市鼓励既有建筑的节能改造。
鼓励事项
-/
def check_72b048b017f6_12 : Rule := ⟨.encourage, "本市", none, "既有建筑的节能改造"⟩
theorem rule_72b048b017f6_12 (e : Evidence) (c : Claim) :
    review check_72b048b017f6_12 e c = .matchesText ↔ applies check_72b048b017f6_12 e c :=
  matches_iff check_72b048b017f6_12 e c
example : tests check_72b048b017f6_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三十一条（节选）　鼓励企业利用粉煤灰、炉渣、建筑垃圾等固体废物生产符合环境保护要求的新型墙体材料。
鼓励事项
-/
def check_72b048b017f6_31 : Rule := ⟨.encourage, "", none, "企业利用粉煤灰、炉渣、建筑垃圾等固体废物生产符合环境保护要求的新型墙体材料"⟩
theorem rule_72b048b017f6_31 (e : Evidence) (c : Claim) :
    review check_72b048b017f6_31 e c = .matchesText ↔ applies check_72b048b017f6_31 e c :=
  matches_iff check_72b048b017f6_31 e c
example : tests check_72b048b017f6_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第八条（节选）　鼓励通信运营商、广告运营商向社会免费发布志愿服务公益宣传信息。
鼓励事项
-/
def check_365b5dc7a592_8 : Rule := ⟨.encourage, "", none, "通信运营商、广告运营商向社会免费发布志愿服务公益宣传信息"⟩
theorem rule_365b5dc7a592_8 (e : Evidence) (c : Claim) :
    review check_365b5dc7a592_8 e c = .matchesText ↔ applies check_365b5dc7a592_8 e c :=
  matches_iff check_365b5dc7a592_8 e c
example : tests check_365b5dc7a592_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第二十九条（节选）　鼓励有条件的单位和个人依法设立志愿服务基金。
鼓励事项
-/
def check_365b5dc7a592_29 : Rule := ⟨.encourage, "", some "有条件的", "单位和个人依法设立志愿服务基金"⟩
theorem rule_365b5dc7a592_29 (e : Evidence) (c : Claim) :
    review check_365b5dc7a592_29 e c = .matchesText ↔ applies check_365b5dc7a592_29 e c :=
  matches_iff check_365b5dc7a592_29 e c
example : tests check_365b5dc7a592_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十条（节选）　鼓励单位和个人向志愿服务组织和志愿服务活动提供捐赠、资助。
鼓励事项
-/
def check_365b5dc7a592_30 : Rule := ⟨.encourage, "", none, "单位和个人向志愿服务组织和志愿服务活动提供捐赠、资助"⟩
theorem rule_365b5dc7a592_30 (e : Evidence) (c : Claim) :
    review check_365b5dc7a592_30 e c = .matchesText ↔ applies check_365b5dc7a592_30 e c :=
  matches_iff check_365b5dc7a592_30 e c
example : tests check_365b5dc7a592_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十九条（节选）　鼓励将志愿精神纳入市民公约、村规民约、行业规范和学生守则。
鼓励事项
-/
def check_365b5dc7a592_39 : Rule := ⟨.encourage, "", none, "将志愿精神纳入市民公约、村规民约、行业规范和学生守则"⟩
theorem rule_365b5dc7a592_39 (e : Evidence) (c : Claim) :
    review check_365b5dc7a592_39 e c = .matchesText ↔ applies check_365b5dc7a592_39 e c :=
  matches_iff check_365b5dc7a592_39 e c
example : tests check_365b5dc7a592_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十四条（节选）　支持利用各类存量房屋和设施开展托育服务。
支持事项
-/
def check_a361da0f0272_14 : Rule := ⟨.support, "", none, "利用各类存量房屋和设施开展托育服务"⟩
theorem rule_a361da0f0272_14 (e : Evidence) (c : Claim) :
    review check_a361da0f0272_14 e c = .matchesText ↔ applies check_a361da0f0272_14 e c :=
  matches_iff check_a361da0f0272_14 e c
example : tests check_a361da0f0272_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十条（节选）　支持幼儿园在社区开设托班服务点。
支持事项
-/
def check_a361da0f0272_20 : Rule := ⟨.support, "", none, "幼儿园在社区开设托班服务点"⟩
theorem rule_a361da0f0272_20 (e : Evidence) (c : Claim) :
    review check_a361da0f0272_20 e c = .matchesText ↔ applies check_a361da0f0272_20 e c :=
  matches_iff check_a361da0f0272_20 e c
example : tests check_a361da0f0272_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十一条（节选）　支持利用符合有关规定的居民住房兴办家庭托育点。
支持事项
-/
def check_a361da0f0272_21 : Rule := ⟨.support, "", none, "利用符合有关规定的居民住房兴办家庭托育点"⟩
theorem rule_a361da0f0272_21 (e : Evidence) (c : Claim) :
    review check_a361da0f0272_21 e c = .matchesText ↔ applies check_a361da0f0272_21 e c :=
  matches_iff check_a361da0f0272_21 e c
example : tests check_a361da0f0272_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十三条（节选）　支持医疗保健服务与托育服务融合发展。
支持事项
-/
def check_a361da0f0272_23 : Rule := ⟨.support, "", none, "医疗保健服务与托育服务融合发展"⟩
theorem rule_a361da0f0272_23 (e : Evidence) (c : Claim) :
    review check_a361da0f0272_23 e c = .matchesText ↔ applies check_a361da0f0272_23 e c :=
  matches_iff check_a361da0f0272_23 e c
example : tests check_a361da0f0272_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十四条（节选）　鼓励和支持托育服务组织为经济困难的婴幼儿家庭减免托育服务费用。
鼓励与支持事项
-/
def check_a361da0f0272_24 : Rule := ⟨.both, "", none, "托育服务组织为经济困难的婴幼儿家庭减免托育服务费用"⟩
theorem rule_a361da0f0272_24 (e : Evidence) (c : Claim) :
    review check_a361da0f0272_24 e c = .matchesText ↔ applies check_a361da0f0272_24 e c :=
  matches_iff check_a361da0f0272_24 e c
example : tests check_a361da0f0272_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十七条（节选）　鼓励和支持保险机构开发托育服务责任保险以及托育服务组织运营相关保险。
鼓励与支持事项
-/
def check_a361da0f0272_27 : Rule := ⟨.both, "", none, "保险机构开发托育服务责任保险以及托育服务组织运营相关保险"⟩
theorem rule_a361da0f0272_27 (e : Evidence) (c : Claim) :
    review check_a361da0f0272_27 e c = .matchesText ↔ applies check_a361da0f0272_27 e c :=
  matches_iff check_a361da0f0272_27 e c
example : tests check_a361da0f0272_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第五条（节选）　鼓励、支持志愿者组织、其他社会组织和个人开展控制吸烟宣传教育、劝阻违法吸烟行为等活动。
鼓励与支持事项
-/
def check_a55396d5dbd2_5 : Rule := ⟨.both, "", none, "志愿者组织、其他社会组织和个人开展控制吸烟宣传教育、劝阻违法吸烟行为等活动"⟩
theorem rule_a55396d5dbd2_5 (e : Evidence) (c : Claim) :
    review check_a55396d5dbd2_5 e c = .matchesText ↔ applies check_a55396d5dbd2_5 e c :=
  matches_iff check_a55396d5dbd2_5 e c
example : tests check_a55396d5dbd2_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十七条（节选）　鼓励开展控制吸烟技术研发。
鼓励事项
-/
def check_a55396d5dbd2_17 : Rule := ⟨.encourage, "", none, "开展控制吸烟技术研发"⟩
theorem rule_a55396d5dbd2_17 (e : Evidence) (c : Claim) :
    review check_a55396d5dbd2_17 e c = .matchesText ↔ applies check_a55396d5dbd2_17 e c :=
  matches_iff check_a55396d5dbd2_17 e c
example : tests check_a55396d5dbd2_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十一条（节选）　支持各类创新主体在境外单独或者合作建立海外科技创新中心、离岸创新中心等国际创新合作平台。
支持事项
-/
def check_0a33ebb02b22_21 : Rule := ⟨.support, "", none, "各类创新主体在境外单独或者合作建立海外科技创新中心、离岸创新中心等国际创新合作平台"⟩
theorem rule_0a33ebb02b22_21 (e : Evidence) (c : Claim) :
    review check_0a33ebb02b22_21 e c = .matchesText ↔ applies check_0a33ebb02b22_21 e c :=
  matches_iff check_0a33ebb02b22_21 e c
example : tests check_0a33ebb02b22_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十条（节选）　鼓励高等学校、科研院所聘请有科技创新实践经验的创新人才担任兼职教师或者兼职研究人员。
鼓励事项
-/
def check_0a33ebb02b22_30 : Rule := ⟨.encourage, "", none, "高等学校、科研院所聘请有科技创新实践经验的创新人才担任兼职教师或者兼职研究人员"⟩
theorem rule_0a33ebb02b22_30 (e : Evidence) (c : Claim) :
    review check_0a33ebb02b22_30 e c = .matchesText ↔ applies check_0a33ebb02b22_30 e c :=
  matches_iff check_0a33ebb02b22_30 e c
example : tests check_0a33ebb02b22_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十二条（节选）　支持专业机构为科技型企业提供改制上市、资产评估、财务顾问、法律咨询等服务。
支持事项
-/
def check_0a33ebb02b22_42 : Rule := ⟨.support, "", none, "专业机构为科技型企业提供改制上市、资产评估、财务顾问、法律咨询等服务"⟩
theorem rule_0a33ebb02b22_42 (e : Evidence) (c : Claim) :
    review check_0a33ebb02b22_42 e c = .matchesText ↔ applies check_0a33ebb02b22_42 e c :=
  matches_iff check_0a33ebb02b22_42 e c
example : tests check_0a33ebb02b22_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十八条（节选）　鼓励行业协会、学会等社会组织参与相关规划编制、技术标准制定、科技成果转化、科学技术普及等活动。
鼓励事项
-/
def check_0a33ebb02b22_48 : Rule := ⟨.encourage, "", none, "行业协会、学会等社会组织参与相关规划编制、技术标准制定、科技成果转化、科学技术普及等活动"⟩
theorem rule_0a33ebb02b22_48 (e : Evidence) (c : Claim) :
    review check_0a33ebb02b22_48 e c = .matchesText ↔ applies check_0a33ebb02b22_48 e c :=
  matches_iff check_0a33ebb02b22_48 e c
example : tests check_0a33ebb02b22_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十一条（节选）　鼓励企业对本单位职工文明行为进行奖励、表彰。
鼓励事项
-/
def check_5d0326d43d71_21 : Rule := ⟨.encourage, "", none, "企业对本单位职工文明行为进行奖励、表彰"⟩
theorem rule_5d0326d43d71_21 (e : Evidence) (c : Claim) :
    review check_5d0326d43d71_21 e c = .matchesText ↔ applies check_5d0326d43d71_21 e c :=
  matches_iff check_5d0326d43d71_21 e c
example : tests check_5d0326d43d71_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十五条（节选）　支持单位和个人开展文明行为宣传活动。
支持事项
-/
def check_5d0326d43d71_25 : Rule := ⟨.support, "", none, "单位和个人开展文明行为宣传活动"⟩
theorem rule_5d0326d43d71_25 (e : Evidence) (c : Claim) :
    review check_5d0326d43d71_25 e c = .matchesText ↔ applies check_5d0326d43d71_25 e c :=
  matches_iff check_5d0326d43d71_25 e c
example : tests check_5d0326d43d71_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十九条（节选）　鼓励旅游景区（点）、旅游饭店和高风险旅游项目经营者投保相关责任保险。
鼓励事项
-/
def check_8ae7d6606ffe_49 : Rule := ⟨.encourage, "", none, "旅游景区（点）、旅游饭店和高风险旅游项目经营者投保相关责任保险"⟩
theorem rule_8ae7d6606ffe_49 (e : Evidence) (c : Claim) :
    review check_8ae7d6606ffe_49 e c = .matchesText ↔ applies check_8ae7d6606ffe_49 e c :=
  matches_iff check_8ae7d6606ffe_49 e c
example : tests check_8ae7d6606ffe_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第七条（节选）　鼓励和支持智能网联汽车相关行业协会、商会、产业与技术联盟等社会组织的建设和发展。
鼓励与支持事项
-/
def check_b436d893e56e_7 : Rule := ⟨.both, "", none, "智能网联汽车相关行业协会、商会、产业与技术联盟等社会组织的建设和发展"⟩
theorem rule_b436d893e56e_7 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_7 e c = .matchesText ↔ applies check_b436d893e56e_7 e c :=
  matches_iff check_b436d893e56e_7 e c
example : tests check_b436d893e56e_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第十六条（节选）　支持智能网联汽车领域重大科技成果产业化应用。
支持事项
-/
def check_b436d893e56e_16 : Rule := ⟨.support, "", none, "智能网联汽车领域重大科技成果产业化应用"⟩
theorem rule_b436d893e56e_16 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_16 e c = .matchesText ↔ applies check_b436d893e56e_16 e c :=
  matches_iff check_b436d893e56e_16 e c
example : tests check_b436d893e56e_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十条（节选）　支持高精度地图、众源采集及更新、高精度位置导航等技术在智能网联汽车领域的安全应用。
支持事项
-/
def check_b436d893e56e_20 : Rule := ⟨.support, "", none, "高精度地图、众源采集及更新、高精度位置导航等技术在智能网联汽车领域的安全应用"⟩
theorem rule_b436d893e56e_20 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_20 e c = .matchesText ↔ applies check_b436d893e56e_20 e c :=
  matches_iff check_b436d893e56e_20 e c
example : tests check_b436d893e56e_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十七条（节选）　支持在应用场景相对简单固定的区域应用智能配送、智能清扫、智能消杀、智能巡检、智能售卖等自动驾驶装备。
支持事项
-/
def check_b436d893e56e_27 : Rule := ⟨.support, "", none, "在应用场景相对简单固定的区域应用智能配送、智能清扫、智能消杀、智能巡检、智能售卖等自动驾驶装备"⟩
theorem rule_b436d893e56e_27 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_27 e c = .matchesText ↔ applies check_b436d893e56e_27 e c :=
  matches_iff check_b436d893e56e_27 e c
example : tests check_b436d893e56e_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十八条（节选）　支持智能网联汽车异地道路测试和示范应用结果互认。
支持事项
-/
def check_b436d893e56e_28 : Rule := ⟨.support, "", none, "智能网联汽车异地道路测试和示范应用结果互认"⟩
theorem rule_b436d893e56e_28 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_28 e c = .matchesText ↔ applies check_b436d893e56e_28 e c :=
  matches_iff check_b436d893e56e_28 e c
example : tests check_b436d893e56e_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十条（节选）　支持重点企业与高等学校、科研机构组建高水平智能网联汽车领域产学研融合共同体。
支持事项
-/
def check_b436d893e56e_40 : Rule := ⟨.support, "", none, "重点企业与高等学校、科研机构组建高水平智能网联汽车领域产学研融合共同体"⟩
theorem rule_b436d893e56e_40 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_40 e c = .matchesText ↔ applies check_b436d893e56e_40 e c :=
  matches_iff check_b436d893e56e_40 e c
example : tests check_b436d893e56e_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十四条（节选）　鼓励保险机构开发与智能网联汽车产品研发、制造、使用、经营等相关的保险产品。
鼓励事项
-/
def check_b436d893e56e_44 : Rule := ⟨.encourage, "", none, "保险机构开发与智能网联汽车产品研发、制造、使用、经营等相关的保险产品"⟩
theorem rule_b436d893e56e_44 (e : Evidence) (c : Claim) :
    review check_b436d893e56e_44 e c = .matchesText ↔ applies check_b436d893e56e_44 e c :=
  matches_iff check_b436d893e56e_44 e c
example : tests check_b436d893e56e_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第三十三条（节选）　鼓励社会组织和个人参与机动车和非道路移动机械排气污染防治。
鼓励事项
-/
def check_3e1c0df76e8c_33 : Rule := ⟨.encourage, "", none, "社会组织和个人参与机动车和非道路移动机械排气污染防治"⟩
theorem rule_3e1c0df76e8c_33 (e : Evidence) (c : Claim) :
    review check_3e1c0df76e8c_33 e c = .matchesText ↔ applies check_3e1c0df76e8c_33 e c :=
  matches_iff check_3e1c0df76e8c_33 e c
example : tests check_3e1c0df76e8c_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十九条（节选）　鼓励公民、法人和其他组织在本市投资造林绿化。
鼓励事项
-/
def check_5119c85ef7da_19 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织在本市投资造林绿化"⟩
theorem rule_5119c85ef7da_19 (e : Evidence) (c : Claim) :
    review check_5119c85ef7da_19 e c = .matchesText ↔ applies check_5119c85ef7da_19 e c :=
  matches_iff check_5119c85ef7da_19 e c
example : tests check_5119c85ef7da_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三十四条（节选）　鼓励保险机构开展气象灾害风险保险业务。
鼓励事项
-/
def check_319b0441d5e1_34 : Rule := ⟨.encourage, "", none, "保险机构开展气象灾害风险保险业务"⟩
theorem rule_319b0441d5e1_34 (e : Evidence) (c : Claim) :
    review check_319b0441d5e1_34 e c = .matchesText ↔ applies check_319b0441d5e1_34 e c :=
  matches_iff check_319b0441d5e1_34 e c
example : tests check_319b0441d5e1_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第八条（节选）　鼓励和支持民营汉剧院团、戏迷票友组织参与文化主管部门举办的各类汉剧相关活动。
鼓励与支持事项
-/
def check_2113465f2545_8 : Rule := ⟨.both, "", none, "民营汉剧院团、戏迷票友组织参与文化主管部门举办的各类汉剧相关活动"⟩
theorem rule_2113465f2545_8 (e : Evidence) (c : Claim) :
    review check_2113465f2545_8 e c = .matchesText ↔ applies check_2113465f2545_8 e c :=
  matches_iff check_2113465f2545_8 e c
example : tests check_2113465f2545_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第十四条（节选）　鼓励自然人、法人和非法人组织将其合法拥有的汉剧实物和资料捐赠或者委托给公共文化机构收藏、保管、展出。
鼓励事项
-/
def check_2113465f2545_14 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织将其合法拥有的汉剧实物和资料捐赠或者委托给公共文化机构收藏、保管、展出"⟩
theorem rule_2113465f2545_14 (e : Evidence) (c : Claim) :
    review check_2113465f2545_14 e c = .matchesText ↔ applies check_2113465f2545_14 e c :=
  matches_iff check_2113465f2545_14 e c
example : tests check_2113465f2545_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十一条（节选）　支持汉剧院团采取短期培训、委托培养、合作办学等形式开展汉剧艺术人才培养。
支持事项
-/
def check_2113465f2545_21 : Rule := ⟨.support, "", none, "汉剧院团采取短期培训、委托培养、合作办学等形式开展汉剧艺术人才培养"⟩
theorem rule_2113465f2545_21 (e : Evidence) (c : Claim) :
    review check_2113465f2545_21 e c = .matchesText ↔ applies check_2113465f2545_21 e c :=
  matches_iff check_2113465f2545_21 e c
example : tests check_2113465f2545_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十七条（节选）　鼓励利用公共场所和公共交通工具的宣传载体开展汉剧公益性宣传。
鼓励事项
-/
def check_2113465f2545_27 : Rule := ⟨.encourage, "", none, "利用公共场所和公共交通工具的宣传载体开展汉剧公益性宣传"⟩
theorem rule_2113465f2545_27 (e : Evidence) (c : Claim) :
    review check_2113465f2545_27 e c = .matchesText ↔ applies check_2113465f2545_27 e c :=
  matches_iff check_2113465f2545_27 e c
example : tests check_2113465f2545_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第三十一条（节选）　鼓励社会力量对汉剧从业人员中的伤残人员及其他特殊困难人员进行救助。
鼓励事项
-/
def check_2113465f2545_31 : Rule := ⟨.encourage, "", none, "社会力量对汉剧从业人员中的伤残人员及其他特殊困难人员进行救助"⟩
theorem rule_2113465f2545_31 (e : Evidence) (c : Claim) :
    review check_2113465f2545_31 e c = .matchesText ↔ applies check_2113465f2545_31 e c :=
  matches_iff check_2113465f2545_31 e c
example : tests check_2113465f2545_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十八条（节选）　鼓励和支持社会力量通过捐赠、创办服务机构、提供志愿服务等方式参与爱国卫生公益活动。
鼓励与支持事项
-/
def check_bdb807bda002_28 : Rule := ⟨.both, "", none, "社会力量通过捐赠、创办服务机构、提供志愿服务等方式参与爱国卫生公益活动"⟩
theorem rule_bdb807bda002_28 (e : Evidence) (c : Claim) :
    review check_bdb807bda002_28 e c = .matchesText ↔ applies check_bdb807bda002_28 e c :=
  matches_iff check_bdb807bda002_28 e c
example : tests check_bdb807bda002_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第二十五条（节选）　鼓励医疗机构、武汉血液中心、科研院所和高等学校在提高血液利用效率、保障血液安全、优化献血服务等方面开展科研攻关与合作。
鼓励事项
-/
def check_6e3473c9354e_25 : Rule := ⟨.encourage, "", none, "医疗机构、武汉血液中心、科研院所和高等学校在提高血液利用效率、保障血液安全、优化献血服务等方面开展科研攻关与合作"⟩
theorem rule_6e3473c9354e_25 (e : Evidence) (c : Claim) :
    review check_6e3473c9354e_25 e c = .matchesText ↔ applies check_6e3473c9354e_25 e c :=
  matches_iff check_6e3473c9354e_25 e c
example : tests check_6e3473c9354e_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第六条（节选）　鼓励和支持各区、各部门探索支撑创新发展的知识产权促进和保护工作机制。
鼓励与支持事项
-/
def check_be4e22bd5afe_6 : Rule := ⟨.both, "", none, "各区、各部门探索支撑创新发展的知识产权促进和保护工作机制"⟩
theorem rule_be4e22bd5afe_6 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_6 e c = .matchesText ↔ applies check_be4e22bd5afe_6 e c :=
  matches_iff check_be4e22bd5afe_6 e c
example : tests check_be4e22bd5afe_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第八条（节选）　鼓励和支持企业、高等学校、科研机构、医疗卫生机构、行业协会、商会、知识产权服务机构等依法开展知识产权国际交流合作。
鼓励与支持事项
-/
def check_be4e22bd5afe_8 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构、医疗卫生机构、行业协会、商会、知识产权服务机构等依法开展知识产权国际交流合作"⟩
theorem rule_be4e22bd5afe_8 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_8 e c = .matchesText ↔ applies check_be4e22bd5afe_8 e c :=
  matches_iff check_be4e22bd5afe_8 e c
example : tests check_be4e22bd5afe_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第十九条（节选）　鼓励和支持知识产权权利人以知识产权作价投资企业。
鼓励与支持事项
-/
def check_be4e22bd5afe_19 : Rule := ⟨.both, "", none, "知识产权权利人以知识产权作价投资企业"⟩
theorem rule_be4e22bd5afe_19 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_19 e c = .matchesText ↔ applies check_be4e22bd5afe_19 e c :=
  matches_iff check_be4e22bd5afe_19 e c
example : tests check_be4e22bd5afe_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第二十一条（节选）　鼓励和支持专利权人以开放许可方式实施专利。
鼓励与支持事项
-/
def check_be4e22bd5afe_21 : Rule := ⟨.both, "", none, "专利权人以开放许可方式实施专利"⟩
theorem rule_be4e22bd5afe_21 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_21 e c = .matchesText ↔ applies check_be4e22bd5afe_21 e c :=
  matches_iff check_be4e22bd5afe_21 e c
example : tests check_be4e22bd5afe_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第三十二条（节选）　鼓励行业协会、知识产权服务机构等依法成立行业性、专业性调解组织。
鼓励事项
-/
def check_be4e22bd5afe_32 : Rule := ⟨.encourage, "", none, "行业协会、知识产权服务机构等依法成立行业性、专业性调解组织"⟩
theorem rule_be4e22bd5afe_32 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_32 e c = .matchesText ↔ applies check_be4e22bd5afe_32 e c :=
  matches_iff check_be4e22bd5afe_32 e c
example : tests check_be4e22bd5afe_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十七条（节选）　鼓励拥有知识产权的创业者入驻孵化器。
鼓励事项
-/
def check_be4e22bd5afe_47 : Rule := ⟨.encourage, "", none, "拥有知识产权的创业者入驻孵化器"⟩
theorem rule_be4e22bd5afe_47 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_47 e c = .matchesText ↔ applies check_be4e22bd5afe_47 e c :=
  matches_iff check_be4e22bd5afe_47 e c
example : tests check_be4e22bd5afe_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第八条（节选）　鼓励社会力量参与禁毒工作。
鼓励事项
-/
def check_88dc54c14d2b_8 : Rule := ⟨.encourage, "", none, "社会力量参与禁毒工作"⟩
theorem rule_88dc54c14d2b_8 (e : Evidence) (c : Claim) :
    review check_88dc54c14d2b_8 e c = .matchesText ↔ applies check_88dc54c14d2b_8 e c :=
  matches_iff check_88dc54c14d2b_8 e c
example : tests check_88dc54c14d2b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第八条（节选）　鼓励境内外组织和个人依法在本市设立科学技术奖项。
鼓励事项
-/
def check_7255433f243b_8 : Rule := ⟨.encourage, "", none, "境内外组织和个人依法在本市设立科学技术奖项"⟩
theorem rule_7255433f243b_8 (e : Evidence) (c : Claim) :
    review check_7255433f243b_8 e c = .matchesText ↔ applies check_7255433f243b_8 e c :=
  matches_iff check_7255433f243b_8 e c
example : tests check_7255433f243b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十四条（节选）　鼓励企业、高等学校和科研机构以及其他组织和个人参与制定国际标准、国家标准、行业标准和地方标准。
鼓励事项
-/
def check_7255433f243b_14 : Rule := ⟨.encourage, "", none, "企业、高等学校和科研机构以及其他组织和个人参与制定国际标准、国家标准、行业标准和地方标准"⟩
theorem rule_7255433f243b_14 (e : Evidence) (c : Claim) :
    review check_7255433f243b_14 e c = .matchesText ↔ applies check_7255433f243b_14 e c :=
  matches_iff check_7255433f243b_14 e c
example : tests check_7255433f243b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十七条（节选）　鼓励和支持高等学校、科研机构、企业、科学技术社团、科学技术人员依法开展国内外科学技术合作与交流。
鼓励与支持事项
-/
def check_7255433f243b_17 : Rule := ⟨.both, "", none, "高等学校、科研机构、企业、科学技术社团、科学技术人员依法开展国内外科学技术合作与交流"⟩
theorem rule_7255433f243b_17 (e : Evidence) (c : Claim) :
    review check_7255433f243b_17 e c = .matchesText ↔ applies check_7255433f243b_17 e c :=
  matches_iff check_7255433f243b_17 e c
example : tests check_7255433f243b_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十九条（节选）　鼓励企业对作出突出贡献的科学技术人员和企业经营管理人员实施股权激励和分红激励。
鼓励事项
-/
def check_7255433f243b_19 : Rule := ⟨.encourage, "", none, "企业对作出突出贡献的科学技术人员和企业经营管理人员实施股权激励和分红激励"⟩
theorem rule_7255433f243b_19 (e : Evidence) (c : Claim) :
    review check_7255433f243b_19 e c = .matchesText ↔ applies check_7255433f243b_19 e c :=
  matches_iff check_7255433f243b_19 e c
example : tests check_7255433f243b_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第二十三条（节选）　支持高等学校开展新兴学科建设和创新创业培训。
支持事项
-/
def check_7255433f243b_23 : Rule := ⟨.support, "", none, "高等学校开展新兴学科建设和创新创业培训"⟩
theorem rule_7255433f243b_23 (e : Evidence) (c : Claim) :
    review check_7255433f243b_23 e c = .matchesText ↔ applies check_7255433f243b_23 e c :=
  matches_iff check_7255433f243b_23 e c
example : tests check_7255433f243b_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十条（节选）　鼓励组织和个人依法设立科技企业孵化器、生产力促进中心、技术评估机构、技术经纪机构、科技咨询服务机构、专利代理机构等科学技术中介服务机构。
鼓励事项
-/
def check_7255433f243b_30 : Rule := ⟨.encourage, "", none, "组织和个人依法设立科技企业孵化器、生产力促进中心、技术评估机构、技术经纪机构、科技咨询服务机构、专利代理机构等科学技术中介服务机构"⟩
theorem rule_7255433f243b_30 (e : Evidence) (c : Claim) :
    review check_7255433f243b_30 e c = .matchesText ↔ applies check_7255433f243b_30 e c :=
  matches_iff check_7255433f243b_30 e c
example : tests check_7255433f243b_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十五条（节选）　鼓励保险机构开发适应高新技术产业发展需要的保险品种。
鼓励事项
-/
def check_7255433f243b_45 : Rule := ⟨.encourage, "", none, "保险机构开发适应高新技术产业发展需要的保险品种"⟩
theorem rule_7255433f243b_45 (e : Evidence) (c : Claim) :
    review check_7255433f243b_45 e c = .matchesText ↔ applies check_7255433f243b_45 e c :=
  matches_iff check_7255433f243b_45 e c
example : tests check_7255433f243b_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三十条（节选）　鼓励自然人、法人和非法人组织通过捐赠、资助或者提供服务等方式参与终身学习促进工作。
鼓励事项
-/
def check_f4d256f462ea_30 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织通过捐赠、资助或者提供服务等方式参与终身学习促进工作"⟩
theorem rule_f4d256f462ea_30 (e : Evidence) (c : Claim) :
    review check_f4d256f462ea_30 e c = .matchesText ↔ applies check_f4d256f462ea_30 e c :=
  matches_iff check_f4d256f462ea_30 e c
example : tests check_f4d256f462ea_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三十三条（节选）　鼓励在职人员参加各类继续教育培训。
鼓励事项
-/
def check_f4d256f462ea_33 : Rule := ⟨.encourage, "", none, "在职人员参加各类继续教育培训"⟩
theorem rule_f4d256f462ea_33 (e : Evidence) (c : Claim) :
    review check_f4d256f462ea_33 e c = .matchesText ↔ applies check_f4d256f462ea_33 e c :=
  matches_iff check_f4d256f462ea_33 e c
example : tests check_f4d256f462ea_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三十四条（节选）　支持建立各类老年人兴趣学习团队。
支持事项
-/
def check_f4d256f462ea_34 : Rule := ⟨.support, "", none, "建立各类老年人兴趣学习团队"⟩
theorem rule_f4d256f462ea_34 (e : Evidence) (c : Claim) :
    review check_f4d256f462ea_34 e c = .matchesText ↔ applies check_f4d256f462ea_34 e c :=
  matches_iff check_f4d256f462ea_34 e c
example : tests check_f4d256f462ea_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第六条（节选）　鼓励单位和个人向见义勇为社会组织、见义勇为人员进行捐赠或者捐助。
鼓励事项
-/
def check_1de8a7f27c28_6 : Rule := ⟨.encourage, "", none, "单位和个人向见义勇为社会组织、见义勇为人员进行捐赠或者捐助"⟩
theorem rule_1de8a7f27c28_6 (e : Evidence) (c : Claim) :
    review check_1de8a7f27c28_6 e c = .matchesText ↔ applies check_1de8a7f27c28_6 e c :=
  matches_iff check_1de8a7f27c28_6 e c
example : tests check_1de8a7f27c28_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十六条（节选）　鼓励群团组织、见义勇为人员所在单位、居民委员会、村民委员会和其他社会力量对见义勇为人员给予资助和奖励。
鼓励事项
-/
def check_1de8a7f27c28_16 : Rule := ⟨.encourage, "", none, "群团组织、见义勇为人员所在单位、居民委员会、村民委员会和其他社会力量对见义勇为人员给予资助和奖励"⟩
theorem rule_1de8a7f27c28_16 (e : Evidence) (c : Claim) :
    review check_1de8a7f27c28_16 e c = .matchesText ↔ applies check_1de8a7f27c28_16 e c :=
  matches_iff check_1de8a7f27c28_16 e c
example : tests check_1de8a7f27c28_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三条（节选）　鼓励社会资源参与院前医疗急救。
鼓励事项
-/
def check_be3d90d59304_3 : Rule := ⟨.encourage, "", none, "社会资源参与院前医疗急救"⟩
theorem rule_be3d90d59304_3 (e : Evidence) (c : Claim) :
    review check_be3d90d59304_3 e c = .matchesText ↔ applies check_be3d90d59304_3 e c :=
  matches_iff check_be3d90d59304_3 e c
example : tests check_be3d90d59304_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十一条（节选）　鼓励本市的非物质文化遗产代表性项目的代表性传承人、保护单位跨区域设立传承场所。
鼓励事项
-/
def check_4d444733aee1_21 : Rule := ⟨.encourage, "", none, "本市的非物质文化遗产代表性项目的代表性传承人、保护单位跨区域设立传承场所"⟩
theorem rule_4d444733aee1_21 (e : Evidence) (c : Claim) :
    review check_4d444733aee1_21 e c = .matchesText ↔ applies check_4d444733aee1_21 e c :=
  matches_iff check_4d444733aee1_21 e c
example : tests check_4d444733aee1_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十五条（节选）　鼓励和支持公民、法人和其他组织依法设立非物质文化遗产展示场所或者传承场所。
鼓励与支持事项
-/
def check_4d444733aee1_25 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法设立非物质文化遗产展示场所或者传承场所"⟩
theorem rule_4d444733aee1_25 (e : Evidence) (c : Claim) :
    review check_4d444733aee1_25 e c = .matchesText ↔ applies check_4d444733aee1_25 e c :=
  matches_iff check_4d444733aee1_25 e c
example : tests check_4d444733aee1_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠或者委托给公共文化机构收藏、保管、展出。
鼓励事项
-/
def check_4d444733aee1_27 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠或者委托给公共文化机构收藏、保管、展出"⟩
theorem rule_4d444733aee1_27 (e : Evidence) (c : Claim) :
    review check_4d444733aee1_27 e c = .matchesText ↔ applies check_4d444733aee1_27 e c :=
  matches_iff check_4d444733aee1_27 e c
example : tests check_4d444733aee1_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十八条（节选）　鼓励、支持公民、法人和其他组织开展非物质文化遗产文献、典籍、资料的整理、翻译、出版；
鼓励与支持事项
-/
def check_4d444733aee1_28 : Rule := ⟨.both, "", none, "公民、法人和其他组织开展非物质文化遗产文献、典籍、资料的整理、翻译、出版"⟩
theorem rule_4d444733aee1_28 (e : Evidence) (c : Claim) :
    review check_4d444733aee1_28 e c = .matchesText ↔ applies check_4d444733aee1_28 e c :=
  matches_iff check_4d444733aee1_28 e c
example : tests check_4d444733aee1_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十四条（节选）　支持志愿服务组织、志愿者开展非物质文化遗产保护活动。
支持事项
-/
def check_4d444733aee1_34 : Rule := ⟨.support, "", none, "志愿服务组织、志愿者开展非物质文化遗产保护活动"⟩
theorem rule_4d444733aee1_34 (e : Evidence) (c : Claim) :
    review check_4d444733aee1_34 e c = .matchesText ↔ applies check_4d444733aee1_34 e c :=
  matches_iff check_4d444733aee1_34 e c
example : tests check_4d444733aee1_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第四条（节选）　鼓励国内外企业、科研机构、高等院校和个人在开发区进行各种方式的技术合作。
鼓励事项
-/
def check_159c8e3f5e67_4 : Rule := ⟨.encourage, "", none, "国内外企业、科研机构、高等院校和个人在开发区进行各种方式的技术合作"⟩
theorem rule_159c8e3f5e67_4 (e : Evidence) (c : Claim) :
    review check_159c8e3f5e67_4 e c = .matchesText ↔ applies check_159c8e3f5e67_4 e c :=
  matches_iff check_159c8e3f5e67_4 e c
example : tests check_159c8e3f5e67_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
