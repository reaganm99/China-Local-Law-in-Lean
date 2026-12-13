import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十六条（节选）　敦煌莫高窟重点保护区和一般保护区内禁止下列活动：（一）在文物、建筑物、构筑物、保护设施上张贴、涂写、刻划、攀登、翻越；（二）在设有禁止拍摄标志区域内进行拍摄活动；
按引导语核对前两项禁止事项
-/
def check_5c4892e7d977_16 : Rule :=
  ⟨"敦煌莫高窟重点保护区和一般保护区内禁止下列活动", .ban, "在文物、建筑物、构筑物、保护设施上张贴、涂写、刻划、攀登、翻越", "在设有禁止拍摄标志区域内进行拍摄活动"⟩
theorem rule_5c4892e7d977_16 (e : Evidence) (i : Position) :
    review check_5c4892e7d977_16 e i = .prohibited ↔
    e.applies check_5c4892e7d977_16 i (words check_5c4892e7d977_16 i) = .yes ∧
    e.fact check_5c4892e7d977_16 i (words check_5c4892e7d977_16 i) = .yes :=
  positive_iff check_5c4892e7d977_16 e i
example : tests check_5c4892e7d977_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十一条（节选）　在敦煌莫高窟保护和管理工作中有下列行为之一的，由所在单位或者上级主管部门对负有责任的人员和其他直接责任人员依法给予行政处分，情节严重的依法开除公职；构成犯罪的，依法追究刑事责任：（一）滥用审批权限，不履行职责或者发现违法行为不予查处，造成严重后果或者谋取私利的；（二）造成敦煌莫高窟文物及重要资料损毁或者流失的；
按引导语核对前两项的归属
-/
def check_5c4892e7d977_31 : Rule :=
  ⟨"在敦煌莫高窟保护和管理工作中有下列行为之一的，由所在单位或者上级主管部门对负有责任的人员和其他直接责任人员依法给予行政处分，情节严重的依法开除公职；构成犯罪的，依法追究刑事责任", .member, "滥用审批权限，不履行职责或者发现违法行为不予查处，造成严重后果或者谋取私利的", "造成敦煌莫高窟文物及重要资料损毁或者流失的"⟩
theorem rule_5c4892e7d977_31 (e : Evidence) (i : Position) :
    review check_5c4892e7d977_31 e i = .listed ↔
    e.applies check_5c4892e7d977_31 i (words check_5c4892e7d977_31 i) = .yes ∧
    e.fact check_5c4892e7d977_31 i (words check_5c4892e7d977_31 i) = .yes :=
  positive_iff check_5c4892e7d977_31 e i
example : tests check_5c4892e7d977_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十五条（节选）　县级以上人民政府中医药主管部门及其他有关部门违反本条例规定，有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）擅自合并、撤销政府举办的中医医疗机构或者改变其性质的；（二）违反法律、法规规定颁发执业许可证或者执业证书的；
按引导语核对前两项的归属
-/
def check_67c369af68a3_55 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门违反本条例规定，有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "擅自合并、撤销政府举办的中医医疗机构或者改变其性质的", "违反法律、法规规定颁发执业许可证或者执业证书的"⟩
theorem rule_67c369af68a3_55 (e : Evidence) (i : Position) :
    review check_67c369af68a3_55 e i = .listed ↔
    e.applies check_67c369af68a3_55 i (words check_67c369af68a3_55 i) = .yes ∧
    e.fact check_67c369af68a3_55 i (words check_67c369af68a3_55 i) = .yes :=
  positive_iff check_67c369af68a3_55 e i
example : tests check_67c369af68a3_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第十七条（节选）　作出下列行政执法决定，应当进行法制审核，未经审核或者审核未通过的，不得作出执法决定：（一）涉及重大公共利益的；（二）直接关系当事人或者第三人重大权益，经过听证程序的；
按引导语核对前两项的归属
-/
def check_62c94517d1d2_17 : Rule :=
  ⟨"作出下列行政执法决定，应当进行法制审核，未经审核或者审核未通过的，不得作出执法决定", .member, "涉及重大公共利益的", "直接关系当事人或者第三人重大权益，经过听证程序的"⟩
theorem rule_62c94517d1d2_17 (e : Evidence) (i : Position) :
    review check_62c94517d1d2_17 e i = .listed ↔
    e.applies check_62c94517d1d2_17 i (words check_62c94517d1d2_17 i) = .yes ∧
    e.fact check_62c94517d1d2_17 i (words check_62c94517d1d2_17 i) = .yes :=
  positive_iff check_62c94517d1d2_17 e i
example : tests check_62c94517d1d2_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第八条（节选）　重大事项的议案的提请程序：（一）常务委员会主任会议提出的，由常务委员会会议审议；（二）省人民政府和省人民代表大会专门委员会提出的，由主任会议决定提请常务委员会会议审议，或者先交有关的专门委员会审议并提出报告，再由主任会议决定提请常务委员会会议审议；
按引导语核对前两项的归属
-/
def check_b167f1712d38_8 : Rule :=
  ⟨"重大事项的议案的提请程序", .member, "常务委员会主任会议提出的，由常务委员会会议审议", "省人民政府和省人民代表大会专门委员会提出的，由主任会议决定提请常务委员会会议审议，或者先交有关的专门委员会审议并提出报告，再由主任会议决定提请常务委员会会议审议"⟩
theorem rule_b167f1712d38_8 (e : Evidence) (i : Position) :
    review check_b167f1712d38_8 e i = .listed ↔
    e.applies check_b167f1712d38_8 i (words check_b167f1712d38_8 i) = .yes ∧
    e.fact check_b167f1712d38_8 i (words check_b167f1712d38_8 i) = .yes :=
  positive_iff check_b167f1712d38_8 e i
example : tests check_b167f1712d38_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第八条（节选）　经营者进行价格活动，享有下列权利：（一）自主制定、调整属于市场调节的价格；（二）在政府指导价规定的幅度内制定价格；
按引导语核对前两项的归属
-/
def check_1773282985a8_8 : Rule :=
  ⟨"经营者进行价格活动，享有下列权利", .member, "自主制定、调整属于市场调节的价格", "在政府指导价规定的幅度内制定价格"⟩
theorem rule_1773282985a8_8 (e : Evidence) (i : Position) :
    review check_1773282985a8_8 e i = .listed ↔
    e.applies check_1773282985a8_8 i (words check_1773282985a8_8 i) = .yes ∧
    e.fact check_1773282985a8_8 i (words check_1773282985a8_8 i) = .yes :=
  positive_iff check_1773282985a8_8 e i
example : tests check_1773282985a8_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十九条（节选）　本条例中下列用语的含义：（一）发电企业，是指依法从事电力生产，将化石能源、水能、核能以及太阳能、风能、生物质能、地热能等转换为电能的企业。（二）供电企业，是指投资、建设、运营和维护输配电网，拥有电网资产，取得供电类电力业务许可，负责电网调度运行、提供输配电服务、向其供电营业区电力用户提供供电服务的企业。
按引导语核对前两项的归属
-/
def check_ceb74e470c72_49 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "发电企业，是指依法从事电力生产，将化石能源、水能、核能以及太阳能、风能、生物质能、地热能等转换为电能的企业", "供电企业，是指投资、建设、运营和维护输配电网，拥有电网资产，取得供电类电力业务许可，负责电网调度运行、提供输配电服务、向其供电营业区电力用户提供供电服务的企业"⟩
theorem rule_ceb74e470c72_49 (e : Evidence) (i : Position) :
    review check_ceb74e470c72_49 e i = .listed ↔
    e.applies check_ceb74e470c72_49 i (words check_ceb74e470c72_49 i) = .yes ∧
    e.fact check_ceb74e470c72_49 i (words check_ceb74e470c72_49 i) = .yes :=
  positive_iff check_ceb74e470c72_49 e i
