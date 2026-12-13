import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第九条（节选）　保护区管理机构主要履行以下职责：（一）宣传、贯彻执行国家有关自然保护区的法律、法规和方针、政策；（二）组织编制、修改、实施保护区总体规划和专项规划，制定各项管理制度；
按引导语核对前两项义务
-/
def check_f3c4a32e9515_9 : Rule :=
  ⟨"保护区管理机构主要履行以下职责", .must, "宣传、贯彻执行国家有关自然保护区的法律、法规和方针、政策", "组织编制、修改、实施保护区总体规划和专项规划，制定各项管理制度"⟩
theorem rule_f3c4a32e9515_9 (e : Evidence) (i : Position) :
    review check_f3c4a32e9515_9 e i = .fulfilled ↔
    e.applies check_f3c4a32e9515_9 i (words check_f3c4a32e9515_9 i) = .yes ∧
    e.fact check_f3c4a32e9515_9 i (words check_f3c4a32e9515_9 i) = .yes :=
  positive_iff check_f3c4a32e9515_9 e i
example : tests check_f3c4a32e9515_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十三条（节选）　旗（市、区）人民政府应当加强苏木乡镇、嘎查村人居环境基础设施建设，具体包括：（一）生活饮用水、燃气、供热、排水、排污设施；（二）公共厕所和生活垃圾、建筑垃圾、污水处理设施；
按引导语核对前两项的归属
-/
def check_23f7c63f326b_13 : Rule :=
  ⟨"旗（市、区）人民政府应当加强苏木乡镇、嘎查村人居环境基础设施建设，具体包括", .member, "生活饮用水、燃气、供热、排水、排污设施", "公共厕所和生活垃圾、建筑垃圾、污水处理设施"⟩
theorem rule_23f7c63f326b_13 (e : Evidence) (i : Position) :
    review check_23f7c63f326b_13 e i = .listed ↔
    e.applies check_23f7c63f326b_13 i (words check_23f7c63f326b_13 i) = .yes ∧
    e.fact check_23f7c63f326b_13 i (words check_23f7c63f326b_13 i) = .yes :=
  positive_iff check_23f7c63f326b_13 e i
example : tests check_23f7c63f326b_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第九条（节选）　在养犬管理工作中，城市管理执法部门应当履行下列职责：（一）捕捉遗弃犬、遗失犬、流浪犬；（二）负责犬只收容中心的监督管理；
按引导语核对前两项义务
-/
def check_3802efd37c2e_9 : Rule :=
  ⟨"在养犬管理工作中，城市管理执法部门应当履行下列职责", .must, "捕捉遗弃犬、遗失犬、流浪犬", "负责犬只收容中心的监督管理"⟩
theorem rule_3802efd37c2e_9 (e : Evidence) (i : Position) :
    review check_3802efd37c2e_9 e i = .fulfilled ↔
    e.applies check_3802efd37c2e_9 i (words check_3802efd37c2e_9 i) = .yes ∧
    e.fact check_3802efd37c2e_9 i (words check_3802efd37c2e_9 i) = .yes :=
  positive_iff check_3802efd37c2e_9 e i
example : tests check_3802efd37c2e_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十六条（节选）　旗（市、区）人民政府应当依据重污染天气的预警等级，及时启动重污染天气应对预案，根据应对需要可以采取下列应对措施，相关单位和个人应当配合：（一）责令有关企业停产或者限产；（二）限制部分机动车行驶和非道路移动机械使用；
按引导语核对前两项的归属
-/
def check_41f11edd2e60_36 : Rule :=
  ⟨"旗（市、区）人民政府应当依据重污染天气的预警等级，及时启动重污染天气应对预案，根据应对需要可以采取下列应对措施，相关单位和个人应当配合", .member, "责令有关企业停产或者限产", "限制部分机动车行驶和非道路移动机械使用"⟩
theorem rule_41f11edd2e60_36 (e : Evidence) (i : Position) :
    review check_41f11edd2e60_36 e i = .listed ↔
    e.applies check_41f11edd2e60_36 i (words check_41f11edd2e60_36 i) = .yes ∧
    e.fact check_41f11edd2e60_36 i (words check_41f11edd2e60_36 i) = .yes :=
  positive_iff check_41f11edd2e60_36 e i
example : tests check_41f11edd2e60_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十条（节选）　维护公共秩序，爱护公共设施，保持公共卫生，应当自觉遵守下列规定：（一）升国旗、唱国歌和祭奠烈士时应当庄严肃穆；（二）参观博物馆、纪念馆等场馆，观看电影、话剧、文艺演出、体育比赛、那达慕大会等活动时服从工作人员指挥，遵守场馆内外公布的警示和行为规范，离场时随身带走垃圾；
按引导语核对前两项义务
-/
def check_f609c299a580_10 : Rule :=
  ⟨"维护公共秩序，爱护公共设施，保持公共卫生，应当自觉遵守下列规定", .must, "升国旗、唱国歌和祭奠烈士时应当庄严肃穆", "参观博物馆、纪念馆等场馆，观看电影、话剧、文艺演出、体育比赛、那达慕大会等活动时服从工作人员指挥，遵守场馆内外公布的警示和行为规范，离场时随身带走垃圾"⟩
theorem rule_f609c299a580_10 (e : Evidence) (i : Position) :
    review check_f609c299a580_10 e i = .fulfilled ↔
    e.applies check_f609c299a580_10 i (words check_f609c299a580_10 i) = .yes ∧
    e.fact check_f609c299a580_10 i (words check_f609c299a580_10 i) = .yes :=
  positive_iff check_f609c299a580_10 e i
example : tests check_f609c299a580_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十一条（节选）　保护生态环境，厉行勤俭节约，自觉遵守下列规定：（一）减少废气、废水、废物等污染物排放；（二）垃圾等废弃物应当分类丢弃；
按引导语核对前两项的归属
-/
def check_f609c299a580_11 : Rule :=
  ⟨"保护生态环境，厉行勤俭节约，自觉遵守下列规定", .member, "减少废气、废水、废物等污染物排放", "垃圾等废弃物应当分类丢弃"⟩
theorem rule_f609c299a580_11 (e : Evidence) (i : Position) :
    review check_f609c299a580_11 e i = .listed ↔
    e.applies check_f609c299a580_11 i (words check_f609c299a580_11 i) = .yes ∧
    e.fact check_f609c299a580_11 i (words check_f609c299a580_11 i) = .yes :=
  positive_iff check_f609c299a580_11 e i
example : tests check_f609c299a580_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
