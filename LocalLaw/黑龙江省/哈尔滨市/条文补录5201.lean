import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十五条（节选）　城市供水价格实行政府定价，并按照国家和省的有关规定进行调整。
两类引用要求核对
-/
def check_5631913bfe46_35 : Rule :=
  ⟨"城市供水价格实行政府定价，并", "按照国家和省的有关规定", .national, (some .provincial), "进行调整"⟩
theorem rule_5631913bfe46_35 (e : Evidence) :
    review check_5631913bfe46_35 e = .conforms ↔ aligned check_5631913bfe46_35 e :=
  aligned_iff check_5631913bfe46_35 e
example : tests check_5631913bfe46_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第四十五条（节选）　居民居住区生活垃圾管理和水环境保护，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_bc0254bd9d34_45 : Rule :=
  ⟨"居民居住区生活垃圾管理和水环境保护，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_bc0254bd9d34_45 (e : Evidence) :
    review check_bc0254bd9d34_45 e = .conforms ↔ aligned check_bc0254bd9d34_45 e :=
  aligned_iff check_bc0254bd9d34_45 e
example : tests check_bc0254bd9d34_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第五条（节选）　工会、共产主义青年团、残疾人联合会等社会团体，社区居民委员会、村民委员会等城乡基层群众性自治组织，按照法律、法规的规定，做好维护妇女权益工作。
两类引用要求核对
-/
def check_7cb2c352e524_5 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等社会团体，社区居民委员会、村民委员会等城乡基层群众性自治组织，", "按照法律、法规的规定", .laws, (some .regulations), "做好维护妇女权益工作"⟩
theorem rule_7cb2c352e524_5 (e : Evidence) :
    review check_7cb2c352e524_5 e = .conforms ↔ aligned check_7cb2c352e524_5 e :=
  aligned_iff check_7cb2c352e524_5 e
example : tests check_7cb2c352e524_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十三条（节选）　房地产经纪人和房地产经纪人协理，应当按照国家有关规定取得职业资格证书。
单类引用要求核对
-/
def check_149080b38a14_13 : Rule :=
  ⟨"房地产经纪人和房地产经纪人协理，应当", "按照国家有关规定", .national, none, "取得职业资格证书"⟩
theorem rule_149080b38a14_13 (e : Evidence) :
    review check_149080b38a14_13 e = .conforms ↔ aligned check_149080b38a14_13 e :=
  aligned_iff check_149080b38a14_13 e
example : tests check_149080b38a14_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二十条（节选）　签订房地产经纪服务合同前，承办该宗业务的房地产经纪从业人员，应当向委托人书面告知存量房买卖资金监管政策、方式、时间和其他按照国家规定应当告知的事项，说明房地产经纪服务合同、存量房买卖合同或者房屋租赁合同的相关内容，并经委托人签名确认。
单类引用要求核对
-/
def check_149080b38a14_20 : Rule :=
  ⟨"签订房地产经纪服务合同前，承办该宗业务的房地产经纪从业人员，应当向委托人书面告知存量房买卖资金监管政策、方式、时间和其他", "按照国家规定", .national, none, "应当告知的事项，说明房地产经纪服务合同、存量房买卖合同或者房屋租赁合同的相关内容，并经委托人签名确认"⟩
theorem rule_149080b38a14_20 (e : Evidence) :
    review check_149080b38a14_20 e = .conforms ↔ aligned check_149080b38a14_20 e :=
  aligned_iff check_149080b38a14_20 e
example : tests check_149080b38a14_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第一条（节选）　为加强摩托车管理，保障生命财产安全，维护道路交通秩序，根据有关法律法规规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_f3464ab0702f_1 : Rule :=
  ⟨"为加强摩托车管理，保障生命财产安全，维护道路交通秩序，", "根据有关法律法规规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_f3464ab0702f_1 (e : Evidence) :
    review check_f3464ab0702f_1 e = .conforms ↔ aligned check_f3464ab0702f_1 e :=
  aligned_iff check_f3464ab0702f_1 e
