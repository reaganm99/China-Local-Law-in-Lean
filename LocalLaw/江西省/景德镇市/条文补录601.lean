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

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第二十三条（节选）　在地下管线工程办理施工许可或者道路挖掘许可前，地下管线工程建设单位应当通过委托依法确定具备资质的地下管线工程覆土前竣工测量单位；
分句条件义务
-/
def check_cb9c55c4cc90_23 : Branch := ⟨.d, "在地下管线工程办理施工许可或者道路挖掘许可前", "地下管线工程建设单位", "通过委托依法确定具备资质的地下管线工程覆土前竣工测量单位", ""⟩
theorem rule_cb9c55c4cc90_23 (e) :
    evaluate check_cb9c55c4cc90_23 e = .opposed ↔ Violated check_cb9c55c4cc90_23 e :=
  conflict_iff _ _
example : tests check_cb9c55c4cc90_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第二十九条（节选）　地下管线需要废弃的，地下管线权属单位应当及时拆除，并向县级以上人民政府自然资源和规划主管部门、住房和城乡建设主管部门报告；
条件下的两项义务
-/
def check_cb9c55c4cc90_29 : Branch := ⟨.dd, "地下管线需要废弃的", "地下管线权属单位", "及时拆除", "向县级以上人民政府自然资源和规划主管部门、住房和城乡建设主管部门报告"⟩
theorem rule_cb9c55c4cc90_29 (e) :
    evaluate check_cb9c55c4cc90_29 e = .opposed ↔ Violated check_cb9c55c4cc90_29 e :=
  conflict_iff _ _
example : tests check_cb9c55c4cc90_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第十二条（节选）　出现污损、毁坏的，管理维护单位应当及时整修或者拆除。
分句条件义务
-/
def check_b059d200837b_12 : Branch := ⟨.d, "出现污损、毁坏的", "管理维护单位", "及时整修或者拆除", ""⟩
theorem rule_b059d200837b_12 (e) :
    evaluate check_b059d200837b_12 e = .opposed ↔ Violated check_b059d200837b_12 e :=
  conflict_iff _ _
example : tests check_b059d200837b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第四十一条（节选）　新区开发、旧城改建、住宅小区建设、景区建设、道路拓建以及建设其他大型公用建筑时，建设单位应当按照设置规划和设置标准配套建设公共厕所、生活垃圾收集点（站）、生活垃圾转运站等环境卫生设施，并与其主体工程同时设计、同时施工、同时验收、同时投入使用。
条件下的两项义务
-/
def check_b059d200837b_41 : Branch := ⟨.dd, "新区开发、旧城改建、住宅小区建设、景区建设、道路拓建以及建设其他大型公用建筑时", "建设单位", "按照设置规划和设置标准配套建设公共厕所、生活垃圾收集点（站）、生活垃圾转运站等环境卫生设施", "与其主体工程同时设计、同时施工、同时验收、同时投入使用"⟩
theorem rule_b059d200837b_41 (e) :
    evaluate check_b059d200837b_41 e = .opposed ↔ Violated check_b059d200837b_41 e :=
  conflict_iff _ _
example : tests check_b059d200837b_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文节选
第四条（节选）　由此给已经取得许可销售烟花爆竹的经营者造成财产损失的，应当依法给予补偿，具体补偿办法由市人民政府制定。
分句条件义务
-/
def check_6c6e73124e11_4 : Branch := ⟨.d, "由此给已经取得许可销售烟花爆竹的经营者造成财产损失的", "", "依法给予补偿，具体补偿办法由市人民政府制定", ""⟩
theorem rule_6c6e73124e11_4 (e) :
    evaluate check_6c6e73124e11_4 e = .opposed ↔ Violated check_6c6e73124e11_4 e :=
  conflict_iff _ _
example : tests check_6c6e73124e11_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文节选
第八条（节选）　接到举报、投诉后，应当及时处理，并将处理结果反馈举报、投诉人。
条件下的两项义务
-/
def check_6c6e73124e11_8 : Branch := ⟨.dd, "接到举报、投诉后", "", "及时处理", "将处理结果反馈举报、投诉人"⟩
theorem rule_6c6e73124e11_8 (e) :
    evaluate check_6c6e73124e11_8 e = .opposed ↔ Violated check_6c6e73124e11_8 e :=
  conflict_iff _ _
example : tests check_6c6e73124e11_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文节选
第十条（节选）　对在本辖区内或者责任范围内燃放烟花爆竹的，居（村）民委员会、业主委员会、物业服务企业以及宾馆、酒店等单位应当及时予以劝阻；
分句条件义务
-/
def check_6c6e73124e11_10 : Branch := ⟨.d, "对在本辖区内或者责任范围内燃放烟花爆竹的", "居（村）民委员会、业主委员会、物业服务企业以及宾馆、酒店等单位", "及时予以劝阻", ""⟩
theorem rule_6c6e73124e11_10 (e) :
    evaluate check_6c6e73124e11_10 e = .opposed ↔ Violated check_6c6e73124e11_10 e :=
  conflict_iff _ _
example : tests check_6c6e73124e11_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第十条（节选）　具备条件的，应当将交通技术监控设备、交通流量采集系统、交通信息发布系统等智能交通安全设备纳入主体工程同步实施，并接入公安机关交通管理部门的指挥监控系统。
条件下的两项义务
-/
def check_25e421d70eb8_10 : Branch := ⟨.dd, "具备条件的", "", "将交通技术监控设备、交通流量采集系统、交通信息发布系统等智能交通安全设备纳入主体工程同步实施", "接入公安机关交通管理部门的指挥监控系统"⟩
theorem rule_25e421d70eb8_10 (e) :
    evaluate check_25e421d70eb8_10 e = .opposed ↔ Violated check_25e421d70eb8_10 e :=
  conflict_iff _ _
example : tests check_25e421d70eb8_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十二条（节选）　对瑶里古镇内历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经浮梁县人民政府城乡规划主管部门会同同级文物主管部门批准，并依照法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_c261f9d6802e_22 : Branch := ⟨.dd, "对瑶里古镇内历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经浮梁县人民政府城乡规划主管部门会同同级文物主管部门批准", "依照法律、法规的规定办理相关手续"⟩
theorem rule_c261f9d6802e_22 (e) :
    evaluate check_c261f9d6802e_22 e = .opposed ↔ Violated check_c261f9d6802e_22 e :=
  conflict_iff _ _
example : tests check_c261f9d6802e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十八条（节选）　经批准在风景名胜区内进行建设活动的，建设单位、施工单位应当制定污染防治和水土保持方案，并采取有效措施保护好施工现场周围的景物、水体、林草植被、野生动物资源和地形地貌；
条件下的两项义务
-/
def check_c261f9d6802e_28 : Branch := ⟨.dd, "经批准在风景名胜区内进行建设活动的", "建设单位、施工单位", "制定污染防治和水土保持方案", "采取有效措施保护好施工现场周围的景物、水体、林草植被、野生动物资源和地形地貌"⟩
theorem rule_c261f9d6802e_28 (e) :
    evaluate check_c261f9d6802e_28 e = .opposed ↔ Violated check_c261f9d6802e_28 e :=
  conflict_iff _ _
example : tests check_c261f9d6802e_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
