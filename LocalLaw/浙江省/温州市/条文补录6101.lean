import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十一条（节选）　家政服务机构不得有以下行为：（一）指派或者介绍未持有有效身份证明的家政服务人员从事家政服务；（二）为未持有有效身份证明的家政服务消费者指派或者介绍家政服务人员；
列举前两项禁止核对
-/
def check_a77f55251856_11 : Rule :=
  ⟨"家政服务机构不得有以下行为", .ban, "指派或者介绍未持有有效身份证明的家政服务人员从事家政服务", "为未持有有效身份证明的家政服务消费者指派或者介绍家政服务人员"⟩
theorem rule_a77f55251856_11 (e : Evidence) (i : Position) :
    review check_a77f55251856_11 e i = .prohibited ↔
    e.applies check_a77f55251856_11 i (words check_a77f55251856_11 i) = .yes ∧
    e.fact check_a77f55251856_11 i (words check_a77f55251856_11 i) = .yes :=
  positive_iff check_a77f55251856_11 e i
example : tests check_a77f55251856_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十三条（节选）　家政服务人员不得有以下行为：（一）谩骂、侮辱、诽谤、虐待、殴打家政服务消费者；（二）盗窃、侵占、骗取、故意毁损或者擅自处置家政服务消费者的财物；
列举前两项禁止核对
-/
def check_a77f55251856_13 : Rule :=
  ⟨"家政服务人员不得有以下行为", .ban, "谩骂、侮辱、诽谤、虐待、殴打家政服务消费者", "盗窃、侵占、骗取、故意毁损或者擅自处置家政服务消费者的财物"⟩
theorem rule_a77f55251856_13 (e : Evidence) (i : Position) :
    review check_a77f55251856_13 e i = .prohibited ↔
    e.applies check_a77f55251856_13 i (words check_a77f55251856_13 i) = .yes ∧
    e.fact check_a77f55251856_13 i (words check_a77f55251856_13 i) = .yes :=
  positive_iff check_a77f55251856_13 e i
example : tests check_a77f55251856_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十四条（节选）　家政服务消费者应当尊重家政服务人员的人格尊严，按照约定支付相关费用，为家政服务人员提供必要的劳动保护条件，保障家政服务人员休息的权利，不得有以下行为：（一）谩骂、侮辱、诽谤、虐待、殴打家政服务人员；（二）强迫家政服务人员提供约定以外的家政服务；
列举前两项禁止核对
-/
def check_a77f55251856_14 : Rule :=
  ⟨"家政服务消费者应当尊重家政服务人员的人格尊严，按照约定支付相关费用，为家政服务人员提供必要的劳动保护条件，保障家政服务人员休息的权利，不得有以下行为", .ban, "谩骂、侮辱、诽谤、虐待、殴打家政服务人员", "强迫家政服务人员提供约定以外的家政服务"⟩
theorem rule_a77f55251856_14 (e : Evidence) (i : Position) :
    review check_a77f55251856_14 e i = .prohibited ↔
    e.applies check_a77f55251856_14 i (words check_a77f55251856_14 i) = .yes ∧
    e.fact check_a77f55251856_14 i (words check_a77f55251856_14 i) = .yes :=
  positive_iff check_a77f55251856_14 e i
example : tests check_a77f55251856_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第二条（节选）　本条例所称市政设施，包括：（一）城镇道路，是指城镇供公众通行的，具备一定技术条件的道路、桥梁及其附属设施；（二）城镇排水设施，是指接纳、输送、处理城镇污水、废水、雨水的排水沟（管）、雨水口、泵站、检查井、排放口、雨水调蓄池、污水处理厂、污泥处理厂等设施及其附属设备；
列举前两项归类核对
-/
def check_dc034aa30139_2 : Rule :=
  ⟨"本条例所称市政设施，包括", .member, "城镇道路，是指城镇供公众通行的，具备一定技术条件的道路、桥梁及其附属设施", "城镇排水设施，是指接纳、输送、处理城镇污水、废水、雨水的排水沟（管）、雨水口、泵站、检查井、排放口、雨水调蓄池、污水处理厂、污泥处理厂等设施及其附属设备"⟩
theorem rule_dc034aa30139_2 (e : Evidence) (i : Position) :
    review check_dc034aa30139_2 e i = .listed ↔
    e.applies check_dc034aa30139_2 i (words check_dc034aa30139_2 i) = .yes ∧
    e.fact check_dc034aa30139_2 i (words check_dc034aa30139_2 i) = .yes :=
  positive_iff check_dc034aa30139_2 e i
example : tests check_dc034aa30139_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十二条（节选）　第一款所称附属物包括下列对象：（一）泰顺廊桥的碑刻、匾额、石木构件等附属构件；（二）与泰顺廊桥相关联的桥屋、古民居、宫观寺庙、路亭驿站等古建筑；
列举前两项归类核对
-/
def check_b8aa228f2dde_12 : Rule :=
  ⟨"第一款所称附属物包括下列对象", .member, "泰顺廊桥的碑刻、匾额、石木构件等附属构件", "与泰顺廊桥相关联的桥屋、古民居、宫观寺庙、路亭驿站等古建筑"⟩
theorem rule_b8aa228f2dde_12 (e : Evidence) (i : Position) :
    review check_b8aa228f2dde_12 e i = .listed ↔
    e.applies check_b8aa228f2dde_12 i (words check_b8aa228f2dde_12 i) = .yes ∧
    e.fact check_b8aa228f2dde_12 i (words check_b8aa228f2dde_12 i) = .yes :=
  positive_iff check_b8aa228f2dde_12 e i
example : tests check_b8aa228f2dde_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
