import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第二十条（节选）　市公园行政主管部门承担下列管理职责：（一）参与编制市公园体系发展和保护专项规划；（二）组织起草市公园设计规范和技术标准；
按引导语核对前两项义务
-/
def check_8f2a63b7cb35_20 : Rule :=
  ⟨"市公园行政主管部门承担下列管理职责", .must, "参与编制市公园体系发展和保护专项规划", "组织起草市公园设计规范和技术标准"⟩
theorem rule_8f2a63b7cb35_20 (e : Evidence) (i : Position) :
    review check_8f2a63b7cb35_20 e i = .fulfilled ↔
    e.applies check_8f2a63b7cb35_20 i (words check_8f2a63b7cb35_20 i) = .yes ∧
    e.fact check_8f2a63b7cb35_20 i (words check_8f2a63b7cb35_20 i) = .yes :=
  positive_iff check_8f2a63b7cb35_20 e i
example : tests check_8f2a63b7cb35_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第四十条（节选）　禁止车辆进入公园，但下列车辆除外：（一）老、幼、病、残者专用的非机动车；（二）执行公务的执法车辆和执行任务的消防、救护、抢险等车辆；
按引导语核对前两项的归属
-/
def check_8f2a63b7cb35_40 : Rule :=
  ⟨"禁止车辆进入公园，但下列车辆除外", .member, "老、幼、病、残者专用的非机动车", "执行公务的执法车辆和执行任务的消防、救护、抢险等车辆"⟩
theorem rule_8f2a63b7cb35_40 (e : Evidence) (i : Position) :
    review check_8f2a63b7cb35_40 e i = .listed ↔
    e.applies check_8f2a63b7cb35_40 i (words check_8f2a63b7cb35_40 i) = .yes ∧
    e.fact check_8f2a63b7cb35_40 i (words check_8f2a63b7cb35_40 i) = .yes :=
  positive_iff check_8f2a63b7cb35_40 e i
example : tests check_8f2a63b7cb35_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四十五条（节选）　本条例下列用语的含义：（一）特殊困难老年人是指城乡特困供养老年人，低保家庭老年人，低收入家庭中的高龄、失能、失智、独居、重度残疾老年人，计划生育特殊家庭老年人，重点优抚对象中的老年人，以及国家法律法规和政策规定的其他特殊困难老年人。（二）养老服务机构是指养老机构、其他经营范围和组织章程中包含养老服务内容的企业事业单位和社会组织。
按引导语核对前两项的归属
-/
def check_4c8ef561e37f_45 : Rule :=
  ⟨"本条例下列用语的含义", .member, "特殊困难老年人是指城乡特困供养老年人，低保家庭老年人，低收入家庭中的高龄、失能、失智、独居、重度残疾老年人，计划生育特殊家庭老年人，重点优抚对象中的老年人，以及国家法律法规和政策规定的其他特殊困难老年人", "养老服务机构是指养老机构、其他经营范围和组织章程中包含养老服务内容的企业事业单位和社会组织"⟩
theorem rule_4c8ef561e37f_45 (e : Evidence) (i : Position) :
    review check_4c8ef561e37f_45 e i = .listed ↔
    e.applies check_4c8ef561e37f_45 i (words check_4c8ef561e37f_45 i) = .yes ∧
    e.fact check_4c8ef561e37f_45 i (words check_4c8ef561e37f_45 i) = .yes :=
  positive_iff check_4c8ef561e37f_45 e i
example : tests check_4c8ef561e37f_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十三条（节选）　建设工程施工，应当采取下列扬尘污染防治措施：（一）施工工地周围按照规范要求设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。（二）施工工地内工程渣土等建筑垃圾、建筑土方及时清运；在场地内堆存的，采用密闭式防尘网遮盖。
按引导语核对前两项义务
-/
def check_6a78c034ec17_13 : Rule :=
  ⟨"建设工程施工，应当采取下列扬尘污染防治措施", .must, "施工工地周围按照规范要求设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", "施工工地内工程渣土等建筑垃圾、建筑土方及时清运；在场地内堆存的，采用密闭式防尘网遮盖"⟩
theorem rule_6a78c034ec17_13 (e : Evidence) (i : Position) :
    review check_6a78c034ec17_13 e i = .fulfilled ↔
    e.applies check_6a78c034ec17_13 i (words check_6a78c034ec17_13 i) = .yes ∧
    e.fact check_6a78c034ec17_13 i (words check_6a78c034ec17_13 i) = .yes :=
  positive_iff check_6a78c034ec17_13 e i
