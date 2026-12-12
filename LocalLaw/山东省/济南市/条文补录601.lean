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

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十六条（节选）　对于需要市人民政府协调解决的，应当形成专题报告报市人民政府研究处理。
分句条件义务
-/
def check_55188a4fd589_26 : Branch := ⟨.d, "对于需要市人民政府协调解决的", "", "形成专题报告报市人民政府研究处理", ""⟩
theorem rule_55188a4fd589_26 (e) :
    evaluate check_55188a4fd589_26 e = .opposed ↔ Violated check_55188a4fd589_26 e :=
  conflict_iff _ _
example : tests check_55188a4fd589_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十四条（节选）　市人大常委会审议重大事项时，提出议案或者报告的机关负责人、联名提出议案的代表应当到会，并对常委会组成人员提出的询问作出答复。
条件下的两项义务
-/
def check_a7862a613140_14 : Branch := ⟨.dd, "市人大常委会审议重大事项时", "提出议案或者报告的机关负责人、联名提出议案的代表", "到会", "对常委会组成人员提出的询问作出答复"⟩
theorem rule_a7862a613140_14 (e) :
    evaluate check_a7862a613140_14 e = .opposed ↔ Violated check_a7862a613140_14 e :=
  conflict_iff _ _
example : tests check_a7862a613140_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第三十条（节选）　对拒不执行有关赡养费、抚养费判决或者裁定的，人民法院应当依法强制执行。
分句条件义务
-/
def check_a7c6648bb08a_30 : Branch := ⟨.d, "对拒不执行有关赡养费、抚养费判决或者裁定的", "人民法院", "依法强制执行", ""⟩
theorem rule_a7c6648bb08a_30 (e) :
    evaluate check_a7c6648bb08a_30 e = .opposed ↔ Violated check_a7c6648bb08a_30 e :=
  conflict_iff _ _
example : tests check_a7c6648bb08a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十四条（节选）　停车供需矛盾突出、确需设置的，应当符合城市交通管理和市容管理的相关规定，并依法办理相关手续。
条件下的两项义务
-/
def check_097c51d32d21_24 : Branch := ⟨.dd, "停车供需矛盾突出、确需设置的", "", "符合城市交通管理和市容管理的相关规定", "依法办理相关手续"⟩
theorem rule_097c51d32d21_24 (e) :
    evaluate check_097c51d32d21_24 e = .opposed ↔ Violated check_097c51d32d21_24 e :=
  conflict_iff _ _
example : tests check_097c51d32d21_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十八条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县（区）住房和城乡建设主管部门会同同级自然资源和规划、文物主管部门批准，并依照有关法律、法规规定办理相关手续。
条件下的两项义务
-/
def check_bf198918c95b_38 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县（区）住房和城乡建设主管部门会同同级自然资源和规划、文物主管部门批准", "依照有关法律、法规规定办理相关手续"⟩
theorem rule_bf198918c95b_38 (e) :
    evaluate check_bf198918c95b_38 e = .opposed ↔ Violated check_bf198918c95b_38 e :=
  conflict_iff _ _
example : tests check_bf198918c95b_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三十二条（节选）　工程分期施工的，应当在每期工程竣工的同时设置完成相应的地名标志。
分句条件义务
-/
def check_d29f06259dff_32 : Branch := ⟨.d, "工程分期施工的", "", "在每期工程竣工的同时设置完成相应的地名标志", ""⟩
theorem rule_d29f06259dff_32 (e) :
    evaluate check_d29f06259dff_32 e = .opposed ↔ Violated check_d29f06259dff_32 e :=
  conflict_iff _ _
example : tests check_d29f06259dff_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三十九条（节选）　城乡规划主管部门核发建设用地规划许可证时，应当向建设单位或者个人出具建设工程规划设计要求，作为建设工程设计方案的编制依据；
分句条件义务
-/
def check_e171b07aa5df_39 : Branch := ⟨.d, "城乡规划主管部门核发建设用地规划许可证时", "", "向建设单位或者个人出具建设工程规划设计要求，作为建设工程设计方案的编制依据", ""⟩
theorem rule_e171b07aa5df_39 (e) :
    evaluate check_e171b07aa5df_39 e = .opposed ↔ Violated check_e171b07aa5df_39 e :=
  conflict_iff _ _
example : tests check_e171b07aa5df_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十五条（节选）　新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的，应当按照法律、法规、规章的规定和国家标准、技术规范合理退让规划控制线；
分句条件义务
-/
def check_e171b07aa5df_55 : Branch := ⟨.d, "新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的", "", "按照法律、法规、规章的规定和国家标准、技术规范合理退让规划控制线", ""⟩
theorem rule_e171b07aa5df_55 (e) :
    evaluate check_e171b07aa5df_55 e = .opposed ↔ Violated check_e171b07aa5df_55 e :=
  conflict_iff _ _
example : tests check_e171b07aa5df_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十二条（节选）　城市管理行政执法部门发现违法建设涉及违反土地管理法律、法规的，应当告知国土资源主管部门依法查处；
分句条件义务
-/
def check_e171b07aa5df_82 : Branch := ⟨.d, "城市管理行政执法部门发现违法建设涉及违反土地管理法律、法规的", "", "告知国土资源主管部门依法查处", ""⟩
theorem rule_e171b07aa5df_82 (e) :
    evaluate check_e171b07aa5df_82 e = .opposed ↔ Violated check_e171b07aa5df_82 e :=
  conflict_iff _ _
example : tests check_e171b07aa5df_82 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十三条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_e171b07aa5df_83 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_e171b07aa5df_83 (e) :
    evaluate check_e171b07aa5df_83 e = .opposed ↔ Violated check_e171b07aa5df_83 e :=
  conflict_iff _ _
example : tests check_e171b07aa5df_83 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第九条（节选）　新住宅区开发和旧城区改造时，应当根据学生就近入学的规定，规划配套建设或者改建扩建中小学校。
分句条件义务
-/
def check_321077a1d650_9 : Branch := ⟨.d, "新住宅区开发和旧城区改造时", "", "根据学生就近入学的规定，规划配套建设或者改建扩建中小学校", ""⟩
theorem rule_321077a1d650_9 (e) :
    evaluate check_321077a1d650_9 e = .opposed ↔ Violated check_321077a1d650_9 e :=
  conflict_iff _ _
