import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三十七条（节选）　鼓励在住宅小区开展公益性宣传，将社会主义核心价值观、促进民族团结进步、加强生态环境保护、建设文明城市、法治宣传、消防安全、实施垃圾分类等纳入宣传内容。
政策表述与事项
-/
def check_09efb66b2d87_37 : Rule := ⟨"", [.encourage], .none, "在住宅小区开展公益性宣传，将社会主义核心价值观、促进民族团结进步、加强生态环境保护、建设文明城市、法治宣传、消防安全、实施垃圾分类等纳入宣传内容"⟩
theorem rule_09efb66b2d87_37 (e : Evidence) (cs : List Claim) :
    review check_09efb66b2d87_37 e cs = .matchesText ↔ applies check_09efb66b2d87_37 e cs :=
  matches_iff check_09efb66b2d87_37 e cs
example : tests check_09efb66b2d87_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十二条（节选）　鼓励蒙医医疗机构以及其他社会力量设立蒙医养生服务机构，发挥蒙医药养生、康复、保健等功能，推进蒙药浴、蒙药膳发展，建立蒙医治未病服务体系，提高人民群众健康水平。
政策表述与事项
-/
def check_12f800b63261_12 : Rule := ⟨"", [.encourage], .none, "蒙医医疗机构以及其他社会力量设立蒙医养生服务机构，发挥蒙医药养生、康复、保健等功能，推进蒙药浴、蒙药膳发展，建立蒙医治未病服务体系，提高人民群众健康水平"⟩
theorem rule_12f800b63261_12 (e : Evidence) (cs : List Claim) :
    review check_12f800b63261_12 e cs = .matchesText ↔ applies check_12f800b63261_12 e cs :=
  matches_iff check_12f800b63261_12 e cs
example : tests check_12f800b63261_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第九条（节选）　鼓励和支持社会力量，依托文物遗址、历史建筑、工业遗产、农业遗产、红色遗址、文化景观和非物质文化遗产等，依法设立主题突出、特色鲜明、具有重要传承价值的特色博物馆。
政策表述与事项
-/
def check_088866b86a31_9 : Rule := ⟨"", [.encourage, .support], .none, "社会力量，依托文物遗址、历史建筑、工业遗产、农业遗产、红色遗址、文化景观和非物质文化遗产等，依法设立主题突出、特色鲜明、具有重要传承价值的特色博物馆"⟩
theorem rule_088866b86a31_9 (e : Evidence) (cs : List Claim) :
    review check_088866b86a31_9 e cs = .matchesText ↔ applies check_088866b86a31_9 e cs :=
  matches_iff check_088866b86a31_9 e cs
example : tests check_088866b86a31_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十七条（节选）　鼓励支持组建博物馆联盟，以博物馆联盟为平台，开展学术论坛、人才培训、展览交流、研学合作、信息资源共享共建等活动，促进博物馆共同发展。
政策表述与事项
-/
def check_088866b86a31_27 : Rule := ⟨"", [.encourage, .support], .none, "组建博物馆联盟，以博物馆联盟为平台，开展学术论坛、人才培训、展览交流、研学合作、信息资源共享共建等活动，促进博物馆共同发展"⟩
theorem rule_088866b86a31_27 (e : Evidence) (cs : List Claim) :
    review check_088866b86a31_27 e cs = .matchesText ↔ applies check_088866b86a31_27 e cs :=
  matches_iff check_088866b86a31_27 e cs
example : tests check_088866b86a31_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十四条（节选）　鼓励博物馆与各类学校、科研机构建立合作关系，结合教育计划、教学需求和研究课题，充分利用博物馆资源开展教育教学、研学实践、科学研究等活动。
政策表述与事项
-/
def check_088866b86a31_34 : Rule := ⟨"", [.encourage], .none, "博物馆与各类学校、科研机构建立合作关系，结合教育计划、教学需求和研究课题，充分利用博物馆资源开展教育教学、研学实践、科学研究等活动"⟩
theorem rule_088866b86a31_34 (e : Evidence) (cs : List Claim) :
    review check_088866b86a31_34 e cs = .matchesText ↔ applies check_088866b86a31_34 e cs :=
  matches_iff check_088866b86a31_34 e cs
