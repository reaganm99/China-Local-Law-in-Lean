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

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二十四条（节选）　在开展非物质文化遗产考察、采访等有关活动中，不得侵占、损毁非物质文化遗产的资料、实物，不得侵害非物质文化遗产权利人的合法权益。
条件下的两项禁止
-/
def check_bc246a44de47_24 : Branch := ⟨.bb, "在开展非物质文化遗产考察、采访等有关活动中", "", "侵占、损毁非物质文化遗产的资料、实物", "侵害非物质文化遗产权利人的合法权益"⟩
theorem rule_bc246a44de47_24 (e) :
    evaluate check_bc246a44de47_24 e = .opposed ↔ Violated check_bc246a44de47_24 e :=
  conflict_iff _ _
example : tests check_bc246a44de47_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十四条（节选）　对常务委员会有关工作机构的重要意见没有采纳的，应当向其反馈。
分句条件义务
-/
def check_85032ca7f8cb_24 : Branch := ⟨.d, "对常务委员会有关工作机构的重要意见没有采纳的", "", "向其反馈", ""⟩
theorem rule_85032ca7f8cb_24 (e) :
    evaluate check_85032ca7f8cb_24 e = .opposed ↔ Violated check_85032ca7f8cb_24 e :=
  conflict_iff _ _
example : tests check_85032ca7f8cb_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十二条（节选）　对企业提出的因产品出口受到国外反倾销、反补贴或者保护措施调查并被提起诉讼的，应当支持其应诉。
分句条件义务
-/
def check_ff2f8f34ec24_12 : Branch := ⟨.d, "对企业提出的因产品出口受到国外反倾销、反补贴或者保护措施调查并被提起诉讼的", "", "支持其应诉", ""⟩
theorem rule_ff2f8f34ec24_12 (e) :
    evaluate check_ff2f8f34ec24_12 e = .opposed ↔ Violated check_ff2f8f34ec24_12 e :=
  conflict_iff _ _
example : tests check_ff2f8f34ec24_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十七条（节选）　咨询人要求提供相关书面材料的，应当即时予以提供；
分句条件义务
-/
def check_ff2f8f34ec24_27 : Branch := ⟨.d, "咨询人要求提供相关书面材料的", "", "即时予以提供", ""⟩
theorem rule_ff2f8f34ec24_27 (e) :
    evaluate check_ff2f8f34ec24_27 e = .opposed ↔ Violated check_ff2f8f34ec24_27 e :=
  conflict_iff _ _
example : tests check_ff2f8f34ec24_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第三十三条（节选）　收费项目或者标准发生变化的，应当及时公布。
分句条件义务
-/
def check_ff2f8f34ec24_33 : Branch := ⟨.d, "收费项目或者标准发生变化的", "", "及时公布", ""⟩
theorem rule_ff2f8f34ec24_33 (e) :
    evaluate check_ff2f8f34ec24_33 e = .opposed ↔ Violated check_ff2f8f34ec24_33 e :=
  conflict_iff _ _
example : tests check_ff2f8f34ec24_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十条（节选）　市场监督管理部门办理企业登记时，应当一次性告知企业需要办理的经营许可事项，并及时将有关企业登记注册信息推送有关部门。
条件下的两项义务
-/
def check_b99e924cb398_10 : Branch := ⟨.dd, "市场监督管理部门办理企业登记时", "", "一次性告知企业需要办理的经营许可事项", "及时将有关企业登记注册信息推送有关部门"⟩
theorem rule_b99e924cb398_10 (e) :
    evaluate check_b99e924cb398_10 e = .opposed ↔ Violated check_b99e924cb398_10 e :=
  conflict_iff _ _
example : tests check_b99e924cb398_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十三条（节选）　有关部门能够依法直接处理或者通过调解方式化解纠纷的，应当及时处理，不得拒绝申请。
条件下的义务与禁止
-/
def check_b99e924cb398_53 : Branch := ⟨.db, "有关部门能够依法直接处理或者通过调解方式化解纠纷的", "", "及时处理", "拒绝申请"⟩
theorem rule_b99e924cb398_53 (e) :
    evaluate check_b99e924cb398_53 e = .opposed ↔ Violated check_b99e924cb398_53 e :=
  conflict_iff _ _
example : tests check_b99e924cb398_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第十一条（节选）　业主委员会逾期未换届的，街道办事处、乡镇人民政府应当责令其限期组织换届；
分句条件义务
-/
def check_acefd529c497_11 : Branch := ⟨.d, "业主委员会逾期未换届的", "街道办事处、乡镇人民政府", "责令其限期组织换届", ""⟩
theorem rule_acefd529c497_11 (e) :
    evaluate check_acefd529c497_11 e = .opposed ↔ Violated check_acefd529c497_11 e :=
  conflict_iff _ _
example : tests check_acefd529c497_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第二十二条（节选）　设置在三层及以上的，应当配置电梯。
分句条件义务
-/
def check_acefd529c497_22 : Branch := ⟨.d, "设置在三层及以上的", "", "配置电梯", ""⟩
theorem rule_acefd529c497_22 (e) :
    evaluate check_acefd529c497_22 e = .opposed ↔ Violated check_acefd529c497_22 e :=
  conflict_iff _ _
example : tests check_acefd529c497_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十八条（节选）　业主大会成立前，物业服务企业应当与居民委员会、村民委员会设立公共收益共管账户；
分句条件义务
-/
def check_acefd529c497_38 : Branch := ⟨.d, "业主大会成立前", "物业服务企业", "与居民委员会、村民委员会设立公共收益共管账户", ""⟩
theorem rule_acefd529c497_38 (e) :
    evaluate check_acefd529c497_38 e = .opposed ↔ Violated check_acefd529c497_38 e :=
  conflict_iff _ _
