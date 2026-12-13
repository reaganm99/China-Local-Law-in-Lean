import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第五十八条（节选）　依法开展下列评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定专家组，或者有中医药专家参加：（一）中医药科研课题的立项和奖励；（二）中医药专业职称的评审；
按引导语核对前两项的归属
-/
def check_43f39eac41b4_58 : Rule :=
  ⟨"依法开展下列评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定专家组，或者有中医药专家参加", .member, "中医药科研课题的立项和奖励", "中医药专业职称的评审"⟩
theorem rule_43f39eac41b4_58 (e : Evidence) (i : Position) :
    review check_43f39eac41b4_58 e i = .listed ↔
    e.applies check_43f39eac41b4_58 i (words check_43f39eac41b4_58 i) = .yes ∧
    e.fact check_43f39eac41b4_58 i (words check_43f39eac41b4_58 i) = .yes :=
  positive_iff check_43f39eac41b4_58 e i
example : tests check_43f39eac41b4_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十条（节选）　违反政府定价、政府指导价的违法行为：（一）超越价格管理权限制定、调整政府定价、政府指导价的；（二）不按规定执行政府定价、政府指导价的；
按引导语核对前两项的归属
-/
def check_36cc2c82e290_20 : Rule :=
  ⟨"违反政府定价、政府指导价的违法行为", .member, "超越价格管理权限制定、调整政府定价、政府指导价的", "不按规定执行政府定价、政府指导价的"⟩
theorem rule_36cc2c82e290_20 (e : Evidence) (i : Position) :
    review check_36cc2c82e290_20 e i = .listed ↔
    e.applies check_36cc2c82e290_20 i (words check_36cc2c82e290_20 i) = .yes ∧
    e.fact check_36cc2c82e290_20 i (words check_36cc2c82e290_20 i) = .yes :=
  positive_iff check_36cc2c82e290_20 e i
example : tests check_36cc2c82e290_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十一条（节选）　违反行政事业性收费、经营性服务收费规定的违法行为：（一）越权审批、制定、调整收费项目或标准的；（二）超过规定的范围、标准或无收费许可证收费的；
按引导语核对前两项的归属
-/
def check_36cc2c82e290_21 : Rule :=
  ⟨"违反行政事业性收费、经营性服务收费规定的违法行为", .member, "越权审批、制定、调整收费项目或标准的", "超过规定的范围、标准或无收费许可证收费的"⟩
theorem rule_36cc2c82e290_21 (e : Evidence) (i : Position) :
    review check_36cc2c82e290_21 e i = .listed ↔
    e.applies check_36cc2c82e290_21 i (words check_36cc2c82e290_21 i) = .yes ∧
    e.fact check_36cc2c82e290_21 i (words check_36cc2c82e290_21 i) = .yes :=
  positive_iff check_36cc2c82e290_21 e i
example : tests check_36cc2c82e290_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十一条（节选）　职工董事、职工监事的义务：（一）遵守法律、法规，遵守公司章程及各项规章制度，保守公司秘密，认真履行职责；（二）听取职工的意见和建议，在董事会、监事会上如实反映职工、职工（代表）大会及其联席会议的意见；
按引导语核对前两项的归属
-/
def check_f0fc8ef0cdff_31 : Rule :=
  ⟨"职工董事、职工监事的义务", .member, "遵守法律、法规，遵守公司章程及各项规章制度，保守公司秘密，认真履行职责", "听取职工的意见和建议，在董事会、监事会上如实反映职工、职工（代表）大会及其联席会议的意见"⟩
theorem rule_f0fc8ef0cdff_31 (e : Evidence) (i : Position) :
    review check_f0fc8ef0cdff_31 e i = .listed ↔
    e.applies check_f0fc8ef0cdff_31 i (words check_f0fc8ef0cdff_31 i) = .yes ∧
    e.fact check_f0fc8ef0cdff_31 i (words check_f0fc8ef0cdff_31 i) = .yes :=
  positive_iff check_f0fc8ef0cdff_31 e i
example : tests check_f0fc8ef0cdff_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第九十三条（节选）　各级国家机关及其工作人员结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施；对探索中出现失误或者偏差，但是符合下列条件，应当予以免责或者减轻责任：（一）符合国家和本省确定的改革方向的；（二）未违反法律、法规禁止性规定的；
按引导语核对前两项的归属
-/
def check_691b26ad3739_93 : Rule :=
  ⟨"各级国家机关及其工作人员结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施；对探索中出现失误或者偏差，但是符合下列条件，应当予以免责或者减轻责任", .member, "符合国家和本省确定的改革方向的", "未违反法律、法规禁止性规定的"⟩
theorem rule_691b26ad3739_93 (e : Evidence) (i : Position) :
    review check_691b26ad3739_93 e i = .listed ↔
    e.applies check_691b26ad3739_93 i (words check_691b26ad3739_93 i) = .yes ∧
    e.fact check_691b26ad3739_93 i (words check_691b26ad3739_93 i) = .yes :=
  positive_iff check_691b26ad3739_93 e i
example : tests check_691b26ad3739_93 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第九十五条（节选）　违反本条例规定，各级人民政府以及有关部门及其工作人员有下列情形之一，依法依规追究责任：（一）在国家市场准入负面清单之外另行制定市场准入性质负面清单的；（二）在外商投资准入负面清单以外领域，未按照内外资一致原则实施管理的；
按引导语核对前两项的归属
-/
def check_691b26ad3739_95 : Rule :=
  ⟨"违反本条例规定，各级人民政府以及有关部门及其工作人员有下列情形之一，依法依规追究责任", .member, "在国家市场准入负面清单之外另行制定市场准入性质负面清单的", "在外商投资准入负面清单以外领域，未按照内外资一致原则实施管理的"⟩
theorem rule_691b26ad3739_95 (e : Evidence) (i : Position) :
    review check_691b26ad3739_95 e i = .listed ↔
    e.applies check_691b26ad3739_95 i (words check_691b26ad3739_95 i) = .yes ∧
    e.fact check_691b26ad3739_95 i (words check_691b26ad3739_95 i) = .yes :=
  positive_iff check_691b26ad3739_95 e i
example : tests check_691b26ad3739_95 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第九十六条（节选）　各级监察委员会、人民法院、人民检察院、公安机关有下列情形之一，责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法干预经营主体正常经营活动的；（二）违法对经营主体法定代表人、主要管理人员以及实际控制人采取限制人身自由强制措施的；
按引导语核对前两项的归属
-/
def check_691b26ad3739_96 : Rule :=
  ⟨"各级监察委员会、人民法院、人民检察院、公安机关有下列情形之一，责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违法干预经营主体正常经营活动的", "违法对经营主体法定代表人、主要管理人员以及实际控制人采取限制人身自由强制措施的"⟩
theorem rule_691b26ad3739_96 (e : Evidence) (i : Position) :
    review check_691b26ad3739_96 e i = .listed ↔
    e.applies check_691b26ad3739_96 i (words check_691b26ad3739_96 i) = .yes ∧
    e.fact check_691b26ad3739_96 i (words check_691b26ad3739_96 i) = .yes :=
  positive_iff check_691b26ad3739_96 e i
example : tests check_691b26ad3739_96 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第八十一条（节选）　本条例下列用语的含义：（一）与航道有关的工程，是指新建、改建、扩建跨越、穿越航道的桥梁、隧道、管道、缆线等建筑物或者构筑物；在通航河流上建设的永久性拦河闸坝；在航道保护范围内建设的临河、临湖建筑物或者构筑物。（二）通航建筑物，是指用于克服集中水位落差供船舶通行的航道设施，主要有船闸和升船机两种形式。引航道、口门区、连接段、待闸锚地、导航建筑物、靠船建筑物、相关附属设施等是通航建筑物的重要组成部分。
按引导语核对前两项的归属
-/
def check_35f68b6191dd_81 : Rule :=
  ⟨"本条例下列用语的含义", .member, "与航道有关的工程，是指新建、改建、扩建跨越、穿越航道的桥梁、隧道、管道、缆线等建筑物或者构筑物；在通航河流上建设的永久性拦河闸坝；在航道保护范围内建设的临河、临湖建筑物或者构筑物", "通航建筑物，是指用于克服集中水位落差供船舶通行的航道设施，主要有船闸和升船机两种形式。引航道、口门区、连接段、待闸锚地、导航建筑物、靠船建筑物、相关附属设施等是通航建筑物的重要组成部分"⟩
theorem rule_35f68b6191dd_81 (e : Evidence) (i : Position) :
    review check_35f68b6191dd_81 e i = .listed ↔
    e.applies check_35f68b6191dd_81 i (words check_35f68b6191dd_81 i) = .yes ∧
    e.fact check_35f68b6191dd_81 i (words check_35f68b6191dd_81 i) = .yes :=
  positive_iff check_35f68b6191dd_81 e i
example : tests check_35f68b6191dd_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十条（节选）　农村公路建设、养护和管理资金主要来源：（一）国家补助的专项资金；（二）成品油价格及税费改革后中央财政转移支付资金；
按引导语核对前两项的归属
-/
def check_9104310cc12f_30 : Rule :=
  ⟨"农村公路建设、养护和管理资金主要来源", .member, "国家补助的专项资金", "成品油价格及税费改革后中央财政转移支付资金"⟩
theorem rule_9104310cc12f_30 (e : Evidence) (i : Position) :
    review check_9104310cc12f_30 e i = .listed ↔
    e.applies check_9104310cc12f_30 i (words check_9104310cc12f_30 i) = .yes ∧
    e.fact check_9104310cc12f_30 i (words check_9104310cc12f_30 i) = .yes :=
  positive_iff check_9104310cc12f_30 e i
example : tests check_9104310cc12f_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第十七条（节选）　在饮用水水源二级保护区内，除准保护区禁止的行为以外，还应当禁止下列行为：（一）设置排污口；（二）新建、改建、扩建排放污染物的建设项目；
按引导语核对前两项的归属
-/
def check_8c4887704ab6_17 : Rule :=
  ⟨"在饮用水水源二级保护区内，除准保护区禁止的行为以外，还应当禁止下列行为", .member, "设置排污口", "新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_8c4887704ab6_17 (e : Evidence) (i : Position) :
    review check_8c4887704ab6_17 e i = .listed ↔
    e.applies check_8c4887704ab6_17 i (words check_8c4887704ab6_17 i) = .yes ∧
    e.fact check_8c4887704ab6_17 i (words check_8c4887704ab6_17 i) = .yes :=
  positive_iff check_8c4887704ab6_17 e i
