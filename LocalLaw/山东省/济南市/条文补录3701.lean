import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十八条（节选）　对来电人提出热线事项的，热线受理人员应当认真倾听，全面准确记录，使用规范用语耐心解答。
条件履责分支核对
-/
def check_55188a4fd589_18 : Rule := ⟨"对来电人提出热线事项的", .caseFact, "热线受理人员", .duty, "认真倾听，全面准确记录，使用规范用语耐心解答"⟩
theorem rule_55188a4fd589_18 (e : Evidence) :
    favorable (review check_55188a4fd589_18 e) ↔ supported check_55188a4fd589_18 e :=
  review_iff check_55188a4fd589_18 e
example : tests check_55188a4fd589_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十九条（节选）　企业违反集体合同，侵犯职工劳动权益的，工会可以依法要求企业承担责任；
条件授权分支核对
-/
def check_441b8cf717e2_49 : Rule := ⟨"企业违反集体合同，侵犯职工劳动权益的", .caseFact, "工会", .permission, "依法要求企业承担责任"⟩
theorem rule_441b8cf717e2_49 (e : Evidence) :
    favorable (review check_441b8cf717e2_49 e) ↔ supported check_441b8cf717e2_49 e :=
  review_iff check_441b8cf717e2_49 e
example : tests check_441b8cf717e2_49 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十一条（节选）　企业的固定资产由于技术进步等原因，确需加速折旧的，可以缩短折旧年限或者采取加速折旧的方法。
条件授权分支核对
-/
def check_0a7fa5f7b162_21 : Rule := ⟨"企业的固定资产由于技术进步等原因，确需加速折旧的", .caseFact, "", .permission, "缩短折旧年限或者采取加速折旧的方法"⟩
theorem rule_0a7fa5f7b162_21 (e : Evidence) :
    favorable (review check_0a7fa5f7b162_21 e) ↔ supported check_0a7fa5f7b162_21 e :=
  review_iff check_0a7fa5f7b162_21 e
example : tests check_0a7fa5f7b162_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十八条（节选）　市、县（市）人民政府有关部门在办理建设工程规划许可证、商品房预售许可证、户籍登记、房地产广告登记手续时，涉及居民区、大型建筑物名称的，应当向民政部门查验标准地名使用证，对无标准地名使用证的不予办理。
条件履责分支核对
-/
def check_d29f06259dff_28 : Rule := ⟨"市、县（市）人民政府有关部门在办理建设工程规划许可证、商品房预售许可证、户籍登记、房地产广告登记手续时，涉及居民区、大型建筑物名称的", .caseFact, "", .duty, "向民政部门查验标准地名使用证，对无标准地名使用证的不予办理"⟩
theorem rule_d29f06259dff_28 (e : Evidence) :
    favorable (review check_d29f06259dff_28 e) ↔ supported check_d29f06259dff_28 e :=
  review_iff check_d29f06259dff_28 e
example : tests check_d29f06259dff_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第十三条（节选）　市、县人民政府组织编制的总体规划，在报上一级人民政府审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_e171b07aa5df_13 : Rule := ⟨"市、县人民政府组织编制的总体规划，在报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_e171b07aa5df_13 (e : Evidence) :
    favorable (review check_e171b07aa5df_13 e) ↔ supported check_e171b07aa5df_13 e :=
  review_iff check_e171b07aa5df_13 e
example : tests check_e171b07aa5df_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十八条（节选）　用于长途输送石油、成品油、天然气、液化石油气等的管线，一百一十千伏及以上等级的高压输电线路建设前，建设单位应当向城乡规划主管部门书面申请确定线路走廊和配套设施位置，并与周边建筑物、构筑物保持安全距离。
事前履责分支核对
-/
def check_e171b07aa5df_58 : Rule := ⟨"用于长途输送石油、成品油、天然气、液化石油气等的管线，一百一十千伏及以上等级的高压输电线路建设前", .before, "建设单位", .duty, "向城乡规划主管部门书面申请确定线路走廊和配套设施位置，并与周边建筑物、构筑物保持安全距离"⟩
theorem rule_e171b07aa5df_58 (e : Evidence) :
    favorable (review check_e171b07aa5df_58 e) ↔ supported check_e171b07aa5df_58 e :=
  review_iff check_e171b07aa5df_58 e
