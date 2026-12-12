import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十二条（节选）　传统建筑、古路古桥、古井古塘、古树名木等应当保持原有的传统格局和历史风貌，不得改变与其相互依存的自然景观和环境。
同案履行及禁止核对
-/
def check_de5ed7ab6582_12 : Rule :=
  ⟨"传统建筑、古路古桥、古井古塘、古树名木等应当", "保持原有的传统格局和历史风貌", "不得", "改变与其相互依存的自然景观和环境", .mustNot⟩
theorem rule_de5ed7ab6582_12 (e : Evidence) :
    review check_de5ed7ab6582_12 e = .met ↔ complete check_de5ed7ab6582_12 e :=
  met_iff check_de5ed7ab6582_12 e
example : tests check_de5ed7ab6582_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十一条（节选）　站点名称应当保持稳定，不得频繁更名。
同案履行及禁止核对
-/
def check_010104d99d63_11 : Rule :=
  ⟨"站点名称应当", "保持稳定", "不得", "频繁更名", .mustNot⟩
theorem rule_010104d99d63_11 (e : Evidence) :
    review check_010104d99d63_11 e = .met ↔ complete check_010104d99d63_11 e :=
  met_iff check_010104d99d63_11 e
example : tests check_010104d99d63_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十八条（节选）　城市新区开发、旧城改造，新建工业区、集贸市场等大型公共建筑，应当按照规定和标准配套建设各类环境卫生设施，并与主体工程同时设计、同时施工、同时验收、同时交付使用。
同案两步履行核对
-/
def check_f98936faa82b_28 : Rule :=
  ⟨"城市新区开发、旧城改造，新建工业区、集贸市场等大型公共建筑，应当", "按照规定和标准配套建设各类环境卫生设施", "并", "与主体工程同时设计、同时施工、同时验收、同时交付使用", .must⟩
theorem rule_f98936faa82b_28 (e : Evidence) :
    review check_f98936faa82b_28 e = .met ↔ complete check_f98936faa82b_28 e :=
  met_iff check_f98936faa82b_28 e
example : tests check_f98936faa82b_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三十五条（节选）　在城市道路上运输垃圾或者渣土、灰浆、粪便等散装、流体物料的车辆，应当采取密闭、包扎、覆盖等措施防止垃圾或者物料散落、飞扬、泄漏，并按照规定的路线、时段行驶。
同案两步履行核对
-/
def check_f98936faa82b_35 : Rule :=
  ⟨"在城市道路上运输垃圾或者渣土、灰浆、粪便等散装、流体物料的车辆，应当", "采取密闭、包扎、覆盖等措施防止垃圾或者物料散落、飞扬、泄漏", "并", "按照规定的路线、时段行驶", .must⟩
theorem rule_f98936faa82b_35 (e : Evidence) :
    review check_f98936faa82b_35 e = .met ↔ complete check_f98936faa82b_35 e :=
  met_iff check_f98936faa82b_35 e
example : tests check_f98936faa82b_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第七条（节选）　市、县（市、区）河长应当协调和督促解决责任水域保护方案实施中的重大问题，检查督促下级河长履行河长制工作职责。
并列行动分别核对
-/
def check_64c74ade5b74_7 : Rule :=
  ⟨"市、县（市、区）河长应当", "协调和督促解决责任水域保护方案实施中的重大问题", "", "检查督促下级河长履行河长制工作职责", .must⟩
theorem rule_64c74ade5b74_7 (e : Evidence) :
    review check_64c74ade5b74_7 e = .met ↔ complete check_64c74ade5b74_7 e :=
  met_iff check_64c74ade5b74_7 e
example : tests check_64c74ade5b74_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
