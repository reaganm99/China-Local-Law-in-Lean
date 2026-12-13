import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十条（节选）　同仁历史文化名城重点保护对象包括下列内容：（一）历史城区、历史文化街区；（二）历史文化名镇、名村、传统村落；（三）历史建筑、不可移动文物；（四）隆务寺、隆务清真大寺、圆通寺、二郎庙，保安都司衙门、明清营房、关帝庙、土地庙等文物保护单位；（五）保安、郭麻日、年都乎、吾屯等古寨堡和古城墙、城门、铁城山古城遗址等历史地段；（六）老县委办公旧址、烈士陵园等近现代重要史迹，夏日仓一世、根敦群培、朱仲禄等名人故居，具有同仁地域特色的历史传统民居；（七）古树名木、古桥、古碑、古泉和山峦、水系、湿地等与历史文化名城相互依存的自然生态资源、自然景观；（八）热贡艺术、黄南藏戏、热贡六月会、保安花儿会、保安社火、隆务清真老八盘等非物质文化遗产；（九）保护规划确定的其他保护对象。
列举事项的分项归属
-/
def check_a2c899b65792_10 : Rule :=
  ⟨"同仁历史文化名城重点保护对象包括下列内容：", .candidate, ["历史城区、历史文化街区", "历史文化名镇、名村、传统村落", "历史建筑、不可移动文物", "隆务寺、隆务清真大寺、圆通寺、二郎庙，保安都司衙门、明清营房、关帝庙、土地庙等文物保护单位", "保安、郭麻日、年都乎、吾屯等古寨堡和古城墙、城门、铁城山古城遗址等历史地段", "老县委办公旧址、烈士陵园等近现代重要史迹，夏日仓一世、根敦群培、朱仲禄等名人故居，具有同仁地域特色的历史传统民居", "古树名木、古桥、古碑、古泉和山峦、水系、湿地等与历史文化名城相互依存的自然生态资源、自然景观", "热贡艺术、黄南藏戏、热贡六月会、保安花儿会、保安社火、隆务清真老八盘等非物质文化遗产", "保护规划确定的其他保护对象"]⟩
theorem rule_a2c899b65792_10 (e : Evidence) :
    confirmed check_a2c899b65792_10 e = true ↔ e.sameCase = true ∧ e.common check_a2c899b65792_10.head = .yes ∧
      (∃ s ∈ check_a2c899b65792_10.items, matched check_a2c899b65792_10 e s = true) ∧
      (requiresAll check_a2c899b65792_10.mode = true → ∀ s ∈ check_a2c899b65792_10.items, accounted check_a2c899b65792_10 e s = true) :=
  confirmed_iff check_a2c899b65792_10 e
set_option maxRecDepth 4096 in
example : tests check_a2c899b65792_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十九条（节选）　任何单位和个人不得在历史文化名城保护范围内进行下列活动：（一）损坏或者擅自迁移、拆除历史建筑；（二）未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；（三）未经批准在历史文化街区、名镇、名村核心保护范围内拆除历史建筑以外的建筑物、构筑物或者其他设施；（四）擅自拆毁、改建、修缮历史传统民居，破坏其传统风貌；（五）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_a2c899b65792_19 : Rule :=
  ⟨"任何单位和个人不得在历史文化名城保护范围内进行下列活动：", .prohibited, ["损坏或者擅自迁移、拆除历史建筑", "未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质", "未经批准在历史文化街区、名镇、名村核心保护范围内拆除历史建筑以外的建筑物、构筑物或者其他设施", "擅自拆毁、改建、修缮历史传统民居，破坏其传统风貌", "法律、法规禁止的其他行为"]⟩
theorem rule_a2c899b65792_19 (e : Evidence) :
    confirmed check_a2c899b65792_19 e = true ↔ e.sameCase = true ∧ e.common check_a2c899b65792_19.head = .yes ∧
      (∃ s ∈ check_a2c899b65792_19.items, matched check_a2c899b65792_19 e s = true) ∧
      (requiresAll check_a2c899b65792_19.mode = true → ∀ s ∈ check_a2c899b65792_19.items, accounted check_a2c899b65792_19 e s = true) :=
  confirmed_iff check_a2c899b65792_19 e
