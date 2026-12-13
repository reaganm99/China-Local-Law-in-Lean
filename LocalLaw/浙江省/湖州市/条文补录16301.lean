import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十二条（节选）　市场开办者应当履行下列经营管理职责：（一）在市场醒目位置公布市场基本信息、管理制度以及有关行政监督管理部门、投诉机构的地址和电话，公示入场销售者获得表彰奖励的情况以及经营活动中应当注意的事项；（二）在市场醒目、便捷位置设置符合国家规定的复检计量器具，配合市场监督管理部门及法定计量检定机构做好场内计量器具强制检定工作，督促入场销售者明码标价、使用符合国家规定的计量器具；
按引导语核对前两项义务
-/
def check_c6dcdc1f69a7_12 : Rule :=
  ⟨"市场开办者应当履行下列经营管理职责", .must, "在市场醒目位置公布市场基本信息、管理制度以及有关行政监督管理部门、投诉机构的地址和电话，公示入场销售者获得表彰奖励的情况以及经营活动中应当注意的事项", "在市场醒目、便捷位置设置符合国家规定的复检计量器具，配合市场监督管理部门及法定计量检定机构做好场内计量器具强制检定工作，督促入场销售者明码标价、使用符合国家规定的计量器具"⟩
theorem rule_c6dcdc1f69a7_12 (e : Evidence) (i : Position) :
    review check_c6dcdc1f69a7_12 e i = .fulfilled ↔
    e.applies check_c6dcdc1f69a7_12 i (words check_c6dcdc1f69a7_12 i) = .yes ∧
    e.fact check_c6dcdc1f69a7_12 i (words check_c6dcdc1f69a7_12 i) = .yes :=
  positive_iff check_c6dcdc1f69a7_12 e i
example : tests check_c6dcdc1f69a7_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第三十一条（节选）　本条例下列用语的含义：（一）本条例所称农贸市场，是指以食用农产品集中零售交易为主，由市场开办者提供固定商位（包括摊位、店铺、营业房等）和相应设施，提供物业服务，实施经营管理，有多个入场销售者独立从事交易活动的固定场所。（二）本条例所称市场开办者，是指为入场销售者提供场地、设施和服务，从事农贸市场经营管理的市场主体。
按引导语核对前两项的归属
-/
def check_c6dcdc1f69a7_31 : Rule :=
  ⟨"本条例下列用语的含义", .member, "本条例所称农贸市场，是指以食用农产品集中零售交易为主，由市场开办者提供固定商位（包括摊位、店铺、营业房等）和相应设施，提供物业服务，实施经营管理，有多个入场销售者独立从事交易活动的固定场所", "本条例所称市场开办者，是指为入场销售者提供场地、设施和服务，从事农贸市场经营管理的市场主体"⟩
theorem rule_c6dcdc1f69a7_31 (e : Evidence) (i : Position) :
    review check_c6dcdc1f69a7_31 e i = .listed ↔
    e.applies check_c6dcdc1f69a7_31 i (words check_c6dcdc1f69a7_31 i) = .yes ∧
    e.fact check_c6dcdc1f69a7_31 i (words check_c6dcdc1f69a7_31 i) = .yes :=
  positive_iff check_c6dcdc1f69a7_31 e i
example : tests check_c6dcdc1f69a7_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第九条（节选）　全社会鼓励下列行为：（一）扶老、救孤、助残、济困、赈灾、优抚、助学、医疗救助和关爱特殊群体等慈善公益活动；（二）见义勇为；
按引导语核对前两项的归属
-/
def check_e82a6e792077_9 : Rule :=
  ⟨"全社会鼓励下列行为", .member, "扶老、救孤、助残、济困、赈灾、优抚、助学、医疗救助和关爱特殊群体等慈善公益活动", "见义勇为"⟩
theorem rule_e82a6e792077_9 (e : Evidence) (i : Position) :
    review check_e82a6e792077_9 e i = .listed ↔
    e.applies check_e82a6e792077_9 i (words check_e82a6e792077_9 i) = .yes ∧
    e.fact check_e82a6e792077_9 i (words check_e82a6e792077_9 i) = .yes :=
  positive_iff check_e82a6e792077_9 e i
example : tests check_e82a6e792077_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第十一条（节选）　电梯管理责任人按照下列规定确定：（一）电梯安装后，建设单位未移交使用单位的，建设单位为电梯管理责任人；（二）自行管理的，所有权人为电梯管理责任人；电梯属于共有的，共有人可以协商确定电梯管理责任人；
按引导语核对前两项的归属
-/
def check_f53673ae11d6_11 : Rule :=
  ⟨"电梯管理责任人按照下列规定确定", .member, "电梯安装后，建设单位未移交使用单位的，建设单位为电梯管理责任人", "自行管理的，所有权人为电梯管理责任人；电梯属于共有的，共有人可以协商确定电梯管理责任人"⟩
theorem rule_f53673ae11d6_11 (e : Evidence) (i : Position) :
    review check_f53673ae11d6_11 e i = .listed ↔
    e.applies check_f53673ae11d6_11 i (words check_f53673ae11d6_11 i) = .yes ∧
    e.fact check_f53673ae11d6_11 i (words check_f53673ae11d6_11 i) = .yes :=
  positive_iff check_f53673ae11d6_11 e i
example : tests check_f53673ae11d6_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
