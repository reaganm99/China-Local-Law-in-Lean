import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十一条（节选）　下列区域，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携带犬只进入：（一）机关、医院、学校、老年活动场所、幼儿园以及少年儿童活动场所；（二）图书馆、博物馆、美术馆、展览馆、体育馆、健身馆、影剧院、歌舞厅、游乐场等公众文化娱乐场所；
按引导语核对前两项的归属
-/
def check_f5c7de060190_21 : Rule :=
  ⟨"下列区域，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携带犬只进入", .member, "机关、医院、学校、老年活动场所、幼儿园以及少年儿童活动场所", "图书馆、博物馆、美术馆、展览馆、体育馆、健身馆、影剧院、歌舞厅、游乐场等公众文化娱乐场所"⟩
theorem rule_f5c7de060190_21 (e : Evidence) (i : Position) :
    review check_f5c7de060190_21 e i = .listed ↔
    e.applies check_f5c7de060190_21 i (words check_f5c7de060190_21 i) = .yes ∧
    e.fact check_f5c7de060190_21 i (words check_f5c7de060190_21 i) = .yes :=
  positive_iff check_f5c7de060190_21 e i
example : tests check_f5c7de060190_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十三条（节选）　在历史文化街区核心保护范围内进行建设活动，应当符合历史文化街区保护规划以及下列规定：（一）在核心保护范围内，不得进行与保护无关的建设活动；但新建、扩建必要的基础设施和公益性公共服务设施除外；（二）对现有建筑进行修缮时，应当保持或者恢复其历史风貌；
按引导语核对前两项的归属
-/
def check_998ca2410280_23 : Rule :=
  ⟨"在历史文化街区核心保护范围内进行建设活动，应当符合历史文化街区保护规划以及下列规定", .member, "在核心保护范围内，不得进行与保护无关的建设活动；但新建、扩建必要的基础设施和公益性公共服务设施除外", "对现有建筑进行修缮时，应当保持或者恢复其历史风貌"⟩
theorem rule_998ca2410280_23 (e : Evidence) (i : Position) :
    review check_998ca2410280_23 e i = .listed ↔
    e.applies check_998ca2410280_23 i (words check_998ca2410280_23 i) = .yes ∧
    e.fact check_998ca2410280_23 i (words check_998ca2410280_23 i) = .yes :=
  positive_iff check_998ca2410280_23 e i
example : tests check_998ca2410280_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第六条（节选）　市场开办者的法定代表人、主要负责人或者实际控制人是批发市场的消防安全责任人，对本批发市场消防安全负全面责任，并履行下列消防安全职责：（一）组织制定本批发市场的消防安全管理制度；（二）统筹安排本批发市场经营、维修、改建、扩建等活动中的消防安全管理工作，批准年度消防安全工作计划；
按引导语核对前两项的归属
-/
def check_19ca93178b8b_6 : Rule :=
  ⟨"市场开办者的法定代表人、主要负责人或者实际控制人是批发市场的消防安全责任人，对本批发市场消防安全负全面责任，并履行下列消防安全职责", .member, "组织制定本批发市场的消防安全管理制度", "统筹安排本批发市场经营、维修、改建、扩建等活动中的消防安全管理工作，批准年度消防安全工作计划"⟩
theorem rule_19ca93178b8b_6 (e : Evidence) (i : Position) :
    review check_19ca93178b8b_6 e i = .listed ↔
    e.applies check_19ca93178b8b_6 i (words check_19ca93178b8b_6 i) = .yes ∧
    e.fact check_19ca93178b8b_6 i (words check_19ca93178b8b_6 i) = .yes :=
  positive_iff check_19ca93178b8b_6 e i
