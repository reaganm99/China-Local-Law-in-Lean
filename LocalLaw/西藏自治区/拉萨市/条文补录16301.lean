import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第四条（节选）　市人大常委会任免本市国家权力机关下列人员：（一）免市人大常委会副秘书长；（二）通过市人大常委会代表资格审查委员会的组成人员；
按引导语核对前两项的归属
-/
def check_bf5276af94bf_4 : Rule :=
  ⟨"市人大常委会任免本市国家权力机关下列人员", .member, "免市人大常委会副秘书长", "通过市人大常委会代表资格审查委员会的组成人员"⟩
theorem rule_bf5276af94bf_4 (e : Evidence) (i : Position) :
    review check_bf5276af94bf_4 e i = .listed ↔
    e.applies check_bf5276af94bf_4 i (words check_bf5276af94bf_4 i) = .yes ∧
    e.fact check_bf5276af94bf_4 i (words check_bf5276af94bf_4 i) = .yes :=
  positive_iff check_bf5276af94bf_4 e i
example : tests check_bf5276af94bf_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当采取下列措施推进惠企政策集成服务：（一）梳理各项惠企政策，纳入全市统一的惠企服务平台，向社会公布惠企政策事项清单和办事指南，并及时进行动态更新；（二）多层次、多渠道开展惠企政策宣传、培训和解读；
按引导语核对前两项义务
-/
def check_d487ee24f5d7_30 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门应当采取下列措施推进惠企政策集成服务", .must, "梳理各项惠企政策，纳入全市统一的惠企服务平台，向社会公布惠企政策事项清单和办事指南，并及时进行动态更新", "多层次、多渠道开展惠企政策宣传、培训和解读"⟩
theorem rule_d487ee24f5d7_30 (e : Evidence) (i : Position) :
    review check_d487ee24f5d7_30 e i = .fulfilled ↔
    e.applies check_d487ee24f5d7_30 i (words check_d487ee24f5d7_30 i) = .yes ∧
    e.fact check_d487ee24f5d7_30 i (words check_d487ee24f5d7_30 i) = .yes :=
  positive_iff check_d487ee24f5d7_30 e i
example : tests check_d487ee24f5d7_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第七条（节选）　县（区）人民政府根据拉萨市古村落保护专项规划，履行以下职责：（一）组织编制、公布、实施古村落保护规划；（二）制定古村落保护实施方案，组织实施保护项目；
按引导语核对前两项义务
-/
def check_726544264685_7 : Rule :=
  ⟨"县（区）人民政府根据拉萨市古村落保护专项规划，履行以下职责", .must, "组织编制、公布、实施古村落保护规划", "制定古村落保护实施方案，组织实施保护项目"⟩
theorem rule_726544264685_7 (e : Evidence) (i : Position) :
    review check_726544264685_7 e i = .fulfilled ↔
    e.applies check_726544264685_7 i (words check_726544264685_7 i) = .yes ∧
    e.fact check_726544264685_7 i (words check_726544264685_7 i) = .yes :=
  positive_iff check_726544264685_7 e i
example : tests check_726544264685_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第九条（节选）　古村落所在地村（居）民委员会负责以下保护工作：（一）配合乡（镇）人民政府（街道办事处）做好古村落保护实施方案的宣传；（二）将古村落保护工作纳入村规民约，督促村（居）民做好保护文物古迹，合理利用古村落内的历史文化遗产的日常管理；
按引导语核对前两项的归属
-/
def check_726544264685_9 : Rule :=
  ⟨"古村落所在地村（居）民委员会负责以下保护工作", .member, "配合乡（镇）人民政府（街道办事处）做好古村落保护实施方案的宣传", "将古村落保护工作纳入村规民约，督促村（居）民做好保护文物古迹，合理利用古村落内的历史文化遗产的日常管理"⟩
theorem rule_726544264685_9 (e : Evidence) (i : Position) :
    review check_726544264685_9 e i = .listed ↔
    e.applies check_726544264685_9 i (words check_726544264685_9 i) = .yes ∧
    e.fact check_726544264685_9 i (words check_726544264685_9 i) = .yes :=
  positive_iff check_726544264685_9 e i
example : tests check_726544264685_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第十七条（节选）　未经批准在古村落核心保护区域、风貌协调区域和保护控制区域内不得从事对传统格局和整体风貌构成破坏的下列行为：（一）损坏和擅自迁移、拆除历史建筑物；（二）古村落核心保护区内新建、扩建建（构）筑物；
按引导语核对前两项的归属
-/
def check_726544264685_17 : Rule :=
  ⟨"未经批准在古村落核心保护区域、风貌协调区域和保护控制区域内不得从事对传统格局和整体风貌构成破坏的下列行为", .member, "损坏和擅自迁移、拆除历史建筑物", "古村落核心保护区内新建、扩建建（构）筑物"⟩
theorem rule_726544264685_17 (e : Evidence) (i : Position) :
    review check_726544264685_17 e i = .listed ↔
    e.applies check_726544264685_17 i (words check_726544264685_17 i) = .yes ∧
    e.fact check_726544264685_17 i (words check_726544264685_17 i) = .yes :=
  positive_iff check_726544264685_17 e i
example : tests check_726544264685_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第九条（节选）　商品销售场所可自主制定非超薄塑料购物袋价格，但不得有下列行为：（一）低于经营成本销售非超薄塑料购物袋；（二）不标明价格或者不按规定的内容方式标明价格销售非超薄塑料购物袋；
按引导语核对前两项的归属
-/
def check_2d1ca9f2a705_9 : Rule :=
  ⟨"商品销售场所可自主制定非超薄塑料购物袋价格，但不得有下列行为", .member, "低于经营成本销售非超薄塑料购物袋", "不标明价格或者不按规定的内容方式标明价格销售非超薄塑料购物袋"⟩