example : tests check_e171b07aa5df_58 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十六条（节选）　建设工程竣工后，建设单位应当持建设工程规划许可证、竣工勘验测绘报告等材料，向城乡规划主管部门申请规划核实。
事后履责分支核对
-/
def check_e171b07aa5df_66 : Rule := ⟨"建设工程竣工后", .after, "建设单位", .duty, "持建设工程规划许可证、竣工勘验测绘报告等材料，向城乡规划主管部门申请规划核实"⟩
theorem rule_e171b07aa5df_66 (e : Evidence) :
    favorable (review check_e171b07aa5df_66 e) ↔ supported check_e171b07aa5df_66 e :=
  review_iff check_e171b07aa5df_66 e
example : tests check_e171b07aa5df_66 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第四十二条（节选）　供水企业因自身责任造成供水管道跑水，给用户造成直接损失的，应当承担民事责任。
条件履责分支核对
-/
def check_9af1d8333214_42 : Rule := ⟨"供水企业因自身责任造成供水管道跑水，给用户造成直接损失的", .caseFact, "", .duty, "承担民事责任"⟩
theorem rule_9af1d8333214_42 (e : Evidence) :
    favorable (review check_9af1d8333214_42 e) ↔ supported check_9af1d8333214_42 e :=
  review_iff check_9af1d8333214_42 e
example : tests check_9af1d8333214_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十三条（节选）　城市轨道交通的出入口、地下空间、通风亭、冷却塔等设施，具备与周边用地一体化设计条件的，应当与周边建筑统筹设计，相互融合。
条件履责分支核对
-/
def check_43b306a64e48_13 : Rule := ⟨"城市轨道交通的出入口、地下空间、通风亭、冷却塔等设施，具备与周边用地一体化设计条件的", .caseFact, "", .duty, "与周边建筑统筹设计，相互融合"⟩
theorem rule_43b306a64e48_13 (e : Evidence) :
    favorable (review check_43b306a64e48_13 e) ↔ supported check_43b306a64e48_13 e :=
  review_iff check_43b306a64e48_13 e
example : tests check_43b306a64e48_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十四条（节选）　市政设施管理部门对产权单位、建设单位、维护责任单位未按本规定对井盖设施进行补装、更换、维修、填埋影响道路畅通的，可以予以补装、更换、维修、填埋，有关费用由产权单位、建设单位、维护责任单位承担。
条件授权分支核对
-/
def check_50cc0b53432a_14 : Rule := ⟨"市政设施管理部门对产权单位、建设单位、维护责任单位未按本规定对井盖设施进行补装、更换、维修、填埋影响道路畅通的", .caseFact, "", .permission, "予以补装、更换、维修、填埋，有关费用由产权单位、建设单位、维护责任单位承担"⟩
theorem rule_50cc0b53432a_14 (e : Evidence) :
    favorable (review check_50cc0b53432a_14 e) ↔ supported check_50cc0b53432a_14 e :=
  review_iff check_50cc0b53432a_14 e
example : tests check_50cc0b53432a_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第四十二条（节选）　企业事业单位和其他生产经营者违反本条例规定，造成或者可能造成严重大气污染、破坏生态等后果，或者有关证据可能灭失或者被隐匿的，负有大气环境保护监督管理职责的部门可以依法对有关场所、船舶、设施、设备、工具、物品采取查封、扣押等行政强制措施。
条件授权分支核对
-/
def check_c779bbecc27a_42 : Rule := ⟨"企业事业单位和其他生产经营者违反本条例规定，造成或者可能造成严重大气污染、破坏生态等后果，或者有关证据可能灭失或者被隐匿的", .caseFact, "负有大气环境保护监督管理职责的部门", .permission, "依法对有关场所、船舶、设施、设备、工具、物品采取查封、扣押等行政强制措施"⟩
theorem rule_c779bbecc27a_42 (e : Evidence) :
    favorable (review check_c779bbecc27a_42 e) ↔ supported check_c779bbecc27a_42 e :=
  review_iff check_c779bbecc27a_42 e