example : tests check_8c4887704ab6_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十四条（节选）　有下列联合行为之一的，不属于不正当竞争行为：（一）为降低成本、改进质量而统一商品规格或共同研究开发商品的；（二）为适应市场经营而优化组合，进行专业化发展的；
按引导语核对前两项的归属
-/
def check_3f887d66067d_24 : Rule :=
  ⟨"有下列联合行为之一的，不属于不正当竞争行为", .member, "为降低成本、改进质量而统一商品规格或共同研究开发商品的", "为适应市场经营而优化组合，进行专业化发展的"⟩
theorem rule_3f887d66067d_24 (e : Evidence) (i : Position) :
    review check_3f887d66067d_24 e i = .listed ↔
    e.applies check_3f887d66067d_24 i (words check_3f887d66067d_24 i) = .yes ∧
    e.fact check_3f887d66067d_24 i (words check_3f887d66067d_24 i) = .yes :=
  positive_iff check_3f887d66067d_24 e i
example : tests check_3f887d66067d_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二十一条（节选）　司法鉴定人执业履行以下义务：（一）遵守职业道德、执业纪律和行业技术规范；（二）按规定或约定时限作出鉴定结论或鉴定意见，出具鉴定文书；
按引导语核对前两项的归属
-/
def check_d3a4547c00b5_21 : Rule :=
  ⟨"司法鉴定人执业履行以下义务", .member, "遵守职业道德、执业纪律和行业技术规范", "按规定或约定时限作出鉴定结论或鉴定意见，出具鉴定文书"⟩
theorem rule_d3a4547c00b5_21 (e : Evidence) (i : Position) :
    review check_d3a4547c00b5_21 e i = .listed ↔
    e.applies check_d3a4547c00b5_21 i (words check_d3a4547c00b5_21 i) = .yes ∧
    e.fact check_d3a4547c00b5_21 i (words check_d3a4547c00b5_21 i) = .yes :=
  positive_iff check_d3a4547c00b5_21 e i
example : tests check_d3a4547c00b5_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二十四条（节选）　司法鉴定机构受理鉴定委托按以下程序办理：（一）接收司法鉴定委托书；（二）了解有关案情；
按引导语核对前两项的归属
-/
def check_d3a4547c00b5_24 : Rule :=
  ⟨"司法鉴定机构受理鉴定委托按以下程序办理", .member, "接收司法鉴定委托书", "了解有关案情"⟩
theorem rule_d3a4547c00b5_24 (e : Evidence) (i : Position) :
    review check_d3a4547c00b5_24 e i = .listed ↔
    e.applies check_d3a4547c00b5_24 i (words check_d3a4547c00b5_24 i) = .yes ∧
    e.fact check_d3a4547c00b5_24 i (words check_d3a4547c00b5_24 i) = .yes :=
  positive_iff check_d3a4547c00b5_24 e i
example : tests check_d3a4547c00b5_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第四十八条（节选）　各级人民政府应当加强固体废物污染防治，安排必要的资金用于下列事项：（一）固体废物污染防治的科学技术研究开发；（二）生活垃圾分类；
按引导语核对前两项的归属
-/
def check_044d9136fc0b_48 : Rule :=
  ⟨"各级人民政府应当加强固体废物污染防治，安排必要的资金用于下列事项", .member, "固体废物污染防治的科学技术研究开发", "生活垃圾分类"⟩
theorem rule_044d9136fc0b_48 (e : Evidence) (i : Position) :
    review check_044d9136fc0b_48 e i = .listed ↔
    e.applies check_044d9136fc0b_48 i (words check_044d9136fc0b_48 i) = .yes ∧
    e.fact check_044d9136fc0b_48 i (words check_044d9136fc0b_48 i) = .yes :=
  positive_iff check_044d9136fc0b_48 e i
example : tests check_044d9136fc0b_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十条（节选）　地方性法规、地方政府规章有《中华人民共和国立法法》第一百零七条所列情形之一的，下列机关有权予以改变或者撤销：（一）省人民代表大会有权改变或者撤销其常务委员会制定和批准的不适当的地方性法规；（二）省、设区的市人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章；
按引导语核对前两项的归属
-/
def check_8f72b9c1c125_90 : Rule :=
  ⟨"地方性法规、地方政府规章有《中华人民共和国立法法》第一百零七条所列情形之一的，下列机关有权予以改变或者撤销", .member, "省人民代表大会有权改变或者撤销其常务委员会制定和批准的不适当的地方性法规", "省、设区的市人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章"⟩
theorem rule_8f72b9c1c125_90 (e : Evidence) (i : Position) :
    review check_8f72b9c1c125_90 e i = .listed ↔
    e.applies check_8f72b9c1c125_90 i (words check_8f72b9c1c125_90 i) = .yes ∧
    e.fact check_8f72b9c1c125_90 i (words check_8f72b9c1c125_90 i) = .yes :=
  positive_iff check_8f72b9c1c125_90 e i
example : tests check_8f72b9c1c125_90 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十七条（节选）　禁止下列扰乱地方铁路车站、列车秩序或侵害旅客合法权益的行为：（一）无车票或持无效车票乘车；（二）伪造、涂改车票和货运单据；
按引导语核对前两项禁止事项
-/
def check_0a94fb1f6351_27 : Rule :=
  ⟨"禁止下列扰乱地方铁路车站、列车秩序或侵害旅客合法权益的行为", .ban, "无车票或持无效车票乘车", "伪造、涂改车票和货运单据"⟩
theorem rule_0a94fb1f6351_27 (e : Evidence) (i : Position) :
    review check_0a94fb1f6351_27 e i = .prohibited ↔
    e.applies check_0a94fb1f6351_27 i (words check_0a94fb1f6351_27 i) = .yes ∧
    e.fact check_0a94fb1f6351_27 i (words check_0a94fb1f6351_27 i) = .yes :=
  positive_iff check_0a94fb1f6351_27 e i
example : tests check_0a94fb1f6351_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十条（节选）　拍卖出让土地使用权程序：（一）县级以上人民政府土地管理部门会同有关部门编制拍卖文书，由土地管理部门发布拍卖公告。（二）竞投者按拍卖文书规定交付拍卖保证金（不计利息），参加竞投。
按引导语核对前两项的归属
-/
def check_169e13b00238_20 : Rule :=
  ⟨"拍卖出让土地使用权程序", .member, "县级以上人民政府土地管理部门会同有关部门编制拍卖文书，由土地管理部门发布拍卖公告", "竞投者按拍卖文书规定交付拍卖保证金（不计利息），参加竞投"⟩
theorem rule_169e13b00238_20 (e : Evidence) (i : Position) :
    review check_169e13b00238_20 e i = .listed ↔
    e.applies check_169e13b00238_20 i (words check_169e13b00238_20 i) = .yes ∧
    e.fact check_169e13b00238_20 i (words check_169e13b00238_20 i) = .yes :=
  positive_iff check_169e13b00238_20 e i
example : tests check_169e13b00238_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十四条（节选）　禁止从事下列危及城镇排水与污水处理设施安全的活动：（一）损毁、盗窃、穿凿、堵塞城镇排水与污水处理设施；（二）擅自拆卸、移动和接入城镇排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_3cca5c803ff5_24 : Rule :=
  ⟨"禁止从事下列危及城镇排水与污水处理设施安全的活动", .ban, "损毁、盗窃、穿凿、堵塞城镇排水与污水处理设施", "擅自拆卸、移动和接入城镇排水与污水处理设施"⟩
theorem rule_3cca5c803ff5_24 (e : Evidence) (i : Position) :
    review check_3cca5c803ff5_24 e i = .prohibited ↔
    e.applies check_3cca5c803ff5_24 i (words check_3cca5c803ff5_24 i) = .yes ∧
    e.fact check_3cca5c803ff5_24 i (words check_3cca5c803ff5_24 i) = .yes :=
  positive_iff check_3cca5c803ff5_24 e i
example : tests check_3cca5c803ff5_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第七十九条（节选）　本条例中下列用语的含义：（一）高污染燃料，是指原（散）煤、煤矸石、粉煤、煤泥、污泥、燃料油（重油和渣油）、各种可燃废物、直接燃用的生物质燃料（树木、秸秆、锯末、稻壳、蔗渣等）以及污染物含量超过国家规定限值的固硫型煤、轻柴油、煤油和人工煤气。（二）非道路移动机械，是指装配有发动机的移动机械和可运输工业设备，包括工业钻探设备、工程机械、农业机械、林业机械、渔业机械、材料装卸机械、叉车、雪犁装备、机场地勤设备、空气压缩机、发电机组、水泵等。
按引导语核对前两项的归属
-/
def check_770015c23e98_79 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "高污染燃料，是指原（散）煤、煤矸石、粉煤、煤泥、污泥、燃料油（重油和渣油）、各种可燃废物、直接燃用的生物质燃料（树木、秸秆、锯末、稻壳、蔗渣等）以及污染物含量超过国家规定限值的固硫型煤、轻柴油、煤油和人工煤气", "非道路移动机械，是指装配有发动机的移动机械和可运输工业设备，包括工业钻探设备、工程机械、农业机械、林业机械、渔业机械、材料装卸机械、叉车、雪犁装备、机场地勤设备、空气压缩机、发电机组、水泵等"⟩
theorem rule_770015c23e98_79 (e : Evidence) (i : Position) :
    review check_770015c23e98_79 e i = .listed ↔
    e.applies check_770015c23e98_79 i (words check_770015c23e98_79 i) = .yes ∧
    e.fact check_770015c23e98_79 i (words check_770015c23e98_79 i) = .yes :=
  positive_iff check_770015c23e98_79 e i