example : tests check_acefd529c497_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十一条（节选）　对于民营经济组织利用自有存量土地建设公共租赁住房作为其员工公寓的，市、县（市）区人民政府应当将其纳入当地公共租赁住房建设计划，享受同等优惠政策。
分句条件义务
-/
def check_a9054735f30c_11 : Branch := ⟨.d, "对于民营经济组织利用自有存量土地建设公共租赁住房作为其员工公寓的", "市、县（市）区人民政府", "将其纳入当地公共租赁住房建设计划，享受同等优惠政策", ""⟩
theorem rule_a9054735f30c_11 (e) :
    evaluate check_a9054735f30c_11 e = .opposed ↔ Violated check_a9054735f30c_11 e :=
  conflict_iff _ _
example : tests check_a9054735f30c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十九条（节选）　银行、保险机构支持民营经济组织的生产经营活动产生风险损失的，市人民政府应当建立风险补偿机制。
分句条件义务
-/
def check_a9054735f30c_19 : Branch := ⟨.d, "银行、保险机构支持民营经济组织的生产经营活动产生风险损失的", "市人民政府", "建立风险补偿机制", ""⟩
theorem rule_a9054735f30c_19 (e) :
    evaluate check_a9054735f30c_19 e = .opposed ↔ Violated check_a9054735f30c_19 e :=
  conflict_iff _ _
example : tests check_a9054735f30c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十二条（节选）　建立院士工作站、博士后科研工作站和技能大师工作室的，市人民政府应当给予奖励。
分句条件义务
-/
def check_a9054735f30c_22 : Branch := ⟨.d, "建立院士工作站、博士后科研工作站和技能大师工作室的", "市人民政府", "给予奖励", ""⟩
theorem rule_a9054735f30c_22 (e) :
    evaluate check_a9054735f30c_22 e = .opposed ↔ Violated check_a9054735f30c_22 e :=
  conflict_iff _ _
example : tests check_a9054735f30c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十三条（节选）　逾期不能兑现的，应当予以书面说明。
分句条件义务
-/
def check_a9054735f30c_23 : Branch := ⟨.d, "逾期不能兑现的", "", "予以书面说明", ""⟩
theorem rule_a9054735f30c_23 (e) :
    evaluate check_a9054735f30c_23 e = .opposed ↔ Violated check_a9054735f30c_23 e :=
  conflict_iff _ _
example : tests check_a9054735f30c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十八条（节选）　对民营经济组织因产品出口受到国外反倾销、反补贴或者保护措施调查并被提起诉讼的，应当支持其应诉。
分句条件义务
-/
def check_a9054735f30c_28 : Branch := ⟨.d, "对民营经济组织因产品出口受到国外反倾销、反补贴或者保护措施调查并被提起诉讼的", "", "支持其应诉", ""⟩
theorem rule_a9054735f30c_28 (e) :
    evaluate check_a9054735f30c_28 e = .opposed ↔ Violated check_a9054735f30c_28 e :=
  conflict_iff _ _
example : tests check_a9054735f30c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十三条（节选）　行政事业性收费项目或者征收标准发生变化的，应当及时公布。
分句条件义务
-/
def check_a9054735f30c_33 : Branch := ⟨.d, "行政事业性收费项目或者征收标准发生变化的", "", "及时公布", ""⟩
theorem rule_a9054735f30c_33 (e) :
    evaluate check_a9054735f30c_33 e = .opposed ↔ Violated check_a9054735f30c_33 e :=
  conflict_iff _ _
example : tests check_a9054735f30c_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第十四条（节选）　任何单位和个人不得侵占、擅自拆除公共全民健身场地设施，不得擅自改变公共全民健身场地设施的功能、用途或者妨碍其正常使用。
两项禁止
-/
def check_f42f52b7c44c_14 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、擅自拆除公共全民健身场地设施", "擅自改变公共全民健身场地设施的功能、用途或者妨碍其正常使用"⟩
theorem rule_f42f52b7c44c_14 (e) :
    evaluate check_f42f52b7c44c_14 e = .opposed ↔ Violated check_f42f52b7c44c_14 e :=
  conflict_iff _ _
example : tests check_f42f52b7c44c_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第二十一条（节选）　任何单位和个人不得擅自改变国土空间规划确定的公园用地性质，不得以开发、市政建设等名义占用公园绿地。
两项禁止
-/
def check_d615cb1ded8d_21 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变国土空间规划确定的公园用地性质", "以开发、市政建设等名义占用公园绿地"⟩
theorem rule_d615cb1ded8d_21 (e) :
    evaluate check_d615cb1ded8d_21 e = .opposed ↔ Violated check_d615cb1ded8d_21 e :=
  conflict_iff _ _
example : tests check_d615cb1ded8d_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第十九条（节选）　携带未在本市登记的犬只进入本市重点管理区域的，应当持有犬只免疫证明；
分句条件义务
-/
def check_0ed234e1bec3_19 : Branch := ⟨.d, "携带未在本市登记的犬只进入本市重点管理区域的", "", "持有犬只免疫证明", ""⟩
theorem rule_0ed234e1bec3_19 (e) :
    evaluate check_0ed234e1bec3_19 e = .opposed ↔ Violated check_0ed234e1bec3_19 e :=
  conflict_iff _ _
example : tests check_0ed234e1bec3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二十五条（节选）　养犬人发现饲养的犬只患有或者疑似患有狂犬病的，应当立即采取隔离控制措施，并及时报告公安机关和动物疾病预防控制机构。
条件下的两项义务
-/
def check_0ed234e1bec3_25 : Branch := ⟨.dd, "养犬人发现饲养的犬只患有或者疑似患有狂犬病的", "", "立即采取隔离控制措施", "及时报告公安机关和动物疾病预防控制机构"⟩
theorem rule_0ed234e1bec3_25 (e) :
    evaluate check_0ed234e1bec3_25 e = .opposed ↔ Violated check_0ed234e1bec3_25 e :=
  conflict_iff _ _
