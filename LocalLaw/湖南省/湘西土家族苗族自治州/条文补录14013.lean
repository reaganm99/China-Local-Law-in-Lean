import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十二条（节选）　禁止在下列区域进行农村村民住房建设：(一)永久基本农田保护区域;(二)饮用水水源一级保护区;(三)国家一级生态公四益林地；(四)河道湖库管理范围;(五)公路两侧建筑控制区;(六)法律法规规定的其他禁止住房建设区域。
列举禁令的行为命中
-/
def check_26d9d4c6c0ea_12 : Rule :=
  ⟨"禁止在下列区域进行农村村民住房建设：", .prohibited, ["永久基本农田保护区域", "饮用水水源一级保护区", "国家一级生态公四益林地", "河道湖库管理范围", "公路两侧建筑控制区", "法律法规规定的其他禁止住房建设区域"]⟩
theorem rule_26d9d4c6c0ea_12 (e : Evidence) :
    confirmed check_26d9d4c6c0ea_12 e = true ↔ e.sameCase = true ∧ e.common check_26d9d4c6c0ea_12.head = .yes ∧
      (∃ s ∈ check_26d9d4c6c0ea_12.items, matched check_26d9d4c6c0ea_12 e s = true) ∧
      (requiresAll check_26d9d4c6c0ea_12.mode = true → ∀ s ∈ check_26d9d4c6c0ea_12.items, accounted check_26d9d4c6c0ea_12 e s = true) :=
  confirmed_iff check_26d9d4c6c0ea_12 e
set_option maxRecDepth 4096 in
example : tests check_26d9d4c6c0ea_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十条（节选）　禁止下列影响公共秩序的不文明行为：（一）破坏、损毁交通标志牌、信号灯、健身器材、物业设备等公共设施；（二）在公共绿地擅自采花摘果折枝、踩踏草坪，破坏绿化设施；（三）违规搭建建筑物、构筑物或者其他设施，擅自改建、扩建、改变房屋承重结构，擅自改变公用设施、物业设施的结构和用途；（四）开展健身、娱乐、销售、装修施工等活动时，超过国家规定的环境噪声污染标准，干扰他人正常生活、工作和学习；（五）违规摆摊、占道经营，占用公共场地、绿地、通道、设施停放车辆或者堆放物品，在公共场所随意悬挂、张贴、涂写、刻画；（六）在楼道内、室内等不安全地点给电动车充电，以飞线方式给电动车充电；（七）违反规定在禁止区域内饲养家禽家畜和种植蔬菜等农作物；（八）法律、法规禁止的其他影响公共秩序的不文明行为。
列举禁令的行为命中
-/
def check_41ac4967feaa_10 : Rule :=
  ⟨"禁止下列影响公共秩序的不文明行为：", .prohibited, ["破坏、损毁交通标志牌、信号灯、健身器材、物业设备等公共设施", "在公共绿地擅自采花摘果折枝、踩踏草坪，破坏绿化设施", "违规搭建建筑物、构筑物或者其他设施，擅自改建、扩建、改变房屋承重结构，擅自改变公用设施、物业设施的结构和用途", "开展健身、娱乐、销售、装修施工等活动时，超过国家规定的环境噪声污染标准，干扰他人正常生活、工作和学习", "违规摆摊、占道经营，占用公共场地、绿地、通道、设施停放车辆或者堆放物品，在公共场所随意悬挂、张贴、涂写、刻画", "在楼道内、室内等不安全地点给电动车充电，以飞线方式给电动车充电", "违反规定在禁止区域内饲养家禽家畜和种植蔬菜等农作物", "法律、法规禁止的其他影响公共秩序的不文明行为"]⟩
theorem rule_41ac4967feaa_10 (e : Evidence) :
    confirmed check_41ac4967feaa_10 e = true ↔ e.sameCase = true ∧ e.common check_41ac4967feaa_10.head = .yes ∧
      (∃ s ∈ check_41ac4967feaa_10.items, matched check_41ac4967feaa_10 e s = true) ∧
      (requiresAll check_41ac4967feaa_10.mode = true → ∀ s ∈ check_41ac4967feaa_10.items, accounted check_41ac4967feaa_10 e s = true) :=
  confirmed_iff check_41ac4967feaa_10 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十四条（节选）　禁止下列损害中华民族共同体意识的不文明行为：（一）对任何民族歧视的行为；（二）损害民族团结和制造民族分裂的行为；（三）损害平等团结互助和谐的社会主义民族关系的行为；（四）向危害民族团结的个人或者组织提供任何资助或者协助的行为；（五）法律、法规禁止的其他破坏中华民族共同体意识的不文明行为。
列举禁令的行为命中
-/
def check_41ac4967feaa_14 : Rule :=
  ⟨"禁止下列损害中华民族共同体意识的不文明行为：", .prohibited, ["对任何民族歧视的行为", "损害民族团结和制造民族分裂的行为", "损害平等团结互助和谐的社会主义民族关系的行为", "向危害民族团结的个人或者组织提供任何资助或者协助的行为", "法律、法规禁止的其他破坏中华民族共同体意识的不文明行为"]⟩