example : tests check_088866b86a31_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十六条（节选）　鼓励博物馆挖掘藏品内涵，与文化创意、旅游等产业相结合，通过合作、委托、独立研发等途径，加大文创产品研发力度。
政策表述与事项
-/
def check_088866b86a31_36 : Rule := ⟨"", [.encourage], .none, "博物馆挖掘藏品内涵，与文化创意、旅游等产业相结合，通过合作、委托、独立研发等途径，加大文创产品研发力度"⟩
theorem rule_088866b86a31_36 (e : Evidence) (cs : List Claim) :
    review check_088866b86a31_36 e cs = .matchesText ↔ applies check_088866b86a31_36 e cs :=
  matches_iff check_088866b86a31_36 e cs
example : tests check_088866b86a31_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十七条（节选）　鼓励博物馆与国内外高水平院馆建立合作关系，在历史文化遗产保护、展览陈列、文化创意、人才培养等方面深入开展合作，促进各类博物馆优势互补、资源共享、互惠互利、信息互通、学术交流。
政策表述与事项
-/
def check_088866b86a31_37 : Rule := ⟨"", [.encourage], .none, "博物馆与国内外高水平院馆建立合作关系，在历史文化遗产保护、展览陈列、文化创意、人才培养等方面深入开展合作，促进各类博物馆优势互补、资源共享、互惠互利、信息互通、学术交流"⟩
theorem rule_088866b86a31_37 (e : Evidence) (cs : List Claim) :
    review check_088866b86a31_37 e cs = .matchesText ↔ applies check_088866b86a31_37 e cs :=
  matches_iff check_088866b86a31_37 e cs
example : tests check_088866b86a31_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第七条（节选）　市人民政府鼓励城市排水科学研究和引进、推广、使用先进技术、设备，提高城市排水的现代化水平。
政策表述与事项
-/
def check_8b736f9ce5ff_7 : Rule := ⟨"市人民政府", [.encourage], .none, "城市排水科学研究和引进、推广、使用先进技术、设备，提高城市排水的现代化水平"⟩
theorem rule_8b736f9ce5ff_7 (e : Evidence) (cs : List Claim) :
    review check_8b736f9ce5ff_7 e cs = .matchesText ↔ applies check_8b736f9ce5ff_7 e cs :=
  matches_iff check_8b736f9ce5ff_7 e cs
example : tests check_8b736f9ce5ff_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第九条（节选）　鼓励企业、个人等社会力量参与大青山前坡生态保护工作，对作出突出贡献的由市和所在地旗、区人民政府给予表彰奖励。
政策表述与事项
-/
def check_ccca55c5d98f_9 : Rule := ⟨"", [.encourage], .none, "企业、个人等社会力量参与大青山前坡生态保护工作，对作出突出贡献的由市和所在地旗、区人民政府给予表彰奖励"⟩
theorem rule_ccca55c5d98f_9 (e : Evidence) (cs : List Claim) :
    review check_ccca55c5d98f_9 e cs = .matchesText ↔ applies check_ccca55c5d98f_9 e cs :=
  matches_iff check_ccca55c5d98f_9 e cs
example : tests check_ccca55c5d98f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十四条（节选）　支持国内外知名高校和科研院所在本市设立新型研发机构，推动产业发展扩大就业。
政策表述与事项
-/
def check_b867e2a67988_14 : Rule := ⟨"", [.support], .none, "国内外知名高校和科研院所在本市设立新型研发机构，推动产业发展扩大就业"⟩
theorem rule_b867e2a67988_14 (e : Evidence) (cs : List Claim) :
    review check_b867e2a67988_14 e cs = .matchesText ↔ applies check_b867e2a67988_14 e cs :=
  matches_iff check_b867e2a67988_14 e cs
example : tests check_b867e2a67988_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十九条（节选）　鼓励高校、职业院校（含技工院校）、企业和社会力量创办创业园和创业孵化基地，按照规定给予资金奖补。
政策表述与事项
-/
def check_b867e2a67988_19 : Rule := ⟨"", [.encourage], .none, "高校、职业院校（含技工院校）、企业和社会力量创办创业园和创业孵化基地，按照规定给予资金奖补"⟩
theorem rule_b867e2a67988_19 (e : Evidence) (cs : List Claim) :
    review check_b867e2a67988_19 e cs = .matchesText ↔ applies check_b867e2a67988_19 e cs :=
  matches_iff check_b867e2a67988_19 e cs
