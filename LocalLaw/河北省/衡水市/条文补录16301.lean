import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十八条（节选）　除下列情形外，在地下水禁止开采区内禁止取用地下水：（一）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水；（二）为消除对公共安全或者公共利益的危害临时应急取水；
按引导语核对前两项的归属
-/
def check_c03a27a1bde6_28 : Rule :=
  ⟨"除下列情形外，在地下水禁止开采区内禁止取用地下水", .member, "为保障地下工程施工安全和生产安全必须进行临时应急取（排）水", "为消除对公共安全或者公共利益的危害临时应急取水"⟩
theorem rule_c03a27a1bde6_28 (e : Evidence) (i : Position) :
    review check_c03a27a1bde6_28 e i = .listed ↔
    e.applies check_c03a27a1bde6_28 i (words check_c03a27a1bde6_28 i) = .yes ∧
    e.fact check_c03a27a1bde6_28 i (words check_c03a27a1bde6_28 i) = .yes :=
  positive_iff check_c03a27a1bde6_28 e i
example : tests check_c03a27a1bde6_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十一条（节选）　公民应当维护公共环境卫生，合理使用环境卫生设施，自觉遵守下列文明行为规范：（一）爱护公共环境，不随地吐痰、便溺，不乱扔果皮、纸屑、烟头、口香糖等废弃物，不随意倾倒、抛洒、堆放生活垃圾；（二）维护市容整洁，不在树木、地面、建（构）筑物或者其他设施上随意刻画、涂写、悬挂或者粘贴，不擅自挤占公共道路摆摊设点；
按引导语核对前两项义务
-/
def check_a072fd6734b9_11 : Rule :=
  ⟨"公民应当维护公共环境卫生，合理使用环境卫生设施，自觉遵守下列文明行为规范", .must, "爱护公共环境，不随地吐痰、便溺，不乱扔果皮、纸屑、烟头、口香糖等废弃物，不随意倾倒、抛洒、堆放生活垃圾", "维护市容整洁，不在树木、地面、建（构）筑物或者其他设施上随意刻画、涂写、悬挂或者粘贴，不擅自挤占公共道路摆摊设点"⟩
theorem rule_a072fd6734b9_11 (e : Evidence) (i : Position) :
    review check_a072fd6734b9_11 e i = .fulfilled ↔
    e.applies check_a072fd6734b9_11 i (words check_a072fd6734b9_11 i) = .yes ∧
    e.fact check_a072fd6734b9_11 i (words check_a072fd6734b9_11 i) = .yes :=
  positive_iff check_a072fd6734b9_11 e i
example : tests check_a072fd6734b9_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十二条（节选）　公民应当文明出行，维护道路交通安全与秩序，自觉遵守下列文明行为规范：（一）驾驶机动车时有序通行，不随意变道、穿插、加塞、超车，不以手持方式使用移动电子设备，不以瞬间提速、猛踩油门、改装车辆等方式制造噪声，不违规使用远光灯、鸣喇叭，驾驶人员或者乘车人员不向车外抛掷物品；（二）驾驶机动车行经人行横道减速慢行，通过学校、商超、村庄等人流量较大路段及积水路段时低速慢行；遇到正在执行任务的警车、消防车、救护车、工程抢险车等特殊车辆时主动让行，非紧急情况不占用应急车道；
按引导语核对前两项义务
-/
def check_a072fd6734b9_12 : Rule :=
  ⟨"公民应当文明出行，维护道路交通安全与秩序，自觉遵守下列文明行为规范", .must, "驾驶机动车时有序通行，不随意变道、穿插、加塞、超车，不以手持方式使用移动电子设备，不以瞬间提速、猛踩油门、改装车辆等方式制造噪声，不违规使用远光灯、鸣喇叭，驾驶人员或者乘车人员不向车外抛掷物品", "驾驶机动车行经人行横道减速慢行，通过学校、商超、村庄等人流量较大路段及积水路段时低速慢行；遇到正在执行任务的警车、消防车、救护车、工程抢险车等特殊车辆时主动让行，非紧急情况不占用应急车道"⟩
theorem rule_a072fd6734b9_12 (e : Evidence) (i : Position) :
    review check_a072fd6734b9_12 e i = .fulfilled ↔
    e.applies check_a072fd6734b9_12 i (words check_a072fd6734b9_12 i) = .yes ∧
    e.fact check_a072fd6734b9_12 i (words check_a072fd6734b9_12 i) = .yes :=
  positive_iff check_a072fd6734b9_12 e i
example : tests check_a072fd6734b9_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十八条（节选）　文明就医行医，维护和谐互助诊疗环境，自觉遵守下列文明行为规范：（一）遵守诊疗制度和医疗卫生服务秩序，尊重和配合医疗卫生人员开展诊疗活动；（二）通过合法途径妥善处理医患矛盾和医疗纠纷，不以任何理由扰乱医疗卫生机构正常工作秩序；
按引导语核对前两项的归属
-/
def check_a072fd6734b9_18 : Rule :=
  ⟨"文明就医行医，维护和谐互助诊疗环境，自觉遵守下列文明行为规范", .member, "遵守诊疗制度和医疗卫生服务秩序，尊重和配合医疗卫生人员开展诊疗活动", "通过合法途径妥善处理医患矛盾和医疗纠纷，不以任何理由扰乱医疗卫生机构正常工作秩序"⟩