example : tests check_321077a1d650_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十条（节选）　工程竣工后，建设行政主管部门、规划管理部门应当会同教育行政部门进行验收；
分句条件义务
-/
def check_321077a1d650_10 : Branch := ⟨.d, "工程竣工后", "建设行政主管部门、规划管理部门", "会同教育行政部门进行验收", ""⟩
theorem rule_321077a1d650_10 (e) :
    evaluate check_321077a1d650_10 e = .opposed ↔ Violated check_321077a1d650_10 e :=
  conflict_iff _ _
example : tests check_321077a1d650_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十四条（节选）　有关部门对当事人给予处罚时，应当制作行政处罚决定书；
分句条件义务
-/
def check_321077a1d650_24 : Branch := ⟨.d, "有关部门对当事人给予处罚时", "", "制作行政处罚决定书", ""⟩
theorem rule_321077a1d650_24 (e) :
    evaluate check_321077a1d650_24 e = .opposed ↔ Violated check_321077a1d650_24 e :=
  conflict_iff _ _
example : tests check_321077a1d650_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十一条（节选）　水质异常时，应当立即清洗消毒；
分句条件义务
-/
def check_9af1d8333214_31 : Branch := ⟨.d, "水质异常时", "", "立即清洗消毒", ""⟩
theorem rule_9af1d8333214_31 (e) :
    evaluate check_9af1d8333214_31 e = .opposed ↔ Violated check_9af1d8333214_31 e :=
  conflict_iff _ _
example : tests check_9af1d8333214_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十条（节选）　规划主管部门在编制控制性详细规划和修建性详细规划时，应当根据地块开发强度、人口指标、城市公共交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共交通设施的布局和规模。
分句条件义务
-/
def check_480ef3e46de0_10 : Branch := ⟨.d, "规划主管部门在编制控制性详细规划和修建性详细规划时", "", "根据地块开发强度、人口指标、城市公共交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共交通设施的布局和规模", ""⟩
theorem rule_480ef3e46de0_10 (e) :
    evaluate check_480ef3e46de0_10 e = .opposed ↔ Violated check_480ef3e46de0_10 e :=
  conflict_iff _ _
example : tests check_480ef3e46de0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十六条（节选）　新建、改建城市道路时，应当按照规划要求和技术规范，修建公交港湾式停靠站。
分句条件义务
-/
def check_480ef3e46de0_16 : Branch := ⟨.d, "新建、改建城市道路时", "", "按照规划要求和技术规范，修建公交港湾式停靠站", ""⟩
theorem rule_480ef3e46de0_16 (e) :
    evaluate check_480ef3e46de0_16 e = .opposed ↔ Violated check_480ef3e46de0_16 e :=
  conflict_iff _ _
example : tests check_480ef3e46de0_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第二十九条（节选）　公交车辆在运营中发生故障不能正常运行时，司乘人员应当主动向乘客说明原因，并安排改乘同线路、同方向车辆。
条件下的两项义务
-/
def check_480ef3e46de0_29 : Branch := ⟨.dd, "公交车辆在运营中发生故障不能正常运行时", "司乘人员", "主动向乘客说明原因", "安排改乘同线路、同方向车辆"⟩
theorem rule_480ef3e46de0_29 (e) :
    evaluate check_480ef3e46de0_29 e = .opposed ↔ Violated check_480ef3e46de0_29 e :=
  conflict_iff _ _
example : tests check_480ef3e46de0_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第十五条（节选）　城镇道路两侧建筑物需要进行外部装修或者改建临街门窗的，应当符合城镇容貌标准，并依法办理相关手续。
条件下的两项义务
-/
def check_62465ef20e47_15 : Branch := ⟨.dd, "城镇道路两侧建筑物需要进行外部装修或者改建临街门窗的", "", "符合城镇容貌标准", "依法办理相关手续"⟩
theorem rule_62465ef20e47_15 (e) :
    evaluate check_62465ef20e47_15 e = .opposed ↔ Violated check_62465ef20e47_15 e :=
  conflict_iff _ _
example : tests check_62465ef20e47_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十四条（节选）　因施工损坏城市道路及其他公共设施的，应当及时修复。
分句条件义务
-/
def check_62465ef20e47_24 : Branch := ⟨.d, "因施工损坏城市道路及其他公共设施的", "", "及时修复", ""⟩
theorem rule_62465ef20e47_24 (e) :
    evaluate check_62465ef20e47_24 e = .opposed ↔ Violated check_62465ef20e47_24 e :=
  conflict_iff _ _
example : tests check_62465ef20e47_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十九条（节选）　竣工后，应当及时清理和平整场地。
分句条件义务
-/
def check_62465ef20e47_29 : Branch := ⟨.d, "竣工后", "", "及时清理和平整场地", ""⟩
theorem rule_62465ef20e47_29 (e) :
    evaluate check_62465ef20e47_29 e = .opposed ↔ Violated check_62465ef20e47_29 e :=
  conflict_iff _ _
example : tests check_62465ef20e47_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十一条（节选）　出现损坏的，应当及时维修或者更换。
分句条件义务
-/
def check_62465ef20e47_41 : Branch := ⟨.d, "出现损坏的", "", "及时维修或者更换", ""⟩
theorem rule_62465ef20e47_41 (e) :
    evaluate check_62465ef20e47_41 e = .opposed ↔ Violated check_62465ef20e47_41 e :=
  conflict_iff _ _
example : tests check_62465ef20e47_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十条（节选）　城市更新涉及集体土地征收的，市、区县人民政府应当依照土地管理相关法律、法规、规章的规定，开展土地征收工作。
分句条件义务
-/
def check_ee104240cedd_30 : Branch := ⟨.d, "城市更新涉及集体土地征收的", "市、区县人民政府", "依照土地管理相关法律、法规、规章的规定，开展土地征收工作", ""⟩
theorem rule_ee104240cedd_30 (e) :
    evaluate check_ee104240cedd_30 e = .opposed ↔ Violated check_ee104240cedd_30 e :=
  conflict_iff _ _
example : tests check_ee104240cedd_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十一条（节选）　城市轨道交通规划报请批准前，应当组织开展泉水环境影响评价，并作为环境影响评价的重要内容。
条件下的两项义务
-/
def check_43b306a64e48_11 : Branch := ⟨.dd, "城市轨道交通规划报请批准前", "", "组织开展泉水环境影响评价", "作为环境影响评价的重要内容"⟩
theorem rule_43b306a64e48_11 (e) :
    evaluate check_43b306a64e48_11 e = .opposed ↔ Violated check_43b306a64e48_11 e :=
  conflict_iff _ _