example : tests check_0ed234e1bec3_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第十七条（节选）　餐饮经营者不得设置最低消费，不得以包间费、开瓶费等方式变相设置最低消费。
两项禁止
-/
def check_19c55b744c7d_17 : Branch := ⟨.bb, "", "餐饮经营者", "设置最低消费", "以包间费、开瓶费等方式变相设置最低消费"⟩
theorem rule_19c55b744c7d_17 (e) :
    evaluate check_19c55b744c7d_17 e = .opposed ↔ Violated check_19c55b744c7d_17 e :=
  conflict_iff _ _
example : tests check_19c55b744c7d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十七条（节选）　未同时订立书面劳动合同的，应当自用工之日起一个月内订立。
分句条件义务
-/
def check_6b6e6808be09_17 : Branch := ⟨.d, "未同时订立书面劳动合同的", "", "自用工之日起一个月内订立", ""⟩
theorem rule_6b6e6808be09_17 (e) :
    evaluate check_6b6e6808be09_17 e = .opposed ↔ Violated check_6b6e6808be09_17 e :=
  conflict_iff _ _
example : tests check_6b6e6808be09_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十八条（节选）　用人单位自用工之日起超过一个月不满一年未与劳动者订立书面劳动合同的，应当依法向劳动者每月支付两倍的工资，并与劳动者补订书面劳动合同。
条件下的两项义务
-/
def check_6b6e6808be09_18 : Branch := ⟨.dd, "用人单位自用工之日起超过一个月不满一年未与劳动者订立书面劳动合同的", "", "依法向劳动者每月支付两倍的工资", "与劳动者补订书面劳动合同"⟩
theorem rule_6b6e6808be09_18 (e) :
    evaluate check_6b6e6808be09_18 e = .opposed ↔ Violated check_6b6e6808be09_18 e :=
  conflict_iff _ _
example : tests check_6b6e6808be09_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十九条（节选）　续订固定期限劳动合同的，用人单位和劳动者应当在劳动合同期满前一个月协商续订劳动合同；
分句条件义务
-/
def check_6b6e6808be09_19 : Branch := ⟨.d, "续订固定期限劳动合同的", "用人单位和劳动者", "在劳动合同期满前一个月协商续订劳动合同", ""⟩
theorem rule_6b6e6808be09_19 (e) :
    evaluate check_6b6e6808be09_19 e = .opposed ↔ Violated check_6b6e6808be09_19 e :=
  conflict_iff _ _
example : tests check_6b6e6808be09_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十条（节选）　由于历史原因造成保护范围和空间不足的，市、县（市）区人民政府应当在城乡建设和改造中予以调整完善，有计划地组织治理。
分句条件义务
-/
def check_982f50e8f9d3_10 : Branch := ⟨.d, "由于历史原因造成保护范围和空间不足的", "市、县（市）区人民政府", "在城乡建设和改造中予以调整完善，有计划地组织治理", ""⟩
theorem rule_982f50e8f9d3_10 (e) :
    evaluate check_982f50e8f9d3_10 e = .opposed ↔ Violated check_982f50e8f9d3_10 e :=
  conflict_iff _ _
example : tests check_982f50e8f9d3_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十六条（节选）　在噪声敏感建筑物集中区域装卸、运输货物的，应当采取措施，不得干扰他人正常生活、工作和学习。
条件下的义务与禁止
-/
def check_c18dfeedc321_26 : Branch := ⟨.db, "在噪声敏感建筑物集中区域装卸、运输货物的", "", "采取措施", "干扰他人正常生活、工作和学习"⟩
theorem rule_c18dfeedc321_26 (e) :
    evaluate check_c18dfeedc321_26 e = .opposed ↔ Violated check_c18dfeedc321_26 e :=
  conflict_iff _ _
example : tests check_c18dfeedc321_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十八条（节选）　经营文化娱乐场所的，应当符合国家规定的噪声排放标准，并按照规定配置噪声污染防治设施。
条件下的两项义务
-/
def check_c18dfeedc321_28 : Branch := ⟨.dd, "经营文化娱乐场所的", "", "符合国家规定的噪声排放标准", "按照规定配置噪声污染防治设施"⟩
theorem rule_c18dfeedc321_28 (e) :
    evaluate check_c18dfeedc321_28 e = .opposed ↔ Violated check_c18dfeedc321_28 e :=
  conflict_iff _ _
example : tests check_c18dfeedc321_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十二条（节选）　劝阻、调解无效的，应当及时向公安机关报告并协助处理。
分句条件义务
-/
def check_c18dfeedc321_32 : Branch := ⟨.d, "劝阻、调解无效的", "", "及时向公安机关报告并协助处理", ""⟩
theorem rule_c18dfeedc321_32 (e) :
    evaluate check_c18dfeedc321_32 e = .opposed ↔ Violated check_c18dfeedc321_32 e :=
  conflict_iff _ _
example : tests check_c18dfeedc321_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十条（节选）　地下管线工程建设前，应当依据地下管线综合规划和控制性详细规划，依法办理建设工程规划审批手续。
分句条件义务
-/
def check_7e4dea7042cf_10 : Branch := ⟨.d, "地下管线工程建设前", "", "依据地下管线综合规划和控制性详细规划，依法办理建设工程规划审批手续", ""⟩
theorem rule_7e4dea7042cf_10 (e) :
    evaluate check_7e4dea7042cf_10 e = .opposed ↔ Violated check_7e4dea7042cf_10 e :=
  conflict_iff _ _
example : tests check_7e4dea7042cf_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十四条（节选）　地下管线工程需要挖掘道路的，地下管线建设单位应当办理道路挖掘等审批手续；
分句条件义务
-/
def check_7e4dea7042cf_14 : Branch := ⟨.d, "地下管线工程需要挖掘道路的", "地下管线建设单位", "办理道路挖掘等审批手续", ""⟩
theorem rule_7e4dea7042cf_14 (e) :
    evaluate check_7e4dea7042cf_14 e = .opposed ↔ Violated check_7e4dea7042cf_14 e :=
  conflict_iff _ _