example : tests check_770015c23e98_79 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二条（节选）　本省行政区域内的下列单位和人员应当参加失业保险：（一）企业、非参照公务员法管理的事业单位和社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织及其职工；（二）与劳动者建立劳动关系的机关、参照公务员法管理的事业单位和社会团体及与其建立劳动关系的劳动者；
按引导语核对前两项的归属
-/
def check_7cb307de9bd4_2 : Rule :=
  ⟨"本省行政区域内的下列单位和人员应当参加失业保险", .member, "企业、非参照公务员法管理的事业单位和社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织及其职工", "与劳动者建立劳动关系的机关、参照公务员法管理的事业单位和社会团体及与其建立劳动关系的劳动者"⟩
theorem rule_7cb307de9bd4_2 (e : Evidence) (i : Position) :
    review check_7cb307de9bd4_2 e i = .listed ↔
    e.applies check_7cb307de9bd4_2 i (words check_7cb307de9bd4_2 i) = .yes ∧
    e.fact check_7cb307de9bd4_2 i (words check_7cb307de9bd4_2 i) = .yes :=
  positive_iff check_7cb307de9bd4_2 e i
example : tests check_7cb307de9bd4_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二条（节选）　本办法所称乡镇企业是指农村集体经济组织或农民投资为主，在乡镇、村举办的承担支援农业义务的各类企业，其主要形式有：（一）乡镇集体经济组织举办的企业；（二）村集体经济组织（包括村民小组，下同）举办的企业；
按引导语核对前两项的归属
-/
def check_40d2b33f9872_2 : Rule :=
  ⟨"本办法所称乡镇企业是指农村集体经济组织或农民投资为主，在乡镇、村举办的承担支援农业义务的各类企业，其主要形式有", .member, "乡镇集体经济组织举办的企业", "村集体经济组织（包括村民小组，下同）举办的企业"⟩
theorem rule_40d2b33f9872_2 (e : Evidence) (i : Position) :
    review check_40d2b33f9872_2 e i = .listed ↔
    e.applies check_40d2b33f9872_2 i (words check_40d2b33f9872_2 i) = .yes ∧
    e.fact check_40d2b33f9872_2 i (words check_40d2b33f9872_2 i) = .yes :=
  positive_iff check_40d2b33f9872_2 e i
example : tests check_40d2b33f9872_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十五条（节选）　对符合下列规定条件之一并且符合贷款条件的乡镇企业，国家有关金融机构可以给予优先贷款和优惠贷款：（一）集体所有制乡镇企业开办初期经营确有困难的；（二）设立在少数民族地区、边远地区和贫困地区的；
按引导语核对前两项的归属
-/
def check_40d2b33f9872_15 : Rule :=
  ⟨"对符合下列规定条件之一并且符合贷款条件的乡镇企业，国家有关金融机构可以给予优先贷款和优惠贷款", .member, "集体所有制乡镇企业开办初期经营确有困难的", "设立在少数民族地区、边远地区和贫困地区的"⟩
theorem rule_40d2b33f9872_15 (e : Evidence) (i : Position) :
    review check_40d2b33f9872_15 e i = .listed ↔
    e.applies check_40d2b33f9872_15 i (words check_40d2b33f9872_15 i) = .yes ∧
    e.fact check_40d2b33f9872_15 i (words check_40d2b33f9872_15 i) = .yes :=
  positive_iff check_40d2b33f9872_15 e i
example : tests check_40d2b33f9872_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十五条（节选）　违反本办法规定，有下列行为之一的，由县级以上人民政府乡镇企业行政管理部门责令改正；拒不改正的，由县级以上乡镇企业行政管理部门提请有关机关依法给予处理或处罚：（一）非法改变乡镇企业所有权的；（二）非法占用或无偿使用乡镇企业财产的；
按引导语核对前两项的归属
-/
def check_40d2b33f9872_35 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由县级以上人民政府乡镇企业行政管理部门责令改正；拒不改正的，由县级以上乡镇企业行政管理部门提请有关机关依法给予处理或处罚", .member, "非法改变乡镇企业所有权的", "非法占用或无偿使用乡镇企业财产的"⟩
theorem rule_40d2b33f9872_35 (e : Evidence) (i : Position) :
    review check_40d2b33f9872_35 e i = .listed ↔
    e.applies check_40d2b33f9872_35 i (words check_40d2b33f9872_35 i) = .yes ∧
    e.fact check_40d2b33f9872_35 i (words check_40d2b33f9872_35 i) = .yes :=
  positive_iff check_40d2b33f9872_35 e i
example : tests check_40d2b33f9872_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十二条（节选）　具体规定如下：（一）选民一般在户籍所在地的选区登记；（二）户籍不在本地、现居住在本地的人员，原则上在户籍所在地参加选举，取得户籍所在地的选民资格证明后，也可以在现居住地进行登记，享有与现居住地选民同样的选举权和被选举权；
按引导语核对前两项的归属
-/
def check_e172c3ca7463_32 : Rule :=
  ⟨"具体规定如下", .member, "选民一般在户籍所在地的选区登记", "户籍不在本地、现居住在本地的人员，原则上在户籍所在地参加选举，取得户籍所在地的选民资格证明后，也可以在现居住地进行登记，享有与现居住地选民同样的选举权和被选举权"⟩
theorem rule_e172c3ca7463_32 (e : Evidence) (i : Position) :
    review check_e172c3ca7463_32 e i = .listed ↔
    e.applies check_e172c3ca7463_32 i (words check_e172c3ca7463_32 i) = .yes ∧
    e.fact check_e172c3ca7463_32 i (words check_e172c3ca7463_32 i) = .yes :=
  positive_iff check_e172c3ca7463_32 e i
example : tests check_e172c3ca7463_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十一条（节选）　本办法第八条、第九条、第十条规定范围内的各类工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，达到下列标准之一的，必须进行招标：（一）施工单项合同估算价在一百万元人民币以上的；（二）重要设备、材料等货物的采购，单项合同估算价在一百万元人民币以上的；
按引导语核对前两项的归属
-/
def check_25a91bd07b24_11 : Rule :=
  ⟨"本办法第八条、第九条、第十条规定范围内的各类工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，达到下列标准之一的，必须进行招标", .member, "施工单项合同估算价在一百万元人民币以上的", "重要设备、材料等货物的采购，单项合同估算价在一百万元人民币以上的"⟩
theorem rule_25a91bd07b24_11 (e : Evidence) (i : Position) :
    review check_25a91bd07b24_11 e i = .listed ↔
    e.applies check_25a91bd07b24_11 i (words check_25a91bd07b24_11 i) = .yes ∧
    e.fact check_25a91bd07b24_11 i (words check_25a91bd07b24_11 i) = .yes :=
  positive_iff check_25a91bd07b24_11 e i
example : tests check_25a91bd07b24_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十四条（节选）　有下列特殊情形之一的建设项目，可以不进行招标：（一）涉及国家安全或者有特殊保密要求的；（二）抢险救灾的；
按引导语核对前两项的归属
-/
def check_25a91bd07b24_14 : Rule :=
  ⟨"有下列特殊情形之一的建设项目，可以不进行招标", .member, "涉及国家安全或者有特殊保密要求的", "抢险救灾的"⟩
theorem rule_25a91bd07b24_14 (e : Evidence) (i : Position) :
    review check_25a91bd07b24_14 e i = .listed ↔
    e.applies check_25a91bd07b24_14 i (words check_25a91bd07b24_14 i) = .yes ∧
    e.fact check_25a91bd07b24_14 i (words check_25a91bd07b24_14 i) = .yes :=
  positive_iff check_25a91bd07b24_14 e i
example : tests check_25a91bd07b24_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十八条（节选）　行政监督部门在招标投标监督活动中有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）为招标人指定招标代理机构的；（二）强制招标人委托招标代理机构办理招标事宜的；
按引导语核对前两项的归属
-/
def check_25a91bd07b24_58 : Rule :=
  ⟨"行政监督部门在招标投标监督活动中有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任", .member, "为招标人指定招标代理机构的", "强制招标人委托招标代理机构办理招标事宜的"⟩
theorem rule_25a91bd07b24_58 (e : Evidence) (i : Position) :
    review check_25a91bd07b24_58 e i = .listed ↔
    e.applies check_25a91bd07b24_58 i (words check_25a91bd07b24_58 i) = .yes ∧
    e.fact check_25a91bd07b24_58 i (words check_25a91bd07b24_58 i) = .yes :=
  positive_iff check_25a91bd07b24_58 e i
example : tests check_25a91bd07b24_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十七条（节选）　在文物保护单位的保护范围内禁止下列行为:（一）刻划、涂污、损坏文物；（二）损毁或者擅自移动文物保护单位标志；
按引导语核对前两项禁止事项
-/
def check_25ba3f7da0ea_17 : Rule :=
  ⟨"在文物保护单位的保护范围内禁止下列行为", .ban, "刻划、涂污、损坏文物", "损毁或者擅自移动文物保护单位标志"⟩
theorem rule_25ba3f7da0ea_17 (e : Evidence) (i : Position) :
    review check_25ba3f7da0ea_17 e i = .prohibited ↔
    e.applies check_25ba3f7da0ea_17 i (words check_25ba3f7da0ea_17 i) = .yes ∧
    e.fact check_25ba3f7da0ea_17 i (words check_25ba3f7da0ea_17 i) = .yes :=
  positive_iff check_25ba3f7da0ea_17 e i
example : tests check_25ba3f7da0ea_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十一条（节选）　红十字会经费的主要来源：（一）红十字会会员缴纳的会费；（二）人民政府拨给的事业经费和专项经费；
按引导语核对前两项的归属
-/
def check_43d84fba478b_11 : Rule :=
  ⟨"红十字会经费的主要来源", .member, "红十字会会员缴纳的会费", "人民政府拨给的事业经费和专项经费"⟩
theorem rule_43d84fba478b_11 (e : Evidence) (i : Position) :
    review check_43d84fba478b_11 e i = .listed ↔
    e.applies check_43d84fba478b_11 i (words check_43d84fba478b_11 i) = .yes ∧
    e.fact check_43d84fba478b_11 i (words check_43d84fba478b_11 i) = .yes :=
  positive_iff check_43d84fba478b_11 e i
