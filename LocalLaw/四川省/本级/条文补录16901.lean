import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十四条（节选）　违反草畜平衡规定，牲畜饲养量超过县级人民政府林业草原主管部门核定的草原载畜量的，县级人民政府林业草原主管部门或者乡（镇）人民政府有权责令其1年内出栏超载的牲畜；逾期未出栏的，由县级以上地方人民政府林业草原主管部门按照下列规定进行处罚，并限期出栏：（一）超载10%—30%的，每个超载羊单位罚款10元；（二）超载31%—50%的，每个超载羊单位罚款15元；
按共同前提逐项核对前两项归属
-/
def check_ab01a316147c_24 : Rule :=
  ⟨"违反草畜平衡规定，牲畜饲养量超过县级人民政府林业草原主管部门核定的草原载畜量的，县级人民政府林业草原主管部门或者乡（镇）人民政府有权责令其1年内出栏超载的牲畜；逾期未出栏的，由县级以上地方人民政府林业草原主管部门按照下列规定进行处罚，并限期出栏", .member, "超载10%—30%的，每个超载羊单位罚款10元", "超载31%—50%的，每个超载羊单位罚款15元"⟩
theorem rule_ab01a316147c_24 (e : Evidence) (i : Position) :
    review check_ab01a316147c_24 e i = .listed ↔
    e.applies check_ab01a316147c_24 i (words check_ab01a316147c_24 i) = .yes ∧
    e.fact check_ab01a316147c_24 i (words check_ab01a316147c_24 i) = .yes :=
  positive_iff check_ab01a316147c_24 e i
example : tests check_ab01a316147c_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十二条（节选）　物价部门的分工：（一）监督检查本级有关部门、收费单位、经营者的价格活动，处理价格违法行为；（二）上级物价部门有权检查下级有关部门、收费单位和经营者的价格活动，处理价格违法行为；
按共同前提逐项核对前两项归属
-/
def check_b18bf3acba7a_32 : Rule :=
  ⟨"物价部门的分工", .member, "监督检查本级有关部门、收费单位、经营者的价格活动，处理价格违法行为", "上级物价部门有权检查下级有关部门、收费单位和经营者的价格活动，处理价格违法行为"⟩
theorem rule_b18bf3acba7a_32 (e : Evidence) (i : Position) :
    review check_b18bf3acba7a_32 e i = .listed ↔
    e.applies check_b18bf3acba7a_32 i (words check_b18bf3acba7a_32 i) = .yes ∧
    e.fact check_b18bf3acba7a_32 i (words check_b18bf3acba7a_32 i) = .yes :=
  positive_iff check_b18bf3acba7a_32 e i
example : tests check_b18bf3acba7a_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十一条（节选）　古树实行分级保护：（一）树龄五百年以上的树木为一级古树，实行一级保护；（二）树龄三百年以上不满五百年的树木为二级古树，实行二级保护；
按共同前提逐项核对前两项归属
-/
def check_b4d576b45b1a_11 : Rule :=
  ⟨"古树实行分级保护", .member, "树龄五百年以上的树木为一级古树，实行一级保护", "树龄三百年以上不满五百年的树木为二级古树，实行二级保护"⟩
theorem rule_b4d576b45b1a_11 (e : Evidence) (i : Position) :
    review check_b4d576b45b1a_11 e i = .listed ↔
    e.applies check_b4d576b45b1a_11 i (words check_b4d576b45b1a_11 i) = .yes ∧
    e.fact check_b4d576b45b1a_11 i (words check_b4d576b45b1a_11 i) = .yes :=
  positive_iff check_b4d576b45b1a_11 e i
example : tests check_b4d576b45b1a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第五十九条（节选）　嘉陵江流域县级人民政府应当科学确定农村生活污水处理模式：（一）毗邻污水处理厂或者城镇的农村地区，逐步将生活污水纳入污水管网集中处理；（二）远离污水处理厂或者城镇且人口密集的农村地区，建设农村生活污水处理设施；
按共同前提逐项核对前两项归属
-/
def check_2776517efd7d_59 : Rule :=
  ⟨"嘉陵江流域县级人民政府应当科学确定农村生活污水处理模式", .member, "毗邻污水处理厂或者城镇的农村地区，逐步将生活污水纳入污水管网集中处理", "远离污水处理厂或者城镇且人口密集的农村地区，建设农村生活污水处理设施"⟩
