import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十三条（节选）　禁止下列影响城市轨道交通运营秩序的行为：（一）拦截列车、阻断城市轨道交通运输；（二）擅自进入轨道、隧道或者其他有警示标志的区域；
按共同前提逐项核对前两项归属
-/
def check_9fe057337e06_33 : Rule :=
  ⟨"禁止下列影响城市轨道交通运营秩序的行为", .member, "拦截列车、阻断城市轨道交通运输", "擅自进入轨道、隧道或者其他有警示标志的区域"⟩
theorem rule_9fe057337e06_33 (e : Evidence) (i : Position) :
    review check_9fe057337e06_33 e i = .listed ↔
    e.applies check_9fe057337e06_33 i (words check_9fe057337e06_33 i) = .yes ∧
    e.fact check_9fe057337e06_33 i (words check_9fe057337e06_33 i) = .yes :=
  positive_iff check_9fe057337e06_33 e i
example : tests check_9fe057337e06_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十六条（节选）　下列生产、使用含挥发性有机物的原辅材料和产品的，应当按照国家规定，在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放：（一）石油炼制及有机化学品、合成树脂、合成纤维、合成橡胶等行业；（二）制药、农药、涂料、油墨、胶粘剂、橡胶和塑料加工等行业；
按共同前提逐项核对前两项归属
-/
def check_2de1d706e95b_26 : Rule :=
  ⟨"下列生产、使用含挥发性有机物的原辅材料和产品的，应当按照国家规定，在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放", .member, "石油炼制及有机化学品、合成树脂、合成纤维、合成橡胶等行业", "制药、农药、涂料、油墨、胶粘剂、橡胶和塑料加工等行业"⟩
theorem rule_2de1d706e95b_26 (e : Evidence) (i : Position) :
    review check_2de1d706e95b_26 e i = .listed ↔
    e.applies check_2de1d706e95b_26 i (words check_2de1d706e95b_26 i) = .yes ∧
    e.fact check_2de1d706e95b_26 i (words check_2de1d706e95b_26 i) = .yes :=
  positive_iff check_2de1d706e95b_26 e i
example : tests check_2de1d706e95b_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第六条（节选）　公安机关履行下列学校安全工作职责：（一）维护学校及其周边的治安和交通安全秩序；（二）建立定期联系学校制度，指导学校做好治安防范工作，及时消除治安隐患；
按共同前提逐项核对前两项归属
-/
def check_fe97ab6ebb28_6 : Rule :=
  ⟨"公安机关履行下列学校安全工作职责", .member, "维护学校及其周边的治安和交通安全秩序", "建立定期联系学校制度，指导学校做好治安防范工作，及时消除治安隐患"⟩
theorem rule_fe97ab6ebb28_6 (e : Evidence) (i : Position) :
    review check_fe97ab6ebb28_6 e i = .listed ↔
    e.applies check_fe97ab6ebb28_6 i (words check_fe97ab6ebb28_6 i) = .yes ∧
    e.fact check_fe97ab6ebb28_6 i (words check_fe97ab6ebb28_6 i) = .yes :=
  positive_iff check_fe97ab6ebb28_6 e i
example : tests check_fe97ab6ebb28_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十三条（节选）　发生安全事故，学校应当采取以下措施：（一）立即启动相应的应急预案，采取措施救治伤员，减少人员伤亡和财产损失，保护事故现场，保全相关证据，防止事故扩大；（二）根据事故类型，及时将安全事故信息向教育、公安等相关部门报告，不得隐瞒不报、谎报或者拖延报告；
按共同前提逐项核对前两项归属
-/
def check_fe97ab6ebb28_13 : Rule :=
  ⟨"发生安全事故，学校应当采取以下措施", .member, "立即启动相应的应急预案，采取措施救治伤员，减少人员伤亡和财产损失，保护事故现场，保全相关证据，防止事故扩大", "根据事故类型，及时将安全事故信息向教育、公安等相关部门报告，不得隐瞒不报、谎报或者拖延报告"⟩
theorem rule_fe97ab6ebb28_13 (e : Evidence) (i : Position) :
    review check_fe97ab6ebb28_13 e i = .listed ↔
    e.applies check_fe97ab6ebb28_13 i (words check_fe97ab6ebb28_13 i) = .yes ∧
    e.fact check_fe97ab6ebb28_13 i (words check_fe97ab6ebb28_13 i) = .yes :=
  positive_iff check_fe97ab6ebb28_13 e i
example : tests check_fe97ab6ebb28_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第十五条（节选）　乘客及租用者应当遵守下列规定:（一）遵守治安管理规定，服从治安管理;（二）不得携带易燃、易爆、管制器具等危险、违禁物品乘车;
按共同前提逐项核对前两项归属
-/
def check_2ef9a32d987f_15 : Rule :=
  ⟨"乘客及租用者应当遵守下列规定", .member, "遵守治安管理规定，服从治安管理", "不得携带易燃、易爆、管制器具等危险、违禁物品乘车"⟩
theorem rule_2ef9a32d987f_15 (e : Evidence) (i : Position) :
    review check_2ef9a32d987f_15 e i = .listed ↔
    e.applies check_2ef9a32d987f_15 i (words check_2ef9a32d987f_15 i) = .yes ∧
    e.fact check_2ef9a32d987f_15 i (words check_2ef9a32d987f_15 i) = .yes :=
  positive_iff check_2ef9a32d987f_15 e i
example : tests check_2ef9a32d987f_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