example : tests check_19ca93178b8b_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十九条（节选）　批发市场内新建、改建、扩建冷库应当遵守下列消防安全管理规定：（一）建设使用单位应当依法向有关部门申办规划许可、施工许可、消防设计审查验收等手续；（二）市场开办者或者市场服务管理机构应当履行监管职责，核查相关审批文件；
按引导语核对前两项义务
-/
def check_19ca93178b8b_19 : Rule :=
  ⟨"批发市场内新建、改建、扩建冷库应当遵守下列消防安全管理规定", .must, "建设使用单位应当依法向有关部门申办规划许可、施工许可、消防设计审查验收等手续", "市场开办者或者市场服务管理机构应当履行监管职责，核查相关审批文件"⟩
theorem rule_19ca93178b8b_19 (e : Evidence) (i : Position) :
    review check_19ca93178b8b_19 e i = .fulfilled ↔
    e.applies check_19ca93178b8b_19 i (words check_19ca93178b8b_19 i) = .yes ∧
    e.fact check_19ca93178b8b_19 i (words check_19ca93178b8b_19 i) = .yes :=
  positive_iff check_19ca93178b8b_19 e i
example : tests check_19ca93178b8b_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第三十条（节选）　排水设施养护责任主体或者受委托的维护运营单位在发现污水外溢、设施损坏、丢失等突发事件或者接到报告后，应当采取以下措施：（一）立即采取围蔽等警示措施，并在三小时内实施维修、更换设施等措施。（二）在发现内涝或者接到报告后，立即采取警示措施；情况紧急的，在一小时内实施强排、疏通设施等措施。
按引导语核对前两项义务
-/
def check_a285240b510d_30 : Rule :=
  ⟨"排水设施养护责任主体或者受委托的维护运营单位在发现污水外溢、设施损坏、丢失等突发事件或者接到报告后，应当采取以下措施", .must, "立即采取围蔽等警示措施，并在三小时内实施维修、更换设施等措施", "在发现内涝或者接到报告后，立即采取警示措施；情况紧急的，在一小时内实施强排、疏通设施等措施"⟩
theorem rule_a285240b510d_30 (e : Evidence) (i : Position) :
    review check_a285240b510d_30 e i = .fulfilled ↔
    e.applies check_a285240b510d_30 i (words check_a285240b510d_30 i) = .yes ∧
    e.fact check_a285240b510d_30 i (words check_a285240b510d_30 i) = .yes :=
  positive_iff check_a285240b510d_30 e i
example : tests check_a285240b510d_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十条（节选）　在爱护公共卫生方面，自觉遵守下列文明行为规范：（一）维护公共场所及公共设施整洁，自行清理所产生的垃圾；（二）依法依规分类投放垃圾；
按引导语核对前两项的归属
-/
def check_8449a2a20fc1_10 : Rule :=
  ⟨"在爱护公共卫生方面，自觉遵守下列文明行为规范", .member, "维护公共场所及公共设施整洁，自行清理所产生的垃圾", "依法依规分类投放垃圾"⟩
theorem rule_8449a2a20fc1_10 (e : Evidence) (i : Position) :
    review check_8449a2a20fc1_10 e i = .listed ↔
    e.applies check_8449a2a20fc1_10 i (words check_8449a2a20fc1_10 i) = .yes ∧
    e.fact check_8449a2a20fc1_10 i (words check_8449a2a20fc1_10 i) = .yes :=
  positive_iff check_8449a2a20fc1_10 e i
example : tests check_8449a2a20fc1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十九条（节选）　在维护社区文明方面，自觉遵守下列文明行为规范：（一）维护社区容貌，爱护社区公共绿地，不得占用公共空间，不得在公共区域堆放杂物，不得在临街阳台、窗台、景观台、外墙、外走廊、屋顶等区域吊挂、晾晒、堆放有碍市容的物品；（二）在进行装修装饰作业或者开展文化、娱乐、健身等活动时，采取有效措施，不得干扰其他居民正常生活；
按引导语核对前两项的归属
-/
def check_8449a2a20fc1_19 : Rule :=
  ⟨"在维护社区文明方面，自觉遵守下列文明行为规范", .member, "维护社区容貌，爱护社区公共绿地，不得占用公共空间，不得在公共区域堆放杂物，不得在临街阳台、窗台、景观台、外墙、外走廊、屋顶等区域吊挂、晾晒、堆放有碍市容的物品", "在进行装修装饰作业或者开展文化、娱乐、健身等活动时，采取有效措施，不得干扰其他居民正常生活"⟩