example : tests check_43d84fba478b_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十八条（节选）　企业、事业单位、社会组织违反劳动法律、法规，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与企业、事业单位、社会组织交涉，要求其采取措施予以改正；企业、事业单位、社会组织应当及时研究处理，并向工会作出答复；拒不改正的，工会可以提请当地人民政府依法处理：（一）不签订劳动合同或者解除劳动合同后未依法给予职工经济补偿的；（二）克扣、拖欠职工工资或者不支付加班工资的；
按引导语核对前两项的归属
-/
def check_7ed7c9915be5_28 : Rule :=
  ⟨"企业、事业单位、社会组织违反劳动法律、法规，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与企业、事业单位、社会组织交涉，要求其采取措施予以改正；企业、事业单位、社会组织应当及时研究处理，并向工会作出答复；拒不改正的，工会可以提请当地人民政府依法处理", .member, "不签订劳动合同或者解除劳动合同后未依法给予职工经济补偿的", "克扣、拖欠职工工资或者不支付加班工资的"⟩
theorem rule_7ed7c9915be5_28 (e : Evidence) (i : Position) :
    review check_7ed7c9915be5_28 e i = .listed ↔
    e.applies check_7ed7c9915be5_28 i (words check_7ed7c9915be5_28 i) = .yes ∧
    e.fact check_7ed7c9915be5_28 i (words check_7ed7c9915be5_28 i) = .yes :=
  positive_iff check_7ed7c9915be5_28 e i
example : tests check_7ed7c9915be5_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十九条（节选）　广播电视节目不得含有下列内容：（一）危害国家统一、主权和领土完整的；（二）危害国家的安全、荣誉和利益的；
按引导语核对前两项禁止事项
-/
def check_ea0cb3dc4372_29 : Rule :=
  ⟨"广播电视节目不得含有下列内容", .ban, "危害国家统一、主权和领土完整的", "危害国家的安全、荣誉和利益的"⟩
theorem rule_ea0cb3dc4372_29 (e : Evidence) (i : Position) :
    review check_ea0cb3dc4372_29 e i = .prohibited ↔
    e.applies check_ea0cb3dc4372_29 i (words check_ea0cb3dc4372_29 i) = .yes ∧
    e.fact check_ea0cb3dc4372_29 i (words check_ea0cb3dc4372_29 i) = .yes :=
  positive_iff check_ea0cb3dc4372_29 e i
example : tests check_ea0cb3dc4372_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十九条（节选）　国家工作人员在征兵工作中，有下列行为之一，依法给予处分；构成犯罪的，依法追究刑事责任：（一）贪污贿赂的；（二）为应征公民逃避服兵役提供帮助或者故意把明显不合格人员征集入伍的；
按引导语核对前两项的归属
-/
def check_84b20201eed3_49 : Rule :=
  ⟨"国家工作人员在征兵工作中，有下列行为之一，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "贪污贿赂的", "为应征公民逃避服兵役提供帮助或者故意把明显不合格人员征集入伍的"⟩
theorem rule_84b20201eed3_49 (e : Evidence) (i : Position) :
    review check_84b20201eed3_49 e i = .listed ↔
    e.applies check_84b20201eed3_49 i (words check_84b20201eed3_49 i) = .yes ∧
    e.fact check_84b20201eed3_49 i (words check_84b20201eed3_49 i) = .yes :=
  positive_iff check_84b20201eed3_49 e i
example : tests check_84b20201eed3_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十六条（节选）　在技术贸易活动中，违反本条例规定的，按下列规定处理：（一）伪造或骗取技术合同登记证明的，由技术市场管理部门收回登记证明，处以二百元以上二千元以下罚款。有关部门追回其非法获得的优惠待遇；（二）侵犯他人技术权益的，由技术市场管理部门责令停止侵害，赔偿损失；
按引导语核对前两项的归属
-/
def check_d08c58887238_26 : Rule :=
  ⟨"在技术贸易活动中，违反本条例规定的，按下列规定处理", .member, "伪造或骗取技术合同登记证明的，由技术市场管理部门收回登记证明，处以二百元以上二千元以下罚款。有关部门追回其非法获得的优惠待遇", "侵犯他人技术权益的，由技术市场管理部门责令停止侵害，赔偿损失"⟩
theorem rule_d08c58887238_26 (e : Evidence) (i : Position) :
    review check_d08c58887238_26 e i = .listed ↔
    e.applies check_d08c58887238_26 i (words check_d08c58887238_26 i) = .yes ∧
    e.fact check_d08c58887238_26 i (words check_d08c58887238_26 i) = .yes :=
  positive_iff check_d08c58887238_26 e i
example : tests check_d08c58887238_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二十六条（节选）　建设单位以及与政府投资建设项目直接有关的勘察、设计、施工、监理、采购、供货、咨询、代理等单位应当按照审计机关的要求提供下列资料，不得拒绝、拖延、谎报，并对所提供资料的真实性、完整性负责：（一）预算编制资料以及有关部门的批准文件；（二）合同文本和招标、投标有关资料；
按引导语核对前两项的归属
-/
def check_53c7c4463d2e_26 : Rule :=
  ⟨"建设单位以及与政府投资建设项目直接有关的勘察、设计、施工、监理、采购、供货、咨询、代理等单位应当按照审计机关的要求提供下列资料，不得拒绝、拖延、谎报，并对所提供资料的真实性、完整性负责", .member, "预算编制资料以及有关部门的批准文件", "合同文本和招标、投标有关资料"⟩
theorem rule_53c7c4463d2e_26 (e : Evidence) (i : Position) :
    review check_53c7c4463d2e_26 e i = .listed ↔
    e.applies check_53c7c4463d2e_26 i (words check_53c7c4463d2e_26 i) = .yes ∧
    e.fact check_53c7c4463d2e_26 i (words check_53c7c4463d2e_26 i) = .yes :=
  positive_iff check_53c7c4463d2e_26 e i
example : tests check_53c7c4463d2e_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第四十三条（节选）　审计人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）泄露国家秘密或者被审计单位商业秘密的；（二）索贿、受贿或者接受不当利益的；
按引导语核对前两项的归属
-/
def check_53c7c4463d2e_43 : Rule :=
  ⟨"审计人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任", .member, "泄露国家秘密或者被审计单位商业秘密的", "索贿、受贿或者接受不当利益的"⟩
theorem rule_53c7c4463d2e_43 (e : Evidence) (i : Position) :
    review check_53c7c4463d2e_43 e i = .listed ↔
    e.applies check_53c7c4463d2e_43 i (words check_53c7c4463d2e_43 i) = .yes ∧
    e.fact check_53c7c4463d2e_43 i (words check_53c7c4463d2e_43 i) = .yes :=
  positive_iff check_53c7c4463d2e_43 e i
example : tests check_53c7c4463d2e_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十三条（节选）　公民应当文明出行，自觉遵守下列规定：（一）驾驶机动车辆应当安全、文明，礼让行人，禁止接打电话，主动避让执行紧急任务的消防车、救护车、工程救险车、警车等特种车辆，规范使用灯光喇叭，不占用应急出口、通道；（二）公交车、出租车、客运车辆驾驶员在上下客时有序停靠，不甩客、欺客、拒载；
按引导语核对前两项的归属
-/
def check_ac54bbdeaf28_13 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定", .member, "驾驶机动车辆应当安全、文明，礼让行人，禁止接打电话，主动避让执行紧急任务的消防车、救护车、工程救险车、警车等特种车辆，规范使用灯光喇叭，不占用应急出口、通道", "公交车、出租车、客运车辆驾驶员在上下客时有序停靠，不甩客、欺客、拒载"⟩
theorem rule_ac54bbdeaf28_13 (e : Evidence) (i : Position) :
    review check_ac54bbdeaf28_13 e i = .listed ↔
    e.applies check_ac54bbdeaf28_13 i (words check_ac54bbdeaf28_13 i) = .yes ∧
    e.fact check_ac54bbdeaf28_13 i (words check_ac54bbdeaf28_13 i) = .yes :=
  positive_iff check_ac54bbdeaf28_13 e i
example : tests check_ac54bbdeaf28_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十七条（节选）　有下列事迹之一的，新乡市人民政府及其文物行政管理部门应当给予表彰或者奖励：（一）在潞简王墓保护科学技术方面有重要发明创造或者其他重要贡献的；（二）在潞简王墓保护、管理、安全保卫等工作中取得突出成绩的；
按引导语核对前两项的归属
-/
def check_380f58847a3a_17 : Rule :=
  ⟨"有下列事迹之一的，新乡市人民政府及其文物行政管理部门应当给予表彰或者奖励", .member, "在潞简王墓保护科学技术方面有重要发明创造或者其他重要贡献的", "在潞简王墓保护、管理、安全保卫等工作中取得突出成绩的"⟩
theorem rule_380f58847a3a_17 (e : Evidence) (i : Position) :
    review check_380f58847a3a_17 e i = .listed ↔
    e.applies check_380f58847a3a_17 i (words check_380f58847a3a_17 i) = .yes ∧
    e.fact check_380f58847a3a_17 i (words check_380f58847a3a_17 i) = .yes :=
  positive_iff check_380f58847a3a_17 e i
example : tests check_380f58847a3a_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十九条（节选）　房屋出租人向暂住人口出租房屋，应履行下列责任：（一）不得将房屋出租给无合法证件人员；（二）房屋出租后，租住人员租用房屋用途变更的，必须向所在地公安派出所申报备案；
按引导语核对前两项的归属
-/
def check_97a24fc89460_19 : Rule :=
  ⟨"房屋出租人向暂住人口出租房屋，应履行下列责任", .member, "不得将房屋出租给无合法证件人员", "房屋出租后，租住人员租用房屋用途变更的，必须向所在地公安派出所申报备案"⟩
theorem rule_97a24fc89460_19 (e : Evidence) (i : Position) :
    review check_97a24fc89460_19 e i = .listed ↔
    e.applies check_97a24fc89460_19 i (words check_97a24fc89460_19 i) = .yes ∧
    e.fact check_97a24fc89460_19 i (words check_97a24fc89460_19 i) = .yes :=
  positive_iff check_97a24fc89460_19 e i