example : tests check_c779bbecc27a_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十三条（节选）　在编制控制性详细规划过程中，应当综合考虑山体保护的有关要求，避让山体保护控制线。
期间履责分支核对
-/
def check_f1add642c296_13 : Rule := ⟨"在编制控制性详细规划过程中", .during, "", .duty, "综合考虑山体保护的有关要求，避让山体保护控制线"⟩
theorem rule_f1add642c296_13 (e : Evidence) :
    favorable (review check_f1add642c296_13 e) ↔ supported check_f1add642c296_13 e :=
  review_iff check_f1add642c296_13 e
example : tests check_f1add642c296_13 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十六条（节选）　没有规定的，本单位工会或者上级工会可以与用人单位协商约定。
条件授权分支核对
-/
def check_8565113714bb_16 : Rule := ⟨"没有规定的", .caseFact, "本单位工会或者上级工会", .permission, "与用人单位协商约定"⟩
theorem rule_8565113714bb_16 (e : Evidence) :
    favorable (review check_8565113714bb_16 e) ↔ supported check_8565113714bb_16 e :=
  review_iff check_8565113714bb_16 e
example : tests check_8565113714bb_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第三十三条（节选）　未按规定拨缴工会经费或者缴纳工会筹备金的，上级工会应当督促缴纳。
条件履责分支核对
-/
def check_8565113714bb_33 : Rule := ⟨"未按规定拨缴工会经费或者缴纳工会筹备金的", .caseFact, "上级工会", .duty, "督促缴纳"⟩
theorem rule_8565113714bb_33 (e : Evidence) :
    favorable (review check_8565113714bb_33 e) ↔ supported check_8565113714bb_33 e :=
  review_iff check_8565113714bb_33 e
example : tests check_8565113714bb_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十一条（节选）　在城市道路空间新建、改建、扩建相关设施时，技术规范允许的，应当设置在地下。
条件履责分支核对
-/
def check_1d68ba7b3e30_51 : Rule := ⟨"在城市道路空间新建、改建、扩建相关设施时，技术规范允许的", .caseFact, "", .duty, "设置在地下"⟩
theorem rule_1d68ba7b3e30_51 (e : Evidence) :
    favorable (review check_1d68ba7b3e30_51 e) ↔ supported check_1d68ba7b3e30_51 e :=
  review_iff check_1d68ba7b3e30_51 e
example : tests check_1d68ba7b3e30_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十条（节选）　因不可抗力出现树枝折断、树木倒伏等情形，危及城市功能照明设施安全运行的，维护管理单位可以先采取紧急措施处理,并及时向园林绿化部门报告。
条件授权分支核对
-/
def check_1d68ba7b3e30_70 : Rule := ⟨"因不可抗力出现树枝折断、树木倒伏等情形，危及城市功能照明设施安全运行的", .caseFact, "维护管理单位", .permission, "先采取紧急措施处理,并及时向园林绿化部门报告"⟩
theorem rule_1d68ba7b3e30_70 (e : Evidence) :
    favorable (review check_1d68ba7b3e30_70 e) ↔ supported check_1d68ba7b3e30_70 e :=
  review_iff check_1d68ba7b3e30_70 e