example : tests check_7e4dea7042cf_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十一条（节选）　在地下管线工程办理施工审批或者道路挖掘审批前，地下管线建设单位应当确定地下管线竣工测量单位；
分句条件义务
-/
def check_7e4dea7042cf_21 : Branch := ⟨.d, "在地下管线工程办理施工审批或者道路挖掘审批前", "地下管线建设单位", "确定地下管线竣工测量单位", ""⟩
theorem rule_7e4dea7042cf_21 (e) :
    evaluate check_7e4dea7042cf_21 e = .opposed ↔ Violated check_7e4dea7042cf_21 e :=
  conflict_iff _ _
example : tests check_7e4dea7042cf_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十八条（节选）　确需改变的，应当报城乡规划主管部门批准。
分句条件义务
-/
def check_17f0adbb0342_38 : Branch := ⟨.d, "确需改变的", "", "报城乡规划主管部门批准", ""⟩
theorem rule_17f0adbb0342_38 (e) :
    evaluate check_17f0adbb0342_38 e = .opposed ↔ Violated check_17f0adbb0342_38 e :=
  conflict_iff _ _
example : tests check_17f0adbb0342_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十三条（节选）　村民住宅建设所在区域已实施集体集中建房的，不得申请单独建房；
分句条件禁止
-/
def check_17f0adbb0342_43 : Branch := ⟨.b, "村民住宅建设所在区域已实施集体集中建房的", "", "申请单独建房", ""⟩
theorem rule_17f0adbb0342_43 (e) :
    evaluate check_17f0adbb0342_43 e = .opposed ↔ Violated check_17f0adbb0342_43 e :=
  conflict_iff _ _
example : tests check_17f0adbb0342_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五十条（节选）　发现不符合城乡规划的，应当及时制止，并协助城乡规划主管部门、城市管理部门予以处理。
条件下的两项义务
-/
def check_17f0adbb0342_50 : Branch := ⟨.dd, "发现不符合城乡规划的", "", "及时制止", "协助城乡规划主管部门、城市管理部门予以处理"⟩
theorem rule_17f0adbb0342_50 (e) :
    evaluate check_17f0adbb0342_50 e = .opposed ↔ Violated check_17f0adbb0342_50 e :=
  conflict_iff _ _
example : tests check_17f0adbb0342_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十七条（节选）　工程竣工后，应当经城市供水单位参与验收。
分句条件义务
-/
def check_26073ceee461_17 : Branch := ⟨.d, "工程竣工后", "", "经城市供水单位参与验收", ""⟩
theorem rule_26073ceee461_17 (e) :
    evaluate check_26073ceee461_17 e = .opposed ↔ Violated check_26073ceee461_17 e :=
  conflict_iff _ _
example : tests check_26073ceee461_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第二十四条（节选）　水质检测不合格的，市、县（市）人民政府城市供水行政主管部门应当依法处置，确保用水安全。
分句条件义务
-/
def check_26073ceee461_24 : Branch := ⟨.d, "水质检测不合格的", "市、县（市）人民政府城市供水行政主管部门", "依法处置，确保用水安全", ""⟩
theorem rule_26073ceee461_24 (e) :
    evaluate check_26073ceee461_24 e = .opposed ↔ Violated check_26073ceee461_24 e :=
  conflict_iff _ _
example : tests check_26073ceee461_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第二十一条（节选）　造成损失的，应当依法赔偿损失。
分句条件义务
-/
def check_c30e87c6a164_21 : Branch := ⟨.d, "造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_c30e87c6a164_21 (e) :
    evaluate check_c30e87c6a164_21 e = .opposed ↔ Violated check_c30e87c6a164_21 e :=
  conflict_iff _ _
example : tests check_c30e87c6a164_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第二十二条（节选）　在办理户外广告登记时，应当要求申请人出具由城市管理行政主管部门批准的户外广告载体使用权文件。
分句条件义务
-/
def check_c30e87c6a164_22 : Branch := ⟨.d, "在办理户外广告登记时", "", "要求申请人出具由城市管理行政主管部门批准的户外广告载体使用权文件", ""⟩
theorem rule_c30e87c6a164_22 (e) :
    evaluate check_c30e87c6a164_22 e = .opposed ↔ Violated check_c30e87c6a164_22 e :=
  conflict_iff _ _
example : tests check_c30e87c6a164_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第五十三条（节选）　采集信息时，有关单位和个人应当支持、配合。
分句条件义务
-/
def check_c30e87c6a164_53 : Branch := ⟨.d, "采集信息时", "有关单位和个人", "支持、配合", ""⟩
theorem rule_c30e87c6a164_53 (e) :
    evaluate check_c30e87c6a164_53 e = .opposed ↔ Violated check_c30e87c6a164_53 e :=
  conflict_iff _ _
example : tests check_c30e87c6a164_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十二条（节选）　设计方案确需变更时，应当经原批准机关审批，并不得减少绿化指标。
条件下的义务与禁止
-/
def check_b01603cd0151_22 : Branch := ⟨.db, "设计方案确需变更时", "", "经原批准机关审批", "减少绿化指标"⟩
theorem rule_b01603cd0151_22 (e) :
    evaluate check_b01603cd0151_22 e = .opposed ↔ Violated check_b01603cd0151_22 e :=
  conflict_iff _ _
example : tests check_b01603cd0151_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十三条（节选）　建设单位不得提前实施建设，不得擅自压缩工期。
两项禁止
-/
def check_e1d4b77b5a38_13 : Branch := ⟨.bb, "", "建设单位", "提前实施建设", "擅自压缩工期"⟩
theorem rule_e1d4b77b5a38_13 (e) :
    evaluate check_e1d4b77b5a38_13 e = .opposed ↔ Violated check_e1d4b77b5a38_13 e :=
  conflict_iff _ _
example : tests check_e1d4b77b5a38_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十五条（节选）　城市轨道交通建设需要迁移公共绿化树木或者迁移改造杆线、管线、管廊以及其他公用设施的，有关产权单位应当按照有关规定及时迁移、改造，并依法办理手续。
条件下的两项义务
-/
def check_e1d4b77b5a38_15 : Branch := ⟨.dd, "城市轨道交通建设需要迁移公共绿化树木或者迁移改造杆线、管线、管廊以及其他公用设施的", "有关产权单位", "按照有关规定及时迁移、改造", "依法办理手续"⟩
theorem rule_e1d4b77b5a38_15 (e) :
    evaluate check_e1d4b77b5a38_15 e = .opposed ↔ Violated check_e1d4b77b5a38_15 e :=
  conflict_iff _ _