example : tests check_b867e2a67988_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十条（节选）　支持行业协会、咨询服务机构、人力资源服务机构等企业和社会组织参与创业项目资源库建设，按照规定给予补贴。
政策表述与事项
-/
def check_b867e2a67988_20 : Rule := ⟨"", [.support], .none, "行业协会、咨询服务机构、人力资源服务机构等企业和社会组织参与创业项目资源库建设，按照规定给予补贴"⟩
theorem rule_b867e2a67988_20 (e : Evidence) (cs : List Claim) :
    review check_b867e2a67988_20 e cs = .matchesText ↔ applies check_b867e2a67988_20 e cs :=
  matches_iff check_b867e2a67988_20 e cs
example : tests check_b867e2a67988_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十一条（节选）　支持企业、社会组织、创业园、创业孵化基地、四众创业支撑平台、创业指导大师工作室等为创业者提供创业指导和服务，根据其提供的创业服务数量和效果给予创业服务补助。
政策表述与事项
-/
def check_b867e2a67988_21 : Rule := ⟨"", [.support], .none, "企业、社会组织、创业园、创业孵化基地、四众创业支撑平台、创业指导大师工作室等为创业者提供创业指导和服务，根据其提供的创业服务数量和效果给予创业服务补助"⟩
theorem rule_b867e2a67988_21 (e : Evidence) (cs : List Claim) :
    review check_b867e2a67988_21 e cs = .matchesText ↔ applies check_b867e2a67988_21 e cs :=
  matches_iff check_b867e2a67988_21 e cs
example : tests check_b867e2a67988_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十七条（节选）　鼓励企业与高校、职业院校（含技工院校）及其职业技能培训机构建立企校合作机制，开展学生实习实训和企业新型学徒制等培训，共同培养企业所需实用型人才。
政策表述与事项
-/
def check_b867e2a67988_37 : Rule := ⟨"", [.encourage], .none, "企业与高校、职业院校（含技工院校）及其职业技能培训机构建立企校合作机制，开展学生实习实训和企业新型学徒制等培训，共同培养企业所需实用型人才"⟩
theorem rule_b867e2a67988_37 (e : Evidence) (cs : List Claim) :
    review check_b867e2a67988_37 e cs = .matchesText ↔ applies check_b867e2a67988_37 e cs :=
  matches_iff check_b867e2a67988_37 e cs
example : tests check_b867e2a67988_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十四条（节选）　倡导和鼓励环保低碳的绿色生活方式，节约用水、电、气等资源；
政策表述与事项
-/
def check_693b3424b1c4_14 : Rule := ⟨"", [.advocate, .encourage], .none, "环保低碳的绿色生活方式，节约用水、电、气等资源"⟩
theorem rule_693b3424b1c4_14 (e : Evidence) (cs : List Claim) :
    review check_693b3424b1c4_14 e cs = .matchesText ↔ applies check_693b3424b1c4_14 e cs :=
  matches_iff check_693b3424b1c4_14 e cs
example : tests check_693b3424b1c4_14 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十六条（节选）　倡导和鼓励公民关爱独居的空巢老人、留守儿童、失独家庭、残疾人等特殊群体。
政策表述与事项
-/
def check_693b3424b1c4_16 : Rule := ⟨"", [.advocate, .encourage], .none, "公民关爱独居的空巢老人、留守儿童、失独家庭、残疾人等特殊群体"⟩
theorem rule_693b3424b1c4_16 (e : Evidence) (cs : List Claim) :
    review check_693b3424b1c4_16 e cs = .matchesText ↔ applies check_693b3424b1c4_16 e cs :=
  matches_iff check_693b3424b1c4_16 e cs
example : tests check_693b3424b1c4_16 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十七条（节选）　倡导和鼓励公民无偿献血、捐献人体（遗体）组织及器官。
政策表述与事项
-/
def check_693b3424b1c4_17 : Rule := ⟨"", [.advocate, .encourage], .none, "公民无偿献血、捐献人体（遗体）组织及器官"⟩
theorem rule_693b3424b1c4_17 (e : Evidence) (cs : List Claim) :
    review check_693b3424b1c4_17 e cs = .matchesText ↔ applies check_693b3424b1c4_17 e cs :=
  matches_iff check_693b3424b1c4_17 e cs
