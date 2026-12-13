import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第三十三条（节选）　违反本条例第九条、第十五条规定，由县（市）区人民政府综合执法部门责令限期改正，逾期不改正的，按照下列规定处罚：（一）未办理许可登记手续饲养犬只或者违反规定饲养烈性犬和其他禁养犬的，处五百元罚款，并可没收犬只；（二）超过限养数量的，每超养一只处一千元罚款，并没收超养犬只。
按共同前提逐项核对前两项归属
-/
def check_16373920787c_33 : Rule :=
  ⟨"违反本条例第九条、第十五条规定，由县（市）区人民政府综合执法部门责令限期改正，逾期不改正的，按照下列规定处罚", .member, "未办理许可登记手续饲养犬只或者违反规定饲养烈性犬和其他禁养犬的，处五百元罚款，并可没收犬只", "超过限养数量的，每超养一只处一千元罚款，并没收超养犬只"⟩
theorem rule_16373920787c_33 (e : Evidence) (i : Position) :
    review check_16373920787c_33 e i = .listed ↔
    e.applies check_16373920787c_33 i (words check_16373920787c_33 i) = .yes ∧
    e.fact check_16373920787c_33 i (words check_16373920787c_33 i) = .yes :=
  positive_iff check_16373920787c_33 e i
example : tests check_16373920787c_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十六条（节选）　有下列情形之一的，责令限期改正，给予警告；逾期拒不改正的，给予罚款：（一）临街建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等不符合市容管理规定的，处二十元至二百元的罚款；（二）在市容环境卫生行政主管部门划定的区域以外摆摊设点的，处一百元至五百元的罚款；
按共同前提逐项核对前两项归属
-/
def check_0375b653bad7_36 : Rule :=
  ⟨"有下列情形之一的，责令限期改正，给予警告；逾期拒不改正的，给予罚款", .member, "临街建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等不符合市容管理规定的，处二十元至二百元的罚款", "在市容环境卫生行政主管部门划定的区域以外摆摊设点的，处一百元至五百元的罚款"⟩
theorem rule_0375b653bad7_36 (e : Evidence) (i : Position) :
    review check_0375b653bad7_36 e i = .listed ↔
    e.applies check_0375b653bad7_36 i (words check_0375b653bad7_36 i) = .yes ∧
    e.fact check_0375b653bad7_36 i (words check_0375b653bad7_36 i) = .yes :=
  positive_iff check_0375b653bad7_36 e i
example : tests check_0375b653bad7_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三条（节选）　本条例所称的市政设施包括：（一）城市道路：机动车道、非机动车道、人行道、地下通道、城市隧道及其附属设施；（二）城市桥涵：桥梁（含跨河桥、人行天桥、立交桥、高架桥）、涵洞及其附属设施；
按共同前提逐项核对前两项归属
-/
def check_bf4c1a855f11_3 : Rule :=
  ⟨"本条例所称的市政设施包括", .member, "城市道路：机动车道、非机动车道、人行道、地下通道、城市隧道及其附属设施", "城市桥涵：桥梁（含跨河桥、人行天桥、立交桥、高架桥）、涵洞及其附属设施"⟩
theorem rule_bf4c1a855f11_3 (e : Evidence) (i : Position) :
    review check_bf4c1a855f11_3 e i = .listed ↔
    e.applies check_bf4c1a855f11_3 i (words check_bf4c1a855f11_3 i) = .yes ∧
    e.fact check_bf4c1a855f11_3 i (words check_bf4c1a855f11_3 i) = .yes :=
  positive_iff check_bf4c1a855f11_3 e i
example : tests check_bf4c1a855f11_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十四条（节选）　城市道路、桥涵范围内不得从事下列活动：（一）擅自占用或者挖掘道路、桥涵；（二）擅自行驶超重、超高、超长和装载易燃易爆物品的车辆；
按共同前提逐项核对前两项归属
-/
def check_bf4c1a855f11_14 : Rule :=
  ⟨"城市道路、桥涵范围内不得从事下列活动", .member, "擅自占用或者挖掘道路、桥涵", "擅自行驶超重、超高、超长和装载易燃易爆物品的车辆"⟩
theorem rule_bf4c1a855f11_14 (e : Evidence) (i : Position) :
    review check_bf4c1a855f11_14 e i = .listed ↔
    e.applies check_bf4c1a855f11_14 i (words check_bf4c1a855f11_14 i) = .yes ∧
    e.fact check_bf4c1a855f11_14 i (words check_bf4c1a855f11_14 i) = .yes :=
  positive_iff check_bf4c1a855f11_14 e i
example : tests check_bf4c1a855f11_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
