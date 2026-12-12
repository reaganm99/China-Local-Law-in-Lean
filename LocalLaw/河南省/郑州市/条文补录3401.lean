import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第二十一条（节选）　管理专利工作的部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）从事专利经营活动的；（二）索取、收受贿赂的；（三）包庇或者放纵假冒专利行为的；（四）泄露举报假冒专利行为的举报人情况和举报内容的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_9e9baa383560_21 : Rule := ⟨"管理专利工作的部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "从事专利经营活动的", ["索取、收受贿赂的", "包庇或者放纵假冒专利行为的", "泄露举报假冒专利行为的举报人情况和举报内容的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_9e9baa383560_21 (e : Evidence) :
    review check_9e9baa383560_21 e = .matched ↔ supported check_9e9baa383560_21 e :=
  matched_iff check_9e9baa383560_21 e
example : tests check_9e9baa383560_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第五十一条（节选）　停车场规划、建设、管理有关行政主管部门和相关单位及其工作人员有下列行为之一的，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者不正确履行职责的；（二）截留、挪用、侵占停车场扶持资金的；（三）对相关投诉举报未及时处理造成严重后果的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_35b11c7e1a24_51 : Rule := ⟨"停车场规划、建设、管理有关行政主管部门和相关单位及其工作人员", "由有关机关依法给予处分", some "有关机关", none, .discipline,
    "不履行或者不正确履行职责的", ["截留、挪用、侵占停车场扶持资金的", "对相关投诉举报未及时处理造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_35b11c7e1a24_51 (e : Evidence) :
    review check_35b11c7e1a24_51 e = .matched ↔ supported check_35b11c7e1a24_51 e :=
  matched_iff check_35b11c7e1a24_51 e
example : tests check_35b11c7e1a24_51 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第四十六条（节选）　市、县（市）、区人力资源社会保障行政部门及其行政执法人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对违反本条例的行为不按规定查处；（二）违反规定办理人力资源中介服务许可；（三）违反规定办理不定时工作制或者综合计算工时工作制审批；（四）违反规定办理集体合同审核备案；（五）利用职务便利，索取或者收受他人财物；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_2dff372d98cb_46 : Rule := ⟨"市、县（市）、区人力资源社会保障行政部门及其行政执法人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对违反本条例的行为不按规定查处", ["违反规定办理人力资源中介服务许可", "违反规定办理不定时工作制或者综合计算工时工作制审批", "违反规定办理集体合同审核备案", "利用职务便利，索取或者收受他人财物", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_2dff372d98cb_46 (e : Evidence) :
    review check_2dff372d98cb_46 e = .matched ↔ supported check_2dff372d98cb_46 e :=
  matched_iff check_2dff372d98cb_46 e
example : tests check_2dff372d98cb_46 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第二十六条（节选）　卫生行政部门、城乡规划主管部门、其他有关行政主管部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）非经法定程序变更医疗卫生设施布局专项规划的；（二）未按照医疗卫生设施布局专项规划预留医疗卫生设施建设用地的；（三）擅自同意他人占用医疗卫生设施规划用地的；（四）擅自批准他人改变医疗卫生设施用地性质的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_2313719bf8cc_26 : Rule := ⟨"卫生行政部门、城乡规划主管部门、其他有关行政主管部门及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "非经法定程序变更医疗卫生设施布局专项规划的", ["未按照医疗卫生设施布局专项规划预留医疗卫生设施建设用地的", "擅自同意他人占用医疗卫生设施规划用地的", "擅自批准他人改变医疗卫生设施用地性质的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_2313719bf8cc_26 (e : Evidence) :
    review check_2313719bf8cc_26 e = .matched ↔ supported check_2313719bf8cc_26 e :=
  matched_iff check_2313719bf8cc_26 e
example : tests check_2313719bf8cc_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第四十九条（节选）　城市园林绿化行政主管部门、城乡规划行政主管部门和其他有关管理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自改变规划绿地或者其他绿地性质和用途的；（二）擅自降低绿地率指标批准建设项目有关手续的；（三）擅自调整城市绿线的；（四）违法实施行政许可的；（五）违法实施行政处罚的；（六）违法收取或者擅自挪用易地绿化代建费用的；（七）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_69f5f8104f3f_49 : Rule := ⟨"城市园林绿化行政主管部门、城乡规划行政主管部门和其他有关管理部门及其工作人员违反本条例规定，", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "擅自改变规划绿地或者其他绿地性质和用途的", ["擅自降低绿地率指标批准建设项目有关手续的", "擅自调整城市绿线的", "违法实施行政许可的", "违法实施行政处罚的", "违法收取或者擅自挪用易地绿化代建费用的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_69f5f8104f3f_49 (e : Evidence) :
    review check_69f5f8104f3f_49 e = .matched ↔ supported check_69f5f8104f3f_49 e :=
  matched_iff check_69f5f8104f3f_49 e
example : tests check_69f5f8104f3f_49 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第四十四条（节选）　房地产行政主管部门及有关部门和单位的工作人员有下列行为之一的，由其所在单位或有管理权限的部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）在实施房地产开发经营监督管理过程中收受贿赂、谋取私利的；（二）未依照法律、法规规定的条件、程序和时限为房地产开发企业办理相关手续的；（三）违反有关法律、法规规定擅自批准房地产开发建设的；（四）对违法的房地产开发经营行为未依法及时处理的；（五）违反保障性住房监管规定的；（六）其他违反法律、法规规定的行为。
列举行为行政处分核对
-/
def check_5ff23682b654_44 : Rule := ⟨"房地产行政主管部门及有关部门和单位的工作人员", "由其所在单位或有管理权限的部门给予行政处分", some "其所在单位或有管理权限的部门", none, .administrative,
    "在实施房地产开发经营监督管理过程中收受贿赂、谋取私利的", ["未依照法律、法规规定的条件、程序和时限为房地产开发企业办理相关手续的", "违反有关法律、法规规定擅自批准房地产开发建设的", "对违法的房地产开发经营行为未依法及时处理的", "违反保障性住房监管规定的", "其他违反法律、法规规定的行为"]⟩
theorem rule_5ff23682b654_44 (e : Evidence) :
    review check_5ff23682b654_44 e = .matched ↔ supported check_5ff23682b654_44 e :=
  matched_iff check_5ff23682b654_44 e
example : tests check_5ff23682b654_44 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五十七条（节选）　生态环境主管部门和其他有关行政主管部门及其工作人员在大气污染防治管理工作中，有下列行为之一的，由其所在单位或者有权机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）不符合行政许可条件准予行政许可的；（二）不履行监督管理职责，造成重大污染事件的；（三）对举报、投诉的生态环境违法行为不依法查处的；（四）未依法公布大气环境相关信息的；（五）在禁止焚烧工作中措施不力，对大气质量造成严重影响的；（六）对裸露地面扬尘污染防治不力的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_9879d3c21ec6_57 : Rule := ⟨"生态环境主管部门和其他有关行政主管部门及其工作人员在大气污染防治管理工作中，", "由其所在单位或者有权机关依法给予处分", some "其所在单位或者有权机关", none, .discipline,
    "不符合行政许可条件准予行政许可的", ["不履行监督管理职责，造成重大污染事件的", "对举报、投诉的生态环境违法行为不依法查处的", "未依法公布大气环境相关信息的", "在禁止焚烧工作中措施不力，对大气质量造成严重影响的", "对裸露地面扬尘污染防治不力的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9879d3c21ec6_57 (e : Evidence) :
    review check_9879d3c21ec6_57 e = .matched ↔ supported check_9879d3c21ec6_57 e :=
  matched_iff check_9879d3c21ec6_57 e
example : tests check_9879d3c21ec6_57 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三十九条（节选）　滨河公园管理工作人员有下列行为之一的，由其所在单位或者上级主管机关、监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）不执行防洪方案、防汛抢险指令、汛期调度运用计划的；（二）违反规划，改变绿地和公园设施用途的；（三）滥用职权，侵犯游人权益的；（四）管理不善，使公园设施遭受较大损失的；（五）违反规定收费、罚款的；（六）对违反本条例的行为不依法制止的。
列举行为处分核对
-/
def check_2e5743afd033_39 : Rule := ⟨"滨河公园管理工作人员", "由其所在单位或者上级主管机关、监察机关依法给予处分", some "其所在单位或者上级主管机关、监察机关", none, .discipline,
    "不执行防洪方案、防汛抢险指令、汛期调度运用计划的", ["违反规划，改变绿地和公园设施用途的", "滥用职权，侵犯游人权益的", "管理不善，使公园设施遭受较大损失的", "违反规定收费、罚款的", "对违反本条例的行为不依法制止的"]⟩
theorem rule_2e5743afd033_39 (e : Evidence) :
    review check_2e5743afd033_39 e = .matched ↔ supported check_2e5743afd033_39 e :=
  matched_iff check_2e5743afd033_39 e
example : tests check_2e5743afd033_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四十五条（节选）　城乡建设行政主管部门、其他有关部门和单位及其工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）违法干预建设工程的发包和承包的；（三）在监督检查工作中索取、接受他人财物，或者谋取其他利益的；（四）发现违法行为不查处，或者包庇、纵容违法行为的；（五）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_3cff60a6dfe5_45 : Rule := ⟨"城乡建设行政主管部门、其他有关部门和单位及其工作人员，", "依法给予处分", none, none, .discipline,
    "违法实施行政许可或者行政处罚的", ["违法干预建设工程的发包和承包的", "在监督检查工作中索取、接受他人财物，或者谋取其他利益的", "发现违法行为不查处，或者包庇、纵容违法行为的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_3cff60a6dfe5_45 (e : Evidence) :
    review check_3cff60a6dfe5_45 e = .matched ↔ supported check_3cff60a6dfe5_45 e :=
  matched_iff check_3cff60a6dfe5_45 e
example : tests check_3cff60a6dfe5_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第四十九条（节选）　市住房保障和房地产管理部门、县（市）、区房屋使用安全管理部门和有关部门及其工作人员有下列行为之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对违反房屋使用安全管理的行为拒不查处的；（二）未督促房屋使用安全责任人对危险房屋及时治理的；（三）未依法履行房屋使用安全监管职责致使发生重大安全事故的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_46296775661d_49 : Rule := ⟨"市住房保障和房地产管理部门、县（市）、区房屋使用安全管理部门和有关部门及其工作人员", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对违反房屋使用安全管理的行为拒不查处的", ["未督促房屋使用安全责任人对危险房屋及时治理的", "未依法履行房屋使用安全监管职责致使发生重大安全事故的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_46296775661d_49 (e : Evidence) :
    review check_46296775661d_49 e = .matched ↔ supported check_46296775661d_49 e :=
  matched_iff check_46296775661d_49 e
example : tests check_46296775661d_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第四十三条（节选）　机动车维修管理机构工作人员有下列行为之一的，由其所在单位或者有关部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依据法定条件核准、发放机动车维修经营许可证书的；（二）发现违法行为不及时查处的；（三）参与或者变相参与机动车维修经营活动的；（四）违反法定权限和程序执法的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_cb80a7714523_43 : Rule := ⟨"机动车维修管理机构工作人员", "由其所在单位或者有关部门给予行政处分", some "其所在单位或者有关部门", none, .administrative,
    "不依据法定条件核准、发放机动车维修经营许可证书的", ["发现违法行为不及时查处的", "参与或者变相参与机动车维修经营活动的", "违反法定权限和程序执法的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_cb80a7714523_43 (e : Evidence) :
    review check_cb80a7714523_43 e = .matched ↔ supported check_cb80a7714523_43 e :=
  matched_iff check_cb80a7714523_43 e
example : tests check_cb80a7714523_43 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第四十三条（节选）　违反本条例规定，林业行政部门和其他湿地保护管理部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照法定职责进行监督管理的；（二）未按照湿地保护规划采取保护措施的；（三）侵占、挪用湿地生态效益补偿经费的；（四）发现破坏湿地的行为不依法查处的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_2f7b9219ebfa_43 : Rule := ⟨"违反本条例规定，林业行政部门和其他湿地保护管理部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照法定职责进行监督管理的", ["未按照湿地保护规划采取保护措施的", "侵占、挪用湿地生态效益补偿经费的", "发现破坏湿地的行为不依法查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_2f7b9219ebfa_43 (e : Evidence) :
    review check_2f7b9219ebfa_43 e = .matched ↔ supported check_2f7b9219ebfa_43 e :=
  matched_iff check_2f7b9219ebfa_43 e
example : tests check_2f7b9219ebfa_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第四十六条（节选）　市、县（市、区）水行政主管部门、节约用水管理机构的工作人员有下列行为之一的，由有关部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定核定、调整、下达计划用水指标的；（二）违反规定征收加价水费的；（三）强制用户购买、使用特定的节水设备或器具的；（四）侵占、截留、挪用水资源费和其他资金的；（五）未按规定公开年度用水指标、用水指标调整情况等政府信息的；（六）发现违法行为不及时查处或违法实施行政处罚的；（七）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_93431f97273a_46 : Rule := ⟨"市、县（市、区）水行政主管部门、节约用水管理机构的工作人员", "由有关部门给予行政处分", some "有关部门", none, .administrative,
    "违反规定核定、调整、下达计划用水指标的", ["违反规定征收加价水费的", "强制用户购买、使用特定的节水设备或器具的", "侵占、截留、挪用水资源费和其他资金的", "未按规定公开年度用水指标、用水指标调整情况等政府信息的", "发现违法行为不及时查处或违法实施行政处罚的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_93431f97273a_46 (e : Evidence) :
    review check_93431f97273a_46 e = .matched ↔ supported check_93431f97273a_46 e :=
  matched_iff check_93431f97273a_46 e
example : tests check_93431f97273a_46 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三十八条（节选）　从事郑韩故城遗址保护工作的部门和单位及其工作人员，有下列行为之一的，由监察机关或者有管理权限的部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合郑韩故城遗址保护规划的建设工程违规审批的；（二）未依法由具备相应资质的单位承担修缮、养护工程的；（三）未履行巡查、检查制度和定期监测制度，造成严重后果的；（四）对破坏郑韩故城遗址的行为未及时查处的；（五）侵占、挪用郑韩故城遗址保护经费的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_bfe2488d6c84_38 : Rule := ⟨"从事郑韩故城遗址保护工作的部门和单位及其工作人员，", "由监察机关或者有管理权限的部门依法给予处分", some "监察机关或者有管理权限的部门", none, .discipline,
    "对不符合郑韩故城遗址保护规划的建设工程违规审批的", ["未依法由具备相应资质的单位承担修缮、养护工程的", "未履行巡查、检查制度和定期监测制度，造成严重后果的", "对破坏郑韩故城遗址的行为未及时查处的", "侵占、挪用郑韩故城遗址保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_bfe2488d6c84_38 (e : Evidence) :
    review check_bfe2488d6c84_38 e = .matched ↔ supported check_bfe2488d6c84_38 e :=
  matched_iff check_bfe2488d6c84_38 e
example : tests check_bfe2488d6c84_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十七条（节选）　违反本条例规定，对控告、举报国家工作人员违法违纪行为的线索不及时查办而造成严重后果或者打击、报复举报人的，由单位或其上级主管部门对有关责任人给予行政处分。
履职行为行政处分核对
-/
def check_16219c7d61df_27 : Rule := ⟨"", "由单位或其上级主管部门对有关责任人给予行政处分", some "单位或其上级主管部门", some "有关责任人", .administrative,
    "违反本条例规定，对控告、举报国家工作人员违法违纪行为的线索不及时查办而造成严重后果或者打击、报复举报人的", []⟩
theorem rule_16219c7d61df_27 (e : Evidence) :
    review check_16219c7d61df_27 e = .matched ↔ supported check_16219c7d61df_27 e :=
  matched_iff check_16219c7d61df_27 e
example : tests check_16219c7d61df_27 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
