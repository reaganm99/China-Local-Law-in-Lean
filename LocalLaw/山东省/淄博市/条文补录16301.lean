import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第三十二条（节选）　国有企业、国有控股企业和其他公有制企业，应当公开下列事项:（一）中期、长期发展规划和生产经营重大决策；（二）改制、并购、分立、合作、重组、租赁、承包、破产、拍卖方案，职工裁员分流安置方案；
按引导语核对前两项义务
-/
def check_450c1c9ee4cc_32 : Rule :=
  ⟨"国有企业、国有控股企业和其他公有制企业，应当公开下列事项", .must, "中期、长期发展规划和生产经营重大决策", "改制、并购、分立、合作、重组、租赁、承包、破产、拍卖方案，职工裁员分流安置方案"⟩
theorem rule_450c1c9ee4cc_32 (e : Evidence) (i : Position) :
    review check_450c1c9ee4cc_32 e i = .fulfilled ↔
    e.applies check_450c1c9ee4cc_32 i (words check_450c1c9ee4cc_32 i) = .yes ∧
    e.fact check_450c1c9ee4cc_32 i (words check_450c1c9ee4cc_32 i) = .yes :=
  positive_iff check_450c1c9ee4cc_32 e i
example : tests check_450c1c9ee4cc_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第二条（节选）　在本市行政区域内的下列场所禁止吸烟：（一）影剧院、音乐厅、歌舞厅、录像厅（室）、游艺厅（室），各类营业性的会堂、会议厅（室）；（二）体育馆的观众厅和比赛厅，图书馆的阅览室，博物馆、美术馆和展览馆的展示厅；
按引导语核对前两项禁止事项
-/
def check_42b3b55a88c7_2 : Rule :=
  ⟨"在本市行政区域内的下列场所禁止吸烟", .ban, "影剧院、音乐厅、歌舞厅、录像厅（室）、游艺厅（室），各类营业性的会堂、会议厅（室）", "体育馆的观众厅和比赛厅，图书馆的阅览室，博物馆、美术馆和展览馆的展示厅"⟩
theorem rule_42b3b55a88c7_2 (e : Evidence) (i : Position) :
    review check_42b3b55a88c7_2 e i = .prohibited ↔
    e.applies check_42b3b55a88c7_2 i (words check_42b3b55a88c7_2 i) = .yes ∧
    e.fact check_42b3b55a88c7_2 i (words check_42b3b55a88c7_2 i) = .yes :=
  positive_iff check_42b3b55a88c7_2 e i
example : tests check_42b3b55a88c7_2 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第十三条（节选）　建设项目的绿化用地面积占用地总面积的比例，应当符合下列规定：（一）新建住宅区不低于35%，其中公共绿地人均面积居住区级不得低于1.5平方米，小区级不得低于1平方米，组团级不得低于0.5平方米；（二）改建住宅区不低于30%，其中公共绿地人均面积居住区级不得低于1.05平方米，小区级不得低于0.7平方米，组团级不得低于0.35平方米；
按引导语核对前两项的归属
-/
def check_367c357a3d58_13 : Rule :=
  ⟨"建设项目的绿化用地面积占用地总面积的比例，应当符合下列规定", .member, "新建住宅区不低于35%，其中公共绿地人均面积居住区级不得低于1.5平方米，小区级不得低于1平方米，组团级不得低于0.5平方米", "改建住宅区不低于30%，其中公共绿地人均面积居住区级不得低于1.05平方米，小区级不得低于0.7平方米，组团级不得低于0.35平方米"⟩
theorem rule_367c357a3d58_13 (e : Evidence) (i : Position) :
    review check_367c357a3d58_13 e i = .listed ↔
    e.applies check_367c357a3d58_13 i (words check_367c357a3d58_13 i) = .yes ∧
    e.fact check_367c357a3d58_13 i (words check_367c357a3d58_13 i) = .yes :=
  positive_iff check_367c357a3d58_13 e i
