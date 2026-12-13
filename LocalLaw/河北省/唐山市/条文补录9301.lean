import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十五条（节选）　12345热线工作机构应当依据12345政务服务便民热线诉求事项职责清单，建立健全诉求筛选分类处置工作机制，完善派单标准和工作规范，提升派单精准度，按照下列方式进行分类处理：（一）根据诉求事项的不同情况，可以采用即时答复或者派发诉求工单至承办单位的方式处理诉求；（二）不属于受理范围的，应当向诉求人做好解释说明或者告知相应法定途径；（三）应当通过110、119、120、122等紧急热线处理的事项，即时转至相应紧急热线；（四）正在办理或者办理完毕，且诉求人没有新情况、新理由又提出同一诉求的，告知诉求人办理进展或者办理结果；（五）多人反映同一诉求的，告知诉求人办理情况，减少重复派发相同诉求工单；（六）诉求涉及多个单位的或者存在职责交叉的，分别派发诉求工单到主办单位和协办单位；（七）对非常见诉求、诉求存在管理盲区或者疑难事项，与拟承办单位事前沟通后再派发诉求工单。
按项核对办理要求
-/
def check_1880feb9a82f_15 : Rule :=
  ⟨"12345热线工作机构应当依据12345政务服务便民热线诉求事项职责清单，建立健全诉求筛选分类处置工作机制，完善派单标准和工作规范，提升派单精准度，按照下列方式进行分类处理：", .duty, ["根据诉求事项的不同情况，可以采用即时答复或者派发诉求工单至承办单位的方式处理诉求", "不属于受理范围的，应当向诉求人做好解释说明或者告知相应法定途径", "应当通过110、119、120、122等紧急热线处理的事项，即时转至相应紧急热线", "正在办理或者办理完毕，且诉求人没有新情况、新理由又提出同一诉求的，告知诉求人办理进展或者办理结果", "多人反映同一诉求的，告知诉求人办理情况，减少重复派发相同诉求工单", "诉求涉及多个单位的或者存在职责交叉的，分别派发诉求工单到主办单位和协办单位", "对非常见诉求、诉求存在管理盲区或者疑难事项，与拟承办单位事前沟通后再派发诉求工单"]⟩
theorem rule_1880feb9a82f_15 (i : Nat) (e : Evidence) :
    review check_1880feb9a82f_15 i e = positive check_1880feb9a82f_15.mode ↔
    e.scope check_1880feb9a82f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1880feb9a82f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1880feb9a82f_15 i e
example : tests check_1880feb9a82f_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第六条（节选）　市人民政府应当就下列事项推动本市与邯郸、邢台、保定、石家庄等地之间的沟通协调和交流合作：（一）搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设；（二）建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动；（三）协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆、非遗保护中心等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设；（四）推动高等学校、职业学校与科研机构、企业合作开展相关人才培养、技术创新和产业化协作；（五）其他可以依法开展区域协作的事项。
按项核对办理要求
-/
def check_138f7bc1137a_6 : Rule :=
  ⟨"市人民政府应当就下列事项推动本市与邯郸、邢台、保定、石家庄等地之间的沟通协调和交流合作：", .duty, ["搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设", "建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动", "协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆、非遗保护中心等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设", "推动高等学校、职业学校与科研机构、企业合作开展相关人才培养、技术创新和产业化协作", "其他可以依法开展区域协作的事项"]⟩
theorem rule_138f7bc1137a_6 (i : Nat) (e : Evidence) :
    review check_138f7bc1137a_6 i e = positive check_138f7bc1137a_6.mode ↔
    e.scope check_138f7bc1137a_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_138f7bc1137a_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_138f7bc1137a_6 i e
example : tests check_138f7bc1137a_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第十八条（节选）　地名标志的设置和管理所需经费，按照下列规定承担：（一）自然地理实体、行政区划和城镇道、路、街、巷、桥梁的地名标志，由本级财政承担；（二）新建、改建、扩建建设项目的地名标志，由建设单位承担；（三）农村的地名标志，由县级人民政府承担；（四）其他地名标志，由设置单位承担。
按项核对办理规定
-/
def check_314aa3062457_18 : Rule :=
  ⟨"地名标志的设置和管理所需经费，按照下列规定承担：", .standard, ["自然地理实体、行政区划和城镇道、路、街、巷、桥梁的地名标志，由本级财政承担", "新建、改建、扩建建设项目的地名标志，由建设单位承担", "农村的地名标志，由县级人民政府承担", "其他地名标志，由设置单位承担"]⟩
theorem rule_314aa3062457_18 (i : Nat) (e : Evidence) :
    review check_314aa3062457_18 i e = positive check_314aa3062457_18.mode ↔
    e.scope check_314aa3062457_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_314aa3062457_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_314aa3062457_18 i e
example : tests check_314aa3062457_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第四条（节选）　水利工程按下列规定实行分级管理：（一）大型水利工程由市人民政府水行政主管部门管理或者委托主要受益地区的县级人民政府水行政主管部门管理；（二）中型水利工程由县级人民政府水行政主管部门管理；（三）小型水利工程由受益范围内的乡（镇）人民政府或受益村管理；（四）跨行政区域的水利工程，由共同的上一级水行政主管部门责成专门机构管理，也可以委托主要受益或受影响地区水行政主管部门管理；（五）其他投资主体投资兴办的水利工程由投资者管理。
按项核对办理规定
-/
def check_1e9999bb8be1_4 : Rule :=
  ⟨"水利工程按下列规定实行分级管理：", .standard, ["大型水利工程由市人民政府水行政主管部门管理或者委托主要受益地区的县级人民政府水行政主管部门管理", "中型水利工程由县级人民政府水行政主管部门管理", "小型水利工程由受益范围内的乡（镇）人民政府或受益村管理", "跨行政区域的水利工程，由共同的上一级水行政主管部门责成专门机构管理，也可以委托主要受益或受影响地区水行政主管部门管理", "其他投资主体投资兴办的水利工程由投资者管理"]⟩