example : tests check_f3464ab0702f_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第五十一条（节选）　公共交通车辆停车场、道路客货运输车辆停车场的规划、建设和使用，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_5bb1250bb6e6_51 : Rule :=
  ⟨"公共交通车辆停车场、道路客货运输车辆停车场的规划、建设和使用，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_5bb1250bb6e6_51 (e : Evidence) :
    review check_5bb1250bb6e6_51 e = .conforms ↔ aligned check_5bb1250bb6e6_51 e :=
  aligned_iff check_5bb1250bb6e6_51 e
example : tests check_5bb1250bb6e6_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文节选
第一条（节选）　为了维护巡游出租汽车客运市场秩序，保障巡游出租汽车乘客、经营者和驾驶员的合法权益，根据有关法律、法规规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_274815285f86_1 : Rule :=
  ⟨"为了维护巡游出租汽车客运市场秩序，保障巡游出租汽车乘客、经营者和驾驶员的合法权益，", "根据有关法律、法规规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_274815285f86_1 (e : Evidence) :
    review check_274815285f86_1 e = .conforms ↔ aligned check_274815285f86_1 e :=
  aligned_iff check_274815285f86_1 e
example : tests check_274815285f86_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第三十六条（节选）　华侨或者港、澳、台胞及外国人死亡，亲属要求在本市安葬的，由市、县（市）民政部门按照国家有关规定办理。
单类引用要求核对
-/
def check_1b7ca53c8619_36 : Rule :=
  ⟨"华侨或者港、澳、台胞及外国人死亡，亲属要求在本市安葬的，由市、县（市）民政部门", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_1b7ca53c8619_36 (e : Evidence) :
    review check_1b7ca53c8619_36 e = .conforms ↔ aligned check_1b7ca53c8619_36 e :=
  aligned_iff check_1b7ca53c8619_36 e
example : tests check_1b7ca53c8619_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第三十二条（节选）　水生态监测中所涉及的水文监测工作，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_06f057ae29d9_32 : Rule :=
  ⟨"水生态监测中所涉及的水文监测工作，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_06f057ae29d9_32 (e : Evidence) :
    review check_06f057ae29d9_32 e = .conforms ↔ aligned check_06f057ae29d9_32 e :=
  aligned_iff check_06f057ae29d9_32 e
example : tests check_06f057ae29d9_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第十九条（节选）　从事生活垃圾经营性收集、运输和处理单位的市场准入，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_c24cfc0948b1_19 : Rule :=
  ⟨"从事生活垃圾经营性收集、运输和处理单位的市场准入，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c24cfc0948b1_19 (e : Evidence) :
    review check_c24cfc0948b1_19 e = .conforms ↔ aligned check_c24cfc0948b1_19 e :=
  aligned_iff check_c24cfc0948b1_19 e
example : tests check_c24cfc0948b1_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十五条（节选）　居民住宅小区电梯存在严重事故隐患，经安全评估需要立即更新、改造、修理的，按照国家相关规定申请、使用住宅专项维修资金。
单类引用要求核对
-/
def check_7772e4cc1411_25 : Rule :=
  ⟨"居民住宅小区电梯存在严重事故隐患，经安全评估需要立即更新、改造、修理的，", "按照国家相关规定", .national, none, "申请、使用住宅专项维修资金"⟩
theorem rule_7772e4cc1411_25 (e : Evidence) :
    review check_7772e4cc1411_25 e = .conforms ↔ aligned check_7772e4cc1411_25 e :=
  aligned_iff check_7772e4cc1411_25 e
example : tests check_7772e4cc1411_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第二条（节选）　遗址保护范围内的相关可移动文物的保护，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_0413cc6581f6_2 : Rule :=
  ⟨"遗址保护范围内的相关可移动文物的保护，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_0413cc6581f6_2 (e : Evidence) :
    review check_0413cc6581f6_2 e = .conforms ↔ aligned check_0413cc6581f6_2 e :=
  aligned_iff check_0413cc6581f6_2 e
example : tests check_0413cc6581f6_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