example : tests check_ceb74e470c72_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四十四条（节选）　公共体育场地设施管理单位有下列行为之一的，由县级以上人民政府体育行政部门责令限期改正；拒不改正的，对负有直接责任的主管人员和其他直接责任人员，依法给予处分；造成他人人身伤害和财产损害的，依法承担民事责任：（一）未按照规定的最低时限对公众开放的；（二）未公示其服务项目、开放时间等事项的；
按引导语核对前两项的归属
-/
def check_646e60b1800d_44 : Rule :=
  ⟨"公共体育场地设施管理单位有下列行为之一的，由县级以上人民政府体育行政部门责令限期改正；拒不改正的，对负有直接责任的主管人员和其他直接责任人员，依法给予处分；造成他人人身伤害和财产损害的，依法承担民事责任", .member, "未按照规定的最低时限对公众开放的", "未公示其服务项目、开放时间等事项的"⟩
theorem rule_646e60b1800d_44 (e : Evidence) (i : Position) :
    review check_646e60b1800d_44 e i = .listed ↔
    e.applies check_646e60b1800d_44 i (words check_646e60b1800d_44 i) = .yes ∧
    e.fact check_646e60b1800d_44 i (words check_646e60b1800d_44 i) = .yes :=
  positive_iff check_646e60b1800d_44 e i
example : tests check_646e60b1800d_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十四条（节选）　下列车辆在公路上通行，应当经县级以上人民政府交通运输主管部门或者其他有关部门许可或者批准同意：（一）确需超过公路或者公路桥梁限载标准行驶的车辆；（二）载运不可解体物品，车货总体的外廓尺寸或者总质量超过规定的限载、限高、限宽、限长标准的车辆；
按引导语核对前两项的归属
-/
def check_85b302223cfa_44 : Rule :=
  ⟨"下列车辆在公路上通行，应当经县级以上人民政府交通运输主管部门或者其他有关部门许可或者批准同意", .member, "确需超过公路或者公路桥梁限载标准行驶的车辆", "载运不可解体物品，车货总体的外廓尺寸或者总质量超过规定的限载、限高、限宽、限长标准的车辆"⟩
theorem rule_85b302223cfa_44 (e : Evidence) (i : Position) :
    review check_85b302223cfa_44 e i = .listed ↔
    e.applies check_85b302223cfa_44 i (words check_85b302223cfa_44 i) = .yes ∧
    e.fact check_85b302223cfa_44 i (words check_85b302223cfa_44 i) = .yes :=
  positive_iff check_85b302223cfa_44 e i
example : tests check_85b302223cfa_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第六十八条（节选）　本条例下列用语的含义：（一）养老服务机构，是指养老机构、居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业、事业单位和社会组织。（二）养老机构，是指依法登记并在民政部门备案的为老年人提供集中居住和照料服务的机构。
按引导语核对前两项的归属
-/
def check_cc23b9ca1c1b_68 : Rule :=
  ⟨"本条例下列用语的含义", .member, "养老服务机构，是指养老机构、居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业、事业单位和社会组织", "养老机构，是指依法登记并在民政部门备案的为老年人提供集中居住和照料服务的机构"⟩
theorem rule_cc23b9ca1c1b_68 (e : Evidence) (i : Position) :
    review check_cc23b9ca1c1b_68 e i = .listed ↔
    e.applies check_cc23b9ca1c1b_68 i (words check_cc23b9ca1c1b_68 i) = .yes ∧
    e.fact check_cc23b9ca1c1b_68 i (words check_cc23b9ca1c1b_68 i) = .yes :=
  positive_iff check_cc23b9ca1c1b_68 e i
example : tests check_cc23b9ca1c1b_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十五条（节选）　农村生活垃圾分为以下四类：（一）易腐垃圾，包括厨余垃圾、废弃蔬菜、腐烂瓜果、落叶、粪便等；（二）可回收利用垃圾，包括废纸、废塑料、废玻璃、废旧纺织物、废金属、废弃电器电子产品和废纸塑铝复合包装等；
按引导语核对前两项的归属
-/
def check_fb350007d8fa_15 : Rule :=
  ⟨"农村生活垃圾分为以下四类", .member, "易腐垃圾，包括厨余垃圾、废弃蔬菜、腐烂瓜果、落叶、粪便等", "可回收利用垃圾，包括废纸、废塑料、废玻璃、废旧纺织物、废金属、废弃电器电子产品和废纸塑铝复合包装等"⟩
theorem rule_fb350007d8fa_15 (e : Evidence) (i : Position) :
    review check_fb350007d8fa_15 e i = .listed ↔
    e.applies check_fb350007d8fa_15 i (words check_fb350007d8fa_15 i) = .yes ∧
    e.fact check_fb350007d8fa_15 i (words check_fb350007d8fa_15 i) = .yes :=
  positive_iff check_fb350007d8fa_15 e i
example : tests check_fb350007d8fa_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第七条（节选）　国有、集体及其控股企业和事业单位，应当公开下列内容：（一）中长期发展规划，投资和生产经营重大决策方案。（二）年度生产经营目标及完成情况，年度财务预决算，承包租赁合同履行及内部经济责任制落实情况，资产转让、对外对内担保、大宗物资采购处理、大额资金使用和产品销售盈亏情况。
按引导语核对前两项义务
-/
def check_f0ab8200a442_7 : Rule :=
  ⟨"国有、集体及其控股企业和事业单位，应当公开下列内容", .must, "中长期发展规划，投资和生产经营重大决策方案", "年度生产经营目标及完成情况，年度财务预决算，承包租赁合同履行及内部经济责任制落实情况，资产转让、对外对内担保、大宗物资采购处理、大额资金使用和产品销售盈亏情况"⟩
theorem rule_f0ab8200a442_7 (e : Evidence) (i : Position) :
    review check_f0ab8200a442_7 e i = .fulfilled ↔
    e.applies check_f0ab8200a442_7 i (words check_f0ab8200a442_7 i) = .yes ∧
    e.fact check_f0ab8200a442_7 i (words check_f0ab8200a442_7 i) = .yes :=
  positive_iff check_f0ab8200a442_7 e i
example : tests check_f0ab8200a442_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第八条（节选）　除国有、集体及其控股企业以外的其他企业和民办非企业单位应当主要公开下列内容：（一）涉及职工切身利益的规章制度制定、落实情况。（二）劳动合同、集体合同及工资等专项集体协议的签订、续订、变更和履行情况。
按引导语核对前两项的归属
-/
def check_f0ab8200a442_8 : Rule :=
  ⟨"除国有、集体及其控股企业以外的其他企业和民办非企业单位应当主要公开下列内容", .member, "涉及职工切身利益的规章制度制定、落实情况", "劳动合同、集体合同及工资等专项集体协议的签订、续订、变更和履行情况"⟩
theorem rule_f0ab8200a442_8 (e : Evidence) (i : Position) :
    review check_f0ab8200a442_8 e i = .listed ↔
    e.applies check_f0ab8200a442_8 i (words check_f0ab8200a442_8 i) = .yes ∧
    e.fact check_f0ab8200a442_8 i (words check_f0ab8200a442_8 i) = .yes :=
  positive_iff check_f0ab8200a442_8 e i
