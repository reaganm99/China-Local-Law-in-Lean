import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十七条（节选）　宣誓仪式由市监察委员会、市中级人民法院、市人民检察院分别组织。
办理事项与权限核对
-/
def check_ca8334b4bb06_27 : Rule :=
  ⟨"宣誓仪式", "市监察委员会、市中级人民法院、市人民检察院", none, "分别组织", false⟩
theorem rule_ca8334b4bb06_27 (e : Evidence) :
    review check_ca8334b4bb06_27 e = seen check_ca8334b4bb06_27 ↔
    e.scope check_ca8334b4bb06_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ca8334b4bb06_27.principal = .yes ∧ e.competent check_ca8334b4bb06_27.principal check_ca8334b4bb06_27.act = .yes ∧
    partnerStatus check_ca8334b4bb06_27 e = .yes ∧ e.recorded check_ca8334b4bb06_27.act = .yes :=
  seen_iff check_ca8334b4bb06_27 e
example : tests check_ca8334b4bb06_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十五条（节选）　其他农业技术推广机构必需的试验基地，由当地人民政府根据实际安排。
办理事项与权限核对
-/
def check_f2cfa542b52f_25 : Rule :=
  ⟨"其他农业技术推广机构必需的试验基地，", "当地人民政府", none, "根据实际安排", false⟩
theorem rule_f2cfa542b52f_25 (e : Evidence) :
    review check_f2cfa542b52f_25 e = seen check_f2cfa542b52f_25 ↔
    e.scope check_f2cfa542b52f_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f2cfa542b52f_25.principal = .yes ∧ e.competent check_f2cfa542b52f_25.principal check_f2cfa542b52f_25.act = .yes ∧
    partnerStatus check_f2cfa542b52f_25 e = .yes ∧ e.recorded check_f2cfa542b52f_25.act = .yes :=
  seen_iff check_f2cfa542b52f_25 e
example : tests check_f2cfa542b52f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十三条（节选）　拖拉机、联合收割机，由农业机械管理部门实行牌证管理。
办理事项与权限核对
-/
def check_9a302beea501_33 : Rule :=
  ⟨"拖拉机、联合收割机，", "农业机械管理部门", none, "实行牌证管理", false⟩
theorem rule_9a302beea501_33 (e : Evidence) :
    review check_9a302beea501_33 e = seen check_9a302beea501_33 ↔
    e.scope check_9a302beea501_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9a302beea501_33.principal = .yes ∧ e.competent check_9a302beea501_33.principal check_9a302beea501_33.act = .yes ∧
    partnerStatus check_9a302beea501_33 e = .yes ∧ e.recorded check_9a302beea501_33.act = .yes :=
  seen_iff check_9a302beea501_33 e
example : tests check_9a302beea501_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第二十二条（节选）　实行农村垃圾清扫、投放管理责任人制度，由责任人负责责任区域内垃圾的清扫和投放管理。
办理事项与权限核对
-/
def check_b66879de6dcf_22 : Rule :=
  ⟨"实行农村垃圾清扫、投放管理责任人制度，", "责任人", none, "负责责任区域内垃圾的清扫和投放管理", false⟩
theorem rule_b66879de6dcf_22 (e : Evidence) :
    review check_b66879de6dcf_22 e = seen check_b66879de6dcf_22 ↔
    e.scope check_b66879de6dcf_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b66879de6dcf_22.principal = .yes ∧ e.competent check_b66879de6dcf_22.principal check_b66879de6dcf_22.act = .yes ∧
    partnerStatus check_b66879de6dcf_22 e = .yes ∧ e.recorded check_b66879de6dcf_22.act = .yes :=
  seen_iff check_b66879de6dcf_22 e
example : tests check_b66879de6dcf_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第六条（节选）　日常工作由市规划和自然资源主管部门会同市文化广播电视和旅游主管部门负责。
会同办理事项与权限核对
-/
def check_f7ea3c4dc2b8_6 : Rule :=
  ⟨"日常工作", "市规划和自然资源主管部门", some "市文化广播电视和旅游主管部门", "负责", false⟩
theorem rule_f7ea3c4dc2b8_6 (e : Evidence) :
    review check_f7ea3c4dc2b8_6 e = seen check_f7ea3c4dc2b8_6 ↔
    e.scope check_f7ea3c4dc2b8_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f7ea3c4dc2b8_6.principal = .yes ∧ e.competent check_f7ea3c4dc2b8_6.principal check_f7ea3c4dc2b8_6.act = .yes ∧
    partnerStatus check_f7ea3c4dc2b8_6 e = .yes ∧ e.recorded check_f7ea3c4dc2b8_6.act = .yes :=
  seen_iff check_f7ea3c4dc2b8_6 e
example : tests check_f7ea3c4dc2b8_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二十九条（节选）　可回收物由政府通过招投标方式依法确定的服务企业按照规定时间上门收集，并使用密闭车辆运输至规定地点处置。
办理事项与权限核对
-/
def check_37a5d2476fb6_29 : Rule :=
  ⟨"可回收物", "政府", none, "通过招投标方式依法确定的服务企业按照规定时间上门收集，并使用密闭车辆运输至规定地点处置", false⟩
theorem rule_37a5d2476fb6_29 (e : Evidence) :
    review check_37a5d2476fb6_29 e = seen check_37a5d2476fb6_29 ↔
    e.scope check_37a5d2476fb6_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_37a5d2476fb6_29.principal = .yes ∧ e.competent check_37a5d2476fb6_29.principal check_37a5d2476fb6_29.act = .yes ∧
    partnerStatus check_37a5d2476fb6_29 e = .yes ∧ e.recorded check_37a5d2476fb6_29.act = .yes :=
  seen_iff check_37a5d2476fb6_29 e
example : tests check_37a5d2476fb6_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三条（节选）　高新区是指以发展高新技术产业为目的，由市人民政府根据国务院批复和城市总体规划设立的园区。
办理事项与权限核对
-/
def check_4604e8b75234_3 : Rule :=
  ⟨"高新区是指以发展高新技术产业为目的，", "市人民政府", none, "根据国务院批复和城市总体规划设立的园区", false⟩
theorem rule_4604e8b75234_3 (e : Evidence) :
    review check_4604e8b75234_3 e = seen check_4604e8b75234_3 ↔
    e.scope check_4604e8b75234_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4604e8b75234_3.principal = .yes ∧ e.competent check_4604e8b75234_3.principal check_4604e8b75234_3.act = .yes ∧
    partnerStatus check_4604e8b75234_3 e = .yes ∧ e.recorded check_4604e8b75234_3.act = .yes :=
  seen_iff check_4604e8b75234_3 e
example : tests check_4604e8b75234_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十六条（节选）　凡在高新区新建区内从事基本建设工程所需办理的各种手续，统一由高新区管委会受理，并代发各种相关证件。
办理事项与权限核对
-/
def check_4604e8b75234_46 : Rule :=
  ⟨"凡在高新区新建区内从事基本建设工程所需办理的各种手续，统一", "高新区管委会", none, "受理，并代发各种相关证件", false⟩
theorem rule_4604e8b75234_46 (e : Evidence) :
    review check_4604e8b75234_46 e = seen check_4604e8b75234_46 ↔
    e.scope check_4604e8b75234_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4604e8b75234_46.principal = .yes ∧ e.competent check_4604e8b75234_46.principal check_4604e8b75234_46.act = .yes ∧
    partnerStatus check_4604e8b75234_46 e = .yes ∧ e.recorded check_4604e8b75234_46.act = .yes :=
  seen_iff check_4604e8b75234_46 e
example : tests check_4604e8b75234_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
