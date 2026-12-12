import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三条（节选）　本条例所称的不可移动文物包括：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑；
列举前两项归类核对
-/
def check_43395950b01d_3 : Rule :=
  ⟨"本条例所称的不可移动文物包括", .member, "具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑"⟩
theorem rule_43395950b01d_3 (e : Evidence) (i : Position) :
    review check_43395950b01d_3 e i = .listed ↔
    e.applies check_43395950b01d_3 i (words check_43395950b01d_3 i) = .yes ∧
    e.fact check_43395950b01d_3 i (words check_43395950b01d_3 i) = .yes :=
  positive_iff check_43395950b01d_3 e i
example : tests check_43395950b01d_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第八条（节选）　本市历史文化名城保护对象包括：（一）以辽阳明清古城片区、站前满铁附属地片区为代表的历史城区，与历史城区相互依存的山川形胜；（二）历史文化名镇，历史文化名村；
列举前两项归类核对
-/
def check_645ab9e87136_8 : Rule :=
  ⟨"本市历史文化名城保护对象包括", .member, "以辽阳明清古城片区、站前满铁附属地片区为代表的历史城区，与历史城区相互依存的山川形胜", "历史文化名镇，历史文化名村"⟩
theorem rule_645ab9e87136_8 (e : Evidence) (i : Position) :
    review check_645ab9e87136_8 e i = .listed ↔
    e.applies check_645ab9e87136_8 i (words check_645ab9e87136_8 i) = .yes ∧
    e.fact check_645ab9e87136_8 i (words check_645ab9e87136_8 i) = .yes :=
  positive_iff check_645ab9e87136_8 e i
example : tests check_645ab9e87136_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十一条（节选）　禁止对历史建筑进行以下行为：（一）在历史建筑上刻划、涂污；（二）未经批准，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；
列举前两项禁止核对
-/
def check_645ab9e87136_21 : Rule :=
  ⟨"禁止对历史建筑进行以下行为", .ban, "在历史建筑上刻划、涂污", "未经批准，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质"⟩
theorem rule_645ab9e87136_21 (e : Evidence) (i : Position) :
    review check_645ab9e87136_21 e i = .prohibited ↔
    e.applies check_645ab9e87136_21 i (words check_645ab9e87136_21 i) = .yes ∧
    e.fact check_645ab9e87136_21 i (words check_645ab9e87136_21 i) = .yes :=
  positive_iff check_645ab9e87136_21 e i
example : tests check_645ab9e87136_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十一条（节选）　公民应当自觉遵守社区公共场所文明行为规范：（一）不得堵塞消防通道；（二）不得违法乱搭乱建；
列举前两项分别核对
-/
def check_94b247d91894_11 : Rule :=
  ⟨"公民应当自觉遵守社区公共场所文明行为规范", .must, "不得堵塞消防通道", "不得违法乱搭乱建"⟩
theorem rule_94b247d91894_11 (e : Evidence) (i : Position) :
    review check_94b247d91894_11 e i = .fulfilled ↔
    e.applies check_94b247d91894_11 i (words check_94b247d91894_11 i) = .yes ∧
    e.fact check_94b247d91894_11 i (words check_94b247d91894_11 i) = .yes :=
  positive_iff check_94b247d91894_11 e i
example : tests check_94b247d91894_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第二十三条（节选）　生活垃圾分类投放管理责任人在其管理责任范围内应当履行以下职责：（一）建立生活垃圾分类日常管理制度，并与分类标准、分类投放指南等同时进行公示；（二）按照相关标准合理设置生活垃圾分类收集容器，并对收集容器及时进行维护，保持收集容器的正常使用和清洁卫生；
列举前两项分别核对
-/
def check_83e6d764a761_23 : Rule :=
  ⟨"生活垃圾分类投放管理责任人在其管理责任范围内应当履行以下职责", .must, "建立生活垃圾分类日常管理制度，并与分类标准、分类投放指南等同时进行公示", "按照相关标准合理设置生活垃圾分类收集容器，并对收集容器及时进行维护，保持收集容器的正常使用和清洁卫生"⟩
theorem rule_83e6d764a761_23 (e : Evidence) (i : Position) :
    review check_83e6d764a761_23 e i = .fulfilled ↔
    e.applies check_83e6d764a761_23 i (words check_83e6d764a761_23 i) = .yes ∧
    e.fact check_83e6d764a761_23 i (words check_83e6d764a761_23 i) = .yes :=
  positive_iff check_83e6d764a761_23 e i
example : tests check_83e6d764a761_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