example : tests check_1d68ba7b3e30_70 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第三十三条（节选）　未经授权制作、销售、使用志愿者标志，或者利用志愿服务组织、志愿者的名义、标志进行商业或者非法活动的，有关部门应当予以制止，并依法追究其责任。
条件履责分支核对
-/
def check_11dc18d790f9_33 : Rule := ⟨"未经授权制作、销售、使用志愿者标志，或者利用志愿服务组织、志愿者的名义、标志进行商业或者非法活动的", .caseFact, "有关部门", .duty, "予以制止，并依法追究其责任"⟩
theorem rule_11dc18d790f9_33 (e : Evidence) :
    favorable (review check_11dc18d790f9_33 e) ↔ supported check_11dc18d790f9_33 e :=
  review_iff check_11dc18d790f9_33 e
example : tests check_11dc18d790f9_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十二条（节选）　设置人对处理建议有异议的，城市管理部门应当组织自然资源和规划、市场监督管理、商务、文化和旅游等相关部门和专家学者代表、市民代表进行会商，出具保留或者整改意见书并通过户外广告和牌匾标识管理信息系统向社会公布。
条件履责分支核对
-/
def check_3dd15d4afca7_32 : Rule := ⟨"设置人对处理建议有异议的", .caseFact, "城市管理部门", .duty, "组织自然资源和规划、市场监督管理、商务、文化和旅游等相关部门和专家学者代表、市民代表进行会商，出具保留或者整改意见书并通过户外广告和牌匾标识管理信息系统向社会公布"⟩
theorem rule_3dd15d4afca7_32 (e : Evidence) :
    favorable (review check_3dd15d4afca7_32 e) ↔ supported check_3dd15d4afca7_32 e :=
  review_iff check_3dd15d4afca7_32 e
example : tests check_3dd15d4afca7_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十一条（节选）　异议登记期间，异议登记申请人起诉，人民法院不予受理或者依法驳回其诉讼请求的，权利人可以持登记申请、身份证明或者单位负责人证明和单位资格证、相应的证明文件申请注销异议登记。
条件授权分支核对
-/
def check_94a182d77e32_81 : Rule := ⟨"异议登记期间，异议登记申请人起诉，人民法院不予受理或者依法驳回其诉讼请求的", .caseFact, "权利人", .permission, "持登记申请、身份证明或者单位负责人证明和单位资格证、相应的证明文件申请注销异议登记"⟩
theorem rule_94a182d77e32_81 (e : Evidence) :
    favorable (review check_94a182d77e32_81 e) ↔ supported check_94a182d77e32_81 e :=
  review_iff check_94a182d77e32_81 e
example : tests check_94a182d77e32_81 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十四条（节选）　有本条例第十八条规定行为之一，给他人造成损害的，应当依法承担民事责任。
条件履责分支核对
-/
def check_4a785150e67e_44 : Rule := ⟨"有本条例第十八条规定行为之一，给他人造成损害的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_4a785150e67e_44 (e : Evidence) :
    favorable (review check_4a785150e67e_44 e) ↔ supported check_4a785150e67e_44 e :=
  review_iff check_4a785150e67e_44 e
example : tests check_4a785150e67e_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第七条（节选）　村民委员会每年进行收益分配前，应当准确地核算全年的收入和支出，清理债权和债务，完成承包合同的结算和兑现。
事前履责分支核对
-/
def check_d3bbc6e4d1fc_7 : Rule := ⟨"村民委员会每年进行收益分配前", .before, "", .duty, "准确地核算全年的收入和支出，清理债权和债务，完成承包合同的结算和兑现"⟩
theorem rule_d3bbc6e4d1fc_7 (e : Evidence) :
    favorable (review check_d3bbc6e4d1fc_7 e) ↔ supported check_d3bbc6e4d1fc_7 e :=
  review_iff check_d3bbc6e4d1fc_7 e
