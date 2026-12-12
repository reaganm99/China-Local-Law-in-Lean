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

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十八条（节选）　村民委员会发现村民违法自建房屋的，应当立即劝阻，并及时向乡（镇）人民政府报告。
条件下的两项义务
-/
def check_853157b2be41_18 : Branch := ⟨.dd, "村民委员会发现村民违法自建房屋的", "", "立即劝阻", "及时向乡（镇）人民政府报告"⟩
theorem rule_853157b2be41_18 (e) :
    evaluate check_853157b2be41_18 e = .opposed ↔ Violated check_853157b2be41_18 e :=
  conflict_iff _ _
example : tests check_853157b2be41_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十七条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_88a1a68cbcbc_17 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_88a1a68cbcbc_17 (e) :
    evaluate check_88a1a68cbcbc_17 e = .opposed ↔ Violated check_88a1a68cbcbc_17 e :=
  conflict_iff _ _
example : tests check_88a1a68cbcbc_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第六十四条（节选）　公布后，应当及时通过市人民政府公报、网络、报刊、广播、电视等途径向社会公开。
分句条件义务
-/
def check_88a1a68cbcbc_64 : Branch := ⟨.d, "公布后", "", "及时通过市人民政府公报、网络、报刊、广播、电视等途径向社会公开", ""⟩
theorem rule_88a1a68cbcbc_64 (e) :
    evaluate check_88a1a68cbcbc_64 e = .opposed ↔ Violated check_88a1a68cbcbc_64 e :=
  conflict_iff _ _
example : tests check_88a1a68cbcbc_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第十七条（节选）　水表误差率未超过国家规定标准的，用水单位和个人应当承担相关费用。
分句条件义务
-/
def check_f00cbfab531b_17 : Branch := ⟨.d, "水表误差率未超过国家规定标准的", "用水单位和个人", "承担相关费用", ""⟩
theorem rule_f00cbfab531b_17 (e) :
    evaluate check_f00cbfab531b_17 e = .opposed ↔ Violated check_f00cbfab531b_17 e :=
  conflict_iff _ _
example : tests check_f00cbfab531b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第九条（节选）　开发利用城市绿地地下空间的，应当符合国家有关建设规范，不得影响绿化植物正常生长和城市绿地使用功能。
条件下的义务与禁止
-/
def check_6b9dbf899700_9 : Branch := ⟨.db, "开发利用城市绿地地下空间的", "", "符合国家有关建设规范", "影响绿化植物正常生长和城市绿地使用功能"⟩
theorem rule_6b9dbf899700_9 (e) :
    evaluate check_6b9dbf899700_9 e = .opposed ↔ Violated check_6b9dbf899700_9 e :=
  conflict_iff _ _
example : tests check_6b9dbf899700_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第十一条（节选）　市、县（区）行政审批服务管理部门在审批建设工程项目规划方案时，应当依法确定绿化用地面积标准，保障城市绿化用地面积。
分句条件义务
-/
def check_6b9dbf899700_11 : Branch := ⟨.d, "市、县（区）行政审批服务管理部门在审批建设工程项目规划方案时", "", "依法确定绿化用地面积标准，保障城市绿化用地面积", ""⟩
theorem rule_6b9dbf899700_11 (e) :
    evaluate check_6b9dbf899700_11 e = .opposed ↔ Violated check_6b9dbf899700_11 e :=
  conflict_iff _ _
example : tests check_6b9dbf899700_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第十七条（节选）　工程建设项目因特殊原因绿化用地达不到规定标准的，建设单位或者产权单位应当按原审批程序及等值原则（含土地评估价值）报批后在指定区域内异地补建，所需费用由建设单位或者产权单位承担。
分句条件义务
-/
def check_6b9dbf899700_17 : Branch := ⟨.d, "工程建设项目因特殊原因绿化用地达不到规定标准的", "建设单位或者产权单位", "按原审批程序及等值原则（含土地评估价值）报批后在指定区域内异地补建，所需费用由建设单位或者产权单位承担", ""⟩
theorem rule_6b9dbf899700_17 (e) :
    evaluate check_6b9dbf899700_17 e = .opposed ↔ Violated check_6b9dbf899700_17 e :=
  conflict_iff _ _