example : tests check_43b306a64e48_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十八条（节选）　城市轨道交通项目立项前，城市轨道交通经营单位应当对轨道交通建设项目进行地质勘探，开展泉水环境影响评价。
分句条件义务
-/
def check_43b306a64e48_18 : Branch := ⟨.d, "城市轨道交通项目立项前", "城市轨道交通经营单位", "对轨道交通建设项目进行地质勘探，开展泉水环境影响评价", ""⟩
theorem rule_43b306a64e48_18 (e) :
    evaluate check_43b306a64e48_18 e = .opposed ↔ Violated check_43b306a64e48_18 e :=
  conflict_iff _ _
example : tests check_43b306a64e48_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十三条（节选）　因融合建设造成损失的，城市轨道交通经营单位应当依法予以赔偿。
分句条件义务
-/
def check_43b306a64e48_23 : Branch := ⟨.d, "因融合建设造成损失的", "城市轨道交通经营单位", "依法予以赔偿", ""⟩
theorem rule_43b306a64e48_23 (e) :
    evaluate check_43b306a64e48_23 e = .opposed ↔ Violated check_43b306a64e48_23 e :=
  conflict_iff _ _
example : tests check_43b306a64e48_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第四十条（节选）　城市轨道交通经营单位应当按照规定的线路、时间、站点运营，不得无故暂停、终止部分区段或者整条线路的运营。
义务与禁止
-/
def check_43b306a64e48_40 : Branch := ⟨.db, "", "城市轨道交通经营单位", "按照规定的线路、时间、站点运营", "无故暂停、终止部分区段或者整条线路的运营"⟩
theorem rule_43b306a64e48_40 (e) :
    evaluate check_43b306a64e48_40 e = .opposed ↔ Violated check_43b306a64e48_40 e :=
  conflict_iff _ _
example : tests check_43b306a64e48_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十条（节选）　在选拔领导干部时，应当重视妇女组织的推荐意见。
分句条件义务
-/
def check_579dbfe4c4c3_10 : Branch := ⟨.d, "在选拔领导干部时", "", "重视妇女组织的推荐意见", ""⟩
theorem rule_579dbfe4c4c3_10 (e) :
    evaluate check_579dbfe4c4c3_10 e = .opposed ↔ Violated check_579dbfe4c4c3_10 e :=
  conflict_iff _ _
example : tests check_579dbfe4c4c3_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十七条（节选）　女职工在孕期、产期、哺乳期期间，用人单位不得违约变更其工作岗位或者降低其工资和福利待遇，不得单方解除或者终止劳动（聘用）合同。
条件下的两项禁止
-/
def check_579dbfe4c4c3_17 : Branch := ⟨.bb, "女职工在孕期、产期、哺乳期期间", "用人单位", "违约变更其工作岗位或者降低其工资和福利待遇", "单方解除或者终止劳动（聘用）合同"⟩
theorem rule_579dbfe4c4c3_17 (e) :
    evaluate check_579dbfe4c4c3_17 e = .opposed ↔ Violated check_579dbfe4c4c3_17 e :=
  conflict_iff _ _
example : tests check_579dbfe4c4c3_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十八条（节选）　工业企业新建、扩建、改建生产工作用房时，应当按照国家有关工业企业设计标准，配备女职工劳动安全卫生设施。
分句条件义务
-/
def check_579dbfe4c4c3_18 : Branch := ⟨.d, "工业企业新建、扩建、改建生产工作用房时", "", "按照国家有关工业企业设计标准，配备女职工劳动安全卫生设施", ""⟩
theorem rule_579dbfe4c4c3_18 (e) :
    evaluate check_579dbfe4c4c3_18 e = .opposed ↔ Violated check_579dbfe4c4c3_18 e :=
  conflict_iff _ _
example : tests check_579dbfe4c4c3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十七条（节选）　公安部门接到报警后，应当及时出警并依法处理；
分句条件义务
-/
def check_579dbfe4c4c3_27 : Branch := ⟨.d, "公安部门接到报警后", "", "及时出警并依法处理", ""⟩
theorem rule_579dbfe4c4c3_27 (e) :
    evaluate check_579dbfe4c4c3_27 e = .opposed ↔ Violated check_579dbfe4c4c3_27 e :=
  conflict_iff _ _
example : tests check_579dbfe4c4c3_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_4ffb1ac4cf33_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_4ffb1ac4cf33_3 (e) :
    evaluate check_4ffb1ac4cf33_3 e = .opposed ↔ Violated check_4ffb1ac4cf33_3 e :=
  conflict_iff _ _
example : tests check_4ffb1ac4cf33_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十七条（节选）　任何组织或者个人不得在宗教活动场所外或者经批准的临时活动地点外传教，不得为违法宗教活动提供场所、设施、资金、交通等方面的便利和条件。
两项禁止
-/
def check_4ffb1ac4cf33_17 : Branch := ⟨.bb, "", "任何组织或者个人", "在宗教活动场所外或者经批准的临时活动地点外传教", "为违法宗教活动提供场所、设施、资金、交通等方面的便利和条件"⟩
theorem rule_4ffb1ac4cf33_17 (e) :
    evaluate check_4ffb1ac4cf33_17 e = .opposed ↔ Violated check_4ffb1ac4cf33_17 e :=
  conflict_iff _ _
example : tests check_4ffb1ac4cf33_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十三条（节选）　在山体保护范围内依法进行建设的，应当采取措施将山体破坏控制到最低限度，并及时修复治理。
条件下的两项义务
-/
def check_f1add642c296_23 : Branch := ⟨.dd, "在山体保护范围内依法进行建设的", "", "采取措施将山体破坏控制到最低限度", "及时修复治理"⟩
theorem rule_f1add642c296_23 (e) :
    evaluate check_f1add642c296_23 e = .opposed ↔ Violated check_f1add642c296_23 e :=
  conflict_iff _ _
example : tests check_f1add642c296_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第九条（节选）　企业、事业单位、机关、社会团体和其他组织有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_8565113714bb_9 : Branch := ⟨.d, "企业、事业单位、机关、社会团体和其他组织有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_8565113714bb_9 (e) :
    evaluate check_8565113714bb_9 e = .opposed ↔ Violated check_8565113714bb_9 e :=
  conflict_iff _ _
example : tests check_8565113714bb_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二十三条（节选）　毗邻市政设施的新建、改建、扩建建设项目可能影响市政设施安全的，建设单位应当在开工前与市政设施维护管理单位共同制定保护方案，并采取相应的安全防护措施。
条件下的两项义务
-/
def check_1d68ba7b3e30_23 : Branch := ⟨.dd, "毗邻市政设施的新建、改建、扩建建设项目可能影响市政设施安全的", "建设单位", "在开工前与市政设施维护管理单位共同制定保护方案", "采取相应的安全防护措施"⟩
theorem rule_1d68ba7b3e30_23 (e) :
    evaluate check_1d68ba7b3e30_23 e = .opposed ↔ Violated check_1d68ba7b3e30_23 e :=
  conflict_iff _ _
