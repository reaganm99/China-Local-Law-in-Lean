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

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二十四条（节选）　临时占用造成政府投资建设的城市绿地损失的，应当按照规定缴纳城市绿化补偿费；
分句条件义务
-/
def check_76c62f684cd1_24 : Branch := ⟨.d, "临时占用造成政府投资建设的城市绿地损失的", "", "按照规定缴纳城市绿化补偿费", ""⟩
theorem rule_76c62f684cd1_24 (e) :
    evaluate check_76c62f684cd1_24 e = .opposed ↔ Violated check_76c62f684cd1_24 e :=
  conflict_iff _ _
example : tests check_76c62f684cd1_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第二十三条（节选）　企业事业单位和其他生产经营者的自动监测设备因故障或者检修暂停运行的，应当在二十四小时内向生态环境主管部门报告，并启动人工监测等方式对大气污染物排放状况进行监测。
条件下的两项义务
-/
def check_ff0cf2901f4f_23 : Branch := ⟨.dd, "企业事业单位和其他生产经营者的自动监测设备因故障或者检修暂停运行的", "", "在二十四小时内向生态环境主管部门报告", "启动人工监测等方式对大气污染物排放状况进行监测"⟩
theorem rule_ff0cf2901f4f_23 (e) :
    evaluate check_ff0cf2901f4f_23 e = .opposed ↔ Violated check_ff0cf2901f4f_23 e :=
  conflict_iff _ _
example : tests check_ff0cf2901f4f_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十五条（节选）　任何单位和个人不得擅自改变居家养老服务设施的用途，不得侵占、损害或者擅自拆除居家养老服务设施。
两项禁止
-/
def check_1c4d12b4644d_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变居家养老服务设施的用途", "侵占、损害或者擅自拆除居家养老服务设施"⟩
theorem rule_1c4d12b4644d_15 (e) :
    evaluate check_1c4d12b4644d_15 e = .opposed ↔ Violated check_1c4d12b4644d_15 e :=
  conflict_iff _ _
example : tests check_1c4d12b4644d_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十一条（节选）　遇行人正在通过人行横道时，应当停车让行；
分句条件义务
-/
def check_801df106f9dd_11 : Branch := ⟨.d, "遇行人正在通过人行横道时", "", "停车让行", ""⟩
theorem rule_801df106f9dd_11 (e) :
    evaluate check_801df106f9dd_11 e = .opposed ↔ Violated check_801df106f9dd_11 e :=
  conflict_iff _ _
example : tests check_801df106f9dd_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十八条（节选）　属于违法行为的，应当及时报告有关部门，并协助取证。
条件下的两项义务
-/
def check_801df106f9dd_28 : Branch := ⟨.dd, "属于违法行为的", "", "及时报告有关部门", "协助取证"⟩
theorem rule_801df106f9dd_28 (e) :
    evaluate check_801df106f9dd_28 e = .opposed ↔ Violated check_801df106f9dd_28 e :=
  conflict_iff _ _
example : tests check_801df106f9dd_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第四条（节选）　发现水环境违法行为的，应当予以制止；
分句条件义务
-/
def check_9e23f9250b2d_4 : Branch := ⟨.d, "发现水环境违法行为的", "", "予以制止", ""⟩
theorem rule_9e23f9250b2d_4 (e) :
    evaluate check_9e23f9250b2d_4 e = .opposed ↔ Violated check_9e23f9250b2d_4 e :=
  conflict_iff _ _
example : tests check_9e23f9250b2d_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第十条（节选）　省水污染物排放标准没有规定的，应当符合国家标准。
分句条件义务
-/
def check_9e23f9250b2d_10 : Branch := ⟨.d, "省水污染物排放标准没有规定的", "", "符合国家标准", ""⟩
theorem rule_9e23f9250b2d_10 (e) :
    evaluate check_9e23f9250b2d_10 e = .opposed ↔ Violated check_9e23f9250b2d_10 e :=
  conflict_iff _ _
example : tests check_9e23f9250b2d_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十七条（节选）　建设工程完成后，应当及时恢复原海绵城市设施；
分句条件义务
-/
def check_bc4afa78558e_17 : Branch := ⟨.d, "建设工程完成后", "", "及时恢复原海绵城市设施", ""⟩
theorem rule_bc4afa78558e_17 (e) :
    evaluate check_bc4afa78558e_17 e = .opposed ↔ Violated check_bc4afa78558e_17 e :=
  conflict_iff _ _
