import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第十六条（节选）　出租汽车驾驶员除下列情形外，不得以任何理由拒绝载客或者中途终止客运服务：（一）乘客在禁止停车的路段招手拦车；（二）乘客携带违禁和易燃、易爆等危险品以及污损车辆的物品乘车；
按共同前提逐项核对前两项归属
-/
def check_c78ade3f8e20_16 : Rule :=
  ⟨"出租汽车驾驶员除下列情形外，不得以任何理由拒绝载客或者中途终止客运服务", .member, "乘客在禁止停车的路段招手拦车", "乘客携带违禁和易燃、易爆等危险品以及污损车辆的物品乘车"⟩
theorem rule_c78ade3f8e20_16 (e : Evidence) (i : Position) :
    review check_c78ade3f8e20_16 e i = .listed ↔
    e.applies check_c78ade3f8e20_16 i (words check_c78ade3f8e20_16 i) = .yes ∧
    e.fact check_c78ade3f8e20_16 i (words check_c78ade3f8e20_16 i) = .yes :=
  positive_iff check_c78ade3f8e20_16 e i
example : tests check_c78ade3f8e20_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四条（节选）　开展城市更新活动，遵循以下基本要求：（一）坚持先治理、后更新，与“疏解整治促提升”工作相衔接，与各类城市开发建设方式、城乡结合部建设改造相协调；（二）完善区域功能，优先补齐市政基础设施、公共服务设施、公共安全设施短板；
按共同前提逐项核对前两项归属
-/
def check_491eeed24ef3_4 : Rule :=
  ⟨"开展城市更新活动，遵循以下基本要求", .member, "坚持先治理、后更新，与“疏解整治促提升”工作相衔接，与各类城市开发建设方式、城乡结合部建设改造相协调", "完善区域功能，优先补齐市政基础设施、公共服务设施、公共安全设施短板"⟩
theorem rule_491eeed24ef3_4 (e : Evidence) (i : Position) :
    review check_491eeed24ef3_4 e i = .listed ↔
    e.applies check_491eeed24ef3_4 i (words check_491eeed24ef3_4 i) = .yes ∧
    e.fact check_491eeed24ef3_4 i (words check_491eeed24ef3_4 i) = .yes :=
  positive_iff check_491eeed24ef3_4 e i
example : tests check_491eeed24ef3_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第十三条（节选）　小规模食品生产经营者不得有下列生产经营行为：（一）用非食品原料生产制作食品，或者在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者用回收食品作为原料生产加工食品；（二）经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类或者生产经营其制品；
按共同前提逐项核对前两项归属
-/
def check_02061cc0a627_13 : Rule :=
  ⟨"小规模食品生产经营者不得有下列生产经营行为", .member, "用非食品原料生产制作食品，或者在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者用回收食品作为原料生产加工食品", "经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类或者生产经营其制品"⟩
theorem rule_02061cc0a627_13 (e : Evidence) (i : Position) :
    review check_02061cc0a627_13 e i = .listed ↔
    e.applies check_02061cc0a627_13 i (words check_02061cc0a627_13 i) = .yes ∧
    e.fact check_02061cc0a627_13 i (words check_02061cc0a627_13 i) = .yes :=
  positive_iff check_02061cc0a627_13 e i
example : tests check_02061cc0a627_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十条（节选）　设置固定式牌匾标识，应当符合固定式牌匾标识设置规范，与其载体风貌、周边景观相协调，并遵守下列规定：（一）不得影响交通安全设施、市政公共设施、交通管理设施、消防安全标志、无障碍设施的使用；（二）不得妨碍车辆等交通工具以及行人通行；
按共同前提逐项核对前两项归属
-/
def check_a7be32fafc73_30 : Rule :=
  ⟨"设置固定式牌匾标识，应当符合固定式牌匾标识设置规范，与其载体风貌、周边景观相协调，并遵守下列规定", .member, "不得影响交通安全设施、市政公共设施、交通管理设施、消防安全标志、无障碍设施的使用", "不得妨碍车辆等交通工具以及行人通行"⟩
theorem rule_a7be32fafc73_30 (e : Evidence) (i : Position) :
    review check_a7be32fafc73_30 e i = .listed ↔
    e.applies check_a7be32fafc73_30 i (words check_a7be32fafc73_30 i) = .yes ∧
    e.fact check_a7be32fafc73_30 i (words check_a7be32fafc73_30 i) = .yes :=
  positive_iff check_a7be32fafc73_30 e i
example : tests check_a7be32fafc73_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十八条（节选）　发生下列重大灾害事故的，国家综合性消防救援队、专职消防队在市、区人民政府的统一领导下，按照国家规定开展以抢救遇险人员生命为主的应急救援工作：（一）危险化学品泄漏事故；（二）道路交通事故；
按共同前提逐项核对前两项归属
-/
def check_e9ae54ac125c_78 : Rule :=
  ⟨"发生下列重大灾害事故的，国家综合性消防救援队、专职消防队在市、区人民政府的统一领导下，按照国家规定开展以抢救遇险人员生命为主的应急救援工作", .member, "危险化学品泄漏事故", "道路交通事故"⟩
theorem rule_e9ae54ac125c_78 (e : Evidence) (i : Position) :
    review check_e9ae54ac125c_78 e i = .listed ↔
    e.applies check_e9ae54ac125c_78 i (words check_e9ae54ac125c_78 i) = .yes ∧
    e.fact check_e9ae54ac125c_78 i (words check_e9ae54ac125c_78 i) = .yes :=
  positive_iff check_e9ae54ac125c_78 e i
example : tests check_e9ae54ac125c_78 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