example : tests check_97a24fc89460_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十三条（节选）　发生下列森林火灾，省辖市人民政府森林防灭火指挥机构应当立即报告省人民政府森林防灭火指挥机构，由省人民政府森林防灭火指挥机构按照规定报告省人民政府，并及时通报有关部门：（一）省、省辖市边界附近的森林火灾；（二）造成一人以上死亡或者三人以上重伤的森林火灾；
按引导语核对前两项的归属
-/
def check_af5eaa2da33e_33 : Rule :=
  ⟨"发生下列森林火灾，省辖市人民政府森林防灭火指挥机构应当立即报告省人民政府森林防灭火指挥机构，由省人民政府森林防灭火指挥机构按照规定报告省人民政府，并及时通报有关部门", .member, "省、省辖市边界附近的森林火灾", "造成一人以上死亡或者三人以上重伤的森林火灾"⟩
theorem rule_af5eaa2da33e_33 (e : Evidence) (i : Position) :
    review check_af5eaa2da33e_33 e i = .listed ↔
    e.applies check_af5eaa2da33e_33 i (words check_af5eaa2da33e_33 i) = .yes ∧
    e.fact check_af5eaa2da33e_33 i (words check_af5eaa2da33e_33 i) = .yes :=
  positive_iff check_af5eaa2da33e_33 e i
example : tests check_af5eaa2da33e_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第四十三条（节选）　违反本条例规定，各级人民政府、森林防灭火指挥机构、林业主管部门或者其他有关部门及其工作人员有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制森林火灾应急预案的；（二）未按照森林防火规划落实森林防灭火设施建设的；
按引导语核对前两项的归属
-/
def check_af5eaa2da33e_43 : Rule :=
  ⟨"违反本条例规定，各级人民政府、森林防灭火指挥机构、林业主管部门或者其他有关部门及其工作人员有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制森林火灾应急预案的", "未按照森林防火规划落实森林防灭火设施建设的"⟩
theorem rule_af5eaa2da33e_43 (e : Evidence) (i : Position) :
    review check_af5eaa2da33e_43 e i = .listed ↔
    e.applies check_af5eaa2da33e_43 i (words check_af5eaa2da33e_43 i) = .yes ∧
    e.fact check_af5eaa2da33e_43 i (words check_af5eaa2da33e_43 i) = .yes :=
  positive_iff check_af5eaa2da33e_43 e i
example : tests check_af5eaa2da33e_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第二十条（节选）　禁止任何单位和个人从事以下可能对水体产生污染的活动：（一）新建不符合国家产业政策和其他严重污染水环境的生产项目；（二）使用国家和省明令淘汰的污染水环境的工艺和设备；
按引导语核对前两项禁止事项
-/
def check_59572cad7cb7_20 : Rule :=
  ⟨"禁止任何单位和个人从事以下可能对水体产生污染的活动", .ban, "新建不符合国家产业政策和其他严重污染水环境的生产项目", "使用国家和省明令淘汰的污染水环境的工艺和设备"⟩
theorem rule_59572cad7cb7_20 (e : Evidence) (i : Position) :
    review check_59572cad7cb7_20 e i = .prohibited ↔
    e.applies check_59572cad7cb7_20 i (words check_59572cad7cb7_20 i) = .yes ∧
    e.fact check_59572cad7cb7_20 i (words check_59572cad7cb7_20 i) = .yes :=
  positive_iff check_59572cad7cb7_20 e i
example : tests check_59572cad7cb7_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第二十三条（节选）　申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_72ee10df47e5_23 : Rule :=
  ⟨"申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_72ee10df47e5_23 (e : Evidence) (i : Position) :
    review check_72ee10df47e5_23 e i = .listed ↔
    e.applies check_72ee10df47e5_23 i (words check_72ee10df47e5_23 i) = .yes ∧
    e.fact check_72ee10df47e5_23 i (words check_72ee10df47e5_23 i) = .yes :=
  positive_iff check_72ee10df47e5_23 e i
example : tests check_72ee10df47e5_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十条（节选）　经营者应当履行以下义务：（一）不得生产、销售不符合保障人体健康和人身、财产安全的商品或者腐败变质、受污染不能使（食）用以及其他可能危害人身和财产安全的商品，不得以次充好、以假充真、掺杂使假，不得以不合格商品冒充合格商品；有瑕疵的商品，应当在商品或者商品的包装上做出明显标记，方可销售；提供服务达不到规定或约定标准的，应当重做或者减免收费；（二）生产、销售的商品，应当按照国家规定附有检验合格证、中文使用说明书、生产者名称、地址；限期使用的商品应当标明生产日期、安全使用期或者失效日期以及法律、法规规定需要标注的其他内容；
按引导语核对前两项的归属
-/
def check_c45a9b0f604d_10 : Rule :=
  ⟨"经营者应当履行以下义务", .member, "不得生产、销售不符合保障人体健康和人身、财产安全的商品或者腐败变质、受污染不能使（食）用以及其他可能危害人身和财产安全的商品，不得以次充好、以假充真、掺杂使假，不得以不合格商品冒充合格商品；有瑕疵的商品，应当在商品或者商品的包装上做出明显标记，方可销售；提供服务达不到规定或约定标准的，应当重做或者减免收费", "生产、销售的商品，应当按照国家规定附有检验合格证、中文使用说明书、生产者名称、地址；限期使用的商品应当标明生产日期、安全使用期或者失效日期以及法律、法规规定需要标注的其他内容"⟩
theorem rule_c45a9b0f604d_10 (e : Evidence) (i : Position) :
    review check_c45a9b0f604d_10 e i = .listed ↔
    e.applies check_c45a9b0f604d_10 i (words check_c45a9b0f604d_10 i) = .yes ∧
    e.fact check_c45a9b0f604d_10 i (words check_c45a9b0f604d_10 i) = .yes :=
  positive_iff check_c45a9b0f604d_10 e i
example : tests check_c45a9b0f604d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第九条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）建立消防安全委员会或者消防工作联席会议制度，研究并协调解决重大消防安全问题；（二）将消防规划纳入城乡规划，并负责组织实施；
按引导语核对前两项义务
-/
def check_c61207ddad50_9 : Rule :=
  ⟨"县级以上人民政府应当履行下列消防工作职责", .must, "建立消防安全委员会或者消防工作联席会议制度，研究并协调解决重大消防安全问题", "将消防规划纳入城乡规划，并负责组织实施"⟩
theorem rule_c61207ddad50_9 (e : Evidence) (i : Position) :
    review check_c61207ddad50_9 e i = .fulfilled ↔
    e.applies check_c61207ddad50_9 i (words check_c61207ddad50_9 i) = .yes ∧
    e.fact check_c61207ddad50_9 i (words check_c61207ddad50_9 i) = .yes :=
  positive_iff check_c61207ddad50_9 e i
example : tests check_c61207ddad50_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十条（节选）　公安机关及其消防机构应当履行下列消防工作职责：（一）依法开展消防监督检查；（二）依照规定公开执法依据、权限、程序、期限，公开消防技术标准；
按引导语核对前两项义务
-/
def check_c61207ddad50_10 : Rule :=
  ⟨"公安机关及其消防机构应当履行下列消防工作职责", .must, "依法开展消防监督检查", "依照规定公开执法依据、权限、程序、期限，公开消防技术标准"⟩
theorem rule_c61207ddad50_10 (e : Evidence) (i : Position) :
    review check_c61207ddad50_10 e i = .fulfilled ↔
    e.applies check_c61207ddad50_10 i (words check_c61207ddad50_10 i) = .yes ∧
    e.fact check_c61207ddad50_10 i (words check_c61207ddad50_10 i) = .yes :=
  positive_iff check_c61207ddad50_10 e i
example : tests check_c61207ddad50_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十一条（节选）　公安派出所应当履行下列消防工作职责：（一）开展消防安全宣传教育，督促和指导村（居）民委员会、物业服务企业等有关单位落实消防安全措施；（二）开展日常消防监督检查，按照国家和省有关规定处理消防安全违法行为；
按引导语核对前两项义务
-/
def check_c61207ddad50_11 : Rule :=
  ⟨"公安派出所应当履行下列消防工作职责", .must, "开展消防安全宣传教育，督促和指导村（居）民委员会、物业服务企业等有关单位落实消防安全措施", "开展日常消防监督检查，按照国家和省有关规定处理消防安全违法行为"⟩
theorem rule_c61207ddad50_11 (e : Evidence) (i : Position) :
    review check_c61207ddad50_11 e i = .fulfilled ↔
    e.applies check_c61207ddad50_11 i (words check_c61207ddad50_11 i) = .yes ∧
    e.fact check_c61207ddad50_11 i (words check_c61207ddad50_11 i) = .yes :=
  positive_iff check_c61207ddad50_11 e i
example : tests check_c61207ddad50_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十六条（节选）　应当上缴、封存或者销毁的涉案财物，由办案机关按照下列规定处置：（一）文物、珍稀动植物及其制品等限制流通的物品，上缴国家有关部门；（二）犯罪工具和留有犯罪痕迹的财物，需要作为证据保存的，应当拍照后存入案卷，原物随卷归档保管；
按引导语核对前两项的归属
-/
def check_7a7a9e3bc31f_36 : Rule :=
  ⟨"应当上缴、封存或者销毁的涉案财物，由办案机关按照下列规定处置", .member, "文物、珍稀动植物及其制品等限制流通的物品，上缴国家有关部门", "犯罪工具和留有犯罪痕迹的财物，需要作为证据保存的，应当拍照后存入案卷，原物随卷归档保管"⟩
theorem rule_7a7a9e3bc31f_36 (e : Evidence) (i : Position) :
    review check_7a7a9e3bc31f_36 e i = .listed ↔
    e.applies check_7a7a9e3bc31f_36 i (words check_7a7a9e3bc31f_36 i) = .yes ∧
    e.fact check_7a7a9e3bc31f_36 i (words check_7a7a9e3bc31f_36 i) = .yes :=
  positive_iff check_7a7a9e3bc31f_36 e i
example : tests check_7a7a9e3bc31f_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十八条（节选）　具有下列条件之一的湿地，应当建立省级湿地自然保护区：（一）代表不同类型的典型天然湿地；（二）具有生物多样性丰富特征或者珍稀、濒危野生生物物种集中分布的湿地；
按引导语核对前两项的归属
-/
def check_759913f3cad4_18 : Rule :=
  ⟨"具有下列条件之一的湿地，应当建立省级湿地自然保护区", .member, "代表不同类型的典型天然湿地", "具有生物多样性丰富特征或者珍稀、濒危野生生物物种集中分布的湿地"⟩
