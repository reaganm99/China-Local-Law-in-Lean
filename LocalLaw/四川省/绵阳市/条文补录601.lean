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

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十七条（节选）　临时禁入区域划定后，应当提前予以公布，并设置明显的禁入标识。
条件下的两项义务
-/
def check_f16a70cecd1a_27 : Branch := ⟨.dd, "临时禁入区域划定后", "", "提前予以公布", "设置明显的禁入标识"⟩
theorem rule_f16a70cecd1a_27 (e) :
    evaluate check_f16a70cecd1a_27 e = .opposed ↔ Violated check_f16a70cecd1a_27 e :=
  conflict_iff _ _
example : tests check_f16a70cecd1a_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十八条（节选）　犬只伤害他人的，养犬人或者犬只管理人应当立即将伤者送医疗卫生机构诊治，并先行垫付医疗费用。
条件下的两项义务
-/
def check_f16a70cecd1a_28 : Branch := ⟨.dd, "犬只伤害他人的", "养犬人或者犬只管理人", "立即将伤者送医疗卫生机构诊治", "先行垫付医疗费用"⟩
theorem rule_f16a70cecd1a_28 (e) :
    evaluate check_f16a70cecd1a_28 e = .opposed ↔ Violated check_f16a70cecd1a_28 e :=
  conflict_iff _ _
example : tests check_f16a70cecd1a_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第二十八条（节选）　不能及时无害化处理或者资源化利用的，应当建设密闭贮粪池集中贮存，并定期清掏。
条件下的两项义务
-/
def check_6b618fdf92f3_28 : Branch := ⟨.dd, "不能及时无害化处理或者资源化利用的", "", "建设密闭贮粪池集中贮存", "定期清掏"⟩
theorem rule_6b618fdf92f3_28 (e) :
    evaluate check_6b618fdf92f3_28 e = .opposed ↔ Violated check_6b618fdf92f3_28 e :=
  conflict_iff _ _
example : tests check_6b618fdf92f3_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第三十一条（节选）　没有设置非机动车停车点的，不得妨碍其他车辆和行人通行，不得影响市容环境。
条件下的两项禁止
-/
def check_cf3157517ad5_31 : Branch := ⟨.bb, "没有设置非机动车停车点的", "", "妨碍其他车辆和行人通行", "影响市容环境"⟩
theorem rule_cf3157517ad5_31 (e) :
    evaluate check_cf3157517ad5_31 e = .opposed ↔ Violated check_cf3157517ad5_31 e :=
  conflict_iff _ _
example : tests check_cf3157517ad5_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第五十七条（节选）　新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他大型公用建筑建设时，应当按照环境卫生设施设置规定和标准配套建设公共厕所、垃圾中转站等环境卫生设施，并与其主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_76429ab315e3_57 : Branch := ⟨.dd, "新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他大型公用建筑建设时", "", "按照环境卫生设施设置规定和标准配套建设公共厕所、垃圾中转站等环境卫生设施", "与其主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_76429ab315e3_57 (e) :
    evaluate check_76429ab315e3_57 e = .opposed ↔ Violated check_76429ab315e3_57 e :=
  conflict_iff _ _
example : tests check_76429ab315e3_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十三条（节选）　在接到投诉、举报后，应当依法及时处理，并为投诉人、举报人保密。
条件下的两项义务
-/
def check_b44bda08991f_33 : Branch := ⟨.dd, "在接到投诉、举报后", "", "依法及时处理", "为投诉人、举报人保密"⟩
theorem rule_b44bda08991f_33 (e) :
    evaluate check_b44bda08991f_33 e = .opposed ↔ Violated check_b44bda08991f_33 e :=
  conflict_iff _ _
example : tests check_b44bda08991f_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十七条（节选）　暂不具备改造条件的，应当采取污水截流、调蓄等措施。
分句条件义务
-/
def check_958467b713fd_17 : Branch := ⟨.d, "暂不具备改造条件的", "", "采取污水截流、调蓄等措施", ""⟩
theorem rule_958467b713fd_17 (e) :
    evaluate check_958467b713fd_17 e = .opposed ↔ Violated check_958467b713fd_17 e :=
  conflict_iff _ _
example : tests check_958467b713fd_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四十五条（节选）　生态环境主管部门接到报告后，应当按照规定向本级人民政府报告，并抄送有关部门。
条件下的两项义务
-/
def check_958467b713fd_45 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "按照规定向本级人民政府报告", "抄送有关部门"⟩
theorem rule_958467b713fd_45 (e) :
    evaluate check_958467b713fd_45 e = .opposed ↔ Violated check_958467b713fd_45 e :=
  conflict_iff _ _
example : tests check_958467b713fd_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四十六条（节选）　市、县（市、区）人民政府在突发水环境事件应急处置结束后，应当立即组织开展环境损害鉴定评估，并及时将评估结果向社会公布。
条件下的两项义务
-/
def check_958467b713fd_46 : Branch := ⟨.dd, "市、县（市、区）人民政府在突发水环境事件应急处置结束后", "", "立即组织开展环境损害鉴定评估", "及时将评估结果向社会公布"⟩
theorem rule_958467b713fd_46 (e) :
    evaluate check_958467b713fd_46 e = .opposed ↔ Violated check_958467b713fd_46 e :=
  conflict_iff _ _
example : tests check_958467b713fd_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第十六条（节选）　设计单位开展规划方案设计、初步设计和施工图设计时，应当按照海绵城市技术标准和规范，同步编制海绵城市建设设计专篇。
分句条件义务
-/
def check_660871b695af_16 : Branch := ⟨.d, "设计单位开展规划方案设计、初步设计和施工图设计时", "", "按照海绵城市技术标准和规范，同步编制海绵城市建设设计专篇", ""⟩
theorem rule_660871b695af_16 (e) :
    evaluate check_660871b695af_16 e = .opposed ↔ Violated check_660871b695af_16 e :=
  conflict_iff _ _
example : tests check_660871b695af_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第十条（节选）　建设单位、物业服务人、业主大会筹备组、业主委员会等在处理业主或者物业使用人个人信息时，应当遵循合法、正当、必要和诚信原则，不得泄露或将个人信息用于与物业管理无关的活动。
条件下的义务与禁止
-/
def check_f64256987074_10 : Branch := ⟨.db, "建设单位、物业服务人、业主大会筹备组、业主委员会等在处理业主或者物业使用人个人信息时", "", "遵循合法、正当、必要和诚信原则", "泄露或将个人信息用于与物业管理无关的活动"⟩
theorem rule_f64256987074_10 (e) :
    evaluate check_f64256987074_10 e = .opposed ↔ Violated check_f64256987074_10 e :=
  conflict_iff _ _
example : tests check_f64256987074_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
