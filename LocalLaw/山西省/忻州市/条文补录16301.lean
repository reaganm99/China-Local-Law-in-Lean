import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十二条（节选）　使用电动车从事配送、物流、外卖等经营活动的企业应当落实安全管理主体责任，对本单位所属的电动车和驾驶人进行管理，并遵守下列规定：（一）建立健全内部交通安全制度，明确安全责任人；（二）对车辆及驾驶人进行登记，组织驾驶人开展道路交通安全等法律、法规培训、考核；
按引导语核对前两项义务
-/
def check_b9a31a5a3abc_32 : Rule :=
  ⟨"使用电动车从事配送、物流、外卖等经营活动的企业应当落实安全管理主体责任，对本单位所属的电动车和驾驶人进行管理，并遵守下列规定", .must, "建立健全内部交通安全制度，明确安全责任人", "对车辆及驾驶人进行登记，组织驾驶人开展道路交通安全等法律、法规培训、考核"⟩
theorem rule_b9a31a5a3abc_32 (e : Evidence) (i : Position) :
    review check_b9a31a5a3abc_32 e i = .fulfilled ↔
    e.applies check_b9a31a5a3abc_32 i (words check_b9a31a5a3abc_32 i) = .yes ∧
    e.fact check_b9a31a5a3abc_32 i (words check_b9a31a5a3abc_32 i) = .yes :=
  positive_iff check_b9a31a5a3abc_32 e i
example : tests check_b9a31a5a3abc_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十三条（节选）　互联网租赁电动车企业应当依法规范经营，维护道路交通安全和市容环境秩序，并遵守下列规定：（一）按照县级以上人民政府根据道路交通和停车设施条件确定的辖区总量调控要求投放车辆；（二）对投入使用的车辆统一编号，进行电子注册；
按引导语核对前两项义务
-/
def check_b9a31a5a3abc_33 : Rule :=
  ⟨"互联网租赁电动车企业应当依法规范经营，维护道路交通安全和市容环境秩序，并遵守下列规定", .must, "按照县级以上人民政府根据道路交通和停车设施条件确定的辖区总量调控要求投放车辆", "对投入使用的车辆统一编号，进行电子注册"⟩
theorem rule_b9a31a5a3abc_33 (e : Evidence) (i : Position) :
    review check_b9a31a5a3abc_33 e i = .fulfilled ↔
    e.applies check_b9a31a5a3abc_33 i (words check_b9a31a5a3abc_33 i) = .yes ∧
    e.fact check_b9a31a5a3abc_33 i (words check_b9a31a5a3abc_33 i) = .yes :=
  positive_iff check_b9a31a5a3abc_33 e i
example : tests check_b9a31a5a3abc_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
