import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十七条（节选）　任何单位和个人不得违法强制或者变相强制市场主体入会或者退会。
普遍禁止
-/
def check_3f81740941e3_17 : Rule := ⟨.publicActors, "任何单位和个人", "违法强制或者变相强制市场主体入会或者退会", true⟩
theorem rule_3f81740941e3_17 (xs : List Entry) :
    review check_3f81740941e3_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f81740941e3_17 x :=
  witness _ _
example : tests check_3f81740941e3_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第三十条（节选）　任何单位和个人不得擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。
普遍禁止
-/
def check_1f90cda263ef_30 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施", true⟩
theorem rule_1f90cda263ef_30 (xs : List Entry) :
    review check_1f90cda263ef_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f90cda263ef_30 x :=
  witness _ _
example : tests check_1f90cda263ef_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第三条（节选）　乡（镇）人民政府和街道办事处应当有人分管老年人权益保障工作。
乡镇和街道职责
-/
def check_a7c6648bb08a_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "有人分管老年人权益保障工作", false⟩
theorem rule_a7c6648bb08a_3 (xs : List Entry) :
    review check_a7c6648bb08a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7c6648bb08a_3 x :=
  witness _ _
example : tests check_a7c6648bb08a_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十三条（节选）　任何单位和个人不得挪用、截留。
普遍禁止
-/
def check_a7c6648bb08a_13 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、截留", true⟩
theorem rule_a7c6648bb08a_13 (xs : List Entry) :
    review check_a7c6648bb08a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7c6648bb08a_13 x :=
  witness _ _
example : tests check_a7c6648bb08a_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十二条（节选）　任何单位和个人不得将老年人福利设施挪作他用。
普遍禁止
-/
def check_a7c6648bb08a_22 : Rule := ⟨.publicActors, "任何单位和个人", "将老年人福利设施挪作他用", true⟩
theorem rule_a7c6648bb08a_22 (xs : List Entry) :
    review check_a7c6648bb08a_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7c6648bb08a_22 x :=
  witness _ _
example : tests check_a7c6648bb08a_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四条（节选）　村（居）民委员会应当配合开展历史文化名城保护的相关工作。
村居委员会职责
-/
def check_bf198918c95b_4 : Rule := ⟨.committees, "村（居）民委员会", "配合开展历史文化名城保护的相关工作", false⟩
theorem rule_bf198918c95b_4 (xs : List Entry) :
    review check_bf198918c95b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf198918c95b_4 x :=
  witness _ _
example : tests check_bf198918c95b_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第四条（节选）　任何单位和个人都应当遵守依法批准的城乡规划，服从规划管理。
普遍义务
-/
def check_e171b07aa5df_4 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守依法批准的城乡规划，服从规划管理", false⟩
theorem rule_e171b07aa5df_4 (xs : List Entry) :
    review check_e171b07aa5df_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e171b07aa5df_4 x :=
  witness _ _
example : tests check_e171b07aa5df_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第十八条（节选）　任何单位和个人不得擅自在建（构）筑物、公共设施的外立面张贴、吊挂宣传品。
普遍禁止
-/
def check_62465ef20e47_18 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在建（构）筑物、公共设施的外立面张贴、吊挂宣传品", true⟩
theorem rule_62465ef20e47_18 (xs : List Entry) :
    review check_62465ef20e47_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62465ef20e47_18 x :=
  witness _ _
example : tests check_62465ef20e47_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十八条（节选）　任何单位或者个人不得毁坏或者擅自移动保护区标志。
普遍禁止
-/
def check_43b306a64e48_28 : Rule := ⟨.publicActors, "任何单位或者个人", "毁坏或者擅自移动保护区标志", true⟩
theorem rule_43b306a64e48_28 (xs : List Entry) :
    review check_43b306a64e48_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43b306a64e48_28 x :=
  witness _ _
example : tests check_43b306a64e48_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第五十六条（节选）　任何单位和个人不得阻碍城市轨道交通的抢险救援。
普遍禁止
-/
def check_43b306a64e48_56 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍城市轨道交通的抢险救援", true⟩
theorem rule_43b306a64e48_56 (xs : List Entry) :
    review check_43b306a64e48_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43b306a64e48_56 x :=
  witness _ _
example : tests check_43b306a64e48_56 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第四条（节选）　社区居民委员会、村民委员会应当教育引导社区居民、村民自觉遵守大气污染防治法律法规，积极参加大气污染防治活动。
村居委员会职责
-/
def check_c779bbecc27a_4 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "教育引导社区居民、村民自觉遵守大气污染防治法律法规，积极参加大气污染防治活动", false⟩
theorem rule_c779bbecc27a_4 (xs : List Entry) :
    review check_c779bbecc27a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c779bbecc27a_4 x :=
  witness _ _