example : tests check_6b9dbf899700_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第二十八条（节选）　任何单位和个人不得擅自改变绿化用地使用性质，不得破坏城市绿线内的地形、地貌、水体和植被。
两项禁止
-/
def check_6b9dbf899700_28 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变绿化用地使用性质", "破坏城市绿线内的地形、地貌、水体和植被"⟩
theorem rule_6b9dbf899700_28 (e) :
    evaluate check_6b9dbf899700_28 e = .opposed ↔ Violated check_6b9dbf899700_28 e :=
  conflict_iff _ _
example : tests check_6b9dbf899700_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十八条（节选）　煤矿企业解散或者关闭、破产的，应当由煤矿企业出资人或者其上级主管部门负责；
分句条件义务
-/
def check_e7df511470a1_18 : Branch := ⟨.d, "煤矿企业解散或者关闭、破产的", "", "由煤矿企业出资人或者其上级主管部门负责", ""⟩
theorem rule_e7df511470a1_18 (e) :
    evaluate check_e7df511470a1_18 e = .opposed ↔ Violated check_e7df511470a1_18 e :=
  conflict_iff _ _
example : tests check_e7df511470a1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第八条（节选）　利用智能网联汽车开展道路货物运输经营和旅客运输服务的，应当按照有关规定，投保承运人责任保险。
分句条件义务
-/
def check_682d85304e29_8 : Branch := ⟨.d, "利用智能网联汽车开展道路货物运输经营和旅客运输服务的", "", "按照有关规定，投保承运人责任保险", ""⟩
theorem rule_682d85304e29_8 (e) :
    evaluate check_682d85304e29_8 e = .opposed ↔ Violated check_682d85304e29_8 e :=
  conflict_iff _ _
example : tests check_682d85304e29_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三十九条（节选）　物业服务人利用共有部分从事经营活动的，应当将公共收益单独列账，定期公开。
分句条件义务
-/
def check_464a96bedbd1_39 : Branch := ⟨.d, "物业服务人利用共有部分从事经营活动的", "", "将公共收益单独列账，定期公开", ""⟩
theorem rule_464a96bedbd1_39 (e) :
    evaluate check_464a96bedbd1_39 e = .opposed ↔ Violated check_464a96bedbd1_39 e :=
  conflict_iff _ _
example : tests check_464a96bedbd1_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第四十二条（节选）　交接完成后，原物业服务人应当退出物业管理区域；
分句条件义务
-/
def check_464a96bedbd1_42 : Branch := ⟨.d, "交接完成后", "原物业服务人", "退出物业管理区域", ""⟩
theorem rule_464a96bedbd1_42 (e) :
    evaluate check_464a96bedbd1_42 e = .opposed ↔ Violated check_464a96bedbd1_42 e :=
  conflict_iff _ _
example : tests check_464a96bedbd1_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第四十八条（节选）　占用业主共有部分用于停放机动车辆的，不得占用疏散通道、安全出口、消防车通道，不得妨碍行人和其他车辆通行。
条件下的两项禁止
-/
def check_464a96bedbd1_48 : Branch := ⟨.bb, "占用业主共有部分用于停放机动车辆的", "", "占用疏散通道、安全出口、消防车通道", "妨碍行人和其他车辆通行"⟩
theorem rule_464a96bedbd1_48 (e) :
    evaluate check_464a96bedbd1_48 e = .opposed ↔ Violated check_464a96bedbd1_48 e :=
  conflict_iff _ _
example : tests check_464a96bedbd1_48 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第十九条（节选）　对提交的证明、凭证不齐全的，应当一次性告知需要补充的全部内容。
分句条件义务
-/
def check_6d4f4192b9b5_19 : Branch := ⟨.d, "对提交的证明、凭证不齐全的", "", "一次性告知需要补充的全部内容", ""⟩
theorem rule_6d4f4192b9b5_19 (e) :
    evaluate check_6d4f4192b9b5_19 e = .opposed ↔ Violated check_6d4f4192b9b5_19 e :=
  conflict_iff _ _
example : tests check_6d4f4192b9b5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第二十六条（节选）　造成人身伤亡的，电动自行车驾驶人应当立即抢救伤员，并迅速报警。
条件下的两项义务
-/
def check_6d4f4192b9b5_26 : Branch := ⟨.dd, "造成人身伤亡的", "电动自行车驾驶人", "立即抢救伤员", "迅速报警"⟩
theorem rule_6d4f4192b9b5_26 (e) :
    evaluate check_6d4f4192b9b5_26 e = .opposed ↔ Violated check_6d4f4192b9b5_26 e :=
  conflict_iff _ _