theorem rule_a072fd6734b9_18 (e : Evidence) (i : Position) :
    review check_a072fd6734b9_18 e i = .listed ↔
    e.applies check_a072fd6734b9_18 i (words check_a072fd6734b9_18 i) = .yes ∧
    e.fact check_a072fd6734b9_18 i (words check_a072fd6734b9_18 i) = .yes :=
  positive_iff check_a072fd6734b9_18 e i
example : tests check_a072fd6734b9_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十九条（节选）　维护学校秩序，建设文明校园，遵守下列文明行为规范：（一）学校坚持立德树人，培养优良校风、教风、学风，促进师生文明行为习惯养成；（二）教师恪守师德，爱岗敬业，关心爱护学生，不歧视、侮辱、体罚学生，不有偿补课；
按引导语核对前两项的归属
-/
def check_a072fd6734b9_19 : Rule :=
  ⟨"维护学校秩序，建设文明校园，遵守下列文明行为规范", .member, "学校坚持立德树人，培养优良校风、教风、学风，促进师生文明行为习惯养成", "教师恪守师德，爱岗敬业，关心爱护学生，不歧视、侮辱、体罚学生，不有偿补课"⟩
theorem rule_a072fd6734b9_19 (e : Evidence) (i : Position) :
    review check_a072fd6734b9_19 e i = .listed ↔
    e.applies check_a072fd6734b9_19 i (words check_a072fd6734b9_19 i) = .yes ∧
    e.fact check_a072fd6734b9_19 i (words check_a072fd6734b9_19 i) = .yes :=
  positive_iff check_a072fd6734b9_19 e i
example : tests check_a072fd6734b9_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第六条（节选）　市、县（市、区）有关主管部门依据职责分工，共同做好物业监督管理工作：（一）民政部门负责指导无物业管理的小区依托居（村）民委员会实行自治管理；（二）行政审批主管部门负责物业服务用房、加装电梯、电动车充电等项目的规划及调整变更管理，协助开展物业管理区域划分；
按引导语核对前两项的归属
-/
def check_56d1cfab6dd6_6 : Rule :=
  ⟨"市、县（市、区）有关主管部门依据职责分工，共同做好物业监督管理工作", .member, "民政部门负责指导无物业管理的小区依托居（村）民委员会实行自治管理", "行政审批主管部门负责物业服务用房、加装电梯、电动车充电等项目的规划及调整变更管理，协助开展物业管理区域划分"⟩
theorem rule_56d1cfab6dd6_6 (e : Evidence) (i : Position) :
    review check_56d1cfab6dd6_6 e i = .listed ↔
    e.applies check_56d1cfab6dd6_6 i (words check_56d1cfab6dd6_6 i) = .yes ∧
    e.fact check_56d1cfab6dd6_6 i (words check_56d1cfab6dd6_6 i) = .yes :=
  positive_iff check_56d1cfab6dd6_6 e i
example : tests check_56d1cfab6dd6_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十二条（节选）　业主、物业使用人不得在物业管理区域内从事下列行为：（一）擅自变动房屋建筑主体和承重结构；（二）违法搭建建筑物、构筑物，擅自改变住宅外立面、在非承重外墙上开门窗；
按引导语核对前两项的归属
-/
def check_56d1cfab6dd6_52 : Rule :=
  ⟨"业主、物业使用人不得在物业管理区域内从事下列行为", .member, "擅自变动房屋建筑主体和承重结构", "违法搭建建筑物、构筑物，擅自改变住宅外立面、在非承重外墙上开门窗"⟩
theorem rule_56d1cfab6dd6_52 (e : Evidence) (i : Position) :
    review check_56d1cfab6dd6_52 e i = .listed ↔
    e.applies check_56d1cfab6dd6_52 i (words check_56d1cfab6dd6_52 i) = .yes ∧
    e.fact check_56d1cfab6dd6_52 i (words check_56d1cfab6dd6_52 i) = .yes :=
  positive_iff check_56d1cfab6dd6_52 e i
example : tests check_56d1cfab6dd6_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第二十三条（节选）　电梯使用单位应当履行下列电梯安全义务：（一）按照规定设置电梯安全管理机构或者配备电梯安全总监、电梯安全员，并明确其工作职责；逐台落实电梯安全员，每名电梯安全员管理的电梯不得超过五十部；（二）建立并执行电梯安全管理制度；
按引导语核对前两项的归属
-/
def check_3c3275fb22f5_23 : Rule :=
  ⟨"电梯使用单位应当履行下列电梯安全义务", .member, "按照规定设置电梯安全管理机构或者配备电梯安全总监、电梯安全员，并明确其工作职责；逐台落实电梯安全员，每名电梯安全员管理的电梯不得超过五十部", "建立并执行电梯安全管理制度"⟩
theorem rule_3c3275fb22f5_23 (e : Evidence) (i : Position) :
    review check_3c3275fb22f5_23 e i = .listed ↔
    e.applies check_3c3275fb22f5_23 i (words check_3c3275fb22f5_23 i) = .yes ∧
    e.fact check_3c3275fb22f5_23 i (words check_3c3275fb22f5_23 i) = .yes :=
  positive_iff check_3c3275fb22f5_23 e i
example : tests check_3c3275fb22f5_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