example : tests check_c779bbecc27a_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第六条（节选）　村民委员会、居民委员会应当依法协助各级人民政府、街道办事处做好妇女权益保障工作。
村居委员会职责
-/
def check_579dbfe4c4c3_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助各级人民政府、街道办事处做好妇女权益保障工作", false⟩
theorem rule_579dbfe4c4c3_6 (xs : List Entry) :
    review check_579dbfe4c4c3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579dbfe4c4c3_6 x :=
  witness _ _
example : tests check_579dbfe4c4c3_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十三条（节选）　任何组织和个人不得因妇女结婚、离婚、丧偶或者未婚等原因而侵害其在农村集体经济组织中的各项合法权益。
普遍禁止
-/
def check_579dbfe4c4c3_23 : Rule := ⟨.publicActors, "任何组织和个人", "因妇女结婚、离婚、丧偶或者未婚等原因而侵害其在农村集体经济组织中的各项合法权益", true⟩
theorem rule_579dbfe4c4c3_23 (xs : List Entry) :
    review check_579dbfe4c4c3_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579dbfe4c4c3_23 x :=
  witness _ _
example : tests check_579dbfe4c4c3_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十四条（节选）　任何单位和个人不得擅自侵占、移动和损毁山体保护界桩、保护标志。
普遍禁止
-/
def check_f1add642c296_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自侵占、移动和损毁山体保护界桩、保护标志", true⟩
theorem rule_f1add642c296_14 (xs : List Entry) :
    review check_f1add642c296_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1add642c296_14 x :=
  witness _ _
example : tests check_f1add642c296_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十条（节选）　任何组织和个人不得随意撤销或者合并工会组织。
普遍禁止
-/
def check_8565113714bb_10 : Rule := ⟨.publicActors, "任何组织和个人", "随意撤销或者合并工会组织", true⟩
theorem rule_8565113714bb_10 (xs : List Entry) :
    review check_8565113714bb_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8565113714bb_10 x :=
  witness _ _
example : tests check_8565113714bb_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第二十七条（节选）　任何单位和个人不得伪造、涂改、租借、倒卖户外广告设置许可证。
普遍禁止
-/
def check_3dd15d4afca7_27 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改、租借、倒卖户外广告设置许可证", true⟩
theorem rule_3dd15d4afca7_27 (xs : List Entry) :
    review check_3dd15d4afca7_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dd15d4afca7_27 x :=
  witness _ _
example : tests check_3dd15d4afca7_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第二十九条（节选）　村民委员会、居民委员会应当开展经常性文明素养教育，推动移风易俗，治理陈规陋习。
村居委员会职责
-/
def check_4a785150e67e_29 : Rule := ⟨.committees, "村民委员会、居民委员会", "开展经常性文明素养教育，推动移风易俗，治理陈规陋习", false⟩
theorem rule_4a785150e67e_29 (xs : List Entry) :
    review check_4a785150e67e_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a785150e67e_29 x :=
  witness _ _
example : tests check_4a785150e67e_29 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第六条（节选）　村民委员会、居民委员会应当协助做好气象灾害防御的信息传递、宣传动员、应急演练等工作，组织群众开展自救与互救等应急处置工作。
村居委员会职责
-/
def check_556720ee47d8_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好气象灾害防御的信息传递、宣传动员、应急演练等工作，组织群众开展自救与互救等应急处置工作", false⟩
theorem rule_556720ee47d8_6 (xs : List Entry) :
    review check_556720ee47d8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_556720ee47d8_6 x :=
  witness _ _
example : tests check_556720ee47d8_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第二十九条（节选）　任何单位和个人不得编造、传播虚假和过时的气象灾害预报、警报、预警信号以及天气、气候实况。
普遍禁止
-/
def check_556720ee47d8_29 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播虚假和过时的气象灾害预报、警报、预警信号以及天气、气候实况", true⟩
theorem rule_556720ee47d8_29 (xs : List Entry) :
    review check_556720ee47d8_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_556720ee47d8_29 x :=
  witness _ _
example : tests check_556720ee47d8_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第二十二条（节选）　任何单位或者个人不得非法干预、阻碍、拒绝烟草专卖行政主管部门和其他有关部门执法人员依法执行公务。
普遍禁止
-/
def check_9a2180065b06_22 : Rule := ⟨.publicActors, "任何单位或者个人", "非法干预、阻碍、拒绝烟草专卖行政主管部门和其他有关部门执法人员依法执行公务", true⟩
theorem rule_9a2180065b06_22 (xs : List Entry) :
    review check_9a2180065b06_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a2180065b06_22 x :=
  witness _ _
example : tests check_9a2180065b06_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第五条（节选）　各级人民政府及有关部门、采供血机构应当利用多种形式广泛宣传献血的意义，普及献血的科学知识。
各级职责
-/
def check_f680082836e5_5 : Rule := ⟨.localLevels, "各级人民政府及有关部门、采供血机构", "利用多种形式广泛宣传献血的意义，普及献血的科学知识", false⟩
theorem rule_f680082836e5_5 (xs : List Entry) :
    review check_f680082836e5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f680082836e5_5 x :=
  witness _ _