example : tests check_6d4f4192b9b5_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第二十一条（节选）　电梯检验、检测机构及其检验、检测人员发现电梯存在严重事故隐患的，应当及时书面告知电梯使用单位，并书面报告电梯所在地市场监督管理部门。
条件下的两项义务
-/
def check_5b0652b90ba5_21 : Branch := ⟨.dd, "电梯检验、检测机构及其检验、检测人员发现电梯存在严重事故隐患的", "", "及时书面告知电梯使用单位", "书面报告电梯所在地市场监督管理部门"⟩
theorem rule_5b0652b90ba5_21 (e) :
    evaluate check_5b0652b90ba5_21 e = .opposed ↔ Violated check_5b0652b90ba5_21 e :=
  conflict_iff _ _
example : tests check_5b0652b90ba5_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第十九条（节选）　编制公共交通规划时，应当征求公众、专业人士和公安机关交通管理部门的意见。
分句条件义务
-/
def check_aaa2613985c0_19 : Branch := ⟨.d, "编制公共交通规划时", "", "征求公众、专业人士和公安机关交通管理部门的意见", ""⟩
theorem rule_aaa2613985c0_19 (e) :
    evaluate check_aaa2613985c0_19 e = .opposed ↔ Violated check_aaa2613985c0_19 e :=
  conflict_iff _ _
example : tests check_aaa2613985c0_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二十三条（节选）　任何单位和个人不得私自改变车辆停放专用场站使用性质，不得在道路和社会公共活动区域擅自设置、安装、摆放阻车装置、车位柱（锁）等交通设施。
两项禁止
-/
def check_aaa2613985c0_23 : Branch := ⟨.bb, "", "任何单位和个人", "私自改变车辆停放专用场站使用性质", "在道路和社会公共活动区域擅自设置、安装、摆放阻车装置、车位柱（锁）等交通设施"⟩
theorem rule_aaa2613985c0_23 (e) :
    evaluate check_aaa2613985c0_23 e = .opposed ↔ Violated check_aaa2613985c0_23 e :=
  conflict_iff _ _
example : tests check_aaa2613985c0_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十四条（节选）　涉及营运车辆的，应当同时通知市人民政府有关行政管理部门。
分句条件义务
-/
def check_aaa2613985c0_34 : Branch := ⟨.d, "涉及营运车辆的", "", "同时通知市人民政府有关行政管理部门", ""⟩
theorem rule_aaa2613985c0_34 (e) :
    evaluate check_aaa2613985c0_34 e = .opposed ↔ Violated check_aaa2613985c0_34 e :=
  conflict_iff _ _
example : tests check_aaa2613985c0_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十六条（节选）　医疗机构对交通事故中的受伤人员应当及时抢救，不得因抢救费用未及时支付而拖延救治。
义务与禁止
-/
def check_aaa2613985c0_36 : Branch := ⟨.db, "", "医疗机构对交通事故中的受伤人员", "及时抢救", "因抢救费用未及时支付而拖延救治"⟩
theorem rule_aaa2613985c0_36 (e) :
    evaluate check_aaa2613985c0_36 e = .opposed ↔ Violated check_aaa2613985c0_36 e :=
  conflict_iff _ _
example : tests check_aaa2613985c0_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第四十四条（节选）　擅自在道路和社会公共活动区域安装、摆放阻车装置、车位柱（锁）等交通设施的，有关部门应当责令行为人排除妨碍；
分句条件义务
-/
def check_aaa2613985c0_44 : Branch := ⟨.d, "擅自在道路和社会公共活动区域安装、摆放阻车装置、车位柱（锁）等交通设施的", "有关部门", "责令行为人排除妨碍", ""⟩
theorem rule_aaa2613985c0_44 (e) :
    evaluate check_aaa2613985c0_44 e = .opposed ↔ Violated check_aaa2613985c0_44 e :=
  conflict_iff _ _
example : tests check_aaa2613985c0_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第二十一条（节选）　因不可抗力因素影响正常供热的，供热企业应当及时向市、县人民政府及其供热行政主管部门报告，并向社会公告。
条件下的两项义务
-/
def check_574e8e95fe28_21 : Branch := ⟨.dd, "因不可抗力因素影响正常供热的", "供热企业", "及时向市、县人民政府及其供热行政主管部门报告", "向社会公告"⟩
theorem rule_574e8e95fe28_21 (e) :
    evaluate check_574e8e95fe28_21 e = .opposed ↔ Violated check_574e8e95fe28_21 e :=
  conflict_iff _ _
example : tests check_574e8e95fe28_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