theorem rule_759913f3cad4_18 (e : Evidence) (i : Position) :
    review check_759913f3cad4_18 e i = .listed ↔
    e.applies check_759913f3cad4_18 i (words check_759913f3cad4_18 i) = .yes ∧
    e.fact check_759913f3cad4_18 i (words check_759913f3cad4_18 i) = .yes :=
  positive_iff check_759913f3cad4_18 e i
example : tests check_759913f3cad4_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第五条（节选）　县级以上人民政府有关部门按照下列规定，履行相关燃气管理职责：（一）市场监管部门依法实施与燃气安全相关的压力容器（含气瓶）、压力管道及其安全附件、燃气燃烧器具等的监督管理；（二）交通运输部门负责燃气道路运输的监督管理；
按引导语核对前两项义务
-/
def check_1132a22bf4fd_5 : Rule :=
  ⟨"县级以上人民政府有关部门按照下列规定，履行相关燃气管理职责", .must, "市场监管部门依法实施与燃气安全相关的压力容器（含气瓶）、压力管道及其安全附件、燃气燃烧器具等的监督管理", "交通运输部门负责燃气道路运输的监督管理"⟩
theorem rule_1132a22bf4fd_5 (e : Evidence) (i : Position) :
    review check_1132a22bf4fd_5 e i = .fulfilled ↔
    e.applies check_1132a22bf4fd_5 i (words check_1132a22bf4fd_5 i) = .yes ∧
    e.fact check_1132a22bf4fd_5 i (words check_1132a22bf4fd_5 i) = .yes :=
  positive_iff check_1132a22bf4fd_5 e i
example : tests check_1132a22bf4fd_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第九条（节选）　县级以上爱国卫生运动委员会的主要职责是：（一）组织有关爱国卫生工作法律、法规、规章和政策的实施与监督；（二）规划、部署、协调和指导本行政区域内的爱国卫生工作；
按引导语核对前两项义务
-/
def check_7c426a115fcb_9 : Rule :=
  ⟨"县级以上爱国卫生运动委员会的主要职责是", .must, "组织有关爱国卫生工作法律、法规、规章和政策的实施与监督", "规划、部署、协调和指导本行政区域内的爱国卫生工作"⟩
theorem rule_7c426a115fcb_9 (e : Evidence) (i : Position) :
    review check_7c426a115fcb_9 e i = .fulfilled ↔
    e.applies check_7c426a115fcb_9 i (words check_7c426a115fcb_9 i) = .yes ∧
    e.fact check_7c426a115fcb_9 i (words check_7c426a115fcb_9 i) = .yes :=
  positive_iff check_7c426a115fcb_9 e i
example : tests check_7c426a115fcb_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第六十条（节选）　物业管理区域内禁止下列行为：（一）损坏房屋承重结构、主体结构；（二）侵占、损坏共用部位、共用设施设备；
按引导语核对前两项禁止事项
-/
def check_f97e84ca3def_60 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "损坏房屋承重结构、主体结构", "侵占、损坏共用部位、共用设施设备"⟩
theorem rule_f97e84ca3def_60 (e : Evidence) (i : Position) :
    review check_f97e84ca3def_60 e i = .prohibited ↔
    e.applies check_f97e84ca3def_60 i (words check_f97e84ca3def_60 i) = .yes ∧
    e.fact check_f97e84ca3def_60 i (words check_f97e84ca3def_60 i) = .yes :=
  positive_iff check_f97e84ca3def_60 e i
example : tests check_f97e84ca3def_60 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十四条（节选）　物业管理行政主管部门、街道办事处、乡镇人民政府工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定履行监督检查职责的；（二）未按照本条例规定召集或者参加物业管理联席会议的；
按引导语核对前两项的归属
-/
def check_f97e84ca3def_94 : Rule :=
  ⟨"物业管理行政主管部门、街道办事处、乡镇人民政府工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "未按照本条例规定履行监督检查职责的", "未按照本条例规定召集或者参加物业管理联席会议的"⟩
theorem rule_f97e84ca3def_94 (e : Evidence) (i : Position) :
    review check_f97e84ca3def_94 e i = .listed ↔
    e.applies check_f97e84ca3def_94 i (words check_f97e84ca3def_94 i) = .yes ∧
    e.fact check_f97e84ca3def_94 i (words check_f97e84ca3def_94 i) = .yes :=
  positive_iff check_f97e84ca3def_94 e i
example : tests check_f97e84ca3def_94 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十六条（节选）　违反本条例第十七条、第十八条规定，有下列行为之一的，由县级以上人民政府卫生健康部门责令改正；构成违反治安管理行为的，依法给予治安管理处罚：（一）擅自拆除或者迁移固定献血点；（二）干扰或者妨碍固定献血点、流动献血车正常工作。
按引导语核对前两项的归属
-/
def check_0b11df94ac09_36 : Rule :=
  ⟨"违反本条例第十七条、第十八条规定，有下列行为之一的，由县级以上人民政府卫生健康部门责令改正；构成违反治安管理行为的，依法给予治安管理处罚", .member, "擅自拆除或者迁移固定献血点", "干扰或者妨碍固定献血点、流动献血车正常工作"⟩
theorem rule_0b11df94ac09_36 (e : Evidence) (i : Position) :
    review check_0b11df94ac09_36 e i = .listed ↔
    e.applies check_0b11df94ac09_36 i (words check_0b11df94ac09_36 i) = .yes ∧
    e.fact check_0b11df94ac09_36 i (words check_0b11df94ac09_36 i) = .yes :=
  positive_iff check_0b11df94ac09_36 e i
example : tests check_0b11df94ac09_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十二条（节选）　对违反法定义务或者约定义务的信用主体，国家机关在法定权限范围内就相关联的事项采取以下惩戒措施:（一）在实施行政许可等工作中，列为重点审查对象，不适用告知承诺等简化程序；（二）在财政资金资助等政策扶持中，作相应限制；
按引导语核对前两项的归属
-/
def check_d26d6050f7b1_32 : Rule :=
  ⟨"对违反法定义务或者约定义务的信用主体，国家机关在法定权限范围内就相关联的事项采取以下惩戒措施", .member, "在实施行政许可等工作中，列为重点审查对象，不适用告知承诺等简化程序", "在财政资金资助等政策扶持中，作相应限制"⟩
theorem rule_d26d6050f7b1_32 (e : Evidence) (i : Position) :
    review check_d26d6050f7b1_32 e i = .listed ↔
    e.applies check_d26d6050f7b1_32 i (words check_d26d6050f7b1_32 i) = .yes ∧
    e.fact check_d26d6050f7b1_32 i (words check_d26d6050f7b1_32 i) = .yes :=
  positive_iff check_d26d6050f7b1_32 e i
example : tests check_d26d6050f7b1_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十三条（节选）　信用主体的下列行为属于严重失信行为：（一）严重危害人民群众身体健康和生命财产安全的行为。包括食品药品、生态环境、工程质量、安全生产、消防安全、交通运输、强制性产品认证等领域的严重失信行为。（二）严重破坏市场公平竞争秩序和社会正常秩序的行为。包括贿赂，逃税、骗税，恶意逃废债务，内幕交易，逃套骗汇，恶意欠薪，合同欺诈，故意侵犯知识产权，非法集资，组织传销，严重破坏网络空间传播秩序，严重扰乱社会公共秩序、妨碍社会治理等严重失信行为。
按引导语核对前两项的归属
-/
def check_d26d6050f7b1_33 : Rule :=
  ⟨"信用主体的下列行为属于严重失信行为", .member, "严重危害人民群众身体健康和生命财产安全的行为。包括食品药品、生态环境、工程质量、安全生产、消防安全、交通运输、强制性产品认证等领域的严重失信行为", "严重破坏市场公平竞争秩序和社会正常秩序的行为。包括贿赂，逃税、骗税，恶意逃废债务，内幕交易，逃套骗汇，恶意欠薪，合同欺诈，故意侵犯知识产权，非法集资，组织传销，严重破坏网络空间传播秩序，严重扰乱社会公共秩序、妨碍社会治理等严重失信行为"⟩
theorem rule_d26d6050f7b1_33 (e : Evidence) (i : Position) :
    review check_d26d6050f7b1_33 e i = .listed ↔
    e.applies check_d26d6050f7b1_33 i (words check_d26d6050f7b1_33 i) = .yes ∧
    e.fact check_d26d6050f7b1_33 i (words check_d26d6050f7b1_33 i) = .yes :=
  positive_iff check_d26d6050f7b1_33 e i
example : tests check_d26d6050f7b1_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六十五条（节选）　违反本条例规定，国家机关和法律法规授权的具有管理公共事务职能的组织、群团组织及其工作人员，有下列行为之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制公共信用信息目录；（二）未履行记录、报送、归集、共享和披露社会信用信息职责；
按引导语核对前两项的归属
-/
def check_d26d6050f7b1_65 : Rule :=
  ⟨"违反本条例规定，国家机关和法律法规授权的具有管理公共事务职能的组织、群团组织及其工作人员，有下列行为之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制公共信用信息目录", "未履行记录、报送、归集、共享和披露社会信用信息职责"⟩
theorem rule_d26d6050f7b1_65 (e : Evidence) (i : Position) :
    review check_d26d6050f7b1_65 e i = .listed ↔
    e.applies check_d26d6050f7b1_65 i (words check_d26d6050f7b1_65 i) = .yes ∧
    e.fact check_d26d6050f7b1_65 i (words check_d26d6050f7b1_65 i) = .yes :=
  positive_iff check_d26d6050f7b1_65 e i
example : tests check_d26d6050f7b1_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第七条（节选）　社会科学普及的主要内容：（一）马克思列宁主义、毛泽东思想，中国特色社会主义理论体系；（二）社会主义核心价值观；
按引导语核对前两项的归属
-/
def check_6dc7fcfb8e83_7 : Rule :=
  ⟨"社会科学普及的主要内容", .member, "马克思列宁主义、毛泽东思想，中国特色社会主义理论体系", "社会主义核心价值观"⟩
