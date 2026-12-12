import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十九条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_d27836e9ba4b_59 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_d27836e9ba4b_59 (xs : List Entry) :
    review check_d27836e9ba4b_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d27836e9ba4b_59 x :=
  witness _ _
example : tests check_d27836e9ba4b_59 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十八条（节选）　任何单位和个人不得向公园内湖泊、水池等倾倒、抛洒废弃物或者排放污水、废水。
普遍禁止
-/
def check_429505fb179b_38 : Rule := ⟨.publicActors, "任何单位和个人", "向公园内湖泊、水池等倾倒、抛洒废弃物或者排放污水、废水", true⟩
theorem rule_429505fb179b_38 (xs : List Entry) :
    review check_429505fb179b_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_429505fb179b_38 x :=
  witness _ _
example : tests check_429505fb179b_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六条（节选）　居民委员会、村民委员会应当支持和协助做好养老服务工作。
村居委员会职责
-/
def check_9d9c457ca49c_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "支持和协助做好养老服务工作", false⟩
theorem rule_9d9c457ca49c_6 (xs : List Entry) :
    review check_9d9c457ca49c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d9c457ca49c_6 x :=
  witness _ _
example : tests check_9d9c457ca49c_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十六条（节选）　居民委员会、村民委员会应当做好本辖区老年人基本信息登记工作，调查养老服务需求，宣传养老服务政策，支持和协助各类养老服务组织开展养老服务活动。
村居委员会职责
-/
def check_9d9c457ca49c_26 : Rule := ⟨.committees, "居民委员会、村民委员会", "做好本辖区老年人基本信息登记工作，调查养老服务需求，宣传养老服务政策，支持和协助各类养老服务组织开展养老服务活动", false⟩
theorem rule_9d9c457ca49c_26 (xs : List Entry) :
    review check_9d9c457ca49c_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d9c457ca49c_26 x :=
  witness _ _
example : tests check_9d9c457ca49c_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十条（节选）　各级人民政府及其有关部门应当组织开展反餐饮浪费法律、法规以及相关标准、规范和知识的宣传教育，将反餐饮浪费作为世界粮食日、全国粮食安全宣传周的重要内容。
各级职责
-/
def check_c8d13dc5f9ba_10 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "组织开展反餐饮浪费法律、法规以及相关标准、规范和知识的宣传教育，将反餐饮浪费作为世界粮食日、全国粮食安全宣传周的重要内容", false⟩
theorem rule_c8d13dc5f9ba_10 (xs : List Entry) :
    review check_c8d13dc5f9ba_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8d13dc5f9ba_10 x :=
  witness _ _
example : tests check_c8d13dc5f9ba_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十九条（节选）　任何单位和个人不得打击报复投诉人、举报人。
普遍禁止
-/
def check_c8d13dc5f9ba_29 : Rule := ⟨.publicActors, "任何单位和个人", "打击报复投诉人、举报人", true⟩
theorem rule_c8d13dc5f9ba_29 (xs : List Entry) :
    review check_c8d13dc5f9ba_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8d13dc5f9ba_29 x :=
  witness _ _
example : tests check_c8d13dc5f9ba_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十三条（节选）　任何单位和个人都应当按照市容环境卫生责任制的要求，做好市容环境卫生责任区内的市容环境卫生工作。
普遍义务
-/
def check_1ea097c8c981_13 : Rule := ⟨.publicActors, "任何单位和个人都", "按照市容环境卫生责任制的要求，做好市容环境卫生责任区内的市容环境卫生工作", false⟩
theorem rule_1ea097c8c981_13 (xs : List Entry) :
    review check_1ea097c8c981_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ea097c8c981_13 x :=
  witness _ _
example : tests check_1ea097c8c981_13 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十二条（节选）　任何单位和个人不得擅自设立。
普遍禁止
-/
def check_1ea097c8c981_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立", true⟩
theorem rule_1ea097c8c981_32 (xs : List Entry) :
    review check_1ea097c8c981_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ea097c8c981_32 x :=
  witness _ _
example : tests check_1ea097c8c981_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十六条（节选）　村民委员会、居民委员会应当对独自居住的孤寡老人、残疾人、瘫痪病人等人员登记造册，帮助其排查消除火灾隐患。
村居委员会职责
-/
def check_077758eb21d3_16 : Rule := ⟨.committees, "村民委员会、居民委员会", "对独自居住的孤寡老人、残疾人、瘫痪病人等人员登记造册，帮助其排查消除火灾隐患", false⟩
theorem rule_077758eb21d3_16 (xs : List Entry) :
    review check_077758eb21d3_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_077758eb21d3_16 x :=
  witness _ _