example : tests check_693b3424b1c4_17 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十八条（节选）　倡导公民向英雄模范学习，崇尚英雄模范，传承、弘扬英雄模范精神。
政策表述与事项
-/
def check_693b3424b1c4_18 : Rule := ⟨"", [.advocate], .none, "公民向英雄模范学习，崇尚英雄模范，传承、弘扬英雄模范精神"⟩
theorem rule_693b3424b1c4_18 (e : Evidence) (cs : List Claim) :
    review check_693b3424b1c4_18 e cs = .matchesText ↔ applies check_693b3424b1c4_18 e cs :=
  matches_iff check_693b3424b1c4_18 e cs
example : tests check_693b3424b1c4_18 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十条（节选）　鼓励和支持志愿服务活动，推动依法建立各类志愿服务组织和全社会广泛参与志愿服务活动。
政策表述与事项
-/
def check_693b3424b1c4_20 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务活动，推动依法建立各类志愿服务组织和全社会广泛参与志愿服务活动"⟩
theorem rule_693b3424b1c4_20 (e : Evidence) (cs : List Claim) :
    review check_693b3424b1c4_20 e cs = .matchesText ↔ applies check_693b3424b1c4_20 e cs :=
  matches_iff check_693b3424b1c4_20 e cs
example : tests check_693b3424b1c4_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十一条（节选）　鼓励和支持国家机关、企业事业单位和社会组织利用本单位场所、设施设立爱心服务点，为环卫工人和其他户外工作人员等需要帮助的人员提供便利服务。
政策表述与事项
-/
def check_693b3424b1c4_21 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和社会组织利用本单位场所、设施设立爱心服务点，为环卫工人和其他户外工作人员等需要帮助的人员提供便利服务"⟩
theorem rule_693b3424b1c4_21 (e : Evidence) (cs : List Claim) :
    review check_693b3424b1c4_21 e cs = .matchesText ↔ applies check_693b3424b1c4_21 e cs :=
  matches_iff check_693b3424b1c4_21 e cs
example : tests check_693b3424b1c4_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第二十二条（节选）　鼓励电动自行车停放、充电场所的产权人或者管理人，电动自行车生产者、销售者和使用人为电动自行车及充电设施投保火灾相关保险。
政策表述与事项
-/
def check_fd4f3347fa18_22 : Rule := ⟨"", [.encourage], .none, "电动自行车停放、充电场所的产权人或者管理人，电动自行车生产者、销售者和使用人为电动自行车及充电设施投保火灾相关保险"⟩
theorem rule_fd4f3347fa18_22 (e : Evidence) (cs : List Claim) :
    review check_fd4f3347fa18_22 e cs = .matchesText ↔ applies check_fd4f3347fa18_22 e cs :=
  matches_iff check_fd4f3347fa18_22 e cs
example : tests check_fd4f3347fa18_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十三条（节选）　倡导推动德治教化，弘扬中华民族传统美德。
政策表述与事项
-/
def check_926fa9078f70_53 : Rule := ⟨"", [.advocate], .none, "推动德治教化，弘扬中华民族传统美德"⟩
theorem rule_926fa9078f70_53 (e : Evidence) (cs : List Claim) :
    review check_926fa9078f70_53 e cs = .matchesText ↔ applies check_926fa9078f70_53 e cs :=
  matches_iff check_926fa9078f70_53 e cs
example : tests check_926fa9078f70_53 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十条（节选）　本市鼓励和支持绿色食品加工、机械装备制造、冶金和现代化工等传统优势产业与特色产业的技术改造和提升，重点发展主要行业的共性关键技术，先进的工程设计技术、制造技术，节能降耗技术。
政策表述与事项
-/
def check_adc4bb2b4d44_10 : Rule := ⟨"本市", [.encourage, .support], .none, "绿色食品加工、机械装备制造、冶金和现代化工等传统优势产业与特色产业的技术改造和提升，重点发展主要行业的共性关键技术，先进的工程设计技术、制造技术，节能降耗技术"⟩
theorem rule_adc4bb2b4d44_10 (e : Evidence) (cs : List Claim) :
    review check_adc4bb2b4d44_10 e cs = .matchesText ↔ applies check_adc4bb2b4d44_10 e cs :=
  matches_iff check_adc4bb2b4d44_10 e cs