example : tests check_1d68ba7b3e30_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四十条（节选）　在城市道路上设置井盖设施的，应当标明产权单位和维护管理单位，并具备防坠落、防盗窃、防沉降、防异响功能。
条件下的两项义务
-/
def check_1d68ba7b3e30_40 : Branch := ⟨.dd, "在城市道路上设置井盖设施的", "", "标明产权单位和维护管理单位", "具备防坠落、防盗窃、防沉降、防异响功能"⟩
theorem rule_1d68ba7b3e30_40 (e) :
    evaluate check_1d68ba7b3e30_40 e = .opposed ↔ Violated check_1d68ba7b3e30_40 e :=
  conflict_iff _ _
example : tests check_1d68ba7b3e30_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四十三条（节选）　存在安全隐患但尚未构成危桥的，应当采取加固等安全措施并设置警示标识。
分句条件义务
-/
def check_1d68ba7b3e30_43 : Branch := ⟨.d, "存在安全隐患但尚未构成危桥的", "", "采取加固等安全措施并设置警示标识", ""⟩
theorem rule_1d68ba7b3e30_43 (e) :
    evaluate check_1d68ba7b3e30_43 e = .opposed ↔ Violated check_1d68ba7b3e30_43 e :=
  conflict_iff _ _
example : tests check_1d68ba7b3e30_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十三条（节选）　无法拆除的，应当封填管道及其检查井，并依法报送相关档案资料。
条件下的两项义务
-/
def check_1d68ba7b3e30_53 : Branch := ⟨.dd, "无法拆除的", "", "封填管道及其检查井", "依法报送相关档案资料"⟩
theorem rule_1d68ba7b3e30_53 (e) :
    evaluate check_1d68ba7b3e30_53 e = .opposed ↔ Violated check_1d68ba7b3e30_53 e :=
  conflict_iff _ _
example : tests check_1d68ba7b3e30_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十二条（节选）　在城区河道内填堵原有河道沟叉、注水湖塘洼淀和废除原有防洪围堤的，应当经过市市政设施主管部门审查，并报同级人民政府批准。
条件下的两项义务
-/
def check_1d68ba7b3e30_62 : Branch := ⟨.dd, "在城区河道内填堵原有河道沟叉、注水湖塘洼淀和废除原有防洪围堤的", "", "经过市市政设施主管部门审查", "报同级人民政府批准"⟩
theorem rule_1d68ba7b3e30_62 (e) :
    evaluate check_1d68ba7b3e30_62 e = .opposed ↔ Violated check_1d68ba7b3e30_62 e :=
  conflict_iff _ _
example : tests check_1d68ba7b3e30_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十八条（节选）　因工程建设需要迁移、拆除城市功能照明设施的，建设单位应当与城市功能照明设施维护管理单位协商签订迁移、拆除协议，并承担新建、改建和采取临时措施的费用。
条件下的两项义务
-/
def check_1d68ba7b3e30_68 : Branch := ⟨.dd, "因工程建设需要迁移、拆除城市功能照明设施的", "建设单位", "与城市功能照明设施维护管理单位协商签订迁移、拆除协议", "承担新建、改建和采取临时措施的费用"⟩
theorem rule_1d68ba7b3e30_68 (e) :
    evaluate check_1d68ba7b3e30_68 e = .opposed ↔ Violated check_1d68ba7b3e30_68 e :=
  conflict_iff _ _
example : tests check_1d68ba7b3e30_68 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十三条（节选）　确需变更的，应当按照原批准程序办理手续。
分句条件义务
-/
def check_3dd15d4afca7_13 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序办理手续", ""⟩
theorem rule_3dd15d4afca7_13 (e) :
    evaluate check_3dd15d4afca7_13 e = .opposed ↔ Violated check_3dd15d4afca7_13 e :=
  conflict_iff _ _
example : tests check_3dd15d4afca7_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十一条（节选）　属于坡屋顶的，不得超过屋檐设置。
分句条件禁止
-/
def check_3dd15d4afca7_31 : Branch := ⟨.b, "属于坡屋顶的", "", "超过屋檐设置", ""⟩
theorem rule_3dd15d4afca7_31 (e) :
    evaluate check_3dd15d4afca7_31 e = .opposed ↔ Violated check_3dd15d4afca7_31 e :=
  conflict_iff _ _
example : tests check_3dd15d4afca7_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十三条（节选）　涉及地名的，应当使用标准地名。
分句条件义务
-/
def check_3dd15d4afca7_33 : Branch := ⟨.d, "涉及地名的", "", "使用标准地名", ""⟩
theorem rule_3dd15d4afca7_33 (e) :
    evaluate check_3dd15d4afca7_33 e = .opposed ↔ Violated check_3dd15d4afca7_33 e :=
  conflict_iff _ _
example : tests check_3dd15d4afca7_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十四条（节选）　发布医疗、药品、医疗器械、农药、兽药、保健食品、特殊医学用途配方食品和农业转基因生物等户外广告的，应当在发布前由广告审查机关依法对广告内容进行审查；
分句条件义务
-/
def check_3dd15d4afca7_34 : Branch := ⟨.d, "发布医疗、药品、医疗器械、农药、兽药、保健食品、特殊医学用途配方食品和农业转基因生物等户外广告的", "", "在发布前由广告审查机关依法对广告内容进行审查", ""⟩
theorem rule_3dd15d4afca7_34 (e) :
    evaluate check_3dd15d4afca7_34 e = .opposed ↔ Violated check_3dd15d4afca7_34 e :=
  conflict_iff _ _
example : tests check_3dd15d4afca7_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第十八条（节选）　确因身体残障或者年老行动不便等原因不能到房屋登记机构领取的，房屋登记机构应当直接送达；
分句条件义务
-/
def check_94a182d77e32_18 : Branch := ⟨.d, "确因身体残障或者年老行动不便等原因不能到房屋登记机构领取的", "房屋登记机构", "直接送达", ""⟩
theorem rule_94a182d77e32_18 (e) :
    evaluate check_94a182d77e32_18 e = .opposed ↔ Violated check_94a182d77e32_18 e :=
  conflict_iff _ _