theorem rule_2d1ca9f2a705_9 (e : Evidence) (i : Position) :
    review check_2d1ca9f2a705_9 e i = .listed ↔
    e.applies check_2d1ca9f2a705_9 i (words check_2d1ca9f2a705_9 i) = .yes ∧
    e.fact check_2d1ca9f2a705_9 i (words check_2d1ca9f2a705_9 i) = .yes :=
  positive_iff check_2d1ca9f2a705_9 e i
example : tests check_2d1ca9f2a705_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第十二条（节选）　下列商品销售场所，由开办单位或者出租单位对违反本条例有关规定的行为承担相应责任：（一）以出租摊位形式经营的集贸市场；（二）场内外租超市、柜台；
按引导语核对前两项的归属
-/
def check_2d1ca9f2a705_12 : Rule :=
  ⟨"下列商品销售场所，由开办单位或者出租单位对违反本条例有关规定的行为承担相应责任", .member, "以出租摊位形式经营的集贸市场", "场内外租超市、柜台"⟩
theorem rule_2d1ca9f2a705_12 (e : Evidence) (i : Position) :
    review check_2d1ca9f2a705_12 e i = .listed ↔
    e.applies check_2d1ca9f2a705_12 i (words check_2d1ca9f2a705_12 i) = .yes ∧
    e.fact check_2d1ca9f2a705_12 i (words check_2d1ca9f2a705_12 i) = .yes :=
  positive_iff check_2d1ca9f2a705_12 e i
example : tests check_2d1ca9f2a705_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十四条（节选）　除了法律、法规另有规定的以外，禁止任何单位和个人在自然保护区内进行下列活动:（一）砍伐、放牧、狩猎、捕捞、采药、开垦（围垦、填埋）、烧荒、开矿、挖草皮、取土、采石、挖沙等活动；（二）擅自建设建（构）筑物和其他设施；
按引导语核对前两项的归属
-/
def check_debea8418514_14 : Rule :=
  ⟨"除了法律、法规另有规定的以外，禁止任何单位和个人在自然保护区内进行下列活动", .member, "砍伐、放牧、狩猎、捕捞、采药、开垦（围垦、填埋）、烧荒、开矿、挖草皮、取土、采石、挖沙等活动", "擅自建设建（构）筑物和其他设施"⟩
theorem rule_debea8418514_14 (e : Evidence) (i : Position) :
    review check_debea8418514_14 e i = .listed ↔
    e.applies check_debea8418514_14 i (words check_debea8418514_14 i) = .yes ∧
    e.fact check_debea8418514_14 i (words check_debea8418514_14 i) = .yes :=
  positive_iff check_debea8418514_14 e i
example : tests check_debea8418514_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十四条（节选）　农牧民住房建设选址应当避让下列区域：（一）地震断裂带；（二）地质灾害隐患区、山洪灾害危险区;
按引导语核对前两项的归属
-/
def check_b75d8a82e50c_14 : Rule :=
  ⟨"农牧民住房建设选址应当避让下列区域", .member, "地震断裂带", "地质灾害隐患区、山洪灾害危险区"⟩
theorem rule_b75d8a82e50c_14 (e : Evidence) (i : Position) :
    review check_b75d8a82e50c_14 e i = .listed ↔
    e.applies check_b75d8a82e50c_14 i (words check_b75d8a82e50c_14 i) = .yes ∧
    e.fact check_b75d8a82e50c_14 i (words check_b75d8a82e50c_14 i) = .yes :=
  positive_iff check_b75d8a82e50c_14 e i
example : tests check_b75d8a82e50c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十一条（节选）　网格化服务管理工作主要包括下列事项：（一）宣传党的路线方针政策、法律法规、党委政府决策以及居民公约、村规民约，铸牢中华民族共同体意识，弘扬社会主义核心价值观，倡导社会文明风尚；（二）依法采集、录入、更新网格内人、地、物、事、组织等基础数据、动态信息；
按引导语核对前两项的归属
-/
def check_03d3aea62d63_21 : Rule :=
  ⟨"网格化服务管理工作主要包括下列事项", .member, "宣传党的路线方针政策、法律法规、党委政府决策以及居民公约、村规民约，铸牢中华民族共同体意识，弘扬社会主义核心价值观，倡导社会文明风尚", "依法采集、录入、更新网格内人、地、物、事、组织等基础数据、动态信息"⟩
theorem rule_03d3aea62d63_21 (e : Evidence) (i : Position) :
    review check_03d3aea62d63_21 e i = .listed ↔
    e.applies check_03d3aea62d63_21 i (words check_03d3aea62d63_21 i) = .yes ∧
    e.fact check_03d3aea62d63_21 i (words check_03d3aea62d63_21 i) = .yes :=
  positive_iff check_03d3aea62d63_21 e i
example : tests check_03d3aea62d63_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十二条（节选）　老城区内不得有下列影响老城区市容环境卫生和人身安全的行为：（一）随意丢弃垃圾；（二）随地吐痰、便溺；
按引导语核对前两项禁止事项
-/
def check_f03be32c6508_22 : Rule :=
  ⟨"老城区内不得有下列影响老城区市容环境卫生和人身安全的行为", .ban, "随意丢弃垃圾", "随地吐痰、便溺"⟩
theorem rule_f03be32c6508_22 (e : Evidence) (i : Position) :
    review check_f03be32c6508_22 e i = .prohibited ↔
    e.applies check_f03be32c6508_22 i (words check_f03be32c6508_22 i) = .yes ∧
    e.fact check_f03be32c6508_22 i (words check_f03be32c6508_22 i) = .yes :=
  positive_iff check_f03be32c6508_22 e i
example : tests check_f03be32c6508_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