example : tests check_e1d4b77b5a38_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第四十四条（节选）　作业活动对城市轨道交通设施造成损坏的，作业单位应当按照原技术标准恢复，并会同城市轨道交通建设运营单位对可能产生的影响进行评估。
条件下的两项义务
-/
def check_e1d4b77b5a38_44 : Branch := ⟨.dd, "作业活动对城市轨道交通设施造成损坏的", "作业单位", "按照原技术标准恢复", "会同城市轨道交通建设运营单位对可能产生的影响进行评估"⟩
theorem rule_e1d4b77b5a38_44 (e) :
    evaluate check_e1d4b77b5a38_44 e = .opposed ↔ Violated check_e1d4b77b5a38_44 e :=
  conflict_iff _ _
example : tests check_e1d4b77b5a38_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十五条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按照《安徽省实施〈中华人民共和国土地管理法〉办法》的规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_3f953737490f_15 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "按照《安徽省实施〈中华人民共和国土地管理法〉办法》的规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_3f953737490f_15 (e) :
    evaluate check_3f953737490f_15 e = .opposed ↔ Violated check_3f953737490f_15 e :=
  conflict_iff _ _
example : tests check_3f953737490f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第三十八条（节选）　造成对基本农田污染危害的，应当依据《中华人民共和国环境保护法》第四十一条的规定排除危害，赔偿损失。
分句条件义务
-/
def check_3f953737490f_38 : Branch := ⟨.d, "造成对基本农田污染危害的", "", "依据《中华人民共和国环境保护法》第四十一条的规定排除危害，赔偿损失", ""⟩
theorem rule_3f953737490f_38 (e) :
    evaluate check_3f953737490f_38 e = .opposed ↔ Violated check_3f953737490f_38 e :=
  conflict_iff _ _
example : tests check_3f953737490f_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十五条（节选）　确需排放的，应当经过净化处理，不得超过规定的排放标准、总量控制指标；
条件下的义务与禁止
-/
def check_efcd18cdaea5_15 : Branch := ⟨.db, "确需排放的", "", "经过净化处理", "超过规定的排放标准、总量控制指标"⟩
theorem rule_efcd18cdaea5_15 (e) :
    evaluate check_efcd18cdaea5_15 e = .opposed ↔ Violated check_efcd18cdaea5_15 e :=
  conflict_iff _ _
example : tests check_efcd18cdaea5_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十条（节选）　居家养老服务设施未达到配置标准的，县（市）区人民政府应当通过新建、改建、购置、置换、租赁、改造等方式配置，并在规定的期限内达到配置标准。
条件下的两项义务
-/
def check_de787ca0874e_20 : Branch := ⟨.dd, "居家养老服务设施未达到配置标准的", "县（市）区人民政府", "通过新建、改建、购置、置换、租赁、改造等方式配置", "在规定的期限内达到配置标准"⟩
theorem rule_de787ca0874e_20 (e) :
    evaluate check_de787ca0874e_20 e = .opposed ↔ Violated check_de787ca0874e_20 e :=
  conflict_iff _ _
example : tests check_de787ca0874e_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十一条（节选）　任何单位和个人不得侵占学校规划用地，不得在学校规划用地上建设与教育教学无关的建筑物、构筑物和其他设施。
两项禁止
-/
def check_86919fe9a9e0_11 : Branch := ⟨.bb, "", "任何单位和个人", "侵占学校规划用地", "在学校规划用地上建设与教育教学无关的建筑物、构筑物和其他设施"⟩
theorem rule_86919fe9a9e0_11 (e) :
    evaluate check_86919fe9a9e0_11 e = .opposed ↔ Violated check_86919fe9a9e0_11 e :=
  conflict_iff _ _
example : tests check_86919fe9a9e0_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十九条（节选）　对现有不符合城市容貌标准的，应当逐步改造或者拆除。
分句条件义务
-/
def check_de04d8fbddfd_19 : Branch := ⟨.d, "对现有不符合城市容貌标准的", "", "逐步改造或者拆除", ""⟩
theorem rule_de04d8fbddfd_19 (e) :
    evaluate check_de04d8fbddfd_19 e = .opposed ↔ Violated check_de04d8fbddfd_19 e :=
  conflict_iff _ _
example : tests check_de04d8fbddfd_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十一条（节选）　单位和个人饲养信鸽、宠物的，不得影响环境卫生；
分句条件禁止
-/
def check_de04d8fbddfd_31 : Branch := ⟨.b, "单位和个人饲养信鸽、宠物的", "", "影响环境卫生", ""⟩
theorem rule_de04d8fbddfd_31 (e) :
    evaluate check_de04d8fbddfd_31 e = .opposed ↔ Violated check_de04d8fbddfd_31 e :=
  conflict_iff _ _
example : tests check_de04d8fbddfd_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十六条（节选）　对不符合城市环境卫生标准的，不得开工；
分句条件禁止
-/
def check_de04d8fbddfd_46 : Branch := ⟨.b, "对不符合城市环境卫生标准的", "", "开工", ""⟩
theorem rule_de04d8fbddfd_46 (e) :
    evaluate check_de04d8fbddfd_46 e = .opposed ↔ Violated check_de04d8fbddfd_46 e :=
  conflict_iff _ _
example : tests check_de04d8fbddfd_46 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十七条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾，不得将建筑垃圾和生活垃圾等其他固体废物混合处理。
两项禁止
-/
def check_5a8f058c4f93_17 : Branch := ⟨.bb, "", "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", "将建筑垃圾和生活垃圾等其他固体废物混合处理"⟩
theorem rule_5a8f058c4f93_17 (e) :
    evaluate check_5a8f058c4f93_17 e = .opposed ↔ Violated check_5a8f058c4f93_17 e :=
  conflict_iff _ _