example : tests check_adc4bb2b4d44_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十六条（节选）　市人民政府鼓励和引导企业制定技术创新战略规划，增加研发投入。
政策表述与事项
-/
def check_adc4bb2b4d44_16 : Rule := ⟨"市人民政府", [.encourage, .guide], .none, "企业制定技术创新战略规划，增加研发投入"⟩
theorem rule_adc4bb2b4d44_16 (e : Evidence) (cs : List Claim) :
    review check_adc4bb2b4d44_16 e cs = .matchesText ↔ applies check_adc4bb2b4d44_16 e cs :=
  matches_iff check_adc4bb2b4d44_16 e cs
example : tests check_adc4bb2b4d44_16 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十八条（节选）　本市鼓励和支持农牧业研究开发机构、高等院校和从事农牧业研究的科学技术人员围绕优势特色产业和设施农业、休闲观光农业、规模化养殖业、种植业等重点领域加快农牧业科学技术成果转化和产业化，加强农业科技园区、农业试验示范推广基地建设，培育农牧业科技企业。
政策表述与事项
-/
def check_adc4bb2b4d44_18 : Rule := ⟨"本市", [.encourage, .support], .none, "农牧业研究开发机构、高等院校和从事农牧业研究的科学技术人员围绕优势特色产业和设施农业、休闲观光农业、规模化养殖业、种植业等重点领域加快农牧业科学技术成果转化和产业化，加强农业科技园区、农业试验示范推广基地建设，培育农牧业科技企业"⟩
theorem rule_adc4bb2b4d44_18 (e : Evidence) (cs : List Claim) :
    review check_adc4bb2b4d44_18 e cs = .matchesText ↔ applies check_adc4bb2b4d44_18 e cs :=
  matches_iff check_adc4bb2b4d44_18 e cs
example : tests check_adc4bb2b4d44_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十九条（节选）　本市鼓励和支持企业、高等院校、科学技术研究开发机构开展资源与环境、人口与健康、防灾减灾、公共安全等社会事业领域的科学研究与技术创新，促进科学技术成果惠及民生与社会发展。
政策表述与事项
-/
def check_adc4bb2b4d44_19 : Rule := ⟨"本市", [.encourage, .support], .none, "企业、高等院校、科学技术研究开发机构开展资源与环境、人口与健康、防灾减灾、公共安全等社会事业领域的科学研究与技术创新，促进科学技术成果惠及民生与社会发展"⟩
theorem rule_adc4bb2b4d44_19 (e : Evidence) (cs : List Claim) :
    review check_adc4bb2b4d44_19 e cs = .matchesText ↔ applies check_adc4bb2b4d44_19 e cs :=
  matches_iff check_adc4bb2b4d44_19 e cs
example : tests check_adc4bb2b4d44_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第七条（节选）　鼓励和支持人工智能、区块链等技术在网络虚假信息治理领域的研发与推广应用，提升网络虚假信息识别、溯源、处置的智能化水平。
政策表述与事项
-/
def check_fd355c1b82ca_7 : Rule := ⟨"", [.encourage, .support], .none, "人工智能、区块链等技术在网络虚假信息治理领域的研发与推广应用，提升网络虚假信息识别、溯源、处置的智能化水平"⟩
theorem rule_fd355c1b82ca_7 (e : Evidence) (cs : List Claim) :
    review check_fd355c1b82ca_7 e cs = .matchesText ↔ applies check_fd355c1b82ca_7 e cs :=
  matches_iff check_fd355c1b82ca_7 e cs
example : tests check_fd355c1b82ca_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第十一条（节选）　鼓励、支持公民、法人和其他组织通过捐赠、资助、志愿服务等方式，参与院前医疗急救服务事业。
政策表述与事项
-/
def check_46212efc5109_11 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过捐赠、资助、志愿服务等方式，参与院前医疗急救服务事业"⟩
theorem rule_46212efc5109_11 (e : Evidence) (cs : List Claim) :
    review check_46212efc5109_11 e cs = .matchesText ↔ applies check_46212efc5109_11 e cs :=
  matches_iff check_46212efc5109_11 e cs
example : tests check_46212efc5109_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