example : tests check_367c357a3d58_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第十五条（节选）　在一级保护区内禁止下列行为：（一）新建、改建、扩建与供水设施、防洪设施和水源地保护无关的建设项目；（二）擅自新建、改建、扩建取水设施；
按引导语核对前两项禁止事项
-/
def check_9e3a5f471a41_15 : Rule :=
  ⟨"在一级保护区内禁止下列行为", .ban, "新建、改建、扩建与供水设施、防洪设施和水源地保护无关的建设项目", "擅自新建、改建、扩建取水设施"⟩
theorem rule_9e3a5f471a41_15 (e : Evidence) (i : Position) :
    review check_9e3a5f471a41_15 e i = .prohibited ↔
    e.applies check_9e3a5f471a41_15 i (words check_9e3a5f471a41_15 i) = .yes ∧
    e.fact check_9e3a5f471a41_15 i (words check_9e3a5f471a41_15 i) = .yes :=
  positive_iff check_9e3a5f471a41_15 e i
example : tests check_9e3a5f471a41_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第二十四条（节选）　博山区、淄川区、临淄区、张店区人民政府在水源地保护管理中履行下列职责：（一）加强对本辖区内水源地保护管理工作的领导，建立实施本条例的各项责任制，监督检查责任制的落实；（二）按照水源地保护专项规划，制定并落实水源地保护管理方案；
按引导语核对前两项义务
-/
def check_9e3a5f471a41_24 : Rule :=
  ⟨"博山区、淄川区、临淄区、张店区人民政府在水源地保护管理中履行下列职责", .must, "加强对本辖区内水源地保护管理工作的领导，建立实施本条例的各项责任制，监督检查责任制的落实", "按照水源地保护专项规划，制定并落实水源地保护管理方案"⟩
theorem rule_9e3a5f471a41_24 (e : Evidence) (i : Position) :
    review check_9e3a5f471a41_24 e i = .fulfilled ↔
    e.applies check_9e3a5f471a41_24 i (words check_9e3a5f471a41_24 i) = .yes ∧
    e.fact check_9e3a5f471a41_24 i (words check_9e3a5f471a41_24 i) = .yes :=
  positive_iff check_9e3a5f471a41_24 e i
example : tests check_9e3a5f471a41_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第二十七条（节选）　政府有关部门在水源地保护管理中履行下列职责：（一）市发展改革部门组织编制水源地经济社会发展规划，合理规划，明确禁止、限制、鼓励发展的行业和项目；会同水行政、生态环境等部门对水源地重大项目布局提出建议并协助实施；会同有关部门制定水源地生态补偿机制实施办法，并对生态补偿资金落实情况实施督促检查；（二）公安机关负责水源地的治安管理工作，以及环境污染犯罪案件的查处工作；
按引导语核对前两项的归属
-/
def check_9e3a5f471a41_27 : Rule :=
  ⟨"政府有关部门在水源地保护管理中履行下列职责", .member, "市发展改革部门组织编制水源地经济社会发展规划，合理规划，明确禁止、限制、鼓励发展的行业和项目；会同水行政、生态环境等部门对水源地重大项目布局提出建议并协助实施；会同有关部门制定水源地生态补偿机制实施办法，并对生态补偿资金落实情况实施督促检查", "公安机关负责水源地的治安管理工作，以及环境污染犯罪案件的查处工作"⟩
theorem rule_9e3a5f471a41_27 (e : Evidence) (i : Position) :
    review check_9e3a5f471a41_27 e i = .listed ↔
    e.applies check_9e3a5f471a41_27 i (words check_9e3a5f471a41_27 i) = .yes ∧
    e.fact check_9e3a5f471a41_27 i (words check_9e3a5f471a41_27 i) = .yes :=
  positive_iff check_9e3a5f471a41_27 e i
example : tests check_9e3a5f471a41_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十七条（节选）　禁止实施下列影响城市排水设施运行的行为：（一）损毁、盗窃、穿凿、堵塞城市排水设施；（二）擅自连接、更改城市排水设施或者将雨水、污水管道混接；
按引导语核对前两项禁止事项
-/
def check_a706f4520460_27 : Rule :=
  ⟨"禁止实施下列影响城市排水设施运行的行为", .ban, "损毁、盗窃、穿凿、堵塞城市排水设施", "擅自连接、更改城市排水设施或者将雨水、污水管道混接"⟩
