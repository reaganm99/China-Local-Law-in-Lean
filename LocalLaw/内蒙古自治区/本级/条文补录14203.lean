import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第四条（节选）　下列重大事项应当由自治区人民代表大会常务委员会审查或者审议，并作出决议或者决定：（一）实施宪法、法律、行政法规和全国人民代表大会及其常务委员会以及自治区人民代表大会的决议、决定的重大措施；（二）自治区人民代表大会授权自治区人民代表大会常务委员会决定的重大事项；（三）自治区国民经济和社会发展规划纲要、年度计划的调整方案，本级预算的调整方案和本级决算草案；（四）自治区人民政府通过举债融资的重大建设项目；（五）自治区各级人民代表大会换届选举工作中的有关重大事项；（六）决定授予或者撤销地方的荣誉称号；（七）撤销设区的市人民代表大会及其常务委员会不适当的决议、决定；（八）撤销自治区人民政府不适当的决定、命令；（九）自治区人民政府、监察委员会、高级人民法院、人民检察院提请自治区人民代表大会常务委员会决定的其他重大事项；（十）法律、法规规定或者自治区人民代表大会及其常务委员会认为需要由自治区人民代表大会常务委员会决定的其他重大事项。
按项核对办理要求
-/
def check_6adf3da2e57b_4 : Rule :=
  ⟨"下列重大事项应当由自治区人民代表大会常务委员会审查或者审议，并作出决议或者决定：", .duty, ["实施宪法、法律、行政法规和全国人民代表大会及其常务委员会以及自治区人民代表大会的决议、决定的重大措施", "自治区人民代表大会授权自治区人民代表大会常务委员会决定的重大事项", "自治区国民经济和社会发展规划纲要、年度计划的调整方案，本级预算的调整方案和本级决算草案", "自治区人民政府通过举债融资的重大建设项目", "自治区各级人民代表大会换届选举工作中的有关重大事项", "决定授予或者撤销地方的荣誉称号", "撤销设区的市人民代表大会及其常务委员会不适当的决议、决定", "撤销自治区人民政府不适当的决定、命令", "自治区人民政府、监察委员会、高级人民法院、人民检察院提请自治区人民代表大会常务委员会决定的其他重大事项", "法律、法规规定或者自治区人民代表大会及其常务委员会认为需要由自治区人民代表大会常务委员会决定的其他重大事项"]⟩
theorem rule_6adf3da2e57b_4 (i : Nat) (e : Evidence) :
    review check_6adf3da2e57b_4 i e = positive check_6adf3da2e57b_4.mode ↔
    e.scope check_6adf3da2e57b_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6adf3da2e57b_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6adf3da2e57b_4 i e
example : tests check_6adf3da2e57b_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第十五条（节选）　企业应当向职工公开下列事项，接受职工民主监督：（一）企业发展规划和生产经营情况；（二）企业章程和制度；（三）奖惩职工的情况及理由；（四）职工社会保险费和住房公积金的缴纳情况；（五）劳动安全卫生保护情况；（六）集体合同和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同的签订、修订、续订、履行情况；（七）职工专业技术职称的评聘情况；（八）平台企业与新就业形态劳动者基本权益直接相关的规章制度、格式合同条款、算法规则及运行机制等；（九）法律、法规规定需要公开的其他事项。
按项核对办理要求
-/
def check_29dc5e47fe27_15 : Rule :=
  ⟨"企业应当向职工公开下列事项，接受职工民主监督：", .duty, ["企业发展规划和生产经营情况", "企业章程和制度", "奖惩职工的情况及理由", "职工社会保险费和住房公积金的缴纳情况", "劳动安全卫生保护情况", "集体合同和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同的签订、修订、续订、履行情况", "职工专业技术职称的评聘情况", "平台企业与新就业形态劳动者基本权益直接相关的规章制度、格式合同条款、算法规则及运行机制等", "法律、法规规定需要公开的其他事项"]⟩
theorem rule_29dc5e47fe27_15 (i : Nat) (e : Evidence) :
    review check_29dc5e47fe27_15 i e = positive check_29dc5e47fe27_15.mode ↔
    e.scope check_29dc5e47fe27_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29dc5e47fe27_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29dc5e47fe27_15 i e
example : tests check_29dc5e47fe27_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第七条（节选）　企业职工一方与企业可以就下列多项或者某项内容进行集体协商，签订集体合同或者专项集体合同：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）保险福利；（五）职业培训；（六）技术创新、能级工资；（七）劳动纪律和职工奖惩、考核；（八）劳动安全卫生；（九）女职工和未成年工的特殊保护；（十）裁减人员的条件和程序；（十一）集体合同的期限；（十二）集体合同的变更、解除与终止的条件和程序；（十三）集体合同的监督检查；（十四）因履行集体合同发生争议的处理；（十五）违约责任；（十六）双方认为应当约定的其他内容。
按项核对可选方式
-/
def check_71cb23cbecdd_7 : Rule :=
  ⟨"企业职工一方与企业可以就下列多项或者某项内容进行集体协商，签订集体合同或者专项集体合同：", .option, ["劳动报酬", "工作时间", "休息休假", "保险福利", "职业培训", "技术创新、能级工资", "劳动纪律和职工奖惩、考核", "劳动安全卫生", "女职工和未成年工的特殊保护", "裁减人员的条件和程序", "集体合同的期限", "集体合同的变更、解除与终止的条件和程序", "集体合同的监督检查", "因履行集体合同发生争议的处理", "违约责任", "双方认为应当约定的其他内容"]⟩