example : tests check_f680082836e5_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第五条（节选）　村民委员会、居民委员会应当指导、督促村居民、物业服务企业、业主开展生活垃圾源头减量与分类活动。
村居委员会职责
-/
def check_5792722dfe78_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "指导、督促村居民、物业服务企业、业主开展生活垃圾源头减量与分类活动", false⟩
theorem rule_5792722dfe78_5 (xs : List Entry) :
    review check_5792722dfe78_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5792722dfe78_5 x :=
  witness _ _
example : tests check_5792722dfe78_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十六条（节选）　任何单位和个人不得将工业固体废物、医疗废物、建筑垃圾以及园林绿化作业中产生的枝条、树叶、枯树等混入生活垃圾投放。
普遍禁止
-/
def check_5792722dfe78_26 : Rule := ⟨.publicActors, "任何单位和个人", "将工业固体废物、医疗废物、建筑垃圾以及园林绿化作业中产生的枝条、树叶、枯树等混入生活垃圾投放", true⟩
theorem rule_5792722dfe78_26 (xs : List Entry) :
    review check_5792722dfe78_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5792722dfe78_26 x :=
  witness _ _
example : tests check_5792722dfe78_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助县级以上人民政府及有关部门做好电力设施与电能保护、电力供应与使用等工作。
乡镇和街道职责
-/
def check_65a54c721f6f_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助县级以上人民政府及有关部门做好电力设施与电能保护、电力供应与使用等工作", false⟩
theorem rule_65a54c721f6f_4 (xs : List Entry) :
    review check_65a54c721f6f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65a54c721f6f_4 x :=
  witness _ _
example : tests check_65a54c721f6f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十二条（节选）　任何单位和个人不得违法占用电力设施用地、架空电力线路走廊和地下电缆通道（含管线共同沟）。
普遍禁止
-/
def check_65a54c721f6f_12 : Rule := ⟨.publicActors, "任何单位和个人", "违法占用电力设施用地、架空电力线路走廊和地下电缆通道（含管线共同沟）", true⟩
theorem rule_65a54c721f6f_12 (xs : List Entry) :
    review check_65a54c721f6f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65a54c721f6f_12 x :=
  witness _ _
example : tests check_65a54c721f6f_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第四条（节选）　村民委员会、居民委员会应当将电动自行车防火安全规范写入村规民约，协助开展电动自行车消防安全群众性宣传教育，进行防火安全检查。
村居委员会职责
-/
def check_34e99ad760b3_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "将电动自行车防火安全规范写入村规民约，协助开展电动自行车消防安全群众性宣传教育，进行防火安全检查", false⟩
theorem rule_34e99ad760b3_4 (xs : List Entry) :
    review check_34e99ad760b3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34e99ad760b3_4 x :=
  witness _ _
example : tests check_34e99ad760b3_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十条（节选）　乡（镇）人民政府、街道办事处应当明确道路交通安全管理机构，落实道路交通安全责任制，做好本辖区内道路交通安全工作。
乡镇和街道职责
-/
def check_4e3e1f2a03cc_50 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确道路交通安全管理机构，落实道路交通安全责任制，做好本辖区内道路交通安全工作", false⟩
theorem rule_4e3e1f2a03cc_50 (xs : List Entry) :
    review check_4e3e1f2a03cc_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e3e1f2a03cc_50 x :=
  witness _ _
example : tests check_4e3e1f2a03cc_50 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第六条（节选）　乡（镇）人民政府和街道办事处应当配备防震减灾助理员。
乡镇和街道职责
-/
def check_6130f85cc416_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配备防震减灾助理员", false⟩
theorem rule_6130f85cc416_6 (xs : List Entry) :
    review check_6130f85cc416_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6130f85cc416_6 x :=
  witness _ _
example : tests check_6130f85cc416_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十六条（节选）　任何单位和个人不得侵占、损毁、拆除或者擅自移动地震监测设施。
普遍禁止
-/
def check_6130f85cc416_16 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、拆除或者擅自移动地震监测设施", true⟩
theorem rule_6130f85cc416_16 (xs : List Entry) :
    review check_6130f85cc416_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6130f85cc416_16 x :=
  witness _ _
example : tests check_6130f85cc416_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十七条（节选）　任何单位和个人不得散布和传播地震谣言。
普遍禁止
-/
def check_6130f85cc416_17 : Rule := ⟨.publicActors, "任何单位和个人", "散布和传播地震谣言", true⟩
theorem rule_6130f85cc416_17 (xs : List Entry) :
    review check_6130f85cc416_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6130f85cc416_17 x :=
  witness _ _
example : tests check_6130f85cc416_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