set_option maxRecDepth 4096 in
example : tests check_a2c899b65792_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第八条（节选）　自治州、县（市）平安建设组织协调机构在同级党委、政府领导下，统筹推进、协调指导、督促落实本行政区域平安建设，履行下列职责：（一）组织、指导实施平安建设相关法律、法规；（二）贯彻、执行平安建设相关的决议、决定；（三）研究制定平安建设的政策措施、工作方案；（四）分析研判平安建设形势，协调解决平安建设中的重大问题；（五）开展平安建设考核工作；（六）协调处理平安建设其他工作。
职责清单中适用项目的记录
-/
def check_f6c8d4063a37_8 : Rule :=
  ⟨"自治州、县（市）平安建设组织协调机构在同级党委、政府领导下，统筹推进、协调指导、督促落实本行政区域平安建设，履行下列职责：", .role, ["组织、指导实施平安建设相关法律、法规", "贯彻、执行平安建设相关的决议、决定", "研究制定平安建设的政策措施、工作方案", "分析研判平安建设形势，协调解决平安建设中的重大问题", "开展平安建设考核工作", "协调处理平安建设其他工作"]⟩
theorem rule_f6c8d4063a37_8 (e : Evidence) :
    confirmed check_f6c8d4063a37_8 e = true ↔ e.sameCase = true ∧ e.common check_f6c8d4063a37_8.head = .yes ∧
      (∃ s ∈ check_f6c8d4063a37_8.items, matched check_f6c8d4063a37_8 e s = true) ∧
      (requiresAll check_f6c8d4063a37_8.mode = true → ∀ s ∈ check_f6c8d4063a37_8.items, accounted check_f6c8d4063a37_8 e s = true) :=
  confirmed_iff check_f6c8d4063a37_8 e
set_option maxRecDepth 4096 in
example : tests check_f6c8d4063a37_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第六条（节选）　其主要职责为：（一）宣传、实施非物质文化遗产保护的法律、法规和政策；（二）制定并组织实施非物质文化遗产保护规划；（三）组织开展非物质文化遗产调查、认定、记录并建立档案；（四）组织评审、推荐非物质文化遗产代表性项目，确定代表性项目保护单位，认定代表性传承人；（五）管理非物质文化遗产保护专项经费，并监督使用；（六）支持、指导有条件的代表性项目保护单位、代表性传承人开展特色文化和旅游、乡村非物质文化遗产研学活动；（七）建立非物质文化遗产与旅游融合发展推荐目录，健全热贡艺术、热贡六月会、土族“於菟”、河南那达慕、泽库和日石刻、尖扎达顿宴、保安社火、隆务清真老八盘等非物质文化遗产项目名录保护体系；（八）建立健全非物质文化遗产保护属地管理及评估机制；（九）规范文化市场行政执法行为，提升非物质文化遗产保护水平；（十）建立非物质文化遗产数字化平台，推动非物质文化遗产资源整合共享；（十一）开展与非物质文化遗产保护有关的其他工作。
职责清单中适用项目的记录
-/
def check_dd80a416f643_6 : Rule :=
  ⟨"其主要职责为：", .role, ["宣传、实施非物质文化遗产保护的法律、法规和政策", "制定并组织实施非物质文化遗产保护规划", "组织开展非物质文化遗产调查、认定、记录并建立档案", "组织评审、推荐非物质文化遗产代表性项目，确定代表性项目保护单位，认定代表性传承人", "管理非物质文化遗产保护专项经费，并监督使用", "支持、指导有条件的代表性项目保护单位、代表性传承人开展特色文化和旅游、乡村非物质文化遗产研学活动", "建立非物质文化遗产与旅游融合发展推荐目录，健全热贡艺术、热贡六月会、土族“於菟”、河南那达慕、泽库和日石刻、尖扎达顿宴、保安社火、隆务清真老八盘等非物质文化遗产项目名录保护体系", "建立健全非物质文化遗产保护属地管理及评估机制", "规范文化市场行政执法行为，提升非物质文化遗产保护水平", "建立非物质文化遗产数字化平台，推动非物质文化遗产资源整合共享", "开展与非物质文化遗产保护有关的其他工作"]⟩
theorem rule_dd80a416f643_6 (e : Evidence) :
    confirmed check_dd80a416f643_6 e = true ↔ e.sameCase = true ∧ e.common check_dd80a416f643_6.head = .yes ∧
      (∃ s ∈ check_dd80a416f643_6.items, matched check_dd80a416f643_6 e s = true) ∧
      (requiresAll check_dd80a416f643_6.mode = true → ∀ s ∈ check_dd80a416f643_6.items, accounted check_dd80a416f643_6 e s = true) :=
  confirmed_iff check_dd80a416f643_6 e
set_option maxRecDepth 4096 in
example : tests check_dd80a416f643_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