example : tests check_f0ab8200a442_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第十四条（节选）　企业、事业单位有下列行为之一的，由县级以上厂务公开领导机构通报批评，并责令其在1个月内改正；县级以上人民政府及其相关部门和行业组织取消其单位和法定代表人或者行政主要负责人本年度评先选优资格，对不改正的按照有关规定给予责任人或者直接责任人行政处分：（一）不建立和实行厂务公开制度的；（二）不按规定时间、内容公开或者搞虚假公开的；
按引导语核对前两项的归属
-/
def check_f0ab8200a442_14 : Rule :=
  ⟨"企业、事业单位有下列行为之一的，由县级以上厂务公开领导机构通报批评，并责令其在1个月内改正；县级以上人民政府及其相关部门和行业组织取消其单位和法定代表人或者行政主要负责人本年度评先选优资格，对不改正的按照有关规定给予责任人或者直接责任人行政处分", .member, "不建立和实行厂务公开制度的", "不按规定时间、内容公开或者搞虚假公开的"⟩
theorem rule_f0ab8200a442_14 (e : Evidence) (i : Position) :
    review check_f0ab8200a442_14 e i = .listed ↔
    e.applies check_f0ab8200a442_14 i (words check_f0ab8200a442_14 i) = .yes ∧
    e.fact check_f0ab8200a442_14 i (words check_f0ab8200a442_14 i) = .yes :=
  positive_iff check_f0ab8200a442_14 e i
example : tests check_f0ab8200a442_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十八条（节选）　制定机关未按照书面处理计划、书面审查意见修改或者废止规范性文件的，或者不予修改、废止的理由不成立并未纠正的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请人民代表大会常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；
按引导语核对前两项的归属
-/
def check_d8449a05defa_38 : Rule :=
  ⟨"制定机关未按照书面处理计划、书面审查意见修改或者废止规范性文件的，或者不予修改、废止的理由不成立并未纠正的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请人民代表大会常务委员会会议审议", .member, "确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理"⟩
theorem rule_d8449a05defa_38 (e : Evidence) (i : Position) :
    review check_d8449a05defa_38 e i = .listed ↔
    e.applies check_d8449a05defa_38 i (words check_d8449a05defa_38 i) = .yes ∧
    e.fact check_d8449a05defa_38 i (words check_d8449a05defa_38 i) = .yes :=
  positive_iff check_d8449a05defa_38 e i
example : tests check_d8449a05defa_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十四条（节选）　禁止在噪声敏感建筑物集中区域使用高音广播喇叭，但下列情形除外：（一）抢险救灾等紧急情况；（二）依法批准的文化、体育、庆典等大型社会活动；
按引导语核对前两项的归属
-/
def check_cf53ef22d39b_14 : Rule :=
  ⟨"禁止在噪声敏感建筑物集中区域使用高音广播喇叭，但下列情形除外", .member, "抢险救灾等紧急情况", "依法批准的文化、体育、庆典等大型社会活动"⟩
theorem rule_cf53ef22d39b_14 (e : Evidence) (i : Position) :
    review check_cf53ef22d39b_14 e i = .listed ↔
    e.applies check_cf53ef22d39b_14 i (words check_cf53ef22d39b_14 i) = .yes ∧
    e.fact check_cf53ef22d39b_14 i (words check_cf53ef22d39b_14 i) = .yes :=
  positive_iff check_cf53ef22d39b_14 e i
example : tests check_cf53ef22d39b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第七条（节选）　县级以上人民政府相关部门在各自职责范围内，对国家通用语言文字使用进行管理和监督：（一）人力资源和社会保障部门负责组织对国家机关工作人员普通话和汉字应用的教育与培训，将普通话和汉字应用水平纳入有关职业技能培训与鉴定的基本内容；（二）教育部门负责对学校及其他教育机构语言文字的使用进行管理和监督，将语言文字规范化纳入教育督导、检查、评估的内容；
按引导语核对前两项的归属
-/
def check_539e7d7ce588_7 : Rule :=
  ⟨"县级以上人民政府相关部门在各自职责范围内，对国家通用语言文字使用进行管理和监督", .member, "人力资源和社会保障部门负责组织对国家机关工作人员普通话和汉字应用的教育与培训，将普通话和汉字应用水平纳入有关职业技能培训与鉴定的基本内容", "教育部门负责对学校及其他教育机构语言文字的使用进行管理和监督，将语言文字规范化纳入教育督导、检查、评估的内容"⟩
theorem rule_539e7d7ce588_7 (e : Evidence) (i : Position) :
    review check_539e7d7ce588_7 e i = .listed ↔
    e.applies check_539e7d7ce588_7 i (words check_539e7d7ce588_7 i) = .yes ∧
    e.fact check_539e7d7ce588_7 i (words check_539e7d7ce588_7 i) = .yes :=
  positive_iff check_539e7d7ce588_7 e i
example : tests check_539e7d7ce588_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十九条（节选）　违反本条例规定，市（州）、县（市、区）、乡（镇）人民政府有下列行为之一的，由上级人民政府依法责令改正；拒不改正的，给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分：(一)未制定安全生产规划，或者制定了安全生产规划，但未组织实施的；(二)未建立和完善相关安全生产责任制度的；
按引导语核对前两项的归属
-/
def check_2c9bd9d35166_69 : Rule :=
  ⟨"违反本条例规定，市（州）、县（市、区）、乡（镇）人民政府有下列行为之一的，由上级人民政府依法责令改正；拒不改正的，给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未制定安全生产规划，或者制定了安全生产规划，但未组织实施的", "未建立和完善相关安全生产责任制度的"⟩
theorem rule_2c9bd9d35166_69 (e : Evidence) (i : Position) :
    review check_2c9bd9d35166_69 e i = .listed ↔
    e.applies check_2c9bd9d35166_69 i (words check_2c9bd9d35166_69 i) = .yes ∧
    e.fact check_2c9bd9d35166_69 i (words check_2c9bd9d35166_69 i) = .yes :=
  positive_iff check_2c9bd9d35166_69 e i
example : tests check_2c9bd9d35166_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十条（节选）　涉及宗教内容的出版物和互联网宗教信息服务的内容，应当符合有关法律、法规、规章和宗教事务管理的有关规定，并不得含有下列内容：（一）破坏信教公民与不信教公民和睦相处的；（二）破坏不同宗教之间和睦以及宗教内部和睦的；
按引导语核对前两项的归属
-/
def check_4bc68c1b298e_60 : Rule :=
  ⟨"涉及宗教内容的出版物和互联网宗教信息服务的内容，应当符合有关法律、法规、规章和宗教事务管理的有关规定，并不得含有下列内容", .member, "破坏信教公民与不信教公民和睦相处的", "破坏不同宗教之间和睦以及宗教内部和睦的"⟩
theorem rule_4bc68c1b298e_60 (e : Evidence) (i : Position) :
    review check_4bc68c1b298e_60 e i = .listed ↔
    e.applies check_4bc68c1b298e_60 i (words check_4bc68c1b298e_60 i) = .yes ∧
    e.fact check_4bc68c1b298e_60 i (words check_4bc68c1b298e_60 i) = .yes :=
  positive_iff check_4bc68c1b298e_60 e i
example : tests check_4bc68c1b298e_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十条（节选）　违反本条例规定，宗教团体、宗教院校或者宗教活动场所有下列行为之一的，由县级以上宗教事务部门责令改正；情节较重的，由登记管理机关或者批准设立机关责令该宗教团体、宗教院校、宗教活动场所撤换直接负责的主管人员；情节严重的，由登记管理机关或者批准设立机关责令停止日常活动，改组管理组织，限期整改，拒不整改的，依法吊销其登记证书或者设立许可；有违法所得、非法财物的，予以没收：（一）违反本条例第六条规定，违背宗教的独立自主自办原则的；（二）未按规定办理变更登记或者备案手续的；
按引导语核对前两项的归属
-/
def check_4bc68c1b298e_80 : Rule :=
  ⟨"违反本条例规定，宗教团体、宗教院校或者宗教活动场所有下列行为之一的，由县级以上宗教事务部门责令改正；情节较重的，由登记管理机关或者批准设立机关责令该宗教团体、宗教院校、宗教活动场所撤换直接负责的主管人员；情节严重的，由登记管理机关或者批准设立机关责令停止日常活动，改组管理组织，限期整改，拒不整改的，依法吊销其登记证书或者设立许可；有违法所得、非法财物的，予以没收", .member, "违反本条例第六条规定，违背宗教的独立自主自办原则的", "未按规定办理变更登记或者备案手续的"⟩