example : tests check_94a182d77e32_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十四条（节选）　实施专项督导发现重大问题时，应当向本级人民政府报告教育督导结论，提出意见和建议。
分句条件义务
-/
def check_193bb6ef1ee3_14 : Branch := ⟨.d, "实施专项督导发现重大问题时", "", "向本级人民政府报告教育督导结论，提出意见和建议", ""⟩
theorem rule_193bb6ef1ee3_14 (e) :
    evaluate check_193bb6ef1ee3_14 e = .opposed ↔ Violated check_193bb6ef1ee3_14 e :=
  conflict_iff _ _
example : tests check_193bb6ef1ee3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十二条（节选）　旅游发展规划经评估或者因其他原因确需修订的，文化和旅游主管部门应当按照新形势新要求调整完善规划内容，将修订后的规划按照法定程序报批。
分句条件义务
-/
def check_ea6bed7598ef_12 : Branch := ⟨.d, "旅游发展规划经评估或者因其他原因确需修订的", "文化和旅游主管部门", "按照新形势新要求调整完善规划内容，将修订后的规划按照法定程序报批", ""⟩
theorem rule_ea6bed7598ef_12 (e) :
    evaluate check_ea6bed7598ef_12 e = .opposed ↔ Violated check_ea6bed7598ef_12 e :=
  conflict_iff _ _
example : tests check_ea6bed7598ef_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第五十七条（节选）　有关部门受理游客投诉后，应当依法建立快速处理机制，及时反馈处理结果。
分句条件义务
-/
def check_ea6bed7598ef_57 : Branch := ⟨.d, "有关部门受理游客投诉后", "", "依法建立快速处理机制，及时反馈处理结果", ""⟩
theorem rule_ea6bed7598ef_57 (e) :
    evaluate check_ea6bed7598ef_57 e = .opposed ↔ Violated check_ea6bed7598ef_57 e :=
  conflict_iff _ _
example : tests check_ea6bed7598ef_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第七条（节选）　增设电梯占用业主专有部分的，应当征得该专有部分业主的同意；
分句条件义务
-/
def check_42993a6cb260_7 : Branch := ⟨.d, "增设电梯占用业主专有部分的", "", "征得该专有部分业主的同意", ""⟩
theorem rule_42993a6cb260_7 (e) :
    evaluate check_42993a6cb260_7 e = .opposed ↔ Violated check_42993a6cb260_7 e :=
  conflict_iff _ _
example : tests check_42993a6cb260_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十条（节选）　有关国家机关和单位接到投诉举报后，应当依法处理，并将处理结果及时反馈投诉举报人。
条件下的两项义务
-/
def check_e93ddb2ef599_10 : Branch := ⟨.dd, "有关国家机关和单位接到投诉举报后", "", "依法处理", "将处理结果及时反馈投诉举报人"⟩
theorem rule_e93ddb2ef599_10 (e) :
    evaluate check_e93ddb2ef599_10 e = .opposed ↔ Violated check_e93ddb2ef599_10 e :=
  conflict_iff _ _
example : tests check_e93ddb2ef599_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第二十三条（节选）　新建、扩建、改建建（构）筑物、场所和设施须安装雷电防护装置的，应当按照国家规定的标准和程序进行，并与主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_556720ee47d8_23 : Branch := ⟨.dd, "新建、扩建、改建建（构）筑物、场所和设施须安装雷电防护装置的", "", "按照国家规定的标准和程序进行", "与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_556720ee47d8_23 (e) :
    evaluate check_556720ee47d8_23 e = .opposed ↔ Violated check_556720ee47d8_23 e :=
  conflict_iff _ _
example : tests check_556720ee47d8_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第三十八条（节选）　大风、雷电等黄色以上预警信号生效期间，作业单位应当停止塔吊、脚手架、玻璃幕墙清洗等室外危险作业；
分句条件义务
-/
def check_556720ee47d8_38 : Branch := ⟨.d, "大风、雷电等黄色以上预警信号生效期间", "作业单位", "停止塔吊、脚手架、玻璃幕墙清洗等室外危险作业", ""⟩
theorem rule_556720ee47d8_38 (e) :
    evaluate check_556720ee47d8_38 e = .opposed ↔ Violated check_556720ee47d8_38 e :=
  conflict_iff _ _
example : tests check_556720ee47d8_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十九条（节选）　因采矿造成地面塌陷、植被损坏的，生产建设单位应当在规定的期限内完成治理，恢复水土保持功能。
分句条件义务
-/
def check_3c9b7394c1ce_19 : Branch := ⟨.d, "因采矿造成地面塌陷、植被损坏的", "生产建设单位", "在规定的期限内完成治理，恢复水土保持功能", ""⟩
theorem rule_3c9b7394c1ce_19 (e) :
    evaluate check_3c9b7394c1ce_19 e = .opposed ↔ Violated check_3c9b7394c1ce_19 e :=
  conflict_iff _ _
example : tests check_3c9b7394c1ce_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第八条（节选）　有关国家机关和单位接到投诉举报后，应当依法处理，并将处理结果及时反馈投诉举报人。
条件下的两项义务
-/
def check_6699a2a37f4b_8 : Branch := ⟨.dd, "有关国家机关和单位接到投诉举报后", "", "依法处理", "将处理结果及时反馈投诉举报人"⟩
theorem rule_6699a2a37f4b_8 (e) :
    evaluate check_6699a2a37f4b_8 e = .opposed ↔ Violated check_6699a2a37f4b_8 e :=
  conflict_iff _ _
example : tests check_6699a2a37f4b_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第六条（节选）　未经批准，任何单位或者个人不得生产烟草专卖品。
分句条件禁止
-/
def check_9a2180065b06_6 : Branch := ⟨.b, "未经批准", "任何单位或者个人", "生产烟草专卖品", ""⟩
theorem rule_9a2180065b06_6 (e) :
    evaluate check_9a2180065b06_6 e = .opposed ↔ Violated check_9a2180065b06_6 e :=
  conflict_iff _ _
example : tests check_9a2180065b06_6 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第七条（节选）　未取得烟草专卖批发企业许可证的，不得从事烟草制品批发业务。
分句条件禁止
-/
def check_9a2180065b06_7 : Branch := ⟨.b, "未取得烟草专卖批发企业许可证的", "", "从事烟草制品批发业务", ""⟩
theorem rule_9a2180065b06_7 (e) :
    evaluate check_9a2180065b06_7 e = .opposed ↔ Violated check_9a2180065b06_7 e :=
  conflict_iff _ _
