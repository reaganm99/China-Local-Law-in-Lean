import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第二十二条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_3b7ebb80b7b3_22 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_3b7ebb80b7b3_22 (e) :
    evaluate check_3b7ebb80b7b3_22 e = .opposed ↔ Violated check_3b7ebb80b7b3_22 e :=
  conflict_iff _ _
example : tests check_3b7ebb80b7b3_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第三十三条（节选）　自然人、法人及非法人组织以营利为目的设立中小学生校外托管机构的，应当依法办理市场主体登记；
分句条件义务
-/
def check_3b7ebb80b7b3_33 : Branch := ⟨.d, "自然人、法人及非法人组织以营利为目的设立中小学生校外托管机构的", "", "依法办理市场主体登记", ""⟩
theorem rule_3b7ebb80b7b3_33 (e) :
    evaluate check_3b7ebb80b7b3_33 e = .opposed ↔ Violated check_3b7ebb80b7b3_33 e :=
  conflict_iff _ _
example : tests check_3b7ebb80b7b3_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十八条（节选）　市人民政府有关部门在起草地方性法规草案过程中，市人民代表大会有关专门委员会、常务委员会法制工作机构应当了解地方性法规起草情况，并参与调查研究和论证工作。
条件下的两项义务
-/
def check_6afa2c987780_28 : Branch := ⟨.dd, "市人民政府有关部门在起草地方性法规草案过程中", "市人民代表大会有关专门委员会、常务委员会法制工作机构", "了解地方性法规起草情况", "参与调查研究和论证工作"⟩
theorem rule_6afa2c987780_28 (e) :
    evaluate check_6afa2c987780_28 e = .opposed ↔ Violated check_6afa2c987780_28 e :=
  conflict_iff _ _
example : tests check_6afa2c987780_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十八条（节选）　施工单位应当对驶出建设工程施工现场的车辆轮胎进行冲洗，不得粘挂泥沙进入城市道路；
义务与禁止
-/
def check_210b5451dcb0_18 : Branch := ⟨.db, "", "施工单位", "对驶出建设工程施工现场的车辆轮胎进行冲洗", "粘挂泥沙进入城市道路"⟩
theorem rule_210b5451dcb0_18 (e) :
    evaluate check_210b5451dcb0_18 e = .opposed ↔ Violated check_210b5451dcb0_18 e :=
  conflict_iff _ _
example : tests check_210b5451dcb0_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第二十六条（节选）　城市主要道路两侧的建筑物前，应当选用绿篱、花坛(池)、草坪作为分界，并保持整洁、美观。
条件下的两项义务
-/
def check_210b5451dcb0_26 : Branch := ⟨.dd, "城市主要道路两侧的建筑物前", "", "选用绿篱、花坛(池)、草坪作为分界", "保持整洁、美观"⟩
theorem rule_210b5451dcb0_26 (e) :
    evaluate check_210b5451dcb0_26 e = .opposed ↔ Violated check_210b5451dcb0_26 e :=
  conflict_iff _ _
example : tests check_210b5451dcb0_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第十条（节选）　流域内的县（市）人民政府政务数据共享主管部门组织编制本行政区域内的政务数据目录时，应当依据国务院《政务数据共享条例》等有关规定将上述信息纳入共享政务数据管理，并商同级生态环境、水行政、农业农村等行政主管部门确定共享范围。
条件下的两项义务
-/
def check_3807ba8aef1f_10 : Branch := ⟨.dd, "流域内的县（市）人民政府政务数据共享主管部门组织编制本行政区域内的政务数据目录时", "", "依据国务院《政务数据共享条例》等有关规定将上述信息纳入共享政务数据管理", "商同级生态环境、水行政、农业农村等行政主管部门确定共享范围"⟩
theorem rule_3807ba8aef1f_10 (e) :
    evaluate check_3807ba8aef1f_10 e = .opposed ↔ Violated check_3807ba8aef1f_10 e :=
  conflict_iff _ _
example : tests check_3807ba8aef1f_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第十七条（节选）　发现他人借道排污等情况的，应当立即向生态环境主管部门报告，并留存证据。
条件下的两项义务
-/
def check_3807ba8aef1f_17 : Branch := ⟨.dd, "发现他人借道排污等情况的", "", "立即向生态环境主管部门报告", "留存证据"⟩
theorem rule_3807ba8aef1f_17 (e) :
    evaluate check_3807ba8aef1f_17 e = .opposed ↔ Violated check_3807ba8aef1f_17 e :=
  conflict_iff _ _
example : tests check_3807ba8aef1f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第六条（节选）　市、县（市、区）人民政府及其相关部门在编制水资源综合规划、农田水利规划以及黑土地保护、高标准农田建设等规划时，应当将小型农田水利设施建设作为规划的一项内容，明确小型农田水利设施布局安排、新建改建扩建指标、质量要求以及管护保障措施。
分句条件义务
-/
def check_eb61a839c594_6 : Branch := ⟨.d, "市、县（市、区）人民政府及其相关部门在编制水资源综合规划、农田水利规划以及黑土地保护、高标准农田建设等规划时", "", "将小型农田水利设施建设作为规划的一项内容，明确小型农田水利设施布局安排、新建改建扩建指标、质量要求以及管护保障措施", ""⟩
theorem rule_eb61a839c594_6 (e) :
    evaluate check_eb61a839c594_6 e = .opposed ↔ Violated check_eb61a839c594_6 e :=
  conflict_iff _ _
example : tests check_eb61a839c594_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十条（节选）　在提交讨论前，应当在项目直接受益区公告并征求意见。
分句条件义务
-/
def check_eb61a839c594_10 : Branch := ⟨.d, "在提交讨论前", "", "在项目直接受益区公告并征求意见", ""⟩
theorem rule_eb61a839c594_10 (e) :
    evaluate check_eb61a839c594_10 e = .opposed ↔ Violated check_eb61a839c594_10 e :=
  conflict_iff _ _
example : tests check_eb61a839c594_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十条（节选）　既有无障碍停车位的设置不符合相关法律法规规定和标准规范的，应当进行必要的改造。
分句条件义务
-/
def check_ccd3b0747a7a_20 : Branch := ⟨.d, "既有无障碍停车位的设置不符合相关法律法规规定和标准规范的", "", "进行必要的改造", ""⟩
theorem rule_ccd3b0747a7a_20 (e) :
    evaluate check_ccd3b0747a7a_20 e = .opposed ↔ Violated check_ccd3b0747a7a_20 e :=
  conflict_iff _ _
example : tests check_ccd3b0747a7a_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第二十四条（节选）　确需关闭、闲置或者拆除的，应当经有批准权的市容环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_da97ba154304_24 : Branch := ⟨.dd, "确需关闭、闲置或者拆除的", "", "经有批准权的市容环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_da97ba154304_24 (e) :
    evaluate check_da97ba154304_24 e = .opposed ↔ Violated check_da97ba154304_24 e :=
  conflict_iff _ _
example : tests check_da97ba154304_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