theorem rule_6dc7fcfb8e83_7 (e : Evidence) (i : Position) :
    review check_6dc7fcfb8e83_7 e i = .listed ↔
    e.applies check_6dc7fcfb8e83_7 i (words check_6dc7fcfb8e83_7 i) = .yes ∧
    e.fact check_6dc7fcfb8e83_7 i (words check_6dc7fcfb8e83_7 i) = .yes :=
  positive_iff check_6dc7fcfb8e83_7 e i
example : tests check_6dc7fcfb8e83_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十三条（节选）　有下列行为之一者，对负有直接责任的主管人员和其他直接责任人员依法追究行政责任；情节严重，构成犯罪的，依法追究刑事责任：（一）挪用、克扣、截留科学技术经费和资金的；（二）在与科学技术有关的工作和活动中，玩忽职守造成重大损失的；
按引导语核对前两项的归属
-/
def check_5f8c0b41b568_53 : Rule :=
  ⟨"有下列行为之一者，对负有直接责任的主管人员和其他直接责任人员依法追究行政责任；情节严重，构成犯罪的，依法追究刑事责任", .member, "挪用、克扣、截留科学技术经费和资金的", "在与科学技术有关的工作和活动中，玩忽职守造成重大损失的"⟩
theorem rule_5f8c0b41b568_53 (e : Evidence) (i : Position) :
    review check_5f8c0b41b568_53 e i = .listed ↔
    e.applies check_5f8c0b41b568_53 i (words check_5f8c0b41b568_53 i) = .yes ∧
    e.fact check_5f8c0b41b568_53 i (words check_5f8c0b41b568_53 i) = .yes :=
  positive_iff check_5f8c0b41b568_53 e i
example : tests check_5f8c0b41b568_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十四条（节选）　有下列行为之一者，依法承担民事责任，追究行政责任；情节严重，构成犯罪的，依法追究刑事责任：（一）剽窃、篡改、假冒或者以其他方式侵犯单位和他人知识产权和其他科学技术成果权的；（二）以辞职、调离等方式离开原单位的人员，侵犯原单位技术经济权益的；
按引导语核对前两项的归属
-/
def check_5f8c0b41b568_54 : Rule :=
  ⟨"有下列行为之一者，依法承担民事责任，追究行政责任；情节严重，构成犯罪的，依法追究刑事责任", .member, "剽窃、篡改、假冒或者以其他方式侵犯单位和他人知识产权和其他科学技术成果权的", "以辞职、调离等方式离开原单位的人员，侵犯原单位技术经济权益的"⟩
theorem rule_5f8c0b41b568_54 (e : Evidence) (i : Position) :
    review check_5f8c0b41b568_54 e i = .listed ↔
    e.applies check_5f8c0b41b568_54 i (words check_5f8c0b41b568_54 i) = .yes ∧
    e.fact check_5f8c0b41b568_54 i (words check_5f8c0b41b568_54 i) = .yes :=
  positive_iff check_5f8c0b41b568_54 e i
example : tests check_5f8c0b41b568_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四十五条（节选）　行政执法人员有下列行为之一的，视情节轻重给予批评教育、离岗培训、调离执法岗位、取消行政执法资格等处理或者依法给予处分；构成犯罪的，依法追究刑事责任：（一）在调查、检查或者核查时，未依法出示行政执法证的；（二）不履行行政执法职责的；
按引导语核对前两项的归属
-/
def check_65b80b004d44_45 : Rule :=
  ⟨"行政执法人员有下列行为之一的，视情节轻重给予批评教育、离岗培训、调离执法岗位、取消行政执法资格等处理或者依法给予处分；构成犯罪的，依法追究刑事责任", .member, "在调查、检查或者核查时，未依法出示行政执法证的", "不履行行政执法职责的"⟩
theorem rule_65b80b004d44_45 (e : Evidence) (i : Position) :
    review check_65b80b004d44_45 e i = .listed ↔
    e.applies check_65b80b004d44_45 i (words check_65b80b004d44_45 i) = .yes ∧
    e.fact check_65b80b004d44_45 i (words check_65b80b004d44_45 i) = .yes :=
  positive_iff check_65b80b004d44_45 e i
example : tests check_65b80b004d44_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四十六条（节选）　追究行政执法机关及其行政执法人员的责任，按照下列规定进行：（一）对行政执法机关的行政处理，由本级人民政府、监察机关或者上级行政执法机关决定；（二）对行政执法人员的行政处理，由本行政执法机关或者任免机关决定，取消行政执法资格的处理由本级人民政府或者上级人民政府的法制机构决定；
按引导语核对前两项的归属
-/
def check_65b80b004d44_46 : Rule :=
  ⟨"追究行政执法机关及其行政执法人员的责任，按照下列规定进行", .member, "对行政执法机关的行政处理，由本级人民政府、监察机关或者上级行政执法机关决定", "对行政执法人员的行政处理，由本行政执法机关或者任免机关决定，取消行政执法资格的处理由本级人民政府或者上级人民政府的法制机构决定"⟩
theorem rule_65b80b004d44_46 (e : Evidence) (i : Position) :
    review check_65b80b004d44_46 e i = .listed ↔
    e.applies check_65b80b004d44_46 i (words check_65b80b004d44_46 i) = .yes ∧
    e.fact check_65b80b004d44_46 i (words check_65b80b004d44_46 i) = .yes :=
  positive_iff check_65b80b004d44_46 e i
example : tests check_65b80b004d44_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三十条（节选）　在见义勇为人员奖励和表彰工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对举荐、申报见义勇为应当受理而不受理的；（二）在见义勇为确认工作中不按照规定程序办理或者弄虚作假的；
按引导语核对前两项的归属
-/
def check_2ddc3bb664dd_30 : Rule :=
  ⟨"在见义勇为人员奖励和表彰工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "对举荐、申报见义勇为应当受理而不受理的", "在见义勇为确认工作中不按照规定程序办理或者弄虚作假的"⟩
theorem rule_2ddc3bb664dd_30 (e : Evidence) (i : Position) :
    review check_2ddc3bb664dd_30 e i = .listed ↔
    e.applies check_2ddc3bb664dd_30 i (words check_2ddc3bb664dd_30 i) = .yes ∧
    e.fact check_2ddc3bb664dd_30 i (words check_2ddc3bb664dd_30 i) = .yes :=
  positive_iff check_2ddc3bb664dd_30 e i
example : tests check_2ddc3bb664dd_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三十一条（节选）　有关部门、单位违反本条例规定，有下列行为之一的，由有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任:（一）贪污、侵占、挪用见义勇为工作经费、资金的；（二）不按照规定发放见义勇为人员抚恤金、支付治疗费或者不按照规定为见义勇为人员及其近亲属落实相关待遇和费用的；
按引导语核对前两项的归属
-/
def check_2ddc3bb664dd_31 : Rule :=
  ⟨"有关部门、单位违反本条例规定，有下列行为之一的，由有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "贪污、侵占、挪用见义勇为工作经费、资金的", "不按照规定发放见义勇为人员抚恤金、支付治疗费或者不按照规定为见义勇为人员及其近亲属落实相关待遇和费用的"⟩
theorem rule_2ddc3bb664dd_31 (e : Evidence) (i : Position) :
    review check_2ddc3bb664dd_31 e i = .listed ↔
    e.applies check_2ddc3bb664dd_31 i (words check_2ddc3bb664dd_31 i) = .yes ∧
    e.fact check_2ddc3bb664dd_31 i (words check_2ddc3bb664dd_31 i) = .yes :=
  positive_iff check_2ddc3bb664dd_31 e i
example : tests check_2ddc3bb664dd_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三十二条（节选）　在见义勇为现场，负有法定职责或者法定义务的人员，未履行职责或者义务的，按照下列规定给予处理：（一）属于公务人员的，依法给予行政处分，构成犯罪的，依法追究刑事责任；（二）属于非公务人员，情节严重的，由用人单位解除劳动合同关系或者予以清退。
按引导语核对前两项的归属
-/
def check_2ddc3bb664dd_32 : Rule :=
  ⟨"在见义勇为现场，负有法定职责或者法定义务的人员，未履行职责或者义务的，按照下列规定给予处理", .member, "属于公务人员的，依法给予行政处分，构成犯罪的，依法追究刑事责任", "属于非公务人员，情节严重的，由用人单位解除劳动合同关系或者予以清退"⟩
theorem rule_2ddc3bb664dd_32 (e : Evidence) (i : Position) :
    review check_2ddc3bb664dd_32 e i = .listed ↔
    e.applies check_2ddc3bb664dd_32 i (words check_2ddc3bb664dd_32 i) = .yes ∧
    e.fact check_2ddc3bb664dd_32 i (words check_2ddc3bb664dd_32 i) = .yes :=
  positive_iff check_2ddc3bb664dd_32 e i
example : tests check_2ddc3bb664dd_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十八条（节选）　违反本条例规定的下列行为，按照以下规定处理：（一）骗取、伪造、租用、借用、受让《制造计量器具许可证》、《修理计量器具许可证》从事制造、修理业务的，属于无证经营，收缴骗取、伪造的证件，并按照计量法律、行政法规的有关规定处罚；（二）伪造、出让、出租、出借《制造计量器具许可证》、《修理计量器具许可证》的，收缴伪造的证件，给予警告，没收违法所得，对有关责任人处以五千元罚款；
按引导语核对前两项的归属
-/
def check_12406aee531a_38 : Rule :=
  ⟨"违反本条例规定的下列行为，按照以下规定处理", .member, "骗取、伪造、租用、借用、受让《制造计量器具许可证》、《修理计量器具许可证》从事制造、修理业务的，属于无证经营，收缴骗取、伪造的证件，并按照计量法律、行政法规的有关规定处罚", "伪造、出让、出租、出借《制造计量器具许可证》、《修理计量器具许可证》的，收缴伪造的证件，给予警告，没收违法所得，对有关责任人处以五千元罚款"⟩
theorem rule_12406aee531a_38 (e : Evidence) (i : Position) :
    review check_12406aee531a_38 e i = .listed ↔
    e.applies check_12406aee531a_38 i (words check_12406aee531a_38 i) = .yes ∧
    e.fact check_12406aee531a_38 i (words check_12406aee531a_38 i) = .yes :=
  positive_iff check_12406aee531a_38 e i