example : tests check_9a2180065b06_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十条（节选）　任何单位或者个人不得销售未加贴专门标识的非法进口卷烟，不得为销售未加贴专门标识非法进口卷烟提供储存、运输、邮寄等服务。
两项禁止
-/
def check_9a2180065b06_10 : Branch := ⟨.bb, "", "任何单位或者个人", "销售未加贴专门标识的非法进口卷烟", "为销售未加贴专门标识非法进口卷烟提供储存、运输、邮寄等服务"⟩
theorem rule_9a2180065b06_10 (e) :
    evaluate check_9a2180065b06_10 e = .opposed ↔ Violated check_9a2180065b06_10 e :=
  conflict_iff _ _
example : tests check_9a2180065b06_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十五条（节选）　所运输的烟草专卖品不能使用同一运输工具的，应当分别开具准运证或者购货证明。
分句条件义务
-/
def check_9a2180065b06_15 : Branch := ⟨.d, "所运输的烟草专卖品不能使用同一运输工具的", "", "分别开具准运证或者购货证明", ""⟩
theorem rule_9a2180065b06_15 (e) :
    evaluate check_9a2180065b06_15 e = .opposed ↔ Violated check_9a2180065b06_15 e :=
  conflict_iff _ _
example : tests check_9a2180065b06_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第三十三条（节选）　价值难以确定的，烟草行政主管部门应当按照《山东省涉案物品价格鉴证条例》的规定，依法委托价格鉴证机构进行价格鉴证。
分句条件义务
-/
def check_9a2180065b06_33 : Branch := ⟨.d, "价值难以确定的", "烟草行政主管部门", "按照《山东省涉案物品价格鉴证条例》的规定，依法委托价格鉴证机构进行价格鉴证", ""⟩
theorem rule_9a2180065b06_33 (e) :
    evaluate check_9a2180065b06_33 e = .opposed ↔ Violated check_9a2180065b06_33 e :=
  conflict_iff _ _
example : tests check_9a2180065b06_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十八条（节选）　对燃气燃烧器具影响燃气设施安全运行的，应当一并书面告知用户消除安全隐患。
分句条件义务
-/
def check_828f9557fba9_18 : Branch := ⟨.d, "对燃气燃烧器具影响燃气设施安全运行的", "", "一并书面告知用户消除安全隐患", ""⟩
theorem rule_828f9557fba9_18 (e) :
    evaluate check_828f9557fba9_18 e = .opposed ↔ Violated check_828f9557fba9_18 e :=
  conflict_iff _ _
example : tests check_828f9557fba9_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第二十六条（节选）　管道燃气首次通气时，不得自行启封，自行点火。
分句条件禁止
-/
def check_828f9557fba9_26 : Branch := ⟨.b, "管道燃气首次通气时", "", "自行启封，自行点火", ""⟩
theorem rule_828f9557fba9_26 (e) :
    evaluate check_828f9557fba9_26 e = .opposed ↔ Violated check_828f9557fba9_26 e :=
  conflict_iff _ _
example : tests check_828f9557fba9_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十九条（节选）　燃气安全事故发生后，燃气经营企业应当立即组织抢险、抢修；
分句条件义务
-/
def check_828f9557fba9_39 : Branch := ⟨.d, "燃气安全事故发生后", "燃气经营企业", "立即组织抢险、抢修", ""⟩
theorem rule_828f9557fba9_39 (e) :
    evaluate check_828f9557fba9_39 e = .opposed ↔ Violated check_828f9557fba9_39 e :=
  conflict_iff _ _
example : tests check_828f9557fba9_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十一条（节选）　物业管理区域划定后，市、县住房和城乡建设主管部门应当及时将相关信息录入全市统一的物业管理服务信息系统，并向相关街道办事处、镇人民政府推送信息。
条件下的两项义务
-/
def check_6a0924ef5b6d_11 : Branch := ⟨.dd, "物业管理区域划定后", "市、县住房和城乡建设主管部门", "及时将相关信息录入全市统一的物业管理服务信息系统", "向相关街道办事处、镇人民政府推送信息"⟩
theorem rule_6a0924ef5b6d_11 (e) :
    evaluate check_6a0924ef5b6d_11 e = .opposed ↔ Violated check_6a0924ef5b6d_11 e :=
  conflict_iff _ _
example : tests check_6a0924ef5b6d_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五十条（节选）　对移交资料不全的，建设单位应当在区县住房和城乡建设主管部门规定的期限内补齐；
分句条件义务
-/
def check_6a0924ef5b6d_50 : Branch := ⟨.d, "对移交资料不全的", "建设单位", "在区县住房和城乡建设主管部门规定的期限内补齐", ""⟩
theorem rule_6a0924ef5b6d_50 (e) :
    evaluate check_6a0924ef5b6d_50 e = .opposed ↔ Violated check_6a0924ef5b6d_50 e :=
  conflict_iff _ _
example : tests check_6a0924ef5b6d_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第六十五条（节选）　原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠、干扰、妨碍依法新选聘的物业服务人进行服务。
两项禁止
-/
def check_6a0924ef5b6d_65 : Branch := ⟨.bb, "", "原物业服务人", "以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接", "以任何理由阻挠、干扰、妨碍依法新选聘的物业服务人进行服务"⟩
theorem rule_6a0924ef5b6d_65 (e) :
    evaluate check_6a0924ef5b6d_65 e = .opposed ↔ Violated check_6a0924ef5b6d_65 e :=
  conflict_iff _ _
example : tests check_6a0924ef5b6d_65 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十九条（节选）　符合移交条件的，专业经营单位应当接收；
分句条件义务
-/
def check_6a0924ef5b6d_79 : Branch := ⟨.d, "符合移交条件的", "专业经营单位", "接收", ""⟩
theorem rule_6a0924ef5b6d_79 (e) :
    evaluate check_6a0924ef5b6d_79 e = .opposed ↔ Violated check_6a0924ef5b6d_79 e :=
  conflict_iff _ _
example : tests check_6a0924ef5b6d_79 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第八十条（节选）　业主、业主大会、业主委员会、物业服务人、专业经营单位、建设单位之间因物业管理发生争议的，应当先自行协商解决；
分句条件义务
-/
def check_6a0924ef5b6d_80 : Branch := ⟨.d, "业主、业主大会、业主委员会、物业服务人、专业经营单位、建设单位之间因物业管理发生争议的", "", "先自行协商解决", ""⟩
theorem rule_6a0924ef5b6d_80 (e) :
    evaluate check_6a0924ef5b6d_80 e = .opposed ↔ Violated check_6a0924ef5b6d_80 e :=
  conflict_iff _ _
