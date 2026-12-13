import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第十七条（节选）　除专门为犬只开设的服务场所和区域外，禁止携带犬只进入下列公共场所：（一）党政机关、事业单位办公场所；（二）医院、学校和以老年人或者青少年儿童为主要活动人群的公共场所；
按引导语核对前两项的归属
-/
def check_88a671645e71_17 : Rule :=
  ⟨"除专门为犬只开设的服务场所和区域外，禁止携带犬只进入下列公共场所", .member, "党政机关、事业单位办公场所", "医院、学校和以老年人或者青少年儿童为主要活动人群的公共场所"⟩
theorem rule_88a671645e71_17 (e : Evidence) (i : Position) :
    review check_88a671645e71_17 e i = .listed ↔
    e.applies check_88a671645e71_17 i (words check_88a671645e71_17 i) = .yes ∧
    e.fact check_88a671645e71_17 i (words check_88a671645e71_17 i) = .yes :=
  positive_iff check_88a671645e71_17 e i
example : tests check_88a671645e71_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十二条（节选）　在历史文化街区、历史建筑核心保护范围内的活动应当符合保护规划要求，并遵守下列规定：（一）在历史文化街区核心保护范围内，不得进行新建、扩建活动，但新建、扩建必要的基础设施和公共服务设施除外；（二）在历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当经城乡规划主管部门会同同级文物主管部门批准；
按引导语核对前两项的归属
-/
def check_635bac02ae35_22 : Rule :=
  ⟨"在历史文化街区、历史建筑核心保护范围内的活动应当符合保护规划要求，并遵守下列规定", .member, "在历史文化街区核心保护范围内，不得进行新建、扩建活动，但新建、扩建必要的基础设施和公共服务设施除外", "在历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当经城乡规划主管部门会同同级文物主管部门批准"⟩
theorem rule_635bac02ae35_22 (e : Evidence) (i : Position) :
    review check_635bac02ae35_22 e i = .listed ↔
    e.applies check_635bac02ae35_22 i (words check_635bac02ae35_22 i) = .yes ∧
    e.fact check_635bac02ae35_22 i (words check_635bac02ae35_22 i) = .yes :=
  positive_iff check_635bac02ae35_22 e i
example : tests check_635bac02ae35_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第九条（节选）　市容和环境卫生责任区的责任人按照下列规定确定：（一）景区、广场、公园、文化体育场馆、道路、机场、港口、码头、火车站、公共汽车始末站等公共场所由经营人或者管理人负责。（二）实行物业服务的住宅小区由物业服务人负责；
按引导语核对前两项的归属
-/
def check_7ad360d7d3af_9 : Rule :=
  ⟨"市容和环境卫生责任区的责任人按照下列规定确定", .member, "景区、广场、公园、文化体育场馆、道路、机场、港口、码头、火车站、公共汽车始末站等公共场所由经营人或者管理人负责", "实行物业服务的住宅小区由物业服务人负责"⟩
theorem rule_7ad360d7d3af_9 (e : Evidence) (i : Position) :
    review check_7ad360d7d3af_9 e i = .listed ↔
    e.applies check_7ad360d7d3af_9 i (words check_7ad360d7d3af_9 i) = .yes ∧
    e.fact check_7ad360d7d3af_9 i (words check_7ad360d7d3af_9 i) = .yes :=
  positive_iff check_7ad360d7d3af_9 e i
example : tests check_7ad360d7d3af_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第六条（节选）　在维护公共秩序方面，自觉遵守下列文明行为规范：（一）着装整洁得体，言行举止文明；（二）等候服务、办理事务时，遵守公共场所设置的“一米线”等文明引导标识，依次排队，有序礼让；
按引导语核对前两项的归属
-/
def check_43dc1652ebf3_6 : Rule :=
  ⟨"在维护公共秩序方面，自觉遵守下列文明行为规范", .member, "着装整洁得体，言行举止文明", "等候服务、办理事务时，遵守公共场所设置的“一米线”等文明引导标识，依次排队，有序礼让"⟩
