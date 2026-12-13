import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十九条（节选）　用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：（一）擅自在室内供热设施上安装放水阀、排气阀或者换热装置；（二）擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式；（三）擅自排放或者取用供热系统的热水；（四）其他妨碍供热设施正常运行的行为。
逐项禁止与行为发生核对
-/
def check_4e48627bf47d_29 : Rule :=
  ⟨"用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：", .ban, "擅自在室内供热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式", ["擅自排放或者取用供热系统的热水",
   "其他妨碍供热设施正常运行的行为"]⟩
theorem rule_4e48627bf47d_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4e48627bf47d_29 s xs = hit check_4e48627bf47d_29.mode ↔
      s = .yes ∧ xs.length = count check_4e48627bf47d_29 ∧ witness check_4e48627bf47d_29.mode ∈ xs :=
  hit_iff check_4e48627bf47d_29 s xs
example : tests check_4e48627bf47d_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十二条（节选）　养犬应当遵守下列规定:（一）不得干扰他人正常生活；（二）不得放任、驱使犬只恐吓、伤害他人；（三）不得占用住宅小区的绿地、楼道、房顶等公用区域饲养犬只；（四）不得放任犬只自行出户；（五）不得组织、参与利用犬只进行赌博活动；（六）不得虐待、遗弃饲养的犬只；（七）不得随意抛弃犬只尸体；（八）不得伪造、变造、买卖养犬管理证件；（九）不得违反法律、法规及其他规定。
逐项履行和适用性核对
-/
def check_9ff6b7dfdd39_22 : Rule :=
  ⟨"养犬应当遵守下列规定:", .joint, "不得干扰他人正常生活", "不得放任、驱使犬只恐吓、伤害他人", ["不得占用住宅小区的绿地、楼道、房顶等公用区域饲养犬只",
   "不得放任犬只自行出户",
   "不得组织、参与利用犬只进行赌博活动",
   "不得虐待、遗弃饲养的犬只",
   "不得随意抛弃犬只尸体",
   "不得伪造、变造、买卖养犬管理证件",
   "不得违反法律、法规及其他规定"]⟩
theorem rule_9ff6b7dfdd39_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9ff6b7dfdd39_22 s xs = hit check_9ff6b7dfdd39_22.mode ↔
      s = .yes ∧ xs.length = count check_9ff6b7dfdd39_22 ∧ witness check_9ff6b7dfdd39_22.mode ∈ xs :=
  hit_iff check_9ff6b7dfdd39_22 s xs
example : tests check_9ff6b7dfdd39_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十五条（节选）　重点管理区内，携带犬只出户应当遵守下列规定:（一）为犬只佩戴犬只标识牌；（二）将犬只装入犬笼、犬袋或者由完全民事行为能力人使用不长于一点五米的犬绳（链）牵领；（三）主动避让老年人、残疾人、孕妇、儿童及其他行人；（四）在楼道、电梯及其他拥挤场合怀抱犬只或者为犬只佩戴嘴套；（五）乘坐出租汽车时，应当征得驾驶人同意，并怀抱犬只或者为犬只佩戴嘴套；（六）携带清理工具，即时清理犬只粪便；（七）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_9ff6b7dfdd39_25 : Rule :=
  ⟨"重点管理区内，携带犬只出户应当遵守下列规定:", .joint, "为犬只佩戴犬只标识牌", "将犬只装入犬笼、犬袋或者由完全民事行为能力人使用不长于一点五米的犬绳（链）牵领", ["主动避让老年人、残疾人、孕妇、儿童及其他行人",
   "在楼道、电梯及其他拥挤场合怀抱犬只或者为犬只佩戴嘴套",
   "乘坐出租汽车时，应当征得驾驶人同意，并怀抱犬只或者为犬只佩戴嘴套",
   "携带清理工具，即时清理犬只粪便",
   "法律、法规的其他规定"]⟩
theorem rule_9ff6b7dfdd39_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9ff6b7dfdd39_25 s xs = hit check_9ff6b7dfdd39_25.mode ↔
      s = .yes ∧ xs.length = count check_9ff6b7dfdd39_25 ∧ witness check_9ff6b7dfdd39_25.mode ∈ xs :=
  hit_iff check_9ff6b7dfdd39_25 s xs
example : tests check_9ff6b7dfdd39_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十六条（节选）　申报市（县）传统村落，应当具备下列条件:（一）历史建筑、传统风貌建筑等集中分布或者总量达到一定规模，体现一定历史时期的传统风貌；（二）村落选址具有传统特色和地方代表性，村落格局鲜明并且保存良好，体现有代表性的传统文化、传统生产和生活方式；（三）拥有比较丰富的非物质文化遗产资源，民族或者地域特色鲜明，传承情况良好。
逐项履行和适用性核对
-/
def check_3fcc33cad437_16 : Rule :=
  ⟨"申报市（县）传统村落，应当具备下列条件:", .joint, "历史建筑、传统风貌建筑等集中分布或者总量达到一定规模，体现一定历史时期的传统风貌", "村落选址具有传统特色和地方代表性，村落格局鲜明并且保存良好，体现有代表性的传统文化、传统生产和生活方式", ["拥有比较丰富的非物质文化遗产资源，民族或者地域特色鲜明，传承情况良好"]⟩
theorem rule_3fcc33cad437_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3fcc33cad437_16 s xs = hit check_3fcc33cad437_16.mode ↔
      s = .yes ∧ xs.length = count check_3fcc33cad437_16 ∧ witness check_3fcc33cad437_16.mode ∈ xs :=
  hit_iff check_3fcc33cad437_16 s xs
example : tests check_3fcc33cad437_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四十条（节选）　确需新建、扩建必要的基础设施、公共服务设施的，应当同时满足以下要求：（一）建设单位或者个人应当申请办理规划许可；（二）行政审批部门在核发建设工程规划许可证、乡村建设规划许可证前，应当征得同级住房城乡建设主管部门和文物主管部门的同意；（三）建设活动不得破坏核心保护范围的传统格局和历史风貌，防止、减少环境污染，避免生态破坏。
逐项履行和适用性核对
-/
def check_3fcc33cad437_40 : Rule :=
  ⟨"确需新建、扩建必要的基础设施、公共服务设施的，应当同时满足以下要求：", .joint, "建设单位或者个人应当申请办理规划许可", "行政审批部门在核发建设工程规划许可证、乡村建设规划许可证前，应当征得同级住房城乡建设主管部门和文物主管部门的同意", ["建设活动不得破坏核心保护范围的传统格局和历史风貌，防止、减少环境污染，避免生态破坏"]⟩
theorem rule_3fcc33cad437_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3fcc33cad437_40 s xs = hit check_3fcc33cad437_40.mode ↔
      s = .yes ∧ xs.length = count check_3fcc33cad437_40 ∧ witness check_3fcc33cad437_40.mode ∈ xs :=
  hit_iff check_3fcc33cad437_40 s xs
example : tests check_3fcc33cad437_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