theorem rule_2776517efd7d_59 (e : Evidence) (i : Position) :
    review check_2776517efd7d_59 e i = .listed ↔
    e.applies check_2776517efd7d_59 i (words check_2776517efd7d_59 i) = .yes ∧
    e.fact check_2776517efd7d_59 i (words check_2776517efd7d_59 i) = .yes :=
  positive_iff check_2776517efd7d_59 e i
example : tests check_2776517efd7d_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第十一条（节选）　编制供水水源开发利用规划的基本原则：（一）供水水源开发利用规划应当服从区域或者流域水资源综合规划，符合开发利用水资源和防治水害综合规划的要求，并与水长期供求计划相协调；（二）优先利用地表水，严格控制开采地下水；
按共同前提逐项核对前两项归属
-/
def check_c9d1e62c7bd2_11 : Rule :=
  ⟨"编制供水水源开发利用规划的基本原则", .member, "供水水源开发利用规划应当服从区域或者流域水资源综合规划，符合开发利用水资源和防治水害综合规划的要求，并与水长期供求计划相协调", "优先利用地表水，严格控制开采地下水"⟩
theorem rule_c9d1e62c7bd2_11 (e : Evidence) (i : Position) :
    review check_c9d1e62c7bd2_11 e i = .listed ↔
    e.applies check_c9d1e62c7bd2_11 i (words check_c9d1e62c7bd2_11 i) = .yes ∧
    e.fact check_c9d1e62c7bd2_11 i (words check_c9d1e62c7bd2_11 i) = .yes :=
  positive_iff check_c9d1e62c7bd2_11 e i
example : tests check_c9d1e62c7bd2_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十二条（节选）　工会依法维护从业人员的安全生产合法权益，对安全生产工作实行民主监督和民主管理：（一）督促生产经营单位落实安全生产措施，改善安全生产条件；（二）对安全生产提出合理化建议；
按共同前提逐项核对前两项归属
-/
def check_57de30009e03_12 : Rule :=
  ⟨"工会依法维护从业人员的安全生产合法权益，对安全生产工作实行民主监督和民主管理", .member, "督促生产经营单位落实安全生产措施，改善安全生产条件", "对安全生产提出合理化建议"⟩
theorem rule_57de30009e03_12 (e : Evidence) (i : Position) :
    review check_57de30009e03_12 e i = .listed ↔
    e.applies check_57de30009e03_12 i (words check_57de30009e03_12 i) = .yes ∧
    e.fact check_57de30009e03_12 i (words check_57de30009e03_12 i) = .yes :=
  positive_iff check_57de30009e03_12 e i
example : tests check_57de30009e03_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第八条（节选）　下列从事建筑活动的企事业单位，依法向县级以上地方人民政府住房城乡建设主管部门申请资质等级，经审查合格后，取得相应的资质证书：（一）建设工程勘察、设计单位；（二）建筑业企业（包括土木建筑工程、线路、管道和设备安装，建筑装饰装修，商品混凝土生产等企业）；
按共同前提逐项核对前两项归属
-/
def check_c7d575a98049_8 : Rule :=
  ⟨"下列从事建筑活动的企事业单位，依法向县级以上地方人民政府住房城乡建设主管部门申请资质等级，经审查合格后，取得相应的资质证书", .member, "建设工程勘察、设计单位", "建筑业企业（包括土木建筑工程、线路、管道和设备安装，建筑装饰装修，商品混凝土生产等企业）"⟩
theorem rule_c7d575a98049_8 (e : Evidence) (i : Position) :
    review check_c7d575a98049_8 e i = .listed ↔
    e.applies check_c7d575a98049_8 i (words check_c7d575a98049_8 i) = .yes ∧
    e.fact check_c7d575a98049_8 i (words check_c7d575a98049_8 i) = .yes :=
  positive_iff check_c7d575a98049_8 e i