theorem rule_a706f4520460_27 (e : Evidence) (i : Position) :
    review check_a706f4520460_27 e i = .prohibited ↔
    e.applies check_a706f4520460_27 i (words check_a706f4520460_27 i) = .yes ∧
    e.fact check_a706f4520460_27 i (words check_a706f4520460_27 i) = .yes :=
  positive_iff check_a706f4520460_27 e i
example : tests check_a706f4520460_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十一条（节选）　国有资金占控股或者主导地位的依法必须进行招标的工程建设项目，应当进行公开招标；有下列情形之一的，可以邀请招标:（一）技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择；（二）采用公开招标方式的费用占项目合同金额的比例过大。
按引导语核对前两项的归属
-/
def check_c4f65ec0abb4_11 : Rule :=
  ⟨"国有资金占控股或者主导地位的依法必须进行招标的工程建设项目，应当进行公开招标；有下列情形之一的，可以邀请招标", .member, "技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择", "采用公开招标方式的费用占项目合同金额的比例过大"⟩
theorem rule_c4f65ec0abb4_11 (e : Evidence) (i : Position) :
    review check_c4f65ec0abb4_11 e i = .listed ↔
    e.applies check_c4f65ec0abb4_11 i (words check_c4f65ec0abb4_11 i) = .yes ∧
    e.fact check_c4f65ec0abb4_11 i (words check_c4f65ec0abb4_11 i) = .yes :=
  positive_iff check_c4f65ec0abb4_11 e i
example : tests check_c4f65ec0abb4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三十三条（节选）　下列人员不得担任评标委员会成员，已经担任的应当更换:（一）投标人的负责人及其近亲属，参加投标的工作人员的近亲属；（二）项目主管部门、有关行政监督部门的工作人员；
按引导语核对前两项的归属
-/
def check_c4f65ec0abb4_33 : Rule :=
  ⟨"下列人员不得担任评标委员会成员，已经担任的应当更换", .member, "投标人的负责人及其近亲属，参加投标的工作人员的近亲属", "项目主管部门、有关行政监督部门的工作人员"⟩
theorem rule_c4f65ec0abb4_33 (e : Evidence) (i : Position) :
    review check_c4f65ec0abb4_33 e i = .listed ↔
    e.applies check_c4f65ec0abb4_33 i (words check_c4f65ec0abb4_33 i) = .yes ∧
    e.fact check_c4f65ec0abb4_33 i (words check_c4f65ec0abb4_33 i) = .yes :=
  positive_iff check_c4f65ec0abb4_33 e i
example : tests check_c4f65ec0abb4_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三十六条（节选）　中标人的投标应当符合下列条件之一:（一）能够最大限度地满足招标文件中规定的各项综合评价标准；（二）能够满足招标文件的实质性要求，并且经评审的投标报价最低；但是投标报价低于成本的除外。
按引导语核对前两项的归属
-/
def check_c4f65ec0abb4_36 : Rule :=
  ⟨"中标人的投标应当符合下列条件之一", .member, "能够最大限度地满足招标文件中规定的各项综合评价标准", "能够满足招标文件的实质性要求，并且经评审的投标报价最低；但是投标报价低于成本的除外"⟩
theorem rule_c4f65ec0abb4_36 (e : Evidence) (i : Position) :
    review check_c4f65ec0abb4_36 e i = .listed ↔
    e.applies check_c4f65ec0abb4_36 i (words check_c4f65ec0abb4_36 i) = .yes ∧
    e.fact check_c4f65ec0abb4_36 i (words check_c4f65ec0abb4_36 i) = .yes :=
  positive_iff check_c4f65ec0abb4_36 e i
example : tests check_c4f65ec0abb4_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十一条（节选）　在文物保护单位保护范围内，禁止下列行为：（一）擅自设置户外广告设施;（二）修建人造景点;
按引导语核对前两项禁止事项
-/
def check_da961abc1585_11 : Rule :=
  ⟨"在文物保护单位保护范围内，禁止下列行为", .ban, "擅自设置户外广告设施", "修建人造景点"⟩