theorem rule_41ac4967feaa_14 (e : Evidence) :
    confirmed check_41ac4967feaa_14 e = true ↔ e.sameCase = true ∧ e.common check_41ac4967feaa_14.head = .yes ∧
      (∃ s ∈ check_41ac4967feaa_14.items, matched check_41ac4967feaa_14 e s = true) ∧
      (requiresAll check_41ac4967feaa_14.mode = true → ∀ s ∈ check_41ac4967feaa_14.items, accounted check_41ac4967feaa_14 e s = true) :=
  confirmed_iff check_41ac4967feaa_14 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十八条（节选）　禁止下列妨碍红色资源保护传承的不文明行为：（一）歪曲、丑化、亵渎、否定红色资源；（二）以侮辱、诽谤或者其他方式侵害英雄烈士的姓名、肖像、名誉、荣誉；（三）在不可移动红色资源保护范围内开展与红色资源环境氛围不相协调的经营、娱乐等活动；（四）在不可移动红色资源保护范围内排放污染物，倾倒、焚烧垃圾和其他废弃物;（五）擅自设置、移动、涂污、损毁红色资源保护标志；（六）法律、法规禁止的其他妨碍红色资源保护传承的不文明行为。
列举禁令的行为命中
-/
def check_41ac4967feaa_18 : Rule :=
  ⟨"禁止下列妨碍红色资源保护传承的不文明行为：", .prohibited, ["歪曲、丑化、亵渎、否定红色资源", "以侮辱、诽谤或者其他方式侵害英雄烈士的姓名、肖像、名誉、荣誉", "在不可移动红色资源保护范围内开展与红色资源环境氛围不相协调的经营、娱乐等活动", "在不可移动红色资源保护范围内排放污染物，倾倒、焚烧垃圾和其他废弃物", "擅自设置、移动、涂污、损毁红色资源保护标志", "法律、法规禁止的其他妨碍红色资源保护传承的不文明行为"]⟩
theorem rule_41ac4967feaa_18 (e : Evidence) :
    confirmed check_41ac4967feaa_18 e = true ↔ e.sameCase = true ∧ e.common check_41ac4967feaa_18.head = .yes ∧
      (∃ s ∈ check_41ac4967feaa_18.items, matched check_41ac4967feaa_18 e s = true) ∧
      (requiresAll check_41ac4967feaa_18.mode = true → ∀ s ∈ check_41ac4967feaa_18.items, accounted check_41ac4967feaa_18 e s = true) :=
  confirmed_iff check_41ac4967feaa_18 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第七条（节选）　浦市历史文化名镇管理机构履行以下主要职责：（一）宣传、贯彻和执行有关法律法规；（二）组织调查重要景观，并制定相应的保护措施；（三）维护公共服务设施、公共安全和卫生；（四）规范管理建设、经营、广告设置、大型活动；（五）组织或者协助开展非物质文化遗产的普查、收集、整理、展示和利用；（六）履行泸溪县人民政府确定的其他职责。
职责清单中适用项目的记录
-/
def check_e88c8f675ce4_7 : Rule :=
  ⟨"浦市历史文化名镇管理机构履行以下主要职责：", .role, ["宣传、贯彻和执行有关法律法规", "组织调查重要景观，并制定相应的保护措施", "维护公共服务设施、公共安全和卫生", "规范管理建设、经营、广告设置、大型活动", "组织或者协助开展非物质文化遗产的普查、收集、整理、展示和利用", "履行泸溪县人民政府确定的其他职责"]⟩
theorem rule_e88c8f675ce4_7 (e : Evidence) :
    confirmed check_e88c8f675ce4_7 e = true ↔ e.sameCase = true ∧ e.common check_e88c8f675ce4_7.head = .yes ∧
      (∃ s ∈ check_e88c8f675ce4_7.items, matched check_e88c8f675ce4_7 e s = true) ∧
      (requiresAll check_e88c8f675ce4_7.mode = true → ∀ s ∈ check_e88c8f675ce4_7.items, accounted check_e88c8f675ce4_7 e s = true) :=
  confirmed_iff check_e88c8f675ce4_7 e