theorem rule_4bc68c1b298e_80 (e : Evidence) (i : Position) :
    review check_4bc68c1b298e_80 e i = .listed ↔
    e.applies check_4bc68c1b298e_80 i (words check_4bc68c1b298e_80 i) = .yes ∧
    e.fact check_4bc68c1b298e_80 i (words check_4bc68c1b298e_80 i) = .yes :=
  positive_iff check_4bc68c1b298e_80 e i
example : tests check_4bc68c1b298e_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第四十一条（节选）　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与企业、事业单位、社会组织交涉，要求其采取措施予以改正，企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理：（一）拒绝签订劳动合同、聘用合同的；（二）克扣、拖欠职工工资，或者低于当地最低工资标准支付工资的；
按引导语核对前两项的归属
-/
def check_78619d819541_41 : Rule :=
  ⟨"企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与企业、事业单位、社会组织交涉，要求其采取措施予以改正，企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理", .member, "拒绝签订劳动合同、聘用合同的", "克扣、拖欠职工工资，或者低于当地最低工资标准支付工资的"⟩
theorem rule_78619d819541_41 (e : Evidence) (i : Position) :
    review check_78619d819541_41 e i = .listed ↔
    e.applies check_78619d819541_41 i (words check_78619d819541_41 i) = .yes ∧
    e.fact check_78619d819541_41 i (words check_78619d819541_41 i) = .yes :=
  positive_iff check_78619d819541_41 e i
example : tests check_78619d819541_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十七条（节选）　其主要职责为:(一)宣传义务植树方面的法律、法规和政策;(二)制定义务植树总体规划和年度实施计划;
按引导语核对前两项义务
-/
def check_f705b04fed9c_37 : Rule :=
  ⟨"其主要职责为", .must, "宣传义务植树方面的法律、法规和政策", "制定义务植树总体规划和年度实施计划"⟩
theorem rule_f705b04fed9c_37 (e : Evidence) (i : Position) :
    review check_f705b04fed9c_37 e i = .fulfilled ↔
    e.applies check_f705b04fed9c_37 i (words check_f705b04fed9c_37 i) = .yes ∧
    e.fact check_f705b04fed9c_37 i (words check_f705b04fed9c_37 i) = .yes :=
  positive_iff check_f705b04fed9c_37 e i
example : tests check_f705b04fed9c_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十一条（节选）　在林地上修筑下列直接为林业生产经营服务的工程设施，符合国家规定标准的，由县级以上人民政府林业主管部门批准，不需要办理建设用地审批手续；超出国家规定标准需要占用林地的，应当依法办理建设用地审批手续：（一）培育、生产种子、苗木的设施；（二）贮存种子、苗木、木材的设施；
按引导语核对前两项的归属
-/
def check_f705b04fed9c_41 : Rule :=
  ⟨"在林地上修筑下列直接为林业生产经营服务的工程设施，符合国家规定标准的，由县级以上人民政府林业主管部门批准，不需要办理建设用地审批手续；超出国家规定标准需要占用林地的，应当依法办理建设用地审批手续", .member, "培育、生产种子、苗木的设施", "贮存种子、苗木、木材的设施"⟩
theorem rule_f705b04fed9c_41 (e : Evidence) (i : Position) :
    review check_f705b04fed9c_41 e i = .listed ↔
    e.applies check_f705b04fed9c_41 i (words check_f705b04fed9c_41 i) = .yes ∧
    e.fact check_f705b04fed9c_41 i (words check_f705b04fed9c_41 i) = .yes :=
  positive_iff check_f705b04fed9c_41 e i
example : tests check_f705b04fed9c_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第四十五条（节选）　在突发事件应对工作中，各级人民政府和县级以上人民政府有关部门违反本办法规定，有下列情形之一的，由上级行政机关或者监察部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照规定制定应急预案的；（二）未对不符合突发事件应对需要的建筑物、构筑物和其他设施、设备采取必要防范措施的；
按引导语核对前两项的归属
-/
def check_3d2631f4608e_45 : Rule :=
  ⟨"在突发事件应对工作中，各级人民政府和县级以上人民政府有关部门违反本办法规定，有下列情形之一的，由上级行政机关或者监察部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未按照规定制定应急预案的", "未对不符合突发事件应对需要的建筑物、构筑物和其他设施、设备采取必要防范措施的"⟩
theorem rule_3d2631f4608e_45 (e : Evidence) (i : Position) :
    review check_3d2631f4608e_45 e i = .listed ↔
    e.applies check_3d2631f4608e_45 i (words check_3d2631f4608e_45 i) = .yes ∧
    e.fact check_3d2631f4608e_45 i (words check_3d2631f4608e_45 i) = .yes :=
  positive_iff check_3d2631f4608e_45 e i
example : tests check_3d2631f4608e_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二十条（节选）　集会、游行、示威参加人，必须遵守下列事项：（一）按照许可的起止时间、地点、路线进行；（二）服从人民警察的指挥，维护公共安全、公共秩序；
按引导语核对前两项义务
-/
def check_2076942d25df_20 : Rule :=
  ⟨"集会、游行、示威参加人，必须遵守下列事项", .must, "按照许可的起止时间、地点、路线进行", "服从人民警察的指挥，维护公共安全、公共秩序"⟩
theorem rule_2076942d25df_20 (e : Evidence) (i : Position) :
    review check_2076942d25df_20 e i = .fulfilled ↔
    e.applies check_2076942d25df_20 i (words check_2076942d25df_20 i) = .yes ∧
    e.fact check_2076942d25df_20 i (words check_2076942d25df_20 i) = .yes :=
  positive_iff check_2076942d25df_20 e i
example : tests check_2076942d25df_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第六条（节选）　广告不得有下列情形：（一）使用或者变相使用中华人民共和国的国旗、国歌、国徽，军旗、军歌、军徽；（二）使用或者变相使用国家机关、国家机关工作人员的名义或者形象；
按引导语核对前两项禁止事项
-/
def check_78669e779933_6 : Rule :=
  ⟨"广告不得有下列情形", .ban, "使用或者变相使用中华人民共和国的国旗、国歌、国徽，军旗、军歌、军徽", "使用或者变相使用国家机关、国家机关工作人员的名义或者形象"⟩
theorem rule_78669e779933_6 (e : Evidence) (i : Position) :
    review check_78669e779933_6 e i = .prohibited ↔
    e.applies check_78669e779933_6 i (words check_78669e779933_6 i) = .yes ∧
    e.fact check_78669e779933_6 i (words check_78669e779933_6 i) = .yes :=
  positive_iff check_78669e779933_6 e i
example : tests check_78669e779933_6 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十三条（节选）　医疗器械广告，除符合《中华人民共和国广告法》规定外，不得出现下列内容：（一）使用专家、医生、患者、未成年人或者医药科研单位、学术机构、医疗机构的名义进行广告宣传；（二）违反科学规律，明示或者暗示包治百病、适应所有症状等内容；
按引导语核对前两项的归属
-/
def check_78669e779933_13 : Rule :=
  ⟨"医疗器械广告，除符合《中华人民共和国广告法》规定外，不得出现下列内容", .member, "使用专家、医生、患者、未成年人或者医药科研单位、学术机构、医疗机构的名义进行广告宣传", "违反科学规律，明示或者暗示包治百病、适应所有症状等内容"⟩