example : tests check_c7d575a98049_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十六条（节选）　数据交易服务机构应当建立规范透明、安全可控、可追溯的数据交易服务环境，制定交易服务流程、内部管理制度以及机构自律规则，采取有效措施保护个人隐私、个人信息、商业秘密、保密商务信息等数据，并在提供服务过程中，遵守下列规定：（一）要求数据提供方说明数据来源；（二）审核数据交易双方的身份；
按共同前提逐项核对前两项归属
-/
def check_183c35c39f87_36 : Rule :=
  ⟨"数据交易服务机构应当建立规范透明、安全可控、可追溯的数据交易服务环境，制定交易服务流程、内部管理制度以及机构自律规则，采取有效措施保护个人隐私、个人信息、商业秘密、保密商务信息等数据，并在提供服务过程中，遵守下列规定", .member, "要求数据提供方说明数据来源", "审核数据交易双方的身份"⟩
theorem rule_183c35c39f87_36 (e : Evidence) (i : Position) :
    review check_183c35c39f87_36 e i = .listed ↔
    e.applies check_183c35c39f87_36 i (words check_183c35c39f87_36 i) = .yes ∧
    e.fact check_183c35c39f87_36 i (words check_183c35c39f87_36 i) = .yes :=
  positive_iff check_183c35c39f87_36 e i
example : tests check_183c35c39f87_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十八条（节选）　县级以上地方人民政府在沱江流域实行总磷污染防治特别措施：（一）削减总磷污染物排放总量，禁止新建、改建、扩建增加含磷污染物排放的建设项目；（二）推动磷矿开采项目逐步搬迁或者退出，禁止新建磷矿开采项目；
按共同前提逐项核对前两项归属
-/
def check_faf4e3e98b56_28 : Rule :=
  ⟨"县级以上地方人民政府在沱江流域实行总磷污染防治特别措施", .member, "削减总磷污染物排放总量，禁止新建、改建、扩建增加含磷污染物排放的建设项目", "推动磷矿开采项目逐步搬迁或者退出，禁止新建磷矿开采项目"⟩
theorem rule_faf4e3e98b56_28 (e : Evidence) (i : Position) :
    review check_faf4e3e98b56_28 e i = .listed ↔
    e.applies check_faf4e3e98b56_28 i (words check_faf4e3e98b56_28 i) = .yes ∧
    e.fact check_faf4e3e98b56_28 i (words check_faf4e3e98b56_28 i) = .yes :=
  positive_iff check_faf4e3e98b56_28 e i
example : tests check_faf4e3e98b56_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十五条（节选）　经营者在提供商品或者服务时不得有下列侵害消费者人身权的行为：（一）以行为、告示等方式侮辱、诽谤、诋毁、伤害消费者；（二）以任何理由、任何方式搜查消费者身体或者携带的物品；
按共同前提逐项核对前两项归属
-/
def check_4ba3cd5029e6_15 : Rule :=
  ⟨"经营者在提供商品或者服务时不得有下列侵害消费者人身权的行为", .member, "以行为、告示等方式侮辱、诽谤、诋毁、伤害消费者", "以任何理由、任何方式搜查消费者身体或者携带的物品"⟩
theorem rule_4ba3cd5029e6_15 (e : Evidence) (i : Position) :
    review check_4ba3cd5029e6_15 e i = .listed ↔
    e.applies check_4ba3cd5029e6_15 i (words check_4ba3cd5029e6_15 i) = .yes ∧
    e.fact check_4ba3cd5029e6_15 i (words check_4ba3cd5029e6_15 i) = .yes :=
  positive_iff check_4ba3cd5029e6_15 e i
example : tests check_4ba3cd5029e6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十八条（节选）　地方各级人民政府应当在下列地区建立政府专职消防队：（一）消防站数量未达到国家《城市消防站建设标准》规定的城市；（二）全国重点镇、历史文化名镇、片区中心镇（副中心镇）以及建成区面积超过五平方公里、生产总值超过十亿元或者易燃易爆企业密集的乡镇；
按共同前提逐项核对前两项归属
-/
def check_f0d06874fe7c_48 : Rule :=
  ⟨"地方各级人民政府应当在下列地区建立政府专职消防队", .member, "消防站数量未达到国家《城市消防站建设标准》规定的城市", "全国重点镇、历史文化名镇、片区中心镇（副中心镇）以及建成区面积超过五平方公里、生产总值超过十亿元或者易燃易爆企业密集的乡镇"⟩