theorem rule_8449a2a20fc1_19 (e : Evidence) (i : Position) :
    review check_8449a2a20fc1_19 e i = .listed ↔
    e.applies check_8449a2a20fc1_19 i (words check_8449a2a20fc1_19 i) = .yes ∧
    e.fact check_8449a2a20fc1_19 i (words check_8449a2a20fc1_19 i) = .yes :=
  positive_iff check_8449a2a20fc1_19 e i
example : tests check_8449a2a20fc1_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十条（节选）　在维护乡村文明方面，自觉遵守下列文明行为规范：（一）保护传统村落、乡村风貌、历史文化街区和历史建筑；（二）保持房前屋后卫生、整洁，不得占用巷道堆放垃圾、粪便、土石、柴草等杂物；
按引导语核对前两项的归属
-/
def check_8449a2a20fc1_20 : Rule :=
  ⟨"在维护乡村文明方面，自觉遵守下列文明行为规范", .member, "保护传统村落、乡村风貌、历史文化街区和历史建筑", "保持房前屋后卫生、整洁，不得占用巷道堆放垃圾、粪便、土石、柴草等杂物"⟩
theorem rule_8449a2a20fc1_20 (e : Evidence) (i : Position) :
    review check_8449a2a20fc1_20 e i = .listed ↔
    e.applies check_8449a2a20fc1_20 i (words check_8449a2a20fc1_20 i) = .yes ∧
    e.fact check_8449a2a20fc1_20 i (words check_8449a2a20fc1_20 i) = .yes :=
  positive_iff check_8449a2a20fc1_20 e i
example : tests check_8449a2a20fc1_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十一条（节选）　弘扬家庭美德，培育、传承良好家风，自觉遵守下列文明行为规范：（一）家庭成员之间互相尊重，彼此关爱，和睦共处；（二）夫妻平等，互相忠实；
按引导语核对前两项的归属
-/
def check_8449a2a20fc1_21 : Rule :=
  ⟨"弘扬家庭美德，培育、传承良好家风，自觉遵守下列文明行为规范", .member, "家庭成员之间互相尊重，彼此关爱，和睦共处", "夫妻平等，互相忠实"⟩
theorem rule_8449a2a20fc1_21 (e : Evidence) (i : Position) :
    review check_8449a2a20fc1_21 e i = .listed ↔
    e.applies check_8449a2a20fc1_21 i (words check_8449a2a20fc1_21 i) = .yes ∧
    e.fact check_8449a2a20fc1_21 i (words check_8449a2a20fc1_21 i) = .yes :=
  positive_iff check_8449a2a20fc1_21 e i
example : tests check_8449a2a20fc1_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十五条（节选）　货物运输车辆驾驶人，应当随车携带货运源头单位出具的装载配载证明或有效的电子数据证明，并按照超限超载检测指示标志或者公安机关、交通运输主管部门执法人员的指挥接受超限超载检测，不得有以下行为：（一）故意堵塞通行车道、强行冲卡或者以其他方式扰乱检测秩序；（二）采取短途驳载、首尾相接、超低速行驶等方式逃避检测。
按引导语核对前两项的归属
-/
def check_55ea5c3b1fac_15 : Rule :=
  ⟨"货物运输车辆驾驶人，应当随车携带货运源头单位出具的装载配载证明或有效的电子数据证明，并按照超限超载检测指示标志或者公安机关、交通运输主管部门执法人员的指挥接受超限超载检测，不得有以下行为", .member, "故意堵塞通行车道、强行冲卡或者以其他方式扰乱检测秩序", "采取短途驳载、首尾相接、超低速行驶等方式逃避检测"⟩
