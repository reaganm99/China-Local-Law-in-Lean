import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五条（节选）　制定和实施城乡规划，应当围绕都会城市、精致兰州这条主线，并遵循下列原则：（一）城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则;（二）人与自然和谐共生的原则，合理划定生态保护红线、永久基本农田、城镇开发边界三条控制线；
按引导语核对前两项义务
-/
def check_63e4f5ba690c_5 : Rule :=
  ⟨"制定和实施城乡规划，应当围绕都会城市、精致兰州这条主线，并遵循下列原则", .must, "城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则", "人与自然和谐共生的原则，合理划定生态保护红线、永久基本农田、城镇开发边界三条控制线"⟩
theorem rule_63e4f5ba690c_5 (e : Evidence) (i : Position) :
    review check_63e4f5ba690c_5 e i = .fulfilled ↔
    e.applies check_63e4f5ba690c_5 i (words check_63e4f5ba690c_5 i) = .yes ∧
    e.fact check_63e4f5ba690c_5 i (words check_63e4f5ba690c_5 i) = .yes :=
  positive_iff check_63e4f5ba690c_5 e i
example : tests check_63e4f5ba690c_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十六条（节选）　物业服务人应当按照物业服务合同的约定和物业的使用性质提供相应的服务，并遵守下列规定：（一）符合国家、省和本市规定的技术标准、规范；（二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_1688784fbd3c_46 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定和物业的使用性质提供相应的服务，并遵守下列规定", .member, "符合国家、省和本市规定的技术标准、规范", "及时向业主、物业使用人告知安全合理使用物业的注意事项"⟩
theorem rule_1688784fbd3c_46 (e : Evidence) (i : Position) :
    review check_1688784fbd3c_46 e i = .listed ↔
    e.applies check_1688784fbd3c_46 i (words check_1688784fbd3c_46 i) = .yes ∧
    e.fact check_1688784fbd3c_46 i (words check_1688784fbd3c_46 i) = .yes :=
  positive_iff check_1688784fbd3c_46 e i
example : tests check_1688784fbd3c_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十七条（节选）　禁止下列影响轨道交通运营秩序、公共场所容貌和环境卫生的行为：（一）在轨道交通车站、通道、出入口和出入口周围五米范围内停放车辆、堆放杂物、摆摊设点等；（二）在车站、列车内推销、售卖产品或者服务、发放广告、进行扫码推广活动；
按引导语核对前两项禁止事项
-/
def check_2472ad7ec116_37 : Rule :=
  ⟨"禁止下列影响轨道交通运营秩序、公共场所容貌和环境卫生的行为", .ban, "在轨道交通车站、通道、出入口和出入口周围五米范围内停放车辆、堆放杂物、摆摊设点等", "在车站、列车内推销、售卖产品或者服务、发放广告、进行扫码推广活动"⟩
theorem rule_2472ad7ec116_37 (e : Evidence) (i : Position) :
    review check_2472ad7ec116_37 e i = .prohibited ↔
    e.applies check_2472ad7ec116_37 i (words check_2472ad7ec116_37 i) = .yes ∧
    e.fact check_2472ad7ec116_37 i (words check_2472ad7ec116_37 i) = .yes :=
  positive_iff check_2472ad7ec116_37 e i
example : tests check_2472ad7ec116_37 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十九条（节选）　从事物流、配送、快递、外卖等经营活动的经营者应当落实安全管理主体责任，加强对从业人员道路交通安全教育，对本单位所属的车辆、驾驶人以及用于本单位业务经营的车辆进行管理，并遵守下列规定：（一）建立健全内部安全管理制度，明确安全责任人；（二）对车辆及驾驶人进行登记，组织驾驶人开展交通安全、消防安全等法律、法规培训、考核；
按引导语核对前两项义务
-/
def check_8e6dd975685d_19 : Rule :=
  ⟨"从事物流、配送、快递、外卖等经营活动的经营者应当落实安全管理主体责任，加强对从业人员道路交通安全教育，对本单位所属的车辆、驾驶人以及用于本单位业务经营的车辆进行管理，并遵守下列规定", .must, "建立健全内部安全管理制度，明确安全责任人", "对车辆及驾驶人进行登记，组织驾驶人开展交通安全、消防安全等法律、法规培训、考核"⟩
theorem rule_8e6dd975685d_19 (e : Evidence) (i : Position) :
    review check_8e6dd975685d_19 e i = .fulfilled ↔
    e.applies check_8e6dd975685d_19 i (words check_8e6dd975685d_19 i) = .yes ∧
    e.fact check_8e6dd975685d_19 i (words check_8e6dd975685d_19 i) = .yes :=
  positive_iff check_8e6dd975685d_19 e i
example : tests check_8e6dd975685d_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