theorem rule_da961abc1585_11 (e : Evidence) (i : Position) :
    review check_da961abc1585_11 e i = .prohibited ↔
    e.applies check_da961abc1585_11 i (words check_da961abc1585_11 i) = .yes ∧
    e.fact check_da961abc1585_11 i (words check_da961abc1585_11 i) = .yes :=
  positive_iff check_da961abc1585_11 e i
example : tests check_da961abc1585_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十一条（节选）　公安机关消防机构应当履行下列消防安全工作职责:（一）会同有关部门编制消防规划；（二）检查、督促单位落实消防安全责任制；
按引导语核对前两项义务
-/
def check_7e20130375a1_11 : Rule :=
  ⟨"公安机关消防机构应当履行下列消防安全工作职责", .must, "会同有关部门编制消防规划", "检查、督促单位落实消防安全责任制"⟩
theorem rule_7e20130375a1_11 (e : Evidence) (i : Position) :
    review check_7e20130375a1_11 e i = .fulfilled ↔
    e.applies check_7e20130375a1_11 i (words check_7e20130375a1_11 i) = .yes ∧
    e.fact check_7e20130375a1_11 i (words check_7e20130375a1_11 i) = .yes :=
  positive_iff check_7e20130375a1_11 e i
example : tests check_7e20130375a1_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十三条（节选）　镇人民政府、街道办事处应当履行下列消防安全工作职责:（一）建立健全消防安全工作制度，制定和落实消防安全措施；（二）组织制定火灾事故应急预案，组织开展应急演练；
按引导语核对前两项义务
-/
def check_7e20130375a1_13 : Rule :=
  ⟨"镇人民政府、街道办事处应当履行下列消防安全工作职责", .must, "建立健全消防安全工作制度，制定和落实消防安全措施", "组织制定火灾事故应急预案，组织开展应急演练"⟩
theorem rule_7e20130375a1_13 (e : Evidence) (i : Position) :
    review check_7e20130375a1_13 e i = .fulfilled ↔
    e.applies check_7e20130375a1_13 i (words check_7e20130375a1_13 i) = .yes ∧
    e.fact check_7e20130375a1_13 i (words check_7e20130375a1_13 i) = .yes :=
  positive_iff check_7e20130375a1_13 e i
example : tests check_7e20130375a1_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十四条（节选）　村（居）民委员会开展下列群众性消防工作:（一）宣传消防法律、法规和规章，普及消防常识；（二）制定防火安全公约，督促村民、居民遵守；
按引导语核对前两项的归属
-/
def check_7e20130375a1_14 : Rule :=
  ⟨"村（居）民委员会开展下列群众性消防工作", .member, "宣传消防法律、法规和规章，普及消防常识", "制定防火安全公约，督促村民、居民遵守"⟩
theorem rule_7e20130375a1_14 (e : Evidence) (i : Position) :
    review check_7e20130375a1_14 e i = .listed ↔
    e.applies check_7e20130375a1_14 i (words check_7e20130375a1_14 i) = .yes ∧
    e.fact check_7e20130375a1_14 i (words check_7e20130375a1_14 i) = .yes :=
  positive_iff check_7e20130375a1_14 e i
example : tests check_7e20130375a1_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第六十四条（节选）　有下列行为之一，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任:（一）对不符合法定条件的建设工程出具消防设计审核合格意见、消防验收合格意见的；（二）对符合法定条件的建设工程消防设计、消防验收的申请，不予受理、审核、验收或者拖延时间办理的；
按引导语核对前两项的归属
-/
def check_7e20130375a1_64 : Rule :=
  ⟨"有下列行为之一，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对不符合法定条件的建设工程出具消防设计审核合格意见、消防验收合格意见的", "对符合法定条件的建设工程消防设计、消防验收的申请，不予受理、审核、验收或者拖延时间办理的"⟩