theorem rule_78669e779933_13 (e : Evidence) (i : Position) :
    review check_78669e779933_13 e i = .listed ↔
    e.applies check_78669e779933_13 i (words check_78669e779933_13 i) = .yes ∧
    e.fact check_78669e779933_13 i (words check_78669e779933_13 i) = .yes :=
  positive_iff check_78669e779933_13 e i
example : tests check_78669e779933_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十条（节选）　发布房地产广告，房源信息应当真实，标明房屋所在地的地理位置、周边环境、楼层、面积、房屋结构、户型、产权关系、预售或者销售许可证号，并不得含有下列内容：（一）升值或者投资回报的承诺；（二）以项目到达某一具体参照物的所需时间表示项目位置；
按引导语核对前两项的归属
-/
def check_78669e779933_20 : Rule :=
  ⟨"发布房地产广告，房源信息应当真实，标明房屋所在地的地理位置、周边环境、楼层、面积、房屋结构、户型、产权关系、预售或者销售许可证号，并不得含有下列内容", .member, "升值或者投资回报的承诺", "以项目到达某一具体参照物的所需时间表示项目位置"⟩
theorem rule_78669e779933_20 (e : Evidence) (i : Position) :
    review check_78669e779933_20 e i = .listed ↔
    e.applies check_78669e779933_20 i (words check_78669e779933_20 i) = .yes ∧
    e.fact check_78669e779933_20 i (words check_78669e779933_20 i) = .yes :=
  positive_iff check_78669e779933_20 e i
example : tests check_78669e779933_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二十条（节选）　有下列情形之一的，属于挂靠：（一）没有资质的单位或者个人借用其他施工单位的资质承揽工程的；（二）有资质的施工单位相互借用资质承揽工程的，包括资质等级低的借用资质等级高的，资质等级高的借用资质等级低的，相同资质等级相互借用的；
按引导语核对前两项的归属
-/
def check_29f5b95a65f5_20 : Rule :=
  ⟨"有下列情形之一的，属于挂靠", .member, "没有资质的单位或者个人借用其他施工单位的资质承揽工程的", "有资质的施工单位相互借用资质承揽工程的，包括资质等级低的借用资质等级高的，资质等级高的借用资质等级低的，相同资质等级相互借用的"⟩
theorem rule_29f5b95a65f5_20 (e : Evidence) (i : Position) :
    review check_29f5b95a65f5_20 e i = .listed ↔
    e.applies check_29f5b95a65f5_20 i (words check_29f5b95a65f5_20 i) = .yes ∧
    e.fact check_29f5b95a65f5_20 i (words check_29f5b95a65f5_20 i) = .yes :=
  positive_iff check_29f5b95a65f5_20 e i
example : tests check_29f5b95a65f5_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十六条（节选）　鼓励和支持采用下列先进、实用的农业技术：（一）因地制宜建设水窖、水池等小型集雨集水工程，推广渠道防渗、喷灌、滴灌和地膜覆盖栽培等农业节水技术；（二）推广间作套种等立体种养模式，推进土地复垦和中低产田改造；
按引导语核对前两项的归属
-/
def check_4a43c0af6082_26 : Rule :=
  ⟨"鼓励和支持采用下列先进、实用的农业技术", .member, "因地制宜建设水窖、水池等小型集雨集水工程，推广渠道防渗、喷灌、滴灌和地膜覆盖栽培等农业节水技术", "推广间作套种等立体种养模式，推进土地复垦和中低产田改造"⟩
theorem rule_4a43c0af6082_26 (e : Evidence) (i : Position) :
    review check_4a43c0af6082_26 e i = .listed ↔
    e.applies check_4a43c0af6082_26 i (words check_4a43c0af6082_26 i) = .yes ∧
    e.fact check_4a43c0af6082_26 i (words check_4a43c0af6082_26 i) = .yes :=
  positive_iff check_4a43c0af6082_26 e i
example : tests check_4a43c0af6082_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十一条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）不随地吐痰、便溺，文明如厕，爱护公厕设施；（二）不乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物；
按引导语核对前两项义务
-/
def check_7b990d1ddba2_11 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定", .must, "不随地吐痰、便溺，文明如厕，爱护公厕设施", "不乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物"⟩
theorem rule_7b990d1ddba2_11 (e : Evidence) (i : Position) :
    review check_7b990d1ddba2_11 e i = .fulfilled ↔
    e.applies check_7b990d1ddba2_11 i (words check_7b990d1ddba2_11 i) = .yes ∧
    e.fact check_7b990d1ddba2_11 i (words check_7b990d1ddba2_11 i) = .yes :=
  positive_iff check_7b990d1ddba2_11 e i
example : tests check_7b990d1ddba2_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十八条（节选）　从事下列文物保护利用和考古相关工作，应当取得相应等级资质证书：（一）不可移动文物保护修缮、迁移、重建；（二）可移动文物修复、复制、拓印；
按引导语核对前两项的归属
-/
def check_a7cee6142817_28 : Rule :=
  ⟨"从事下列文物保护利用和考古相关工作，应当取得相应等级资质证书", .member, "不可移动文物保护修缮、迁移、重建", "可移动文物修复、复制、拓印"⟩
theorem rule_a7cee6142817_28 (e : Evidence) (i : Position) :
    review check_a7cee6142817_28 e i = .listed ↔
    e.applies check_a7cee6142817_28 i (words check_a7cee6142817_28 i) = .yes ∧
    e.fact check_a7cee6142817_28 i (words check_a7cee6142817_28 i) = .yes :=
  positive_iff check_a7cee6142817_28 e i
example : tests check_a7cee6142817_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十条（节选）　除《中华人民共和国法律援助法》第三十一条规定的事项外，因经济困难没有委托代理人的当事人有下列事项之一的，可以向法律援助机构申请法律援助：（一）主张享受义务教育权利的；（二）主张因公共卫生、安全生产产生的民事权益；
按引导语核对前两项的归属
-/
def check_a6b504e9dcdb_10 : Rule :=
  ⟨"除《中华人民共和国法律援助法》第三十一条规定的事项外，因经济困难没有委托代理人的当事人有下列事项之一的，可以向法律援助机构申请法律援助", .member, "主张享受义务教育权利的", "主张因公共卫生、安全生产产生的民事权益"⟩
theorem rule_a6b504e9dcdb_10 (e : Evidence) (i : Position) :
    review check_a6b504e9dcdb_10 e i = .listed ↔
    e.applies check_a6b504e9dcdb_10 i (words check_a6b504e9dcdb_10 i) = .yes ∧
    e.fact check_a6b504e9dcdb_10 i (words check_a6b504e9dcdb_10 i) = .yes :=
  positive_iff check_a6b504e9dcdb_10 e i
example : tests check_a6b504e9dcdb_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十一条（节选）　除《中华人民共和国法律援助法》第三十二条规定的情形外，下列当事人申请法律援助不受经济困难条件的限制：（一）为保护社会公共利益致使其合法权益受到损害，请求赔偿或者补偿的人员；（二）请求给予社会保险待遇的进城务工人员；
按引导语核对前两项的归属
-/
def check_a6b504e9dcdb_11 : Rule :=
  ⟨"除《中华人民共和国法律援助法》第三十二条规定的情形外，下列当事人申请法律援助不受经济困难条件的限制", .member, "为保护社会公共利益致使其合法权益受到损害，请求赔偿或者补偿的人员", "请求给予社会保险待遇的进城务工人员"⟩