example : tests check_d3bbc6e4d1fc_7 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十条（节选）　生产建设项目进行土石方挖填的，应当减少地表扰动范围，采取覆盖、绿化等措施减少地表裸露面积、裸露时间；
条件履责分支核对
-/
def check_3c9b7394c1ce_20 : Rule := ⟨"生产建设项目进行土石方挖填的", .caseFact, "", .duty, "减少地表扰动范围，采取覆盖、绿化等措施减少地表裸露面积、裸露时间"⟩
theorem rule_3c9b7394c1ce_20 (e : Evidence) :
    favorable (review check_3c9b7394c1ce_20 e) ↔ supported check_3c9b7394c1ce_20 e :=
  review_iff check_3c9b7394c1ce_20 e
example : tests check_3c9b7394c1ce_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十七条（节选）　市、县（市、区）烟草专卖行政主管部门自行查处的违反烟草专卖法律、法规的案件，涉嫌犯罪的，应当移送有关部门处理。
条件履责分支核对
-/
def check_9a2180065b06_17 : Rule := ⟨"市、县（市、区）烟草专卖行政主管部门自行查处的违反烟草专卖法律、法规的案件，涉嫌犯罪的", .caseFact, "", .duty, "移送有关部门处理"⟩
theorem rule_9a2180065b06_17 (e : Evidence) :
    favorable (review check_9a2180065b06_17 e) ↔ supported check_9a2180065b06_17 e :=
  review_iff check_9a2180065b06_17 e
example : tests check_9a2180065b06_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十条（节选）　城市中心区进行电力线路建设时，条件许可的，应当实施地下敷设建设方案。
条件履责分支核对
-/
def check_65a54c721f6f_20 : Rule := ⟨"城市中心区进行电力线路建设时，条件许可的", .caseFact, "", .duty, "实施地下敷设建设方案"⟩
theorem rule_65a54c721f6f_20 (e : Evidence) :
    favorable (review check_65a54c721f6f_20 e) ↔ supported check_65a54c721f6f_20 e :=
  review_iff check_65a54c721f6f_20 e
example : tests check_65a54c721f6f_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第三十条（节选）　重要用户根据国家有关规定配备了双电源、多电源、自备应急电源以及非电性质的应急装置等设施，并符合供电条件的，电力供应企业应当予以供电。
条件履责分支核对
-/
def check_65a54c721f6f_30 : Rule := ⟨"重要用户根据国家有关规定配备了双电源、多电源、自备应急电源以及非电性质的应急装置等设施，并符合供电条件的", .caseFact, "电力供应企业", .duty, "予以供电"⟩
theorem rule_65a54c721f6f_30 (e : Evidence) :
    favorable (review check_65a54c721f6f_30 e) ↔ supported check_65a54c721f6f_30 e :=
  review_iff check_65a54c721f6f_30 e
example : tests check_65a54c721f6f_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第七十一条（节选）　擅自在电力设施上安装其他设施的，电力设施产权人可以拆除，费用由安装人承担。
条件授权分支核对
-/
def check_65a54c721f6f_71 : Rule := ⟨"擅自在电力设施上安装其他设施的", .caseFact, "电力设施产权人", .permission, "拆除，费用由安装人承担"⟩
theorem rule_65a54c721f6f_71 (e : Evidence) :
    favorable (review check_65a54c721f6f_71 e) ↔ supported check_65a54c721f6f_71 e :=
  review_iff check_65a54c721f6f_71 e
example : tests check_65a54c721f6f_71 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十条（节选）　承担市级以上重点科研开发项目的科学技术工作者，在承担任务期间，所在单位应当给予一定的科研津贴。
期间履责分支核对
-/
def check_a73b39daba73_20 : Rule := ⟨"承担市级以上重点科研开发项目的科学技术工作者，在承担任务期间", .during, "所在单位", .duty, "给予一定的科研津贴"⟩
theorem rule_a73b39daba73_20 (e : Evidence) :
    favorable (review check_a73b39daba73_20 e) ↔ supported check_a73b39daba73_20 e :=
  review_iff check_a73b39daba73_20 e
