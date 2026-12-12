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

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_97450335b7fc_30 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_97450335b7fc_30 (e) :
    evaluate check_97450335b7fc_30 e = .opposed ↔ Violated check_97450335b7fc_30 e :=
  conflict_iff _ _
example : tests check_97450335b7fc_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十五条（节选）　公民、法人或者其他组织设立校外托管机构、自习室的，应当依法办理营业执照等主体资格登记；
分句条件义务
-/
def check_97450335b7fc_35 : Branch := ⟨.d, "公民、法人或者其他组织设立校外托管机构、自习室的", "", "依法办理营业执照等主体资格登记", ""⟩
theorem rule_97450335b7fc_35 (e) :
    evaluate check_97450335b7fc_35 e = .opposed ↔ Violated check_97450335b7fc_35 e :=
  conflict_iff _ _
example : tests check_97450335b7fc_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十七条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；
分句条件义务
-/
def check_41a42e14d482_37 : Branch := ⟨.d, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", ""⟩
theorem rule_41a42e14d482_37 (e) :
    evaluate check_41a42e14d482_37 e = .opposed ↔ Violated check_41a42e14d482_37 e :=
  conflict_iff _ _
example : tests check_41a42e14d482_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第二十三条（节选）　道路停车泊位经批准收费的，应当在显著位置设置收费公示牌，标明免费时长和收费标准。
分句条件义务
-/
def check_69a74300a38c_23 : Branch := ⟨.d, "道路停车泊位经批准收费的", "", "在显著位置设置收费公示牌，标明免费时长和收费标准", ""⟩
theorem rule_69a74300a38c_23 (e) :
    evaluate check_69a74300a38c_23 e = .opposed ↔ Violated check_69a74300a38c_23 e :=
  conflict_iff _ _
example : tests check_69a74300a38c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第二十七条（节选）　停车场内发生火警、交通事故以及治安、刑事案件等情况时，应当采取应急措施并及时向有关部门报告；
分句条件义务
-/
def check_69a74300a38c_27 : Branch := ⟨.d, "停车场内发生火警、交通事故以及治安、刑事案件等情况时", "", "采取应急措施并及时向有关部门报告", ""⟩
theorem rule_69a74300a38c_27 (e) :
    evaluate check_69a74300a38c_27 e = .opposed ↔ Violated check_69a74300a38c_27 e :=
  conflict_iff _ _
example : tests check_69a74300a38c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十九条（节选）　具备条件的，应当配套建设停车场、公共卫生间等设施。
分句条件义务
-/
def check_896bd4a8338d_19 : Branch := ⟨.d, "具备条件的", "", "配套建设停车场、公共卫生间等设施", ""⟩
theorem rule_896bd4a8338d_19 (e) :
    evaluate check_896bd4a8338d_19 e = .opposed ↔ Violated check_896bd4a8338d_19 e :=
  conflict_iff _ _
example : tests check_896bd4a8338d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三十六条（节选）　农村公路因养护作业需要中断交通的，应当按照规定设置绕行标志，并向社会公告。
条件下的两项义务
-/
def check_896bd4a8338d_36 : Branch := ⟨.dd, "农村公路因养护作业需要中断交通的", "", "按照规定设置绕行标志", "向社会公告"⟩
theorem rule_896bd4a8338d_36 (e) :
    evaluate check_896bd4a8338d_36 e = .opposed ↔ Violated check_896bd4a8338d_36 e :=
  conflict_iff _ _
example : tests check_896bd4a8338d_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第八条（节选）　进行新区开发、旧区改建和新建、改建、扩建大型建设项目的，应当按照燃气专项规划和城市详细规划，配套建设相应的燃气设施；
分句条件义务
-/
def check_82a418a2be96_8 : Branch := ⟨.d, "进行新区开发、旧区改建和新建、改建、扩建大型建设项目的", "", "按照燃气专项规划和城市详细规划，配套建设相应的燃气设施", ""⟩
theorem rule_82a418a2be96_8 (e) :
    evaluate check_82a418a2be96_8 e = .opposed ↔ Violated check_82a418a2be96_8 e :=
  conflict_iff _ _