theorem rule_a6b504e9dcdb_11 (e : Evidence) (i : Position) :
    review check_a6b504e9dcdb_11 e i = .listed ↔
    e.applies check_a6b504e9dcdb_11 i (words check_a6b504e9dcdb_11 i) = .yes ∧
    e.fact check_a6b504e9dcdb_11 i (words check_a6b504e9dcdb_11 i) = .yes :=
  positive_iff check_a6b504e9dcdb_11 e i
example : tests check_a6b504e9dcdb_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十五条（节选）　省人民政府自然资源主管部门负责下列基础测绘项目：（一）全省统一的平面控制网、高程控制网和空间定位网的建设与维护；（二）全省1∶10000至1∶5000国家基本比例尺地图、影像图、数字化产品的测绘、制作与更新；地理国情监测及其数据库更新维护；
按引导语核对前两项的归属
-/
def check_7426b1d4b6c0_15 : Rule :=
  ⟨"省人民政府自然资源主管部门负责下列基础测绘项目", .member, "全省统一的平面控制网、高程控制网和空间定位网的建设与维护", "全省1∶10000至1∶5000国家基本比例尺地图、影像图、数字化产品的测绘、制作与更新；地理国情监测及其数据库更新维护"⟩
theorem rule_7426b1d4b6c0_15 (e : Evidence) (i : Position) :
    review check_7426b1d4b6c0_15 e i = .listed ↔
    e.applies check_7426b1d4b6c0_15 i (words check_7426b1d4b6c0_15 i) = .yes ∧
    e.fact check_7426b1d4b6c0_15 i (words check_7426b1d4b6c0_15 i) = .yes :=
  positive_iff check_7426b1d4b6c0_15 e i
example : tests check_7426b1d4b6c0_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十六条（节选）　市（州）、县（市、区）人民政府自然资源主管部门负责本行政区域内的下列基础测绘项目：（一）平面控制网、高程控制网和空间定位网的建设与维护；（二）1∶2000至1∶500国家基本比例尺地图、影像图、数字化产品的测绘；基本地图测绘、制作与更新；
按引导语核对前两项的归属
-/
def check_7426b1d4b6c0_16 : Rule :=
  ⟨"市（州）、县（市、区）人民政府自然资源主管部门负责本行政区域内的下列基础测绘项目", .member, "平面控制网、高程控制网和空间定位网的建设与维护", "1∶2000至1∶500国家基本比例尺地图、影像图、数字化产品的测绘；基本地图测绘、制作与更新"⟩
theorem rule_7426b1d4b6c0_16 (e : Evidence) (i : Position) :
    review check_7426b1d4b6c0_16 e i = .listed ↔
    e.applies check_7426b1d4b6c0_16 i (words check_7426b1d4b6c0_16 i) = .yes ∧
    e.fact check_7426b1d4b6c0_16 i (words check_7426b1d4b6c0_16 i) = .yes :=
  positive_iff check_7426b1d4b6c0_16 e i
example : tests check_7426b1d4b6c0_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十一条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）定期召开消防工作联席会议，分析消防安全形势，协调解决消防工作中的重大问题；（二）组织编制消防规划，将其纳入国土空间规划，并负责组织实施；
按引导语核对前两项义务
-/
def check_94c68ecf1065_11 : Rule :=
  ⟨"县级以上人民政府应当履行下列消防工作职责", .must, "定期召开消防工作联席会议，分析消防安全形势，协调解决消防工作中的重大问题", "组织编制消防规划，将其纳入国土空间规划，并负责组织实施"⟩
theorem rule_94c68ecf1065_11 (e : Evidence) (i : Position) :
    review check_94c68ecf1065_11 e i = .fulfilled ↔
    e.applies check_94c68ecf1065_11 i (words check_94c68ecf1065_11 i) = .yes ∧
    e.fact check_94c68ecf1065_11 i (words check_94c68ecf1065_11 i) = .yes :=
  positive_iff check_94c68ecf1065_11 e i
example : tests check_94c68ecf1065_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十七条（节选）　居民委员会、村民委员会应当协助开展下列消防工作：(一)宣传消防法律、法规和规章，普及消防常识；(二)制定消防安全公约，督促居民、村民遵守；
按引导语核对前两项的归属
-/
def check_94c68ecf1065_17 : Rule :=
  ⟨"居民委员会、村民委员会应当协助开展下列消防工作", .member, "宣传消防法律、法规和规章，普及消防常识", "制定消防安全公约，督促居民、村民遵守"⟩
theorem rule_94c68ecf1065_17 (e : Evidence) (i : Position) :
    review check_94c68ecf1065_17 e i = .listed ↔
    e.applies check_94c68ecf1065_17 i (words check_94c68ecf1065_17 i) = .yes ∧
    e.fact check_94c68ecf1065_17 i (words check_94c68ecf1065_17 i) = .yes :=
  positive_iff check_94c68ecf1065_17 e i
example : tests check_94c68ecf1065_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十六条（节选）　下列人员应当接受消防安全培训：(一)消防安全管理人员；(二)消防工程的设计、施工、监理、维修人员；
按引导语核对前两项的归属
-/
def check_94c68ecf1065_46 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .member, "消防安全管理人员", "消防工程的设计、施工、监理、维修人员"⟩
theorem rule_94c68ecf1065_46 (e : Evidence) (i : Position) :
    review check_94c68ecf1065_46 e i = .listed ↔
    e.applies check_94c68ecf1065_46 i (words check_94c68ecf1065_46 i) = .yes ∧
    e.fact check_94c68ecf1065_46 i (words check_94c68ecf1065_46 i) = .yes :=
  positive_iff check_94c68ecf1065_46 e i
example : tests check_94c68ecf1065_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第五条（节选）　专门从事生产、加工、经营清真食品的企业或单位，除具备有关法律、法规对食品生产经营所规定的条件外，还应当具备下列条件：（一）企业或单位的主要管理人员中至少有一名食用清真食品的少数民族公民，监督人必须是食用清真食品的少数民族公民。（二）从业人员中应有一定比例的食用清真食品的少数民族公民。
按引导语核对前两项义务
-/
def check_feaacc421ac2_5 : Rule :=
  ⟨"专门从事生产、加工、经营清真食品的企业或单位，除具备有关法律、法规对食品生产经营所规定的条件外，还应当具备下列条件", .must, "企业或单位的主要管理人员中至少有一名食用清真食品的少数民族公民，监督人必须是食用清真食品的少数民族公民", "从业人员中应有一定比例的食用清真食品的少数民族公民"⟩
theorem rule_feaacc421ac2_5 (e : Evidence) (i : Position) :
    review check_feaacc421ac2_5 e i = .fulfilled ↔
    e.applies check_feaacc421ac2_5 i (words check_feaacc421ac2_5 i) = .yes ∧
    e.fact check_feaacc421ac2_5 i (words check_feaacc421ac2_5 i) = .yes :=
  positive_iff check_feaacc421ac2_5 e i
example : tests check_feaacc421ac2_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十九条（节选）　本条例中下列用语的含义：（一）燃气，是指燃气经营者向燃气用户供应的、作为燃料使用并符合国家规范要求的天然气（含煤层气）、液化石油气和人工煤气等气体燃料。（二）燃气设施，是指燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。
按引导语核对前两项的归属
-/
def check_35cd305b4b5f_59 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "燃气，是指燃气经营者向燃气用户供应的、作为燃料使用并符合国家规范要求的天然气（含煤层气）、液化石油气和人工煤气等气体燃料", "燃气设施，是指燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等"⟩
theorem rule_35cd305b4b5f_59 (e : Evidence) (i : Position) :
    review check_35cd305b4b5f_59 e i = .listed ↔
    e.applies check_35cd305b4b5f_59 i (words check_35cd305b4b5f_59 i) = .yes ∧
    e.fact check_35cd305b4b5f_59 i (words check_35cd305b4b5f_59 i) = .yes :=
  positive_iff check_35cd305b4b5f_59 e i