theorem rule_1e9999bb8be1_4 (i : Nat) (e : Evidence) :
    review check_1e9999bb8be1_4 i e = positive check_1e9999bb8be1_4.mode ↔
    e.scope check_1e9999bb8be1_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e9999bb8be1_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e9999bb8be1_4 i e
example : tests check_1e9999bb8be1_4 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第三十三条（节选）　业主大会依照法律、法规、规章的规定召开，决定下列事项：（一）制定和修改业主大会议事规则、管理规约；（二）选举或者更换业主委员会委员和候补委员；（三）确定或者调整物业服务方式、服务内容、服务标准和服务价格；（四）选聘、解聘和决定审计物业服务人；（五）筹集、管理和使用住宅专项维修资金；（六）申请改建、重建建筑物及其附属设施；（七）决定共有部分的经营方式，管理、使用共有部分经营收益等共有资金；（八）决定业主大会、业主委员会工作经费的筹集、管理和使用办法，确定业主委员会委员津贴或者补助的标准，对业主委员会主任实施任期、离任审计；（九）改变或者撤销业主委员会作出的与业主大会决定相抵触的决议；（十）有关共有和共同管理权利的其他重大物业管理事项。
按项核对审议与决定事项
-/
def check_25c00395baee_33 : Rule :=
  ⟨"业主大会依照法律、法规、规章的规定召开，决定下列事项：", .agenda, ["制定和修改业主大会议事规则、管理规约", "选举或者更换业主委员会委员和候补委员", "确定或者调整物业服务方式、服务内容、服务标准和服务价格", "选聘、解聘和决定审计物业服务人", "筹集、管理和使用住宅专项维修资金", "申请改建、重建建筑物及其附属设施", "决定共有部分的经营方式，管理、使用共有部分经营收益等共有资金", "决定业主大会、业主委员会工作经费的筹集、管理和使用办法，确定业主委员会委员津贴或者补助的标准，对业主委员会主任实施任期、离任审计", "改变或者撤销业主委员会作出的与业主大会决定相抵触的决议", "有关共有和共同管理权利的其他重大物业管理事项"]⟩
theorem rule_25c00395baee_33 (i : Nat) (e : Evidence) :
    review check_25c00395baee_33 i e = positive check_25c00395baee_33.mode ↔
    e.scope check_25c00395baee_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25c00395baee_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25c00395baee_33 i e
example : tests check_25c00395baee_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十八条（节选）　物业服务合同终止的，原物业服务人应当在约定期限或者合理期限内退出物业管理区域，并向业主委员会或者代行职责的物业管理委员会履行下列交接义务：（一）物业服务用房和物业服务人使用的其他物业共用部位、共用设施设备；（二）本条例第十九条规定的资料；（三）结清预收、代收的有关费用；（四）物业服务合同约定的其他事项。
按项核对办理要求
-/
def check_25c00395baee_58 : Rule :=
  ⟨"物业服务合同终止的，原物业服务人应当在约定期限或者合理期限内退出物业管理区域，并向业主委员会或者代行职责的物业管理委员会履行下列交接义务：", .duty, ["物业服务用房和物业服务人使用的其他物业共用部位、共用设施设备", "本条例第十九条规定的资料", "结清预收、代收的有关费用", "物业服务合同约定的其他事项"]⟩
theorem rule_25c00395baee_58 (i : Nat) (e : Evidence) :
    review check_25c00395baee_58 i e = positive check_25c00395baee_58.mode ↔
    e.scope check_25c00395baee_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25c00395baee_58 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25c00395baee_58 i e
example : tests check_25c00395baee_58 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第六条（节选）　清东陵陵区内下列文物以及与陵寝相关的环境要素，应当重点保护管理：（一）陵寝、墓葬（定陵、定陵妃园寝、普祥峪定东陵、普陀峪定东陵、裕陵、裕陵妃园寝、孝陵、孝东陵、景陵、景陵妃园寝、景陵皇贵妃园寝、惠陵、惠陵妃园寝、昭西陵、端悯固伦公主园寝、道光陵遗址）及所属的建筑物、构筑物；（二）与陵寝相关的实物、文献资料；（三）古树名木以及风景林木；（四）陵寝所属的宝山、砂山、案山、朝山、靠山及其自然生态环境；（五）陵区范围内的地下文物；（六）其他依法应当保护的遗址、人文遗迹。
按项核对办理要求
-/
def check_6b15441ca0f6_6 : Rule :=
  ⟨"清东陵陵区内下列文物以及与陵寝相关的环境要素，应当重点保护管理：", .duty, ["陵寝、墓葬（定陵、定陵妃园寝、普祥峪定东陵、普陀峪定东陵、裕陵、裕陵妃园寝、孝陵、孝东陵、景陵、景陵妃园寝、景陵皇贵妃园寝、惠陵、惠陵妃园寝、昭西陵、端悯固伦公主园寝、道光陵遗址）及所属的建筑物、构筑物", "与陵寝相关的实物、文献资料", "古树名木以及风景林木", "陵寝所属的宝山、砂山、案山、朝山、靠山及其自然生态环境", "陵区范围内的地下文物", "其他依法应当保护的遗址、人文遗迹"]⟩
theorem rule_6b15441ca0f6_6 (i : Nat) (e : Evidence) :
    review check_6b15441ca0f6_6 i e = positive check_6b15441ca0f6_6.mode ↔
    e.scope check_6b15441ca0f6_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b15441ca0f6_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b15441ca0f6_6 i e
example : tests check_6b15441ca0f6_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