theorem rule_55ea5c3b1fac_15 (e : Evidence) (i : Position) :
    review check_55ea5c3b1fac_15 e i = .listed ↔
    e.applies check_55ea5c3b1fac_15 i (words check_55ea5c3b1fac_15 i) = .yes ∧
    e.fact check_55ea5c3b1fac_15 i (words check_55ea5c3b1fac_15 i) = .yes :=
  positive_iff check_55ea5c3b1fac_15 e i
example : tests check_55ea5c3b1fac_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十八条（节选）　现场检测认定的超限超载货物运输车辆，交通运输主管部门、公安机关应当按照以下规定处理：（一）对运载可分载货物且具备现场卸载条件的，应当责令当事人采取自行卸载、分装等改正措施，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后方可上路行驶；（二）对运载可分载货物但不具备现场卸载条件的，应当责令当事人到就近的具备卸载条件的场所进行卸载、分装，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后方可上路行驶；
按引导语核对前两项的归属
-/
def check_55ea5c3b1fac_18 : Rule :=
  ⟨"现场检测认定的超限超载货物运输车辆，交通运输主管部门、公安机关应当按照以下规定处理", .member, "对运载可分载货物且具备现场卸载条件的，应当责令当事人采取自行卸载、分装等改正措施，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后方可上路行驶", "对运载可分载货物但不具备现场卸载条件的，应当责令当事人到就近的具备卸载条件的场所进行卸载、分装，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后方可上路行驶"⟩
theorem rule_55ea5c3b1fac_18 (e : Evidence) (i : Position) :
    review check_55ea5c3b1fac_18 e i = .listed ↔
    e.applies check_55ea5c3b1fac_18 i (words check_55ea5c3b1fac_18 i) = .yes ∧
    e.fact check_55ea5c3b1fac_18 i (words check_55ea5c3b1fac_18 i) = .yes :=
  positive_iff check_55ea5c3b1fac_18 e i
example : tests check_55ea5c3b1fac_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十二条（节选）　建设单位应当按照如下要求保证海绵城市设施工程质量：（一）在建设项目的可行性研究报告、方案设计、初步设计、施工图设计文件中编制海绵城市专篇，落实海绵城市建设的技术标准；（二）依法组织设计单位进行合理设计和设计变更；
按引导语核对前两项的归属
-/
def check_8bd2d2edc5cc_12 : Rule :=
  ⟨"建设单位应当按照如下要求保证海绵城市设施工程质量", .member, "在建设项目的可行性研究报告、方案设计、初步设计、施工图设计文件中编制海绵城市专篇，落实海绵城市建设的技术标准", "依法组织设计单位进行合理设计和设计变更"⟩
theorem rule_8bd2d2edc5cc_12 (e : Evidence) (i : Position) :
    review check_8bd2d2edc5cc_12 e i = .listed ↔
    e.applies check_8bd2d2edc5cc_12 i (words check_8bd2d2edc5cc_12 i) = .yes ∧
    e.fact check_8bd2d2edc5cc_12 i (words check_8bd2d2edc5cc_12 i) = .yes :=
  positive_iff check_8bd2d2edc5cc_12 e i
example : tests check_8bd2d2edc5cc_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第十一条（节选）　窨井盖安全管理责任人按照下列规定确定：（一）窨井盖所有权人为安全管理责任人；有多个产权人共有的，应当协商约定一个所有权人为安全管理责任人，其他所有权人共同承担安全管理责任。（二）窨井盖权属不明的，实际使用人为安全管理责任人；有多个实际使用人的，应当协商约定一个实际使用人为安全管理责任人，其他实际使用人共同承担安全管理责任。
按引导语核对前两项的归属
-/
def check_180ad57e456b_11 : Rule :=
  ⟨"窨井盖安全管理责任人按照下列规定确定", .member, "窨井盖所有权人为安全管理责任人；有多个产权人共有的，应当协商约定一个所有权人为安全管理责任人，其他所有权人共同承担安全管理责任", "窨井盖权属不明的，实际使用人为安全管理责任人；有多个实际使用人的，应当协商约定一个实际使用人为安全管理责任人，其他实际使用人共同承担安全管理责任"⟩