example : tests check_6a78c034ec17_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十条（节选）　易产生扬尘污染的工业企业物料堆场和填埋场、消纳场、混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站等，应当采取下列扬尘污染防治措施：（一）贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料应当密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。（二）装卸物料的，可以密闭作业的应当密闭，避免作业起尘；不能密闭作业的，采取喷淋等防尘措施。
按引导语核对前两项义务
-/
def check_6a78c034ec17_20 : Rule :=
  ⟨"易产生扬尘污染的工业企业物料堆场和填埋场、消纳场、混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站等，应当采取下列扬尘污染防治措施", .must, "贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料应当密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染", "装卸物料的，可以密闭作业的应当密闭，避免作业起尘；不能密闭作业的，采取喷淋等防尘措施"⟩
theorem rule_6a78c034ec17_20 (e : Evidence) (i : Position) :
    review check_6a78c034ec17_20 e i = .fulfilled ↔
    e.applies check_6a78c034ec17_20 i (words check_6a78c034ec17_20 i) = .yes ∧
    e.fact check_6a78c034ec17_20 i (words check_6a78c034ec17_20 i) = .yes :=
  positive_iff check_6a78c034ec17_20 e i
example : tests check_6a78c034ec17_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十一条（节选）　绿化施工和养护，应当采取下列扬尘污染防治措施：（一）绿化作业土壤不得随意倾倒路面，施工和养护作业结束后二十四小时内清运种植土、弃土；不能及时清运的，采取覆盖、洒水抑尘等防尘措施。（二）栽植行道树时，种植土不得高于树穴边沿，所挖树穴在二十四小时内不能栽植的，对树穴和种植土采取覆盖等防尘措施。
按引导语核对前两项的归属
-/
def check_6a78c034ec17_21 : Rule :=
  ⟨"绿化施工和养护，应当采取下列扬尘污染防治措施", .member, "绿化作业土壤不得随意倾倒路面，施工和养护作业结束后二十四小时内清运种植土、弃土；不能及时清运的，采取覆盖、洒水抑尘等防尘措施", "栽植行道树时，种植土不得高于树穴边沿，所挖树穴在二十四小时内不能栽植的，对树穴和种植土采取覆盖等防尘措施"⟩
theorem rule_6a78c034ec17_21 (e : Evidence) (i : Position) :
    review check_6a78c034ec17_21 e i = .listed ↔
    e.applies check_6a78c034ec17_21 i (words check_6a78c034ec17_21 i) = .yes ∧
    e.fact check_6a78c034ec17_21 i (words check_6a78c034ec17_21 i) = .yes :=
  positive_iff check_6a78c034ec17_21 e i
example : tests check_6a78c034ec17_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十三条（节选）　矿藏开采，应当采取下列扬尘污染防治措施：（一）实施分区作业，废石、废渣、泥土等集中堆放，并采取围挡、设置防风抑尘网、防尘网或者防尘布等措施；（二）施工便道按照规定进行硬化或者抑尘处理，对裸露场地采取覆盖、绿化等防尘措施；
按引导语核对前两项义务
-/
def check_6a78c034ec17_23 : Rule :=
  ⟨"矿藏开采，应当采取下列扬尘污染防治措施", .must, "实施分区作业，废石、废渣、泥土等集中堆放，并采取围挡、设置防风抑尘网、防尘网或者防尘布等措施", "施工便道按照规定进行硬化或者抑尘处理，对裸露场地采取覆盖、绿化等防尘措施"⟩
theorem rule_6a78c034ec17_23 (e : Evidence) (i : Position) :
    review check_6a78c034ec17_23 e i = .fulfilled ↔
    e.applies check_6a78c034ec17_23 i (words check_6a78c034ec17_23 i) = .yes ∧
    e.fact check_6a78c034ec17_23 i (words check_6a78c034ec17_23 i) = .yes :=
  positive_iff check_6a78c034ec17_23 e i
example : tests check_6a78c034ec17_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十七条（节选）　公民应当爱护公共环境，自觉遵守下列规范：（一）不乱扔乱倒垃圾、污水，分类投放生活垃圾；（二）不随地吐痰、便溺；
按引导语核对前两项义务
-/
def check_8833c3937c2f_17 : Rule :=
  ⟨"公民应当爱护公共环境，自觉遵守下列规范", .must, "不乱扔乱倒垃圾、污水，分类投放生活垃圾", "不随地吐痰、便溺"⟩
theorem rule_8833c3937c2f_17 (e : Evidence) (i : Position) :
    review check_8833c3937c2f_17 e i = .fulfilled ↔
    e.applies check_8833c3937c2f_17 i (words check_8833c3937c2f_17 i) = .yes ∧
    e.fact check_8833c3937c2f_17 i (words check_8833c3937c2f_17 i) = .yes :=
  positive_iff check_8833c3937c2f_17 e i