example : tests check_5a8f058c4f93_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十四条（节选）　志愿服务组织招募志愿者从事志愿活动时，应当公布志愿服务活动项目的详细内容，并告知在从事志愿活动过程中可能出现的风险。
条件下的两项义务
-/
def check_badc40058ed6_14 : Branch := ⟨.dd, "志愿服务组织招募志愿者从事志愿活动时", "", "公布志愿服务活动项目的详细内容", "告知在从事志愿活动过程中可能出现的风险"⟩
theorem rule_badc40058ed6_14 (e) :
    evaluate check_badc40058ed6_14 e = .opposed ↔ Violated check_badc40058ed6_14 e :=
  conflict_iff _ _
example : tests check_badc40058ed6_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十八条（节选）　对不能提供志愿服务的，应当说明原因。
分句条件义务
-/
def check_badc40058ed6_18 : Branch := ⟨.d, "对不能提供志愿服务的", "", "说明原因", ""⟩
theorem rule_badc40058ed6_18 (e) :
    evaluate check_badc40058ed6_18 e = .opposed ↔ Violated check_badc40058ed6_18 e :=
  conflict_iff _ _
example : tests check_badc40058ed6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第九条（节选）　任何部门和单位不得向驻军摊派各种费用，不得擅自要求驻军提供人力、物力。
两项禁止
-/
def check_2947e2d52673_9 : Branch := ⟨.bb, "", "任何部门和单位", "向驻军摊派各种费用", "擅自要求驻军提供人力、物力"⟩
theorem rule_2947e2d52673_9 (e) :
    evaluate check_2947e2d52673_9 e = .opposed ↔ Violated check_2947e2d52673_9 e :=
  conflict_iff _ _
example : tests check_2947e2d52673_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十六条（节选）　道路测试、示范应用驾驶人或者管理人发现车辆处于不适合自动驾驶状态或者其他情况需要人工接管时，应当立即接管车辆，并采取必要的安全措施。
条件下的两项义务
-/
def check_58d4255729b2_16 : Branch := ⟨.dd, "道路测试、示范应用驾驶人或者管理人发现车辆处于不适合自动驾驶状态或者其他情况需要人工接管时", "", "立即接管车辆", "采取必要的安全措施"⟩
theorem rule_58d4255729b2_16 (e) :
    evaluate check_58d4255729b2_16 e = .opposed ↔ Violated check_58d4255729b2_16 e :=
  conflict_iff _ _
example : tests check_58d4255729b2_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十八条（节选）　机动车和非道路移动机械所有人或者使用人应当配合生态环境行政主管部门的抽测，不得拒绝、阻挠。
义务与禁止
-/
def check_9fa3009e1518_18 : Branch := ⟨.db, "", "机动车和非道路移动机械所有人或者使用人", "配合生态环境行政主管部门的抽测", "拒绝、阻挠"⟩
theorem rule_9fa3009e1518_18 (e) :
    evaluate check_9fa3009e1518_18 e = .opposed ↔ Violated check_9fa3009e1518_18 e :=
  conflict_iff _ _
example : tests check_9fa3009e1518_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第六条（节选）　凡涉及其他地区和行业利益的，建设单位必须事先向有关地区和部门征求意见，并按规定报上级人民政府或有关主管部门审批。
条件下的两项义务
-/
def check_5f508ca6ec35_6 : Branch := ⟨.dd, "凡涉及其他地区和行业利益的", "建设单位", "事先向有关地区和部门征求意见", "按规定报上级人民政府或有关主管部门审批"⟩
theorem rule_5f508ca6ec35_6 (e) :
    evaluate check_5f508ca6ec35_6 e = .opposed ↔ Violated check_5f508ca6ec35_6 e :=
  conflict_iff _ _
example : tests check_5f508ca6ec35_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第二十一条（节选）　改变原设计主要功能的，应当按照国家有关规定，报水行政主管部门批准。
分句条件义务
-/
def check_5f508ca6ec35_21 : Branch := ⟨.d, "改变原设计主要功能的", "", "按照国家有关规定，报水行政主管部门批准", ""⟩
theorem rule_5f508ca6ec35_21 (e) :
    evaluate check_5f508ca6ec35_21 e = .opposed ↔ Violated check_5f508ca6ec35_21 e :=
  conflict_iff _ _
example : tests check_5f508ca6ec35_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第九条（节选）　确需改变的，应当依法征得水行政主管部门同意。
分句条件义务
-/
def check_c6737056e579_9 : Branch := ⟨.d, "确需改变的", "", "依法征得水行政主管部门同意", ""⟩
theorem rule_c6737056e579_9 (e) :
    evaluate check_c6737056e579_9 e = .opposed ↔ Violated check_c6737056e579_9 e :=
  conflict_iff _ _
example : tests check_c6737056e579_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十七条（节选）　已建取水工程或者设施未办取水许可证的，应当向水行政主管部门登记补办；
分句条件义务
-/
def check_c6737056e579_17 : Branch := ⟨.d, "已建取水工程或者设施未办取水许可证的", "", "向水行政主管部门登记补办", ""⟩
theorem rule_c6737056e579_17 (e) :
    evaluate check_c6737056e579_17 e = .opposed ↔ Violated check_c6737056e579_17 e :=
  conflict_iff _ _
example : tests check_c6737056e579_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十九条（节选）　对不听劝阻、制止的，应当及时向居民委员会、村民委员会、公安机关或者消防救援机构报告。
分句条件义务
-/
def check_d236f17a97c9_19 : Branch := ⟨.d, "对不听劝阻、制止的", "", "及时向居民委员会、村民委员会、公安机关或者消防救援机构报告", ""⟩
theorem rule_d236f17a97c9_19 (e) :
    evaluate check_d236f17a97c9_19 e = .opposed ↔ Violated check_d236f17a97c9_19 e :=
  conflict_iff _ _