example : tests check_6a0924ef5b6d_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十八条（节选）　投放人拒不改正的，管理责任人应当报告综合行政执法部门依法予以处理。
分句条件义务
-/
def check_5792722dfe78_28 : Branch := ⟨.d, "投放人拒不改正的", "管理责任人", "报告综合行政执法部门依法予以处理", ""⟩
theorem rule_5792722dfe78_28 (e) :
    evaluate check_5792722dfe78_28 e = .opposed ↔ Violated check_5792722dfe78_28 e :=
  conflict_iff _ _
example : tests check_5792722dfe78_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十二条（节选）　生活垃圾分类收集、运输单位发现交付的生活垃圾不符合分类管理规定的，应当要求投放管理责任人改正；
分句条件义务
-/
def check_5792722dfe78_32 : Branch := ⟨.d, "生活垃圾分类收集、运输单位发现交付的生活垃圾不符合分类管理规定的", "", "要求投放管理责任人改正", ""⟩
theorem rule_5792722dfe78_32 (e) :
    evaluate check_5792722dfe78_32 e = .opposed ↔ Violated check_5792722dfe78_32 e :=
  conflict_iff _ _
example : tests check_5792722dfe78_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十六条（节选）　生活垃圾处置单位发现分类收集、运输单位交付的生活垃圾不符合分类管理规定的，应当要求分类收集、运输单位改正；
分句条件义务
-/
def check_5792722dfe78_36 : Branch := ⟨.d, "生活垃圾处置单位发现分类收集、运输单位交付的生活垃圾不符合分类管理规定的", "", "要求分类收集、运输单位改正", ""⟩
theorem rule_5792722dfe78_36 (e) :
    evaluate check_5792722dfe78_36 e = .opposed ↔ Violated check_5792722dfe78_36 e :=
  conflict_iff _ _
example : tests check_5792722dfe78_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十三条（节选）　确有必要关闭、闲置或者拆除的，应当经区县城市管理部门商同级生态环境部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_5792722dfe78_43 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经区县城市管理部门商同级生态环境部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_5792722dfe78_43 (e) :
    evaluate check_5792722dfe78_43 e = .opposed ↔ Violated check_5792722dfe78_43 e :=
  conflict_iff _ _
example : tests check_5792722dfe78_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十五条（节选）　确需跨越的，电力企业应当与房屋所有人达成补偿协议，并采取安全措施。
条件下的两项义务
-/
def check_65a54c721f6f_15 : Branch := ⟨.dd, "确需跨越的", "电力企业", "与房屋所有人达成补偿协议", "采取安全措施"⟩
theorem rule_65a54c721f6f_15 (e) :
    evaluate check_65a54c721f6f_15 e = .opposed ↔ Violated check_65a54c721f6f_15 e :=
  conflict_iff _ _
example : tests check_65a54c721f6f_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十条（节选）　采取紧急措施后，应当及时报告电力行政主管部门并告知利害关系人。
分句条件义务
-/
def check_65a54c721f6f_40 : Branch := ⟨.d, "采取紧急措施后", "", "及时报告电力行政主管部门并告知利害关系人", ""⟩
theorem rule_65a54c721f6f_40 (e) :
    evaluate check_65a54c721f6f_40 e = .opposed ↔ Violated check_65a54c721f6f_40 e :=
  conflict_iff _ _
example : tests check_65a54c721f6f_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十八条（节选）　住宅用户达到电力供应企业直接对最终用户实行分户控制计量供电条件的，电力供应企业应当抄表到户，并承担分户控制计量装置以外供电设施、设备的维修、养护、更新等责任及相关费用。
条件下的两项义务
-/
def check_65a54c721f6f_48 : Branch := ⟨.dd, "住宅用户达到电力供应企业直接对最终用户实行分户控制计量供电条件的", "电力供应企业", "抄表到户", "承担分户控制计量装置以外供电设施、设备的维修、养护、更新等责任及相关费用"⟩
theorem rule_65a54c721f6f_48 (e) :
    evaluate check_65a54c721f6f_48 e = .opposed ↔ Violated check_65a54c721f6f_48 e :=
  conflict_iff _ _
example : tests check_65a54c721f6f_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第十二条（节选）　劝阻、制止无效的，应当及时报告消防救援等有关部门依法处理。
分句条件义务
-/
def check_34e99ad760b3_12 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告消防救援等有关部门依法处理", ""⟩
theorem rule_34e99ad760b3_12 (e) :
    evaluate check_34e99ad760b3_12 e = .opposed ↔ Violated check_34e99ad760b3_12 e :=
  conflict_iff _ _
example : tests check_34e99ad760b3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十六条（节选）　在受理矛盾纠纷前，应当将调解服务费收费标准、收费方式明确告知矛盾纠纷的当事人。
分句条件义务
-/
def check_dab875d950e5_26 : Branch := ⟨.d, "在受理矛盾纠纷前", "", "将调解服务费收费标准、收费方式明确告知矛盾纠纷的当事人", ""⟩
theorem rule_dab875d950e5_26 (e) :
    evaluate check_dab875d950e5_26 e = .opposed ↔ Violated check_dab875d950e5_26 e :=
  conflict_iff _ _
example : tests check_dab875d950e5_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十九条（节选）　经调解达成协议的，行政复议机关应当制作行政复议调解书；
分句条件义务
-/
def check_dab875d950e5_29 : Branch := ⟨.d, "经调解达成协议的", "行政复议机关", "制作行政复议调解书", ""⟩
theorem rule_dab875d950e5_29 (e) :
    evaluate check_dab875d950e5_29 e = .opposed ↔ Violated check_dab875d950e5_29 e :=
  conflict_iff _ _
example : tests check_dab875d950e5_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十条（节选）　调解不成的，应当及时作出裁决。
分句条件义务
-/
def check_dab875d950e5_30 : Branch := ⟨.d, "调解不成的", "", "及时作出裁决", ""⟩
theorem rule_dab875d950e5_30 (e) :
    evaluate check_dab875d950e5_30 e = .opposed ↔ Violated check_dab875d950e5_30 e :=
  conflict_iff _ _
example : tests check_dab875d950e5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第十二条（节选）　需要调整的内容涉及人民政府确定的重点工作目标的，绩效责任单位应当报本级人民政府批准；
分句条件义务
-/
def check_183554a0a20c_12 : Branch := ⟨.d, "需要调整的内容涉及人民政府确定的重点工作目标的", "绩效责任单位", "报本级人民政府批准", ""⟩
theorem rule_183554a0a20c_12 (e) :
    evaluate check_183554a0a20c_12 e = .opposed ↔ Violated check_183554a0a20c_12 e :=
  conflict_iff _ _