example : tests check_8833c3937c2f_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十条（节选）　市、县（市、区）人民政府有关部门和有关单位应当采取下列措施，加强文明行为促进工作：（一）教育主管部门、学校应当推进文明校园建设，培养学生养成文明行为习惯；（二）公安机关应当加强交通管理，及时制止和处理交通不文明行为；
按引导语核对前两项义务
-/
def check_8833c3937c2f_30 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门和有关单位应当采取下列措施，加强文明行为促进工作", .must, "教育主管部门、学校应当推进文明校园建设，培养学生养成文明行为习惯", "公安机关应当加强交通管理，及时制止和处理交通不文明行为"⟩
theorem rule_8833c3937c2f_30 (e : Evidence) (i : Position) :
    review check_8833c3937c2f_30 e i = .fulfilled ↔
    e.applies check_8833c3937c2f_30 i (words check_8833c3937c2f_30 i) = .yes ∧
    e.fact check_8833c3937c2f_30 i (words check_8833c3937c2f_30 i) = .yes :=
  positive_iff check_8833c3937c2f_30 e i
example : tests check_8833c3937c2f_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第二十条（节选）　禁止从事下列危及城镇排水与污水处理海绵城市设施安全的活动：（一）损毁、盗窃城镇排水与污水处理海绵城市设施；（二）穿凿、堵塞城镇排水与污水处理海绵城市设施；
按引导语核对前两项禁止事项
-/
def check_1085ac98ba93_20 : Rule :=
  ⟨"禁止从事下列危及城镇排水与污水处理海绵城市设施安全的活动", .ban, "损毁、盗窃城镇排水与污水处理海绵城市设施", "穿凿、堵塞城镇排水与污水处理海绵城市设施"⟩
theorem rule_1085ac98ba93_20 (e : Evidence) (i : Position) :
    review check_1085ac98ba93_20 e i = .prohibited ↔
    e.applies check_1085ac98ba93_20 i (words check_1085ac98ba93_20 i) = .yes ∧
    e.fact check_1085ac98ba93_20 i (words check_1085ac98ba93_20 i) = .yes :=
  positive_iff check_1085ac98ba93_20 e i
example : tests check_1085ac98ba93_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十一条（节选）　批发市场、物流仓库、货运站场等场所应当遵守下列消防安全管理规定：（一）储存货物的仓储区域应当与办公、餐饮等其他经营管理区域实施有效的防火分隔；（二）仓储、办公、餐饮等经营管理区域不得用于生活居住；
按引导语核对前两项的归属
-/
def check_7479e7864e22_11 : Rule :=
  ⟨"批发市场、物流仓库、货运站场等场所应当遵守下列消防安全管理规定", .member, "储存货物的仓储区域应当与办公、餐饮等其他经营管理区域实施有效的防火分隔", "仓储、办公、餐饮等经营管理区域不得用于生活居住"⟩
theorem rule_7479e7864e22_11 (e : Evidence) (i : Position) :
    review check_7479e7864e22_11 e i = .listed ↔
    e.applies check_7479e7864e22_11 i (words check_7479e7864e22_11 i) = .yes ∧
    e.fact check_7479e7864e22_11 i (words check_7479e7864e22_11 i) = .yes :=
  positive_iff check_7479e7864e22_11 e i
example : tests check_7479e7864e22_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十七条（节选）　医疗卫生机构应当为老年人就诊提供下列服务：（一）设置老年人预约就诊、转诊、挂号、缴费、取药等绿色通道或者优先窗口，并在醒目位置设置优待标志；（二）提供导医、分诊、辅助使用智能化设备以及为行动不便的老年人提供轮椅等服务；
按引导语核对前两项义务
-/
def check_cf29c02bb1a5_17 : Rule :=
  ⟨"医疗卫生机构应当为老年人就诊提供下列服务", .must, "设置老年人预约就诊、转诊、挂号、缴费、取药等绿色通道或者优先窗口，并在醒目位置设置优待标志", "提供导医、分诊、辅助使用智能化设备以及为行动不便的老年人提供轮椅等服务"⟩
theorem rule_cf29c02bb1a5_17 (e : Evidence) (i : Position) :
    review check_cf29c02bb1a5_17 e i = .fulfilled ↔
    e.applies check_cf29c02bb1a5_17 i (words check_cf29c02bb1a5_17 i) = .yes ∧
    e.fact check_cf29c02bb1a5_17 i (words check_cf29c02bb1a5_17 i) = .yes :=
  positive_iff check_cf29c02bb1a5_17 e i
example : tests check_cf29c02bb1a5_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