example : tests check_12406aee531a_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十八条（节选）　用人单位有下列情形之一的，由劳动保障行政部门责令限期支付劳动报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按应付金额百分之五十以上百分之一百以下的标准向务工人员加付赔偿金：（一）未按照劳动合同的约定或者国家规定及时足额支付务工人员劳动报酬的；（二）低于当地最低工资标准支付务工人员工资的；
按引导语核对前两项的归属
-/
def check_22cf6d0080c0_48 : Rule :=
  ⟨"用人单位有下列情形之一的，由劳动保障行政部门责令限期支付劳动报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按应付金额百分之五十以上百分之一百以下的标准向务工人员加付赔偿金", .member, "未按照劳动合同的约定或者国家规定及时足额支付务工人员劳动报酬的", "低于当地最低工资标准支付务工人员工资的"⟩
theorem rule_22cf6d0080c0_48 (e : Evidence) (i : Position) :
    review check_22cf6d0080c0_48 e i = .listed ↔
    e.applies check_22cf6d0080c0_48 i (words check_22cf6d0080c0_48 i) = .yes ∧
    e.fact check_22cf6d0080c0_48 i (words check_22cf6d0080c0_48 i) = .yes :=
  positive_iff check_22cf6d0080c0_48 e i
example : tests check_22cf6d0080c0_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十条（节选）　牵引故障机动车应当遵守下列规定：（一）牵引车与被牵引车均应当由取得机动车驾驶证一年以上的驾驶人驾驶；（二）夜间牵引车辆时，牵引装置上应当设置反光标识物；
按引导语核对前两项义务
-/
def check_3964195a0ce9_30 : Rule :=
  ⟨"牵引故障机动车应当遵守下列规定", .must, "牵引车与被牵引车均应当由取得机动车驾驶证一年以上的驾驶人驾驶", "夜间牵引车辆时，牵引装置上应当设置反光标识物"⟩
theorem rule_3964195a0ce9_30 (e : Evidence) (i : Position) :
    review check_3964195a0ce9_30 e i = .fulfilled ↔
    e.applies check_3964195a0ce9_30 i (words check_3964195a0ce9_30 i) = .yes ∧
    e.fact check_3964195a0ce9_30 i (words check_3964195a0ce9_30 i) = .yes :=
  positive_iff check_3964195a0ce9_30 e i
example : tests check_3964195a0ce9_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第五十七条（节选）　驾驶机动车有下列情形之一的，处二百元罚款：（一）逆向行驶的；（二）违反规定在专用车道内行驶的；
按引导语核对前两项的归属
-/
def check_3964195a0ce9_57 : Rule :=
  ⟨"驾驶机动车有下列情形之一的，处二百元罚款", .member, "逆向行驶的", "违反规定在专用车道内行驶的"⟩
theorem rule_3964195a0ce9_57 (e : Evidence) (i : Position) :
    review check_3964195a0ce9_57 e i = .listed ↔
    e.applies check_3964195a0ce9_57 i (words check_3964195a0ce9_57 i) = .yes ∧
    e.fact check_3964195a0ce9_57 i (words check_3964195a0ce9_57 i) = .yes :=
  positive_iff check_3964195a0ce9_57 e i
example : tests check_3964195a0ce9_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第六十四条（节选）　公路客运车辆载客超过核定人数或者违反规定载货的，对机动车驾驶人按下列规定处罚：（一）超过核定人数未达百分之二十的，处三百元罚款；（二）超过核定人数百分之二十以上未达百分之五十的，处五百元以上一千元以下罚款；
按引导语核对前两项的归属
-/
def check_3964195a0ce9_64 : Rule :=
  ⟨"公路客运车辆载客超过核定人数或者违反规定载货的，对机动车驾驶人按下列规定处罚", .member, "超过核定人数未达百分之二十的，处三百元罚款", "超过核定人数百分之二十以上未达百分之五十的，处五百元以上一千元以下罚款"⟩
theorem rule_3964195a0ce9_64 (e : Evidence) (i : Position) :
    review check_3964195a0ce9_64 e i = .listed ↔
    e.applies check_3964195a0ce9_64 i (words check_3964195a0ce9_64 i) = .yes ∧
    e.fact check_3964195a0ce9_64 i (words check_3964195a0ce9_64 i) = .yes :=
  positive_iff check_3964195a0ce9_64 e i
example : tests check_3964195a0ce9_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第六十五条（节选）　货运机动车超过核定载质量或者违反规定载客的，对机动车驾驶人按下列规定处罚：（一）超过核定载质量未达百分之三十的，处三百元罚款；（二）超过核定载质量百分之三十以上未达百分之五十的，处五百元以上一千元以下罚款；
按引导语核对前两项的归属
-/
def check_3964195a0ce9_65 : Rule :=
  ⟨"货运机动车超过核定载质量或者违反规定载客的，对机动车驾驶人按下列规定处罚", .member, "超过核定载质量未达百分之三十的，处三百元罚款", "超过核定载质量百分之三十以上未达百分之五十的，处五百元以上一千元以下罚款"⟩
theorem rule_3964195a0ce9_65 (e : Evidence) (i : Position) :
    review check_3964195a0ce9_65 e i = .listed ↔
    e.applies check_3964195a0ce9_65 i (words check_3964195a0ce9_65 i) = .yes ∧
    e.fact check_3964195a0ce9_65 i (words check_3964195a0ce9_65 i) = .yes :=
  positive_iff check_3964195a0ce9_65 e i
example : tests check_3964195a0ce9_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十九条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
按引导语核对前两项的归属
-/
def check_8ce0bf711ffe_29 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施", .member, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_8ce0bf711ffe_29 (e : Evidence) (i : Position) :
    review check_8ce0bf711ffe_29 e i = .listed ↔
    e.applies check_8ce0bf711ffe_29 i (words check_8ce0bf711ffe_29 i) = .yes ∧
    e.fact check_8ce0bf711ffe_29 i (words check_8ce0bf711ffe_29 i) = .yes :=
  positive_iff check_8ce0bf711ffe_29 e i
example : tests check_8ce0bf711ffe_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第七条（节选）　下列区域内禁止新设露天矿山，法律、行政法规另有规定的除外：（一）自然保护地、饮用水水源保护区、文物保护区、生态脆弱区以及已划定的生态控制线、生态保护红线范围内；（二）重要河流、堤坝两侧晴朗天气条件下直观可视范围内；
按引导语核对前两项的归属
-/
def check_b8bf1e4c36dc_7 : Rule :=
  ⟨"下列区域内禁止新设露天矿山，法律、行政法规另有规定的除外", .member, "自然保护地、饮用水水源保护区、文物保护区、生态脆弱区以及已划定的生态控制线、生态保护红线范围内", "重要河流、堤坝两侧晴朗天气条件下直观可视范围内"⟩
theorem rule_b8bf1e4c36dc_7 (e : Evidence) (i : Position) :
    review check_b8bf1e4c36dc_7 e i = .listed ↔
    e.applies check_b8bf1e4c36dc_7 i (words check_b8bf1e4c36dc_7 i) = .yes ∧
    e.fact check_b8bf1e4c36dc_7 i (words check_b8bf1e4c36dc_7 i) = .yes :=
  positive_iff check_b8bf1e4c36dc_7 e i
example : tests check_b8bf1e4c36dc_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第十三条（节选）　禁止小作坊、小经营店和小摊点使用下列原料生产加工食品：（一）非食品原料；（二）废弃食用油脂及其制品；
按引导语核对前两项禁止事项
-/
def check_a3d89c95c867_13 : Rule :=
  ⟨"禁止小作坊、小经营店和小摊点使用下列原料生产加工食品", .ban, "非食品原料", "废弃食用油脂及其制品"⟩
theorem rule_a3d89c95c867_13 (e : Evidence) (i : Position) :
    review check_a3d89c95c867_13 e i = .prohibited ↔
    e.applies check_a3d89c95c867_13 i (words check_a3d89c95c867_13 i) = .yes ∧
    e.fact check_a3d89c95c867_13 i (words check_a3d89c95c867_13 i) = .yes :=
  positive_iff check_a3d89c95c867_13 e i
example : tests check_a3d89c95c867_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第四十一条（节选）　各级人民政府及有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依法履行高标准粮田规划、建设、保护和监管职责的；（二）在高标准粮田验收、考核认定中弄虚作假的；
按引导语核对前两项的归属
-/
def check_5a858afb2679_41 : Rule :=
  ⟨"各级人民政府及有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不依法履行高标准粮田规划、建设、保护和监管职责的", "在高标准粮田验收、考核认定中弄虚作假的"⟩
theorem rule_5a858afb2679_41 (e : Evidence) (i : Position) :
    review check_5a858afb2679_41 e i = .listed ↔
    e.applies check_5a858afb2679_41 i (words check_5a858afb2679_41 i) = .yes ∧
    e.fact check_5a858afb2679_41 i (words check_5a858afb2679_41 i) = .yes :=
  positive_iff check_5a858afb2679_41 e i
example : tests check_5a858afb2679_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第六十条（节选）　实验区的改革创新、先行先试未达到预期效果，但符合以下情形的，可以减轻或者免予追究有关人员的责任，并责成整改纠错：（一）决策和实施程序未违反法律、法规规定；（二）有关人员履行了勤勉尽责义务；
按引导语核对前两项的归属
-/
def check_06a9b1e47c9b_60 : Rule :=
  ⟨"实验区的改革创新、先行先试未达到预期效果，但符合以下情形的，可以减轻或者免予追究有关人员的责任，并责成整改纠错", .member, "决策和实施程序未违反法律、法规规定", "有关人员履行了勤勉尽责义务"⟩
theorem rule_06a9b1e47c9b_60 (e : Evidence) (i : Position) :
    review check_06a9b1e47c9b_60 e i = .listed ↔
    e.applies check_06a9b1e47c9b_60 i (words check_06a9b1e47c9b_60 i) = .yes ∧
    e.fact check_06a9b1e47c9b_60 i (words check_06a9b1e47c9b_60 i) = .yes :=
  positive_iff check_06a9b1e47c9b_60 e i
example : tests check_06a9b1e47c9b_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