example : tests check_bc4afa78558e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第九条（节选）　生猪屠宰企业应当对金华两头乌猪与其他猪进行分别屠宰、分割，不得交叉。
义务与禁止
-/
def check_35b2ebe6b803_9 : Branch := ⟨.db, "", "生猪屠宰企业", "对金华两头乌猪与其他猪进行分别屠宰、分割", "交叉"⟩
theorem rule_35b2ebe6b803_9 (e) :
    evaluate check_35b2ebe6b803_9 e = .opposed ↔ Violated check_35b2ebe6b803_9 e :=
  conflict_iff _ _
example : tests check_35b2ebe6b803_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十条（节选）　采用传统工艺生产制作火腿的，应当于每年立冬至次年立春期间投料腌制，按照原料选择、腿坯修割、上盐腌制、洗晒整形、上架发酵、落架分级、堆叠后熟、成品检验等工序组织生产。
分句条件义务
-/
def check_35b2ebe6b803_10 : Branch := ⟨.d, "采用传统工艺生产制作火腿的", "", "于每年立冬至次年立春期间投料腌制，按照原料选择、腿坯修割、上盐腌制、洗晒整形、上架发酵、落架分级、堆叠后熟、成品检验等工序组织生产", ""⟩
theorem rule_35b2ebe6b803_10 (e) :
    evaluate check_35b2ebe6b803_10 e = .opposed ↔ Violated check_35b2ebe6b803_10 e :=
  conflict_iff _ _
example : tests check_35b2ebe6b803_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第二十三条（节选）　物业服务区域尚未成立业主大会的，物业管理委员会应当组织业主依法决定有关共有和共同管理权利的重大事项，并临时代为履行业主委员会的职责。
条件下的两项义务
-/
def check_9d30557dfcb1_23 : Branch := ⟨.dd, "物业服务区域尚未成立业主大会的", "物业管理委员会", "组织业主依法决定有关共有和共同管理权利的重大事项", "临时代为履行业主委员会的职责"⟩
theorem rule_9d30557dfcb1_23 (e) :
    evaluate check_9d30557dfcb1_23 e = .opposed ↔ Violated check_9d30557dfcb1_23 e :=
  conflict_iff _ _
example : tests check_9d30557dfcb1_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第十条（节选）　电梯安装、改造或者修理的，施工单位应当于施工前将拟施工的时间、地点和内容以及施工单位名称、施工人员资质等情况告知市特种设备安全监督管理部门；
分句条件义务
-/
def check_d935fa7b2b65_10 : Branch := ⟨.d, "电梯安装、改造或者修理的", "施工单位", "于施工前将拟施工的时间、地点和内容以及施工单位名称、施工人员资质等情况告知市特种设备安全监督管理部门", ""⟩
theorem rule_d935fa7b2b65_10 (e) :
    evaluate check_d935fa7b2b65_10 e = .opposed ↔ Violated check_d935fa7b2b65_10 e :=
  conflict_iff _ _
example : tests check_d935fa7b2b65_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第十五条（节选）　在轨道交通车站、列车车厢等设备设施范围内拍摄电影、电视、广告或者进行商业宣传、销售活动的，应当经轨道交通运营单位同意，不得影响轨道交通运营秩序。
条件下的义务与禁止
-/
def check_f0df844969d1_15 : Branch := ⟨.db, "在轨道交通车站、列车车厢等设备设施范围内拍摄电影、电视、广告或者进行商业宣传、销售活动的", "", "经轨道交通运营单位同意", "影响轨道交通运营秩序"⟩
theorem rule_f0df844969d1_15 (e) :
    evaluate check_f0df844969d1_15 e = .opposed ↔ Violated check_f0df844969d1_15 e :=
  conflict_iff _ _
example : tests check_f0df844969d1_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第十六条（节选）　轨道交通运营单位应当执行市人民政府确定的票价和特殊人群的乘车优惠，不得擅自调整。
义务与禁止
-/
def check_f0df844969d1_16 : Branch := ⟨.db, "", "轨道交通运营单位", "执行市人民政府确定的票价和特殊人群的乘车优惠", "擅自调整"⟩
theorem rule_f0df844969d1_16 (e) :
    evaluate check_f0df844969d1_16 e = .opposed ↔ Violated check_f0df844969d1_16 e :=
  conflict_iff _ _
example : tests check_f0df844969d1_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