example : tests check_a73b39daba73_20 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十七条（节选）　在确定国民经济计划和社会发展计划时，应当逐年增加技术改造资金占固定资产投资的比重和消化、吸收、创新资金占技术引进投资的比重，对中间试验基地、重点试验室建设投资及其他科学技术基础设施建设投资优先安排。
当时履责分支核对
-/
def check_a73b39daba73_27 : Rule := ⟨"在确定国民经济计划和社会发展计划时", .atEvent, "", .duty, "逐年增加技术改造资金占固定资产投资的比重和消化、吸收、创新资金占技术引进投资的比重，对中间试验基地、重点试验室建设投资及其他科学技术基础设施建设投资优先安排"⟩
theorem rule_a73b39daba73_27 (e : Evidence) :
    favorable (review check_a73b39daba73_27 e) ↔ supported check_a73b39daba73_27 e :=
  review_iff check_a73b39daba73_27 e
example : tests check_a73b39daba73_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第十条（节选）　制定年度绩效目标，涉及经济社会发展的重大事项或者专业性较强的事项的，绩效责任单位应当事先组织必要性和可行性论证。
条件履责分支核对
-/
def check_183554a0a20c_10 : Rule := ⟨"制定年度绩效目标，涉及经济社会发展的重大事项或者专业性较强的事项的", .caseFact, "绩效责任单位", .duty, "事先组织必要性和可行性论证"⟩
theorem rule_183554a0a20c_10 (e : Evidence) :
    favorable (review check_183554a0a20c_10 e) ↔ supported check_183554a0a20c_10 e :=
  review_iff check_183554a0a20c_10 e
example : tests check_183554a0a20c_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第七条（节选）　法律、法规、规章对行政审批事项实施规定不明确的，行业管理部门应当会同行政审批服务部门依法制定实施细则、工作规程等，提升行政审批规范化水平。
条件履责分支核对
-/
def check_a9954c042f91_7 : Rule := ⟨"法律、法规、规章对行政审批事项实施规定不明确的", .caseFact, "行业管理部门", .duty, "会同行政审批服务部门依法制定实施细则、工作规程等，提升行政审批规范化水平"⟩
theorem rule_a9954c042f91_7 (e : Evidence) :
    favorable (review check_a9954c042f91_7 e) ↔ supported check_a9954c042f91_7 e :=
  review_iff check_a9954c042f91_7 e
example : tests check_a9954c042f91_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第八条（节选）　有关部门起草地方性法规、政府规章草案或者制定、修改、废止、解释行政规范性文件、行业规划、技术标准规范时，涉及行政审批与监督管理事项的，应当与行政审批服务部门或者监督管理部门共同研究论证，并及时告知公布实施的相关事项。
条件履责分支核对
-/
def check_a9954c042f91_8 : Rule := ⟨"有关部门起草地方性法规、政府规章草案或者制定、修改、废止、解释行政规范性文件、行业规划、技术标准规范时，涉及行政审批与监督管理事项的", .caseFact, "", .duty, "与行政审批服务部门或者监督管理部门共同研究论证，并及时告知公布实施的相关事项"⟩
theorem rule_a9954c042f91_8 (e : Evidence) :
    favorable (review check_a9954c042f91_8 e) ↔ supported check_a9954c042f91_8 e :=
  review_iff check_a9954c042f91_8 e
example : tests check_a9954c042f91_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十九条（节选）　行人通过路口或者横过道路时，有人行横道或者行人过街设施的，应当走人行横道或者过街设施；
条件履责分支核对
-/
def check_4e3e1f2a03cc_39 : Rule := ⟨"行人通过路口或者横过道路时，有人行横道或者行人过街设施的", .caseFact, "", .duty, "走人行横道或者过街设施"⟩
theorem rule_4e3e1f2a03cc_39 (e : Evidence) :
    favorable (review check_4e3e1f2a03cc_39 e) ↔ supported check_4e3e1f2a03cc_39 e :=
  review_iff check_4e3e1f2a03cc_39 e
example : tests check_4e3e1f2a03cc_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