example : tests check_35cd305b4b5f_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第八条（节选）　流域水量分配的基本依据是：（一）流域规划和水中长期供求规划；（二）流域水资源现状和供需情况；
按引导语核对前两项的归属
-/
def check_ae6cbba6408a_8 : Rule :=
  ⟨"流域水量分配的基本依据是", .member, "流域规划和水中长期供求规划", "流域水资源现状和供需情况"⟩
theorem rule_ae6cbba6408a_8 (e : Evidence) (i : Position) :
    review check_ae6cbba6408a_8 e i = .listed ↔
    e.applies check_ae6cbba6408a_8 i (words check_ae6cbba6408a_8 i) = .yes ∧
    e.fact check_ae6cbba6408a_8 i (words check_ae6cbba6408a_8 i) = .yes :=
  positive_iff check_ae6cbba6408a_8 e i
example : tests check_ae6cbba6408a_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十六条（节选）　医疗救助采取下列方式：（一）对最低生活保障家庭成员、特困供养人员参加城镇居民基本医疗保险或者新型农村合作医疗的个人缴费部分，给予补贴。（二）医疗救助对象患病住院的，其医疗费用经基本医疗保险、大病保险和其他补充医疗保险支付后，个人及家庭难以承担的符合政策规定的医疗费用，给予补助；因特殊情况未能参加基本医疗保险、个人及其家庭难以承担的符合政策规定的医疗费用，也应当予以补助。
按引导语核对前两项的归属
-/
def check_341d47226214_26 : Rule :=
  ⟨"医疗救助采取下列方式", .member, "对最低生活保障家庭成员、特困供养人员参加城镇居民基本医疗保险或者新型农村合作医疗的个人缴费部分，给予补贴", "医疗救助对象患病住院的，其医疗费用经基本医疗保险、大病保险和其他补充医疗保险支付后，个人及家庭难以承担的符合政策规定的医疗费用，给予补助；因特殊情况未能参加基本医疗保险、个人及其家庭难以承担的符合政策规定的医疗费用，也应当予以补助"⟩
theorem rule_341d47226214_26 (e : Evidence) (i : Position) :
    review check_341d47226214_26 e i = .listed ↔
    e.applies check_341d47226214_26 i (words check_341d47226214_26 i) = .yes ∧
    e.fact check_341d47226214_26 i (words check_341d47226214_26 i) = .yes :=
  positive_iff check_341d47226214_26 e i
example : tests check_341d47226214_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十八条（节选）　有下列情形之一的，可以申请临时救助：（一）因火灾、交通事故等意外事件，导致基本生活暂时出现严重困难的家庭。（二）因家庭成员遭受意外伤害、突发重大疾病等原因，导致基本生活暂时出现严重困难的家庭。
按引导语核对前两项的归属
-/
def check_341d47226214_48 : Rule :=
  ⟨"有下列情形之一的，可以申请临时救助", .member, "因火灾、交通事故等意外事件，导致基本生活暂时出现严重困难的家庭", "因家庭成员遭受意外伤害、突发重大疾病等原因，导致基本生活暂时出现严重困难的家庭"⟩
theorem rule_341d47226214_48 (e : Evidence) (i : Position) :
    review check_341d47226214_48 e i = .listed ↔
    e.applies check_341d47226214_48 i (words check_341d47226214_48 i) = .yes ∧
    e.fact check_341d47226214_48 i (words check_341d47226214_48 i) = .yes :=
  positive_iff check_341d47226214_48 e i
example : tests check_341d47226214_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十八条（节选）　科协的经费来源：（一）各级人民政府核发的行政、事业、基本建设经费和学术交流、科普等专项经费；（二）科协依法兴办的科技企业、事业所得收入；
按引导语核对前两项的归属
-/
def check_084502eb7457_18 : Rule :=
  ⟨"科协的经费来源", .member, "各级人民政府核发的行政、事业、基本建设经费和学术交流、科普等专项经费", "科协依法兴办的科技企业、事业所得收入"⟩
theorem rule_084502eb7457_18 (e : Evidence) (i : Position) :
    review check_084502eb7457_18 e i = .listed ↔
    e.applies check_084502eb7457_18 i (words check_084502eb7457_18 i) = .yes ∧
    e.fact check_084502eb7457_18 i (words check_084502eb7457_18 i) = .yes :=
  positive_iff check_084502eb7457_18 e i
example : tests check_084502eb7457_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第七条（节选）　精神卫生服务内容包括：(一)精神障碍的预防；(二)心理咨询；
按引导语核对前两项的归属
-/
def check_306315bf40c7_7 : Rule :=
  ⟨"精神卫生服务内容包括", .member, "精神障碍的预防", "心理咨询"⟩
theorem rule_306315bf40c7_7 (e : Evidence) (i : Position) :
    review check_306315bf40c7_7 e i = .listed ↔
    e.applies check_306315bf40c7_7 i (words check_306315bf40c7_7 i) = .yes ∧
    e.fact check_306315bf40c7_7 i (words check_306315bf40c7_7 i) = .yes :=
  positive_iff check_306315bf40c7_7 e i
example : tests check_306315bf40c7_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第三十二条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_1fd4b000f950_32 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_1fd4b000f950_32 (e : Evidence) (i : Position) :
    review check_1fd4b000f950_32 e i = .listed ↔
    e.applies check_1fd4b000f950_32 i (words check_1fd4b000f950_32 i) = .yes ∧
    e.fact check_1fd4b000f950_32 i (words check_1fd4b000f950_32 i) = .yes :=
  positive_iff check_1fd4b000f950_32 e i
example : tests check_1fd4b000f950_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十七条（节选）　县级以上人民政府统计机构有权就下列情形依法实施监督检查：（一）贯彻实施统计法律、法规的情况；（二）执行统计调查制度的情况；
按引导语核对前两项的归属
-/
def check_2072d20e77dd_27 : Rule :=
  ⟨"县级以上人民政府统计机构有权就下列情形依法实施监督检查", .member, "贯彻实施统计法律、法规的情况", "执行统计调查制度的情况"⟩
theorem rule_2072d20e77dd_27 (e : Evidence) (i : Position) :
    review check_2072d20e77dd_27 e i = .listed ↔
    e.applies check_2072d20e77dd_27 i (words check_2072d20e77dd_27 i) = .yes ∧
    e.fact check_2072d20e77dd_27 i (words check_2072d20e77dd_27 i) = .yes :=
  positive_iff check_2072d20e77dd_27 e i
example : tests check_2072d20e77dd_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三十三条（节选）　县级以上人民政府统计机构或者有关部门、乡镇人民政府在组织实施统计调查活动中有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分：（一）未经批准擅自组织实施统计调查的；（二）未经批准擅自变更统计调查制度内容的；
按引导语核对前两项的归属
-/
def check_2072d20e77dd_33 : Rule :=
  ⟨"县级以上人民政府统计机构或者有关部门、乡镇人民政府在组织实施统计调查活动中有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分", .member, "未经批准擅自组织实施统计调查的", "未经批准擅自变更统计调查制度内容的"⟩