theorem rule_180ad57e456b_11 (e : Evidence) (i : Position) :
    review check_180ad57e456b_11 e i = .listed ↔
    e.applies check_180ad57e456b_11 i (words check_180ad57e456b_11 i) = .yes ∧
    e.fact check_180ad57e456b_11 i (words check_180ad57e456b_11 i) = .yes :=
  positive_iff check_180ad57e456b_11 e i
example : tests check_180ad57e456b_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第九条（节选）　安全责任人应当承担下列经营性自建房使用安全责任：（一）按照房屋规划设计用途、不动产登记记载的房屋用途或者经依法批准的用途使用自建房；（二）定期检查、维护和养护经营性自建房，及时排除安全隐患并保留相关资料，按照规定报告安全隐患、整治情况等；
按引导语核对前两项义务
-/
def check_e9b4d559a1b3_9 : Rule :=
  ⟨"安全责任人应当承担下列经营性自建房使用安全责任", .must, "按照房屋规划设计用途、不动产登记记载的房屋用途或者经依法批准的用途使用自建房", "定期检查、维护和养护经营性自建房，及时排除安全隐患并保留相关资料，按照规定报告安全隐患、整治情况等"⟩
theorem rule_e9b4d559a1b3_9 (e : Evidence) (i : Position) :
    review check_e9b4d559a1b3_9 e i = .fulfilled ↔
    e.applies check_e9b4d559a1b3_9 i (words check_e9b4d559a1b3_9 i) = .yes ∧
    e.fact check_e9b4d559a1b3_9 i (words check_e9b4d559a1b3_9 i) = .yes :=
  positive_iff check_e9b4d559a1b3_9 e i
example : tests check_e9b4d559a1b3_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十四条（节选）　居所报送人违反本条例第十条规定未报送非本市户籍人口居住信息的，由公安机关按照以下规定予以处罚：（一）居所为不以小时、天数为租期的出租房屋，居所报送人未按照规定报送承租人居住信息的，责令限期改正，逾期未改正的，处五百元罚款；未按照规定报送与承租人同住的非本市户籍人口居住信息的，责令限期改正，逾期未改正的，按照未报送人数每人五百元处以罚款。（二）居所为用人单位宿舍，居所报送人未按照规定报送非本市户籍人口居住信息的，责令限期改正，逾期未改正的，按照未报送人数每人五百元处以罚款；
按引导语核对前两项的归属
-/
def check_3f45855cd70b_24 : Rule :=
  ⟨"居所报送人违反本条例第十条规定未报送非本市户籍人口居住信息的，由公安机关按照以下规定予以处罚", .member, "居所为不以小时、天数为租期的出租房屋，居所报送人未按照规定报送承租人居住信息的，责令限期改正，逾期未改正的，处五百元罚款；未按照规定报送与承租人同住的非本市户籍人口居住信息的，责令限期改正，逾期未改正的，按照未报送人数每人五百元处以罚款", "居所为用人单位宿舍，居所报送人未按照规定报送非本市户籍人口居住信息的，责令限期改正，逾期未改正的，按照未报送人数每人五百元处以罚款"⟩
theorem rule_3f45855cd70b_24 (e : Evidence) (i : Position) :
    review check_3f45855cd70b_24 e i = .listed ↔
    e.applies check_3f45855cd70b_24 i (words check_3f45855cd70b_24 i) = .yes ∧
    e.fact check_3f45855cd70b_24 i (words check_3f45855cd70b_24 i) = .yes :=
  positive_iff check_3f45855cd70b_24 e i
example : tests check_3f45855cd70b_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