theorem rule_43dc1652ebf3_6 (e : Evidence) (i : Position) :
    review check_43dc1652ebf3_6 e i = .listed ↔
    e.applies check_43dc1652ebf3_6 i (words check_43dc1652ebf3_6 i) = .yes ∧
    e.fact check_43dc1652ebf3_6 i (words check_43dc1652ebf3_6 i) = .yes :=
  positive_iff check_43dc1652ebf3_6 e i
example : tests check_43dc1652ebf3_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第八条（节选）　在维护公共卫生方面，自觉遵守下列文明行为规范：（一）维护公共场所干净整洁，爱护公共设施，不乱张贴、乱涂写、乱刻画；（二）讲究卫生，不随地吐痰、便溺，文明如厕；
按引导语核对前两项的归属
-/
def check_43dc1652ebf3_8 : Rule :=
  ⟨"在维护公共卫生方面，自觉遵守下列文明行为规范", .member, "维护公共场所干净整洁，爱护公共设施，不乱张贴、乱涂写、乱刻画", "讲究卫生，不随地吐痰、便溺，文明如厕"⟩
theorem rule_43dc1652ebf3_8 (e : Evidence) (i : Position) :
    review check_43dc1652ebf3_8 e i = .listed ↔
    e.applies check_43dc1652ebf3_8 i (words check_43dc1652ebf3_8 i) = .yes ∧
    e.fact check_43dc1652ebf3_8 i (words check_43dc1652ebf3_8 i) = .yes :=
  positive_iff check_43dc1652ebf3_8 e i
example : tests check_43dc1652ebf3_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十四条（节选）　在维护城乡社区公共文明方面，自觉遵守下列行为规范：（一）遵守居民公约、村规民约，配合社区工作者、物业服务人依法依规开展管理和服务工作，积极参与乡村振兴促进活动，共建文明社区、文明乡村；（二）不损坏公用设施，不占用公共区域，不私接管线，不乱搭乱建；
按引导语核对前两项的归属
-/
def check_43dc1652ebf3_14 : Rule :=
  ⟨"在维护城乡社区公共文明方面，自觉遵守下列行为规范", .member, "遵守居民公约、村规民约，配合社区工作者、物业服务人依法依规开展管理和服务工作，积极参与乡村振兴促进活动，共建文明社区、文明乡村", "不损坏公用设施，不占用公共区域，不私接管线，不乱搭乱建"⟩
theorem rule_43dc1652ebf3_14 (e : Evidence) (i : Position) :
    review check_43dc1652ebf3_14 e i = .listed ↔
    e.applies check_43dc1652ebf3_14 i (words check_43dc1652ebf3_14 i) = .yes ∧
    e.fact check_43dc1652ebf3_14 i (words check_43dc1652ebf3_14 i) = .yes :=
  positive_iff check_43dc1652ebf3_14 e i
example : tests check_43dc1652ebf3_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十七条（节选）　在弘扬社会正气方面，倡导下列文明行为：（一）助人为乐，为空巢老人、留守儿童等特殊群体和行动不便或者有其他特殊困难的人员，提供力所能及的帮助；（二）见义勇为，采取安全、适当方式依法制止违法犯罪行为，有序参加抢险救灾救人等活动；
按引导语核对前两项的归属
-/
def check_43dc1652ebf3_17 : Rule :=
  ⟨"在弘扬社会正气方面，倡导下列文明行为", .member, "助人为乐，为空巢老人、留守儿童等特殊群体和行动不便或者有其他特殊困难的人员，提供力所能及的帮助", "见义勇为，采取安全、适当方式依法制止违法犯罪行为，有序参加抢险救灾救人等活动"⟩
theorem rule_43dc1652ebf3_17 (e : Evidence) (i : Position) :
    review check_43dc1652ebf3_17 e i = .listed ↔
    e.applies check_43dc1652ebf3_17 i (words check_43dc1652ebf3_17 i) = .yes ∧
    e.fact check_43dc1652ebf3_17 i (words check_43dc1652ebf3_17 i) = .yes :=
  positive_iff check_43dc1652ebf3_17 e i
example : tests check_43dc1652ebf3_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