theorem rule_2072d20e77dd_33 (e : Evidence) (i : Position) :
    review check_2072d20e77dd_33 e i = .listed ↔
    e.applies check_2072d20e77dd_33 i (words check_2072d20e77dd_33 i) = .yes ∧
    e.fact check_2072d20e77dd_33 i (words check_2072d20e77dd_33 i) = .yes :=
  positive_iff check_2072d20e77dd_33 e i
example : tests check_2072d20e77dd_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第三十三条（节选）　国家机关工作人员在节能监督管理工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：(一)对未按规定使用节约能源专项资金不予纠正的；（二）对不符合条件的节能评估报告予以审查通过的；
按引导语核对前两项的归属
-/
def check_458f84237c09_33 : Rule :=
  ⟨"国家机关工作人员在节能监督管理工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "对未按规定使用节约能源专项资金不予纠正的", "对不符合条件的节能评估报告予以审查通过的"⟩
theorem rule_458f84237c09_33 (e : Evidence) (i : Position) :
    review check_458f84237c09_33 e i = .listed ↔
    e.applies check_458f84237c09_33 i (words check_458f84237c09_33 i) = .yes ∧
    e.fact check_458f84237c09_33 i (words check_458f84237c09_33 i) = .yes :=
  positive_iff check_458f84237c09_33 e i
example : tests check_458f84237c09_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十八条（节选）　辐射污染防治监督管理部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位核发辐射安全许可证或者办理有关手续的；（二）发现违法行为不予查处的；
按引导语核对前两项的归属
-/
def check_45366ff3a45e_28 : Rule :=
  ⟨"辐射污染防治监督管理部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对不符合法定条件的单位核发辐射安全许可证或者办理有关手续的", "发现违法行为不予查处的"⟩
theorem rule_45366ff3a45e_28 (e : Evidence) (i : Position) :
    review check_45366ff3a45e_28 e i = .listed ↔
    e.applies check_45366ff3a45e_28 i (words check_45366ff3a45e_28 i) = .yes ∧
    e.fact check_45366ff3a45e_28 i (words check_45366ff3a45e_28 i) = .yes :=
  positive_iff check_45366ff3a45e_28 e i
example : tests check_45366ff3a45e_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零九条（节选）　有下列行为之一的，处二百元罚款：（一）违反分道行驶规定或者逆向行驶的；（二）不按规定倒车、会车、超车、掉头、让行的；
按引导语核对前两项的归属
-/
def check_00d78b626194_109 : Rule :=
  ⟨"有下列行为之一的，处二百元罚款", .member, "违反分道行驶规定或者逆向行驶的", "不按规定倒车、会车、超车、掉头、让行的"⟩
theorem rule_00d78b626194_109 (e : Evidence) (i : Position) :
    review check_00d78b626194_109 e i = .listed ↔
    e.applies check_00d78b626194_109 i (words check_00d78b626194_109 i) = .yes ∧
    e.fact check_00d78b626194_109 i (words check_00d78b626194_109 i) = .yes :=
  positive_iff check_00d78b626194_109 e i
example : tests check_00d78b626194_109 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百一十九条（节选）　货运机动车超过核定载质量或者违反规定载客的，对机动车驾驶人按下列规定处罚：（一）超过核定载质量不足百分之三十的，处二百元罚款；（二）超过核定载质量百分之三十不足百分之五十的，处五百元罚款；
按引导语核对前两项的归属
-/
def check_00d78b626194_119 : Rule :=
  ⟨"货运机动车超过核定载质量或者违反规定载客的，对机动车驾驶人按下列规定处罚", .member, "超过核定载质量不足百分之三十的，处二百元罚款", "超过核定载质量百分之三十不足百分之五十的，处五百元罚款"⟩
theorem rule_00d78b626194_119 (e : Evidence) (i : Position) :
    review check_00d78b626194_119 e i = .listed ↔
    e.applies check_00d78b626194_119 i (words check_00d78b626194_119 i) = .yes ∧
    e.fact check_00d78b626194_119 i (words check_00d78b626194_119 i) = .yes :=
  positive_iff check_00d78b626194_119 e i
example : tests check_00d78b626194_119 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百二十条（节选）　驾驶机动车违反限速规定的，对驾驶人按下列规定处罚：（一）超过规定时速百分之二十不足百分之五十的，处二百元罚款；（二）超过规定时速百分之五十不足百分之七十的，处五百元罚款；
按引导语核对前两项的归属
-/
def check_00d78b626194_120 : Rule :=
  ⟨"驾驶机动车违反限速规定的，对驾驶人按下列规定处罚", .member, "超过规定时速百分之二十不足百分之五十的，处二百元罚款", "超过规定时速百分之五十不足百分之七十的，处五百元罚款"⟩
theorem rule_00d78b626194_120 (e : Evidence) (i : Position) :
    review check_00d78b626194_120 e i = .listed ↔
    e.applies check_00d78b626194_120 i (words check_00d78b626194_120 i) = .yes ∧
    e.fact check_00d78b626194_120 i (words check_00d78b626194_120 i) = .yes :=
  positive_iff check_00d78b626194_120 e i
example : tests check_00d78b626194_120 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五十八条（节选）　县级以上人民政府及其应急、地震、发展改革、财政、住建、自然资源、公安、交通运输、铁路、水利、电力、通信、审计等有关部门应当按照职责分工对下列防震减灾工作进行专项监督检查：（一）防震减灾规划的编制与实施；（二）地震监测设施与地震观测环境保护；
按引导语核对前两项的归属
-/
def check_6f8d478bc6cb_58 : Rule :=
  ⟨"县级以上人民政府及其应急、地震、发展改革、财政、住建、自然资源、公安、交通运输、铁路、水利、电力、通信、审计等有关部门应当按照职责分工对下列防震减灾工作进行专项监督检查", .member, "防震减灾规划的编制与实施", "地震监测设施与地震观测环境保护"⟩
theorem rule_6f8d478bc6cb_58 (e : Evidence) (i : Position) :
    review check_6f8d478bc6cb_58 e i = .listed ↔
    e.applies check_6f8d478bc6cb_58 i (words check_6f8d478bc6cb_58 i) = .yes ∧
    e.fact check_6f8d478bc6cb_58 i (words check_6f8d478bc6cb_58 i) = .yes :=
  positive_iff check_6f8d478bc6cb_58 e i
example : tests check_6f8d478bc6cb_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第五十条（节选）　用人单位违反本条例规定，有下列行为之一的，由县级以上人民政府人力资源和社会保障行政主管部门责令限期改正；逾期不改的，由人力资源和社会保障行政主管部门给予警告，记入用人单位劳动保障守法诚信档案，并定期向社会公布：(一)拒绝或者拖延答复职工一方集体协商要求的；(二)不予提供或者不如实提供有关集体协商、订立集体合同所需情况和资料的；
按引导语核对前两项的归属
-/
def check_b260650b176f_50 : Rule :=
  ⟨"用人单位违反本条例规定，有下列行为之一的，由县级以上人民政府人力资源和社会保障行政主管部门责令限期改正；逾期不改的，由人力资源和社会保障行政主管部门给予警告，记入用人单位劳动保障守法诚信档案，并定期向社会公布", .member, "拒绝或者拖延答复职工一方集体协商要求的", "不予提供或者不如实提供有关集体协商、订立集体合同所需情况和资料的"⟩
theorem rule_b260650b176f_50 (e : Evidence) (i : Position) :
    review check_b260650b176f_50 e i = .listed ↔
    e.applies check_b260650b176f_50 i (words check_b260650b176f_50 i) = .yes ∧
    e.fact check_b260650b176f_50 i (words check_b260650b176f_50 i) = .yes :=
  positive_iff check_b260650b176f_50 e i
example : tests check_b260650b176f_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
