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

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第三条（节选）　物业的配套设施设备共用的，应当划定为一个物业管理区域；
分句条件义务
-/
def check_59faf37ad97a_3 : Branch := ⟨.d, "物业的配套设施设备共用的", "", "划定为一个物业管理区域", ""⟩
theorem rule_59faf37ad97a_3 (e) :
    evaluate check_59faf37ad97a_3 e = .opposed ↔ Violated check_59faf37ad97a_3 e :=
  conflict_iff _ _
example : tests check_59faf37ad97a_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第九条（节选）　自然资源主管部门在核发住宅小区建设项目规划许可证时，应当审查建设项目设计方案中相关设施设计指标及其具体位置，并且征求住房和城乡建设主管部门的意见。
条件下的两项义务
-/
def check_59faf37ad97a_9 : Branch := ⟨.dd, "自然资源主管部门在核发住宅小区建设项目规划许可证时", "", "审查建设项目设计方案中相关设施设计指标及其具体位置", "征求住房和城乡建设主管部门的意见"⟩
theorem rule_59faf37ad97a_9 (e) :
    evaluate check_59faf37ad97a_9 e = .opposed ↔ Violated check_59faf37ad97a_9 e :=
  conflict_iff _ _
example : tests check_59faf37ad97a_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第二十三条（节选）　采用网络讨论和投票形式的，应当对业主进行网络实名认证，并接受住房和城乡建设主管部门的监督。
条件下的两项义务
-/
def check_59faf37ad97a_23 : Branch := ⟨.dd, "采用网络讨论和投票形式的", "", "对业主进行网络实名认证", "接受住房和城乡建设主管部门的监督"⟩
theorem rule_59faf37ad97a_23 (e) :
    evaluate check_59faf37ad97a_23 e = .opposed ↔ Violated check_59faf37ad97a_23 e :=
  conflict_iff _ _
example : tests check_59faf37ad97a_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第四十八条（节选）　物业服务企业应当根据物业服务合同约定的标准提供物业服务，不得以成本上涨、收费不足为由降低服务标准。
义务与禁止
-/
def check_59faf37ad97a_48 : Branch := ⟨.db, "", "物业服务企业", "根据物业服务合同约定的标准提供物业服务", "以成本上涨、收费不足为由降低服务标准"⟩
theorem rule_59faf37ad97a_48 (e) :
    evaluate check_59faf37ad97a_48 e = .opposed ↔ Violated check_59faf37ad97a_48 e :=
  conflict_iff _ _
example : tests check_59faf37ad97a_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第七十三条（节选）　不属于本部门职责的，应当及时移交给其他有关部门进行处理，并告知投诉人、举报人。
条件下的两项义务
-/
def check_59faf37ad97a_73 : Branch := ⟨.dd, "不属于本部门职责的", "", "及时移交给其他有关部门进行处理", "告知投诉人、举报人"⟩
theorem rule_59faf37ad97a_73 (e) :
    evaluate check_59faf37ad97a_73 e = .opposed ↔ Violated check_59faf37ad97a_73 e :=
  conflict_iff _ _
example : tests check_59faf37ad97a_73 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第十三条（节选）　任何单位和个人不得侵占、损坏公共体育设施，不得擅自改变公共体育设施的功能和用途。
两项禁止
-/
def check_1d4c3836d242_13 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏公共体育设施", "擅自改变公共体育设施的功能和用途"⟩
theorem rule_1d4c3836d242_13 (e) :
    evaluate check_1d4c3836d242_13 e = .opposed ↔ Violated check_1d4c3836d242_13 e :=
  conflict_iff _ _
example : tests check_1d4c3836d242_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第七条（节选）　在交通干线两侧、工业企业周边等地方建设噪声敏感建筑物的，应当按照相关规定间隔一定距离，并采取减少振动、降低噪声的措施。
条件下的两项义务
-/
def check_8a2ee72a6d2a_7 : Branch := ⟨.dd, "在交通干线两侧、工业企业周边等地方建设噪声敏感建筑物的", "", "按照相关规定间隔一定距离", "采取减少振动、降低噪声的措施"⟩
theorem rule_8a2ee72a6d2a_7 (e) :
    evaluate check_8a2ee72a6d2a_7 e = .opposed ↔ Violated check_8a2ee72a6d2a_7 e :=
  conflict_iff _ _
example : tests check_8a2ee72a6d2a_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十六条（节选）　具有法律、法规规定的撤销或者吊销情形的，交通运输主管部门应当依据相关法律、法规的规定撤销或者吊销网约车驾驶员证、网约车运输证。
分句条件义务
-/
def check_5d7f81370d13_16 : Branch := ⟨.d, "具有法律、法规规定的撤销或者吊销情形的", "交通运输主管部门", "依据相关法律、法规的规定撤销或者吊销网约车驾驶员证、网约车运输证", ""⟩
theorem rule_5d7f81370d13_16 (e) :
    evaluate check_5d7f81370d13_16 e = .opposed ↔ Violated check_5d7f81370d13_16 e :=
  conflict_iff _ _
example : tests check_5d7f81370d13_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第四十三条（节选）　医疗机构对交通事故中的受伤人员应当及时抢救，不得因抢救费用未及时支付而拖延救治或者拒绝救治。
义务与禁止
-/
def check_5d7f81370d13_43 : Branch := ⟨.db, "", "医疗机构对交通事故中的受伤人员", "及时抢救", "因抢救费用未及时支付而拖延救治或者拒绝救治"⟩
theorem rule_5d7f81370d13_43 (e) :
    evaluate check_5d7f81370d13_43 e = .opposed ↔ Violated check_5d7f81370d13_43 e :=
  conflict_iff _ _
example : tests check_5d7f81370d13_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