example : tests check_d236f17a97c9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十三条（节选）　天然水源、消防水池等作为消防水源的，应当修建消防车通道和取水设施，并设置醒目标识。
条件下的两项义务
-/
def check_d236f17a97c9_23 : Branch := ⟨.dd, "天然水源、消防水池等作为消防水源的", "", "修建消防车通道和取水设施", "设置醒目标识"⟩
theorem rule_d236f17a97c9_23 (e) :
    evaluate check_d236f17a97c9_23 e = .opposed ↔ Violated check_d236f17a97c9_23 e :=
  conflict_iff _ _
example : tests check_d236f17a97c9_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十五条（节选）　确需设置在高层民用建筑内的，应当与该建筑的其他部分进行防火分隔。
分句条件义务
-/
def check_d236f17a97c9_35 : Branch := ⟨.d, "确需设置在高层民用建筑内的", "", "与该建筑的其他部分进行防火分隔", ""⟩
theorem rule_d236f17a97c9_35 (e) :
    evaluate check_d236f17a97c9_35 e = .opposed ↔ Violated check_d236f17a97c9_35 e :=
  conflict_iff _ _
example : tests check_d236f17a97c9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_4025f028eb97_13 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_4025f028eb97_13 (e) :
    evaluate check_4025f028eb97_13 e = .opposed ↔ Violated check_4025f028eb97_13 e :=
  conflict_iff _ _
example : tests check_4025f028eb97_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十六条（节选）　非居民用户使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_4025f028eb97_26 : Branch := ⟨.dd, "非居民用户使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_4025f028eb97_26 (e) :
    evaluate check_4025f028eb97_26 e = .opposed ↔ Violated check_4025f028eb97_26 e :=
  conflict_iff _ _
example : tests check_4025f028eb97_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十一条（节选）　参加政府采购和招标投标、政府资金扶持、政府投资项目、表彰奖励评选等活动的，应当向有关主管部门提交未侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
条件下的两项义务
-/
def check_f5d3abf38a96_21 : Branch := ⟨.dd, "参加政府采购和招标投标、政府资金扶持、政府投资项目、表彰奖励评选等活动的", "", "向有关主管部门提交未侵犯他人知识产权的书面承诺", "在签订协议时约定违背承诺的责任"⟩
theorem rule_f5d3abf38a96_21 (e) :
    evaluate check_f5d3abf38a96_21 e = .opposed ↔ Violated check_f5d3abf38a96_21 e :=
  conflict_iff _ _
example : tests check_f5d3abf38a96_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十八条（节选）　统计机构、统计人员应当遵守国家有关保密的规定，不得泄露在统计调查中知悉的国家秘密、统计调查对象的商业秘密。
义务与禁止
-/
def check_5a98621ecafb_18 : Branch := ⟨.db, "", "统计机构、统计人员", "遵守国家有关保密的规定", "泄露在统计调查中知悉的国家秘密、统计调查对象的商业秘密"⟩
theorem rule_5a98621ecafb_18 (e) :
    evaluate check_5a98621ecafb_18 e = .opposed ↔ Violated check_5a98621ecafb_18 e :=
  conflict_iff _ _
example : tests check_5a98621ecafb_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第二十三条（节选）　统计检查人员进行统计执法检查时，应当向被检查对象出示执法证件；
分句条件义务
-/
def check_5a98621ecafb_23 : Branch := ⟨.d, "统计检查人员进行统计执法检查时", "", "向被检查对象出示执法证件", ""⟩
theorem rule_5a98621ecafb_23 (e) :
    evaluate check_5a98621ecafb_23 e = .opposed ↔ Violated check_5a98621ecafb_23 e :=
  conflict_iff _ _
example : tests check_5a98621ecafb_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十四条（节选）　施工图设计文件中的绿色建筑设计内容经审查通过后，建设单位不得擅自变更；
分句条件禁止
-/
def check_70211215ceab_14 : Branch := ⟨.b, "施工图设计文件中的绿色建筑设计内容经审查通过后", "建设单位", "擅自变更", ""⟩
theorem rule_70211215ceab_14 (e) :
    evaluate check_70211215ceab_14 e = .opposed ↔ Violated check_70211215ceab_14 e :=
  conflict_iff _ _
example : tests check_70211215ceab_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第九条（节选）　上道路行驶时，应当随车携带临时通行证，并遵守机动车通行有关规定；
条件下的两项义务
-/
def check_c8b59d605363_9 : Branch := ⟨.dd, "上道路行驶时", "", "随车携带临时通行证", "遵守机动车通行有关规定"⟩
theorem rule_c8b59d605363_9 (e) :
    evaluate check_c8b59d605363_9 e = .opposed ↔ Violated check_c8b59d605363_9 e :=
  conflict_iff _ _
example : tests check_c8b59d605363_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十三条（节选）　签订租赁合同前，应当核对机动车承租人的身份信息和驾驶资格，不得将机动车租赁给无驾驶资格的人驾驶。
条件下的义务与禁止
-/
def check_c8b59d605363_13 : Branch := ⟨.db, "签订租赁合同前", "", "核对机动车承租人的身份信息和驾驶资格", "将机动车租赁给无驾驶资格的人驾驶"⟩
theorem rule_c8b59d605363_13 (e) :
    evaluate check_c8b59d605363_13 e = .opposed ↔ Violated check_c8b59d605363_13 e :=
  conflict_iff _ _
example : tests check_c8b59d605363_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十五条（节选）　驾驶人驾驶车辆上道路行驶前，应当对车辆的安全技术性能和车辆号牌以及放大号码进行检查；
分句条件义务
-/
def check_c8b59d605363_15 : Branch := ⟨.d, "驾驶人驾驶车辆上道路行驶前", "", "对车辆的安全技术性能和车辆号牌以及放大号码进行检查", ""⟩
theorem rule_c8b59d605363_15 (e) :
    evaluate check_c8b59d605363_15 e = .opposed ↔ Violated check_c8b59d605363_15 e :=
  conflict_iff _ _