theorem rule_7e20130375a1_64 (e : Evidence) (i : Position) :
    review check_7e20130375a1_64 e i = .listed ↔
    e.applies check_7e20130375a1_64 i (words check_7e20130375a1_64 i) = .yes ∧
    e.fact check_7e20130375a1_64 i (words check_7e20130375a1_64 i) = .yes :=
  positive_iff check_7e20130375a1_64 e i
example : tests check_7e20130375a1_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第六十条（节选）　住房城乡建设主管部门的工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合本条例规定条件的事项未按照规定的程序和时限予以批准的；（二）对不符合本条例规定条件的事项予以批准的；
按引导语核对前两项的归属
-/
def check_01e3bef050d1_60 : Rule :=
  ⟨"住房城乡建设主管部门的工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对符合本条例规定条件的事项未按照规定的程序和时限予以批准的", "对不符合本条例规定条件的事项予以批准的"⟩
theorem rule_01e3bef050d1_60 (e : Evidence) (i : Position) :
    review check_01e3bef050d1_60 e i = .listed ↔
    e.applies check_01e3bef050d1_60 i (words check_01e3bef050d1_60 i) = .yes ∧
    e.fact check_01e3bef050d1_60 i (words check_01e3bef050d1_60 i) = .yes :=
  positive_iff check_01e3bef050d1_60 e i
example : tests check_01e3bef050d1_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第六十二条（节选）　本条例相关用语的含义是：（一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、汽车加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。（二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶具、热水器、沸水器、采暖器、空调器等器具。
按引导语核对前两项的归属
-/
def check_01e3bef050d1_62 : Rule :=
  ⟨"本条例相关用语的含义是", .member, "燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、汽车加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等", "燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶具、热水器、沸水器、采暖器、空调器等器具"⟩
theorem rule_01e3bef050d1_62 (e : Evidence) (i : Position) :
    review check_01e3bef050d1_62 e i = .listed ↔
    e.applies check_01e3bef050d1_62 i (words check_01e3bef050d1_62 i) = .yes ∧
    e.fact check_01e3bef050d1_62 i (words check_01e3bef050d1_62 i) = .yes :=
  positive_iff check_01e3bef050d1_62 e i
example : tests check_01e3bef050d1_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十六条（节选）　物业服务区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外；（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
按引导语核对前两项的归属
-/
def check_a19fcb1ab656_16 : Rule :=
  ⟨"物业服务区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外", "占用业主共有的道路或者其他场地用于停放汽车的车位"⟩
theorem rule_a19fcb1ab656_16 (e : Evidence) (i : Position) :
    review check_a19fcb1ab656_16 e i = .listed ↔
    e.applies check_a19fcb1ab656_16 i (words check_a19fcb1ab656_16 i) = .yes ∧
    e.fact check_a19fcb1ab656_16 i (words check_a19fcb1ab656_16 i) = .yes :=
  positive_iff check_a19fcb1ab656_16 e i
example : tests check_a19fcb1ab656_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四十四条（节选）　物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：（一）提供物业服务符合国家和省规定的标准、规范；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_a19fcb1ab656_44 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定", .member, "提供物业服务符合国家和省规定的标准、规范", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_a19fcb1ab656_44 (e : Evidence) (i : Position) :
    review check_a19fcb1ab656_44 e i = .listed ↔
    e.applies check_a19fcb1ab656_44 i (words check_a19fcb1ab656_44 i) = .yes ∧
    e.fact check_a19fcb1ab656_44 i (words check_a19fcb1ab656_44 i) = .yes :=
  positive_iff check_a19fcb1ab656_44 e i
example : tests check_a19fcb1ab656_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第六十一条（节选）　物业服务区域内禁止下列行为：（一）损坏房屋承重结构、主体结构，将卫生间改在下层住户客厅、厨房、卧室、书房的上方，下挖建筑物内底层地面，擅自改变门窗位置等违反房屋装饰装修规定的行为；（二）违章搭建建筑物和构筑物，破坏或者擅自改变房屋外观等违反规划规定的行为；
按引导语核对前两项禁止事项
-/
def check_a19fcb1ab656_61 : Rule :=
  ⟨"物业服务区域内禁止下列行为", .ban, "损坏房屋承重结构、主体结构，将卫生间改在下层住户客厅、厨房、卧室、书房的上方，下挖建筑物内底层地面，擅自改变门窗位置等违反房屋装饰装修规定的行为", "违章搭建建筑物和构筑物，破坏或者擅自改变房屋外观等违反规划规定的行为"⟩