example : tests check_82a418a2be96_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第二十四条（节选）　新建居民住宅使用管道燃气的，建设单位应当配套安装燃气泄漏报警切断装置；
分句条件义务
-/
def check_82a418a2be96_24 : Branch := ⟨.d, "新建居民住宅使用管道燃气的", "建设单位", "配套安装燃气泄漏报警切断装置", ""⟩
theorem rule_82a418a2be96_24 (e) :
    evaluate check_82a418a2be96_24 e = .opposed ↔ Violated check_82a418a2be96_24 e :=
  conflict_iff _ _
example : tests check_82a418a2be96_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第十一条（节选）　环城绿道控制区划定后，应当向社会公布，并在控制区边沿设立固定界桩。
条件下的两项义务
-/
def check_dfeeb3f234f6_11 : Branch := ⟨.dd, "环城绿道控制区划定后", "", "向社会公布", "在控制区边沿设立固定界桩"⟩
theorem rule_dfeeb3f234f6_11 (e) :
    evaluate check_dfeeb3f234f6_11 e = .opposed ↔ Violated check_dfeeb3f234f6_11 e :=
  conflict_iff _ _
example : tests check_dfeeb3f234f6_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第二十三条（节选）　使用单位应当保持电梯应急救援通道畅通，不得在层门和井道安全门外加装影响应急救援、检验、检测、维护保养等工作的设施或者障碍物。
义务与禁止
-/
def check_89b9dfa76827_23 : Branch := ⟨.db, "", "使用单位", "保持电梯应急救援通道畅通", "在层门和井道安全门外加装影响应急救援、检验、检测、维护保养等工作的设施或者障碍物"⟩
theorem rule_89b9dfa76827_23 (e) :
    evaluate check_89b9dfa76827_23 e = .opposed ↔ Violated check_89b9dfa76827_23 e :=
  conflict_iff _ _
example : tests check_89b9dfa76827_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第二十九条（节选）　维护保养单位承接维护保养业务时，应当对电梯的安全性、可靠性和日常维护保养所需的人员、技术、装备和零部件供应等进行确认，并将检查结果书面告知使用单位。
条件下的两项义务
-/
def check_89b9dfa76827_29 : Branch := ⟨.dd, "维护保养单位承接维护保养业务时", "", "对电梯的安全性、可靠性和日常维护保养所需的人员、技术、装备和零部件供应等进行确认", "将检查结果书面告知使用单位"⟩
theorem rule_89b9dfa76827_29 (e) :
    evaluate check_89b9dfa76827_29 e = .opposed ↔ Violated check_89b9dfa76827_29 e :=
  conflict_iff _ _
example : tests check_89b9dfa76827_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十三条（节选）　获准使用地理标志证明商标、地理标志专用标志的，应当按照有关标准种植、生产、加工、经营，并规范标注有关标志标识。
条件下的两项义务
-/
def check_48e95e2d42da_23 : Branch := ⟨.dd, "获准使用地理标志证明商标、地理标志专用标志的", "", "按照有关标准种植、生产、加工、经营", "规范标注有关标志标识"⟩
theorem rule_48e95e2d42da_23 (e) :
    evaluate check_48e95e2d42da_23 e = .opposed ↔ Violated check_48e95e2d42da_23 e :=
  conflict_iff _ _
example : tests check_48e95e2d42da_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十二条（节选）　因工程施工影响石榴集中种植区基础设施功能正常使用的，建设单位应当采取相应的防护措施，并在施工结束时恢复原状。
条件下的两项义务
-/
def check_48e95e2d42da_42 : Branch := ⟨.dd, "因工程施工影响石榴集中种植区基础设施功能正常使用的", "建设单位", "采取相应的防护措施", "在施工结束时恢复原状"⟩
theorem rule_48e95e2d42da_42 (e) :
    evaluate check_48e95e2d42da_42 e = .opposed ↔ Violated check_48e95e2d42da_42 e :=
  conflict_iff _ _
example : tests check_48e95e2d42da_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