example : tests check_c8b59d605363_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十九条（节选）　公安机关交通管理部门发现已投入使用的道路和配套设施等存在交通安全隐患的，应当及时会同安全生产监督部门向有关责任主体单位提出整改意见；
分句条件义务
-/
def check_c8b59d605363_19 : Branch := ⟨.d, "公安机关交通管理部门发现已投入使用的道路和配套设施等存在交通安全隐患的", "", "及时会同安全生产监督部门向有关责任主体单位提出整改意见", ""⟩
theorem rule_c8b59d605363_19 (e) :
    evaluate check_c8b59d605363_19 e = .opposed ↔ Violated check_c8b59d605363_19 e :=
  conflict_iff _ _
example : tests check_c8b59d605363_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十六条（节选）　车辆、行人在辅道内或进出辅道时，应当按照交通信号通行；
分句条件义务
-/
def check_c8b59d605363_26 : Branch := ⟨.d, "车辆、行人在辅道内或进出辅道时", "", "按照交通信号通行", ""⟩
theorem rule_c8b59d605363_26 (e) :
    evaluate check_c8b59d605363_26 e = .opposed ↔ Violated check_c8b59d605363_26 e :=
  conflict_iff _ _
example : tests check_c8b59d605363_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十二条（节选）　其他当事人有过错的，应当承担相应责任。
分句条件义务
-/
def check_c8b59d605363_42 : Branch := ⟨.d, "其他当事人有过错的", "", "承担相应责任", ""⟩
theorem rule_c8b59d605363_42 (e) :
    evaluate check_c8b59d605363_42 e = .opposed ↔ Violated check_c8b59d605363_42 e :=
  conflict_iff _ _
example : tests check_c8b59d605363_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十三条（节选）　台站确需中止或者终止的，应当向市人民政府地震工作主管部门提出申请，并报省人民政府地震工作主管部门批准；
条件下的两项义务
-/
def check_4c977261ece8_13 : Branch := ⟨.dd, "台站确需中止或者终止的", "", "向市人民政府地震工作主管部门提出申请", "报省人民政府地震工作主管部门批准"⟩
theorem rule_4c977261ece8_13 (e) :
    evaluate check_4c977261ece8_13 e = .opposed ↔ Violated check_4c977261ece8_13 e :=
  conflict_iff _ _
example : tests check_4c977261ece8_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第六条（节选）　通过电子商务平台进行销售的，应当在披露的商品信息中包含相关信息。
分句条件义务
-/
def check_a761f4bb454d_6 : Branch := ⟨.d, "通过电子商务平台进行销售的", "", "在披露的商品信息中包含相关信息", ""⟩
theorem rule_a761f4bb454d_6 (e) :
    evaluate check_a761f4bb454d_6 e = .opposed ↔ Violated check_a761f4bb454d_6 e :=
  conflict_iff _ _
example : tests check_a761f4bb454d_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第七条（节选）　电动自行车所有人应当按照有害垃圾依法分类处理电动自行车的废旧电池，不得随意丢弃。
义务与禁止
-/
def check_a761f4bb454d_7 : Branch := ⟨.db, "", "电动自行车所有人", "按照有害垃圾依法分类处理电动自行车的废旧电池", "随意丢弃"⟩
theorem rule_a761f4bb454d_7 (e) :
    evaluate check_a761f4bb454d_7 e = .opposed ↔ Violated check_a761f4bb454d_7 e :=
  conflict_iff _ _
example : tests check_a761f4bb454d_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第二十条（节选）　不听劝阻的，应当及时向公安、消防救援机构、城市管理等有关部门报告。
分句条件义务
-/
def check_a761f4bb454d_20 : Branch := ⟨.d, "不听劝阻的", "", "及时向公安、消防救援机构、城市管理等有关部门报告", ""⟩
theorem rule_a761f4bb454d_20 (e) :
    evaluate check_a761f4bb454d_20 e = .opposed ↔ Violated check_a761f4bb454d_20 e :=
  conflict_iff _ _
example : tests check_a761f4bb454d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十条（节选）　枯水季节或者出现重大旱情时，应当优先保障饮用水取水；
分句条件义务
-/
def check_a377b3df02c0_20 : Branch := ⟨.d, "枯水季节或者出现重大旱情时", "", "优先保障饮用水取水", ""⟩
theorem rule_a377b3df02c0_20 (e) :
    evaluate check_a377b3df02c0_20 e = .opposed ↔ Violated check_a377b3df02c0_20 e :=
  conflict_iff _ _
example : tests check_a377b3df02c0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十五条（节选）　在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_a377b3df02c0_25 : Branch := ⟨.d, "在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_a377b3df02c0_25 (e) :
    evaluate check_a377b3df02c0_25 e = .opposed ↔ Violated check_a377b3df02c0_25 e :=
  conflict_iff _ _
example : tests check_a377b3df02c0_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十六条（节选）　饮用水供水单位应当保证供水水质符合国家有关标准，并应当做好取水口和出水口的水质检测工作；
两项明确义务
-/
def check_a377b3df02c0_26 : Branch := ⟨.dd, "", "饮用水供水单位", "保证供水水质符合国家有关标准", "做好取水口和出水口的水质检测工作"⟩
theorem rule_a377b3df02c0_26 (e) :
    evaluate check_a377b3df02c0_26 e = .opposed ↔ Violated check_a377b3df02c0_26 e :=
  conflict_iff _ _
example : tests check_a377b3df02c0_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第三十一条（节选）　饮用水水源污染事故发生后，生态环境主管部门应当及时向受影响地区发布饮用水水源污染事故警报；
分句条件义务
-/
def check_a377b3df02c0_31 : Branch := ⟨.d, "饮用水水源污染事故发生后", "生态环境主管部门", "及时向受影响地区发布饮用水水源污染事故警报", ""⟩
theorem rule_a377b3df02c0_31 (e) :
    evaluate check_a377b3df02c0_31 e = .opposed ↔ Violated check_a377b3df02c0_31 e :=
  conflict_iff _ _
example : tests check_a377b3df02c0_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