theorem rule_71cb23cbecdd_7 (i : Nat) (e : Evidence) :
    review check_71cb23cbecdd_7 i e = positive check_71cb23cbecdd_7.mode ↔
    e.scope check_71cb23cbecdd_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_71cb23cbecdd_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_71cb23cbecdd_7 i e
example : tests check_71cb23cbecdd_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十三条（节选）　支持养老机构和其他社会专业机构为失能老年人的家庭照顾者提供下列服务：（一）临时或者短期的托养照顾；（二）家庭关爱服务；（三）照料护理知识与技能培训；（四）其他有助于提升家庭照顾能力或者改善其生活质量的相关服务。
按项核对政策支持
-/
def check_91f81fe3da07_33 : Rule :=
  ⟨"支持养老机构和其他社会专业机构为失能老年人的家庭照顾者提供下列服务：", .support, ["临时或者短期的托养照顾", "家庭关爱服务", "照料护理知识与技能培训", "其他有助于提升家庭照顾能力或者改善其生活质量的相关服务"]⟩
theorem rule_91f81fe3da07_33 (i : Nat) (e : Evidence) :
    review check_91f81fe3da07_33 i e = positive check_91f81fe3da07_33.mode ↔
    e.scope check_91f81fe3da07_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91f81fe3da07_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91f81fe3da07_33 i e
example : tests check_91f81fe3da07_33 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十一条（节选）　根据国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位应当在报送有关部门批准或者核准前，按照下列规定向有关城乡规划主管部门申请核发选址意见书：（一）国家和自治区有关部门批准或者核准的建设项目，建设项目所在地盟市、旗县人民政府城乡规划主管部门，提出初审意见，并逐级上报，由自治区人民政府城乡规划主管部门核发选址意见书；（二）城市、旗县人民政府有关部门批准或者核准的建设项目，由同级人民政府城乡规划主管部门核发选址意见书。
按项核对办理要求
-/
def check_cb61adabdd67_31 : Rule :=
  ⟨"根据国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位应当在报送有关部门批准或者核准前，按照下列规定向有关城乡规划主管部门申请核发选址意见书：", .duty, ["国家和自治区有关部门批准或者核准的建设项目，建设项目所在地盟市、旗县人民政府城乡规划主管部门，提出初审意见，并逐级上报，由自治区人民政府城乡规划主管部门核发选址意见书", "城市、旗县人民政府有关部门批准或者核准的建设项目，由同级人民政府城乡规划主管部门核发选址意见书"]⟩
theorem rule_cb61adabdd67_31 (i : Nat) (e : Evidence) :
    review check_cb61adabdd67_31 i e = positive check_cb61adabdd67_31.mode ↔
    e.scope check_cb61adabdd67_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cb61adabdd67_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cb61adabdd67_31 i e
example : tests check_cb61adabdd67_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十八条（节选）　移植、砍伐城镇树木，按照下列权限审批：（一）移植、砍伐城镇道路、公园绿地内乔木不满五十株或者灌木不满五十丛的，由旗县级人民政府城镇绿化主管部门批准；（二）移植、砍伐城镇道路、公园绿地内乔木五十株以上不满二百株或者灌木五十丛以上不满二百丛的，由盟行政公署、设区的市人民政府城镇绿化主管部门批准；（三）移植、砍伐城镇道路、公园绿地内乔木二百株以上或者灌木二百丛以上的，由盟行政公署、设区的市人民政府城镇绿化主管部门提出审核意见，报盟行政公署、设区的市人民政府批准；（四）移植、砍伐城镇道路、公园绿地以外胸径小于二十厘米的乔木或者树冠直径小于三米的灌木，并且因同一事由移植、砍伐数量不满五十株（丛）的，由旗县级人民政府城镇绿化主管部门批准；（五）移植、砍伐城镇道路、公园绿地以外胸径二十厘米以上的乔木或者树冠直径三米以上的灌木，或者因同一事由移植、砍伐数量五十株（丛）以上的，由盟行政公署、设区的市人民政府城镇绿化主管部门批准。
按项核对办理规定
-/
def check_06852a159302_38 : Rule :=
  ⟨"移植、砍伐城镇树木，按照下列权限审批：", .standard, ["移植、砍伐城镇道路、公园绿地内乔木不满五十株或者灌木不满五十丛的，由旗县级人民政府城镇绿化主管部门批准", "移植、砍伐城镇道路、公园绿地内乔木五十株以上不满二百株或者灌木五十丛以上不满二百丛的，由盟行政公署、设区的市人民政府城镇绿化主管部门批准", "移植、砍伐城镇道路、公园绿地内乔木二百株以上或者灌木二百丛以上的，由盟行政公署、设区的市人民政府城镇绿化主管部门提出审核意见，报盟行政公署、设区的市人民政府批准", "移植、砍伐城镇道路、公园绿地以外胸径小于二十厘米的乔木或者树冠直径小于三米的灌木，并且因同一事由移植、砍伐数量不满五十株（丛）的，由旗县级人民政府城镇绿化主管部门批准", "移植、砍伐城镇道路、公园绿地以外胸径二十厘米以上的乔木或者树冠直径三米以上的灌木，或者因同一事由移植、砍伐数量五十株（丛）以上的，由盟行政公署、设区的市人民政府城镇绿化主管部门批准"]⟩
theorem rule_06852a159302_38 (i : Nat) (e : Evidence) :
    review check_06852a159302_38 i e = positive check_06852a159302_38.mode ↔
    e.scope check_06852a159302_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06852a159302_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06852a159302_38 i e
example : tests check_06852a159302_38 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