theorem rule_a19fcb1ab656_61 (e : Evidence) (i : Position) :
    review check_a19fcb1ab656_61 e i = .prohibited ↔
    e.applies check_a19fcb1ab656_61 i (words check_a19fcb1ab656_61 i) = .yes ∧
    e.fact check_a19fcb1ab656_61 i (words check_a19fcb1ab656_61 i) = .yes :=
  positive_iff check_a19fcb1ab656_61 e i
example : tests check_a19fcb1ab656_61 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第四十条（节选）　本办法下列用语的含义是：（一）集中式供水，是指自水源集中取水，通过输配水管网送到用户或者公共取水点的供水方式，包括自建设施供水。为用户提供日常饮用水的供水站和为公共场所、居民社区、学校提供的分质供水也属于集中式供水；（二）分质供水，是指对符合卫生要求的原水做进一步深度处理，通过独立封闭的循环管道输送，供人们直接饮用的供水方式；
按引导语核对前两项的归属
-/
def check_7b057df54041_40 : Rule :=
  ⟨"本办法下列用语的含义是", .member, "集中式供水，是指自水源集中取水，通过输配水管网送到用户或者公共取水点的供水方式，包括自建设施供水。为用户提供日常饮用水的供水站和为公共场所、居民社区、学校提供的分质供水也属于集中式供水", "分质供水，是指对符合卫生要求的原水做进一步深度处理，通过独立封闭的循环管道输送，供人们直接饮用的供水方式"⟩
theorem rule_7b057df54041_40 (e : Evidence) (i : Position) :
    review check_7b057df54041_40 e i = .listed ↔
    e.applies check_7b057df54041_40 i (words check_7b057df54041_40 i) = .yes ∧
    e.fact check_7b057df54041_40 i (words check_7b057df54041_40 i) = .yes :=
  positive_iff check_7b057df54041_40 e i
example : tests check_7b057df54041_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第八条（节选）　在水库管理范围内禁止下列行为：（一）擅自建设建筑物、构筑物；（二）擅自采砂、采石、取土；
按引导语核对前两项禁止事项
-/
def check_4acb9d271eeb_8 : Rule :=
  ⟨"在水库管理范围内禁止下列行为", .ban, "擅自建设建筑物、构筑物", "擅自采砂、采石、取土"⟩
theorem rule_4acb9d271eeb_8 (e : Evidence) (i : Position) :
    review check_4acb9d271eeb_8 e i = .prohibited ↔
    e.applies check_4acb9d271eeb_8 i (words check_4acb9d271eeb_8 i) = .yes ∧
    e.fact check_4acb9d271eeb_8 i (words check_4acb9d271eeb_8 i) = .yes :=
  positive_iff check_4acb9d271eeb_8 e i
example : tests check_4acb9d271eeb_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第九条（节选）　在水库管理范围内禁止下列行为：（一）建设妨碍行洪的建筑物、构筑物；（二）占用水库库容；
按引导语核对前两项禁止事项
-/
def check_8036a5a74981_9 : Rule :=
  ⟨"在水库管理范围内禁止下列行为", .ban, "建设妨碍行洪的建筑物、构筑物", "占用水库库容"⟩
theorem rule_8036a5a74981_9 (e : Evidence) (i : Position) :
    review check_8036a5a74981_9 e i = .prohibited ↔
    e.applies check_8036a5a74981_9 i (words check_8036a5a74981_9 i) = .yes ∧
    e.fact check_8036a5a74981_9 i (words check_8036a5a74981_9 i) = .yes :=
  positive_iff check_8036a5a74981_9 e i
example : tests check_8036a5a74981_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
