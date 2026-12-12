import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十条（节选）　公职人员应当严格遵守政商交往行为准则，
办理程度核对
-/
def check_2def7840c361_50 : Rule := ⟨"公职人员", .quality, "严格", "遵守政商交往行为准则"⟩
theorem rule_2def7840c361_50 (e : Evidence) :
    review check_2def7840c361_50 e = .met ↔ fulfilled check_2def7840c361_50 e :=
  met_iff check_2def7840c361_50 e
example : tests check_2def7840c361_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四十八条（节选）　物业服务企业应当依法履行安全职责，
行动合法性核对
-/
def check_2af68e9d832a_48 : Rule := ⟨"物业服务企业", .lawful, "依法", "履行安全职责"⟩
theorem rule_2af68e9d832a_48 (e : Evidence) :
    review check_2af68e9d832a_48 e = .met ↔ fulfilled check_2af68e9d832a_48 e :=
  met_iff check_2af68e9d832a_48 e
example : tests check_2af68e9d832a_48 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第九条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_87603b381bc0_9 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_87603b381bc0_9 (e : Evidence) :
    review check_87603b381bc0_9 e = .met ↔ fulfilled check_87603b381bc0_9 e :=
  met_iff check_87603b381bc0_9 e
example : tests check_87603b381bc0_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当按照规定推进无障碍环境建设。
行动与明示依据核对
-/
def check_1aff33edb91e_30 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .reference, "按照规定", "推进无障碍环境建设"⟩
theorem rule_1aff33edb91e_30 (e : Evidence) :
    review check_1aff33edb91e_30 e = .met ↔ fulfilled check_1aff33edb91e_30 e :=
  met_iff check_1aff33edb91e_30 e
example : tests check_1aff33edb91e_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十六条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_1aff33edb91e_36 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_1aff33edb91e_36 (e : Evidence) :
    review check_1aff33edb91e_36 e = .met ↔ fulfilled check_1aff33edb91e_36 e :=
  met_iff check_1aff33edb91e_36 e
example : tests check_1aff33edb91e_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第三十四条（节选）　市、县级人民政府及其有关部门应当依法将消防安全监管相关信用信息纳入公共信用管理体系，
行动合法性核对
-/
def check_499aab650e6e_34 : Rule := ⟨"市、县级人民政府及其有关部门", .lawful, "依法", "将消防安全监管相关信用信息纳入公共信用管理体系"⟩
theorem rule_499aab650e6e_34 (e : Evidence) :
    review check_499aab650e6e_34 e = .met ↔ fulfilled check_499aab650e6e_34 e :=
  met_iff check_499aab650e6e_34 e
example : tests check_499aab650e6e_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第三十四条（节选）　风景区内用于游览观光服务的车辆、船舶等交通营运工具应当依法办理使用登记，
行动合法性核对
-/
def check_a3db6795d574_34 : Rule := ⟨"风景区内用于游览观光服务的车辆、船舶等交通营运工具", .lawful, "依法", "办理使用登记"⟩
theorem rule_a3db6795d574_34 (e : Evidence) :
    review check_a3db6795d574_34 e = .met ↔ fulfilled check_a3db6795d574_34 e :=
  met_iff check_a3db6795d574_34 e
example : tests check_a3db6795d574_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第六条（节选）　畜禽养殖专业户、畜禽散养户应当依法履行畜禽养殖污染防治义务。
行动合法性核对
-/
def check_e4888f7058ec_6 : Rule := ⟨"畜禽养殖专业户、畜禽散养户", .lawful, "依法", "履行畜禽养殖污染防治义务"⟩
theorem rule_e4888f7058ec_6 (e : Evidence) :
    review check_e4888f7058ec_6 e = .met ↔ fulfilled check_e4888f7058ec_6 e :=
  met_iff check_e4888f7058ec_6 e
example : tests check_e4888f7058ec_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第四条（节选）　第三方平台提供者应当依法配备与本市网络餐饮服务市场规模、风险等级、管理水平相适应的运营人员和食品安全管理人员，
行动合法性核对
-/
def check_c4a38278fade_4 : Rule := ⟨"第三方平台提供者", .lawful, "依法", "配备与本市网络餐饮服务市场规模、风险等级、管理水平相适应的运营人员和食品安全管理人员"⟩
theorem rule_c4a38278fade_4 (e : Evidence) :
    review check_c4a38278fade_4 e = .met ↔ fulfilled check_c4a38278fade_4 e :=
  met_iff check_c4a38278fade_4 e
example : tests check_c4a38278fade_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