theorem rule_f0d06874fe7c_48 (e : Evidence) (i : Position) :
    review check_f0d06874fe7c_48 e i = .listed ↔
    e.applies check_f0d06874fe7c_48 i (words check_f0d06874fe7c_48 i) = .yes ∧
    e.fact check_f0d06874fe7c_48 i (words check_f0d06874fe7c_48 i) = .yes :=
  positive_iff check_f0d06874fe7c_48 e i
example : tests check_f0d06874fe7c_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第十五条（节选）　任何单位和个人不得在架空电力线路保护区内实施下列行为：（一）堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响安全供电的物品；（二）烧窑、烧荒、燃烧香蜡纸钱；
按共同前提逐项核对前两项归属
-/
def check_3d0f2a230e2c_15 : Rule :=
  ⟨"任何单位和个人不得在架空电力线路保护区内实施下列行为", .member, "堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响安全供电的物品", "烧窑、烧荒、燃烧香蜡纸钱"⟩
theorem rule_3d0f2a230e2c_15 (e : Evidence) (i : Position) :
    review check_3d0f2a230e2c_15 e i = .listed ↔
    e.applies check_3d0f2a230e2c_15 i (words check_3d0f2a230e2c_15 i) = .yes ∧
    e.fact check_3d0f2a230e2c_15 i (words check_3d0f2a230e2c_15 i) = .yes :=
  positive_iff check_3d0f2a230e2c_15 e i
example : tests check_3d0f2a230e2c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十九条（节选）　计量行政部门执法人员在执行公务时，必须有z两人以上参加，出示执法证件，行使下列职权：(一)询问有关当事人和证人，对计量违法行为进行调查；(二)进入生产、经营活动场地或计量器具存放地检查或抽取样品；
按共同前提逐项核对前两项归属
-/
def check_1cb93e0d50bb_29 : Rule :=
  ⟨"计量行政部门执法人员在执行公务时，必须有z两人以上参加，出示执法证件，行使下列职权", .member, "询问有关当事人和证人，对计量违法行为进行调查", "进入生产、经营活动场地或计量器具存放地检查或抽取样品"⟩
theorem rule_1cb93e0d50bb_29 (e : Evidence) (i : Position) :
    review check_1cb93e0d50bb_29 e i = .listed ↔
    e.applies check_1cb93e0d50bb_29 i (words check_1cb93e0d50bb_29 i) = .yes ∧
    e.fact check_1cb93e0d50bb_29 i (words check_1cb93e0d50bb_29 i) = .yes :=
  positive_iff check_1cb93e0d50bb_29 e i
example : tests check_1cb93e0d50bb_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十七条（节选）　地表水饮用水水源准保护区内，应当遵守下列规定：（一）禁止新建、扩建对水体污染严重的建设项目；改建建设项目，不得增加排污量；（二）禁止向水体排放油类、酸液、碱液或者有毒废液；
按共同前提逐项核对前两项归属
-/
def check_9a7ad601dfb4_17 : Rule :=
  ⟨"地表水饮用水水源准保护区内，应当遵守下列规定", .member, "禁止新建、扩建对水体污染严重的建设项目；改建建设项目，不得增加排污量", "禁止向水体排放油类、酸液、碱液或者有毒废液"⟩
theorem rule_9a7ad601dfb4_17 (e : Evidence) (i : Position) :
    review check_9a7ad601dfb4_17 e i = .listed ↔
    e.applies check_9a7ad601dfb4_17 i (words check_9a7ad601dfb4_17 i) = .yes ∧
    e.fact check_9a7ad601dfb4_17 i (words check_9a7ad601dfb4_17 i) = .yes :=
  positive_iff check_9a7ad601dfb4_17 e i
example : tests check_9a7ad601dfb4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