example : tests check_183554a0a20c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十一条（节选）　确需调整的，应当按照法定条件和程序重新审批。
分句条件义务
-/
def check_d875caf8823f_11 : Branch := ⟨.d, "确需调整的", "", "按照法定条件和程序重新审批", ""⟩
theorem rule_d875caf8823f_11 (e) :
    evaluate check_d875caf8823f_11 e = .opposed ↔ Violated check_d875caf8823f_11 e :=
  conflict_iff _ _
example : tests check_d875caf8823f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十六条（节选）　建设单位取得土地使用权之日起三个月内不能开工的，应当按照绿化主管部门要求进行临时绿化，满足以植物覆盖裸露土地、防治扬尘的要求；
分句条件义务
-/
def check_d875caf8823f_16 : Branch := ⟨.d, "建设单位取得土地使用权之日起三个月内不能开工的", "", "按照绿化主管部门要求进行临时绿化，满足以植物覆盖裸露土地、防治扬尘的要求", ""⟩
theorem rule_d875caf8823f_16 (e) :
    evaluate check_d875caf8823f_16 e = .opposed ↔ Violated check_d875caf8823f_16 e :=
  conflict_iff _ _
example : tests check_d875caf8823f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十八条（节选）　绿化工程项目竣工后，建设单位应当及时组织竣工验收；
分句条件义务
-/
def check_d875caf8823f_18 : Branch := ⟨.d, "绿化工程项目竣工后", "建设单位", "及时组织竣工验收", ""⟩
theorem rule_d875caf8823f_18 (e) :
    evaluate check_d875caf8823f_18 e = .opposed ↔ Violated check_d875caf8823f_18 e :=
  conflict_iff _ _
example : tests check_d875caf8823f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十五条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_d875caf8823f_55 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_d875caf8823f_55 (e) :
    evaluate check_d875caf8823f_55 e = .opposed ↔ Violated check_d875caf8823f_55 e :=
  conflict_iff _ _
example : tests check_d875caf8823f_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第九条（节选）　未办理登记手续临时上道路行驶的，应当按照规定申领临时行驶车号牌，并在规定期限内办理登记手续。
条件下的两项义务
-/
def check_4e3e1f2a03cc_9 : Branch := ⟨.dd, "未办理登记手续临时上道路行驶的", "", "按照规定申领临时行驶车号牌", "在规定期限内办理登记手续"⟩
theorem rule_4e3e1f2a03cc_9 (e) :
    evaluate check_4e3e1f2a03cc_9 e = .opposed ↔ Violated check_4e3e1f2a03cc_9 e :=
  conflict_iff _ _
example : tests check_4e3e1f2a03cc_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十九条（节选）　对道路交通安全设施达不到规定标准的，不得通过竣工验收。
分句条件禁止
-/
def check_4e3e1f2a03cc_19 : Branch := ⟨.b, "对道路交通安全设施达不到规定标准的", "", "通过竣工验收", ""⟩
theorem rule_4e3e1f2a03cc_19 (e) :
    evaluate check_4e3e1f2a03cc_19 e = .opposed ↔ Violated check_4e3e1f2a03cc_19 e :=
  conflict_iff _ _
example : tests check_4e3e1f2a03cc_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十一条（节选）　机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_4e3e1f2a03cc_31 : Branch := ⟨.d, "机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_4e3e1f2a03cc_31 (e) :
    evaluate check_4e3e1f2a03cc_31 e = .opposed ↔ Violated check_4e3e1f2a03cc_31 e :=
  conflict_iff _ _
example : tests check_4e3e1f2a03cc_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十八条（节选）　驾驶自行车、电动自行车、三轮车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_4e3e1f2a03cc_38 : Branch := ⟨.d, "驾驶自行车、电动自行车、三轮车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_4e3e1f2a03cc_38 (e) :
    evaluate check_4e3e1f2a03cc_38 e = .opposed ↔ Violated check_4e3e1f2a03cc_38 e :=
  conflict_iff _ _
example : tests check_4e3e1f2a03cc_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十三条（节选）　在高速公路上的，应当撤离至服务区或者高速公路以外。
分句条件义务
-/
def check_4e3e1f2a03cc_43 : Branch := ⟨.d, "在高速公路上的", "", "撤离至服务区或者高速公路以外", ""⟩
theorem rule_4e3e1f2a03cc_43 (e) :
    evaluate check_4e3e1f2a03cc_43 e = .opposed ↔ Violated check_4e3e1f2a03cc_43 e :=
  conflict_iff _ _
example : tests check_4e3e1f2a03cc_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十一条（节选）　地震应急避难场所建设完成后，市、县（市、区）地震工作主管部门应当依法向社会公布，并按照国家有关规定在地震应急避难场所及其周围设置明显指示标志。
条件下的两项义务
-/
def check_6130f85cc416_41 : Branch := ⟨.dd, "地震应急避难场所建设完成后", "市、县（市、区）地震工作主管部门", "依法向社会公布", "按照国家有关规定在地震应急避难场所及其周围设置明显指示标志"⟩
theorem rule_6130f85cc416_41 (e) :
    evaluate check_6130f85cc416_41 e = .opposed ↔ Violated check_6130f85cc416_41 e :=
  conflict_iff _ _
example : tests check_6130f85cc416_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十七条（节选）　高新技术企业员工在职期间或者离职后，应当依照法律规定或者合同约定承担保密、竞业限制的义务；
分句条件义务
-/
def check_83f3af86cb9d_37 : Branch := ⟨.d, "高新技术企业员工在职期间或者离职后", "", "依照法律规定或者合同约定承担保密、竞业限制的义务", ""⟩
theorem rule_83f3af86cb9d_37 (e) :
    evaluate check_83f3af86cb9d_37 e = .opposed ↔ Violated check_83f3af86cb9d_37 e :=
  conflict_iff _ _
example : tests check_83f3af86cb9d_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十八条（节选）　市人民政府有关部门无正当理由的，应当采纳并及时处理。
分句条件义务
-/
def check_83f3af86cb9d_58 : Branch := ⟨.d, "市人民政府有关部门无正当理由的", "", "采纳并及时处理", ""⟩
theorem rule_83f3af86cb9d_58 (e) :
    evaluate check_83f3af86cb9d_58 e = .opposed ↔ Violated check_83f3af86cb9d_58 e :=
  conflict_iff _ _
example : tests check_83f3af86cb9d_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