example : tests check_077758eb21d3_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第七条（节选）　任何单位和个人不得将建筑垃圾与生活垃圾、危险废物混合处置。
普遍禁止
-/
def check_d115a318d2bd_7 : Rule := ⟨.publicActors, "任何单位和个人", "将建筑垃圾与生活垃圾、危险废物混合处置", true⟩
theorem rule_d115a318d2bd_7 (xs : List Entry) :
    review check_d115a318d2bd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d115a318d2bd_7 x :=
  witness _ _
example : tests check_d115a318d2bd_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十四条（节选）　任何单位和个人不得伪造、出租、出借、涂改《户外广告设置许可证》。
普遍禁止
-/
def check_99a294d7202d_24 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、出租、出借、涂改《户外广告设置许可证》", true⟩
theorem rule_99a294d7202d_24 (xs : List Entry) :
    review check_99a294d7202d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99a294d7202d_24 x :=
  witness _ _
example : tests check_99a294d7202d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第四条（节选）　村民委员会、居民委员会应当为老年人提供形式多样的敬老优待服务。
村居委员会职责
-/
def check_6506d34250ff_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "为老年人提供形式多样的敬老优待服务", false⟩
theorem rule_6506d34250ff_4 (xs : List Entry) :
    review check_6506d34250ff_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6506d34250ff_4 x :=
  witness _ _
example : tests check_6506d34250ff_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第六条（节选）　居民委员会、村民委员会应当做好相关文明行为促进工作。
村居委员会职责
-/
def check_b941546247ee_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "做好相关文明行为促进工作", false⟩
theorem rule_b941546247ee_6 (xs : List Entry) :
    review check_b941546247ee_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b941546247ee_6 x :=
  witness _ _
example : tests check_b941546247ee_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十六条（节选）　任何单位和个人不得擅自设置、撤销道路路内停车泊位。
普遍禁止
-/
def check_e298ba20766e_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、撤销道路路内停车泊位", true⟩
theorem rule_e298ba20766e_26 (xs : List Entry) :
    review check_e298ba20766e_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e298ba20766e_26 x :=
  witness _ _
example : tests check_e298ba20766e_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十七条（节选）　任何单位和个人不得擅自拆除、闲置、更改油气回收装置。
普遍禁止
-/
def check_ae33cec9d551_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、闲置、更改油气回收装置", true⟩
theorem rule_ae33cec9d551_17 (xs : List Entry) :
    review check_ae33cec9d551_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae33cec9d551_17 x :=
  witness _ _
example : tests check_ae33cec9d551_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十条（节选）　村民委员会、居民委员会应当发挥自治作用，制定符合本村或者本社区实际的村规民约，做好村镇设施、村容村貌和环境卫生管理工作。
村居委员会职责
-/
def check_d93acc19c5bc_40 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥自治作用，制定符合本村或者本社区实际的村规民约，做好村镇设施、村容村貌和环境卫生管理工作", false⟩
theorem rule_d93acc19c5bc_40 (xs : List Entry) :
    review check_d93acc19c5bc_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d93acc19c5bc_40 x :=
  witness _ _
example : tests check_d93acc19c5bc_40 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十八条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥。
普遍禁止
-/
def check_13c7196527c7_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥", true⟩
theorem rule_13c7196527c7_38 (xs : List Entry) :
    review check_13c7196527c7_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13c7196527c7_38 x :=
  witness _ _
example : tests check_13c7196527c7_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第十二条（节选）　村民委员会、社区居民委员会应当协助镇人民政府、街道办事处做好流动人口计划生育的宣传教育和管理服务工作。
村居委员会职责
-/
def check_4c967de3368c_12 : Rule := ⟨.committees, "村民委员会、社区居民委员会", "协助镇人民政府、街道办事处做好流动人口计划生育的宣传教育和管理服务工作", false⟩
theorem rule_4c967de3368c_12 (xs : List Entry) :
    review check_4c967de3368c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c967de3368c_12 x :=
  witness _ _
example : tests check_4c967de3368c_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十七条（节选）　任何单位和个人不得擅自命名、挂牌湿地公园。
普遍禁止
-/
def check_216763adea20_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自命名、挂牌湿地公园", true⟩
theorem rule_216763adea20_27 (xs : List Entry) :
    review check_216763adea20_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_216763adea20_27 x :=
  witness _ _
example : tests check_216763adea20_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第四条（节选）　居民委员会、村民委员会应当配合公安机关做好特种行业治安管理工作。
村居委员会职责
-/
def check_89ac5b2ca3da_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合公安机关做好特种行业治安管理工作", false⟩
theorem rule_89ac5b2ca3da_4 (xs : List Entry) :
    review check_89ac5b2ca3da_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89ac5b2ca3da_4 x :=
  witness _ _