set_option maxRecDepth 4096 in
example : tests check_e88c8f675ce4_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十四条（节选）　公共收益管理使用应当遵守以下规定：（一）公共收益为全体业主共有，主要用于维修、更新和改造物业管理区域共有部分以及业主大会决定的业主委员会工作经费等公共开支，任何单位、个人不得非法侵占、处分或者挪用；（二）业主委员会、物业服务企业等公共收益管理人应当将公共收益以物业管理区域为单位，单独开设公共收益银行账户并设专账，定期公示公共收益收支情况以及与公共收益相关的合同或者协议，财务审计报告等；（三）物业管理区域共有部分经营、收益的使用和分配应当征集业主意见，经过业主大会同意。
逐项要求的履行记录
-/
def check_e38925bb941b_14 : Rule :=
  ⟨"公共收益管理使用应当遵守以下规定：", .duty, ["公共收益为全体业主共有，主要用于维修、更新和改造物业管理区域共有部分以及业主大会决定的业主委员会工作经费等公共开支，任何单位、个人不得非法侵占、处分或者挪用", "业主委员会、物业服务企业等公共收益管理人应当将公共收益以物业管理区域为单位，单独开设公共收益银行账户并设专账，定期公示公共收益收支情况以及与公共收益相关的合同或者协议，财务审计报告等", "物业管理区域共有部分经营、收益的使用和分配应当征集业主意见，经过业主大会同意"]⟩
theorem rule_e38925bb941b_14 (e : Evidence) :
    confirmed check_e38925bb941b_14 e = true ↔ e.sameCase = true ∧ e.common check_e38925bb941b_14.head = .yes ∧
      (∃ s ∈ check_e38925bb941b_14.items, matched check_e38925bb941b_14 e s = true) ∧
      (requiresAll check_e38925bb941b_14.mode = true → ∀ s ∈ check_e38925bb941b_14.items, accounted check_e38925bb941b_14 e s = true) :=
  confirmed_iff check_e38925bb941b_14 e
set_option maxRecDepth 4096 in
example : tests check_e38925bb941b_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十条（节选）　芙蓉镇历史文化名镇保护范围内的新建、改建建筑风貌应当符合下列规定：（一）建筑色彩为木墙黛瓦颜色及青砖黛瓦颜色，建筑单体色彩为原木色、青灰色、黄褐色，墙体色彩为黑、灰色；（二）建筑采用灰瓦、青砖等传统建筑材质，外墙局部可采用仿古材料，允许采用必要的玻璃、钢等现代材料，整体宏观色彩应当在黑褐灰范围内；（三）保护规划规定的其他控制要求。
逐项要求的履行记录
-/
def check_b671976286e9_10 : Rule :=
  ⟨"芙蓉镇历史文化名镇保护范围内的新建、改建建筑风貌应当符合下列规定：", .duty, ["建筑色彩为木墙黛瓦颜色及青砖黛瓦颜色，建筑单体色彩为原木色、青灰色、黄褐色，墙体色彩为黑、灰色", "建筑采用灰瓦、青砖等传统建筑材质，外墙局部可采用仿古材料，允许采用必要的玻璃、钢等现代材料，整体宏观色彩应当在黑褐灰范围内", "保护规划规定的其他控制要求"]⟩
theorem rule_b671976286e9_10 (e : Evidence) :
    confirmed check_b671976286e9_10 e = true ↔ e.sameCase = true ∧ e.common check_b671976286e9_10.head = .yes ∧
      (∃ s ∈ check_b671976286e9_10.items, matched check_b671976286e9_10 e s = true) ∧
      (requiresAll check_b671976286e9_10.mode = true → ∀ s ∈ check_b671976286e9_10.items, accounted check_b671976286e9_10 e s = true) :=
  confirmed_iff check_b671976286e9_10 e
set_option maxRecDepth 4096 in
example : tests check_b671976286e9_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十二条（节选）　保护范围内禁止下列影响市容和环境的行为：（一）擅自搭建建筑物、构筑物以及堆放、吊挂有碍市容的物品；（二）散养家畜、家禽；（三）违规倾倒垃圾和排放污水；（四）生产、生活产生的噪声超过环境噪声标准；（五）餐饮服务业排放油烟超过标准；（六）在清水江水面经营餐饮业；（七）其他影响市容和环境的行为。
列举禁令的行为命中
-/
def check_175780ba3bc3_22 : Rule :=
  ⟨"保护范围内禁止下列影响市容和环境的行为：", .prohibited, ["擅自搭建建筑物、构筑物以及堆放、吊挂有碍市容的物品", "散养家畜、家禽", "违规倾倒垃圾和排放污水", "生产、生活产生的噪声超过环境噪声标准", "餐饮服务业排放油烟超过标准", "在清水江水面经营餐饮业", "其他影响市容和环境的行为"]⟩
theorem rule_175780ba3bc3_22 (e : Evidence) :
    confirmed check_175780ba3bc3_22 e = true ↔ e.sameCase = true ∧ e.common check_175780ba3bc3_22.head = .yes ∧
      (∃ s ∈ check_175780ba3bc3_22.items, matched check_175780ba3bc3_22 e s = true) ∧
      (requiresAll check_175780ba3bc3_22.mode = true → ∀ s ∈ check_175780ba3bc3_22.items, accounted check_175780ba3bc3_22 e s = true) :=
  confirmed_iff check_175780ba3bc3_22 e
set_option maxRecDepth 4096 in
example : tests check_175780ba3bc3_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