example : tests check_89ac5b2ca3da_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第四条（节选）　居民委员会、村民委员会应当支持和协助做好献血工作。
村居委员会职责
-/
def check_9bda1af5ee4e_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "支持和协助做好献血工作", false⟩
theorem rule_9bda1af5ee4e_4 (xs : List Entry) :
    review check_9bda1af5ee4e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9bda1af5ee4e_4 x :=
  witness _ _
example : tests check_9bda1af5ee4e_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第五条（节选）　居民委员会、村民委员会应当协助生态环境、公安、城管等行政管理部门做好声环境保护工作，调解因环境噪声产生的邻里纠纷，开展环境噪声污染防治的宣传教育。
村居委员会职责
-/
def check_0ca721803c3d_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助生态环境、公安、城管等行政管理部门做好声环境保护工作，调解因环境噪声产生的邻里纠纷，开展环境噪声污染防治的宣传教育", false⟩
theorem rule_0ca721803c3d_5 (xs : List Entry) :
    review check_0ca721803c3d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ca721803c3d_5 x :=
  witness _ _
example : tests check_0ca721803c3d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十九条（节选）　社区居民委员会、村民委员会应当做好生活垃圾分类投放的宣传、指导，将生活垃圾分类投放纳入居民公约、村规民约，配合镇人民政府、街道办事处组织、动员、督促居民、村民开展生活垃圾分类投放工作。
村居委员会职责
-/
def check_bd90f033091b_59 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "做好生活垃圾分类投放的宣传、指导，将生活垃圾分类投放纳入居民公约、村规民约，配合镇人民政府、街道办事处组织、动员、督促居民、村民开展生活垃圾分类投放工作", false⟩
theorem rule_bd90f033091b_59 (xs : List Entry) :
    review check_bd90f033091b_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd90f033091b_59 x :=
  witness _ _
example : tests check_bd90f033091b_59 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十二条（节选）　任何单位和个人不得违反相关规划和产业政策进行开发建设活动。
普遍禁止
-/
def check_d3c2dd0ec7f5_62 : Rule := ⟨.publicActors, "任何单位和个人", "违反相关规划和产业政策进行开发建设活动", true⟩
theorem rule_d3c2dd0ec7f5_62 (xs : List Entry) :
    review check_d3c2dd0ec7f5_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3c2dd0ec7f5_62 x :=
  witness _ _
example : tests check_d3c2dd0ec7f5_62 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十三条（节选）　各级人民政府应当严格执行法律法规和省人民政府公布的产业准入清单，严格建设项目审批，落实生态环境保护责任，加强事中事后监管。
各级职责
-/
def check_d3c2dd0ec7f5_63 : Rule := ⟨.localLevels, "各级人民政府", "严格执行法律法规和省人民政府公布的产业准入清单，严格建设项目审批，落实生态环境保护责任，加强事中事后监管", false⟩
theorem rule_d3c2dd0ec7f5_63 (xs : List Entry) :
    review check_d3c2dd0ec7f5_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3c2dd0ec7f5_63 x :=
  witness _ _
example : tests check_d3c2dd0ec7f5_63 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第八十七条（节选）　任何单位和个人不得打击报复投诉人、举报人。
普遍禁止
-/
def check_d3c2dd0ec7f5_87 : Rule := ⟨.publicActors, "任何单位和个人", "打击报复投诉人、举报人", true⟩
theorem rule_d3c2dd0ec7f5_87 (xs : List Entry) :
    review check_d3c2dd0ec7f5_87 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3c2dd0ec7f5_87 x :=
  witness _ _
example : tests check_d3c2dd0ec7f5_87 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十四条（节选）　任何单位和个人不得擅自公布。
普遍禁止
-/
def check_96b0e35bfeda_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布", true⟩
theorem rule_96b0e35bfeda_24 (xs : List Entry) :
    review check_96b0e35bfeda_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96b0e35bfeda_24 x :=
  witness _ _
example : tests check_96b0e35bfeda_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第七条（节选）　村民委员会、居民委员会应当协助镇人民政府、街道办事处做好节约用水宣传工作。
村居委员会职责
-/
def check_4cd559c5f47e_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助镇人民政府、街道办事处做好节约用水宣传工作", false⟩
theorem rule_4cd559c5f47e_7 (xs : List Entry) :
    review check_4cd559c5f47e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd559c5f47e_7 x :=
  witness _ _
example : tests check_4cd559c5f47e_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
