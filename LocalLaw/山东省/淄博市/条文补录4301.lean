import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第十五条（节选）　职工代表享有下列权利:（一）参加职工代表大会，有选举权、被选举权和表决权；（二）对涉及职工权益的情况有知情权，职工代表可以要求查阅有关资料；（三）有权参加职工代表大会及其工作机构组织的活动，闭会期间有权对企业执行职工代表大会决议和落实提案情况进行监督；（四）参加职工代表大会或者经企业同意组织的活动，工资和其他福利待遇不受影响；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_450c1c9ee4cc_15 : Rule := ⟨.right, "职工代表享有下列权利:", ["参加职工代表大会，有选举权、被选举权和表决权", "对涉及职工权益的情况有知情权，职工代表可以要求查阅有关资料", "有权参加职工代表大会及其工作机构组织的活动，闭会期间有权对企业执行职工代表大会决议和落实提案情况进行监督", "参加职工代表大会或者经企业同意组织的活动，工资和其他福利待遇不受影响", "法律、法规规定的其他权利"]⟩
theorem rule_450c1c9ee4cc_15 (e : Evidence) (k : Nat) (s : String) (h : check_450c1c9ee4cc_15.items[k]? = some s) :
    (review check_450c1c9ee4cc_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_450c1c9ee4cc_15 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_450c1c9ee4cc_15 e k s h, applicable check_450c1c9ee4cc_15 e k s h⟩
example : probes check_450c1c9ee4cc_15 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二十七条（节选）　本条例第二十六条规定以外的其他企业职工代表大会行使下列职权:（一）听取企业关于经营管理情况、职工社会保险费缴纳情况、企业制定规章制度情况以及履行集体合同、工资协议等专项集体合同情况的报告，并提出意见和建议；（二）依照法律、法规规定，审议通过或者否决集体合同草案、工资协议等专项集体合同草案以及劳动安全卫生措施计划；（三）监督企业实施劳动法律、法规和履行集体合同、工资协议等专项集体合同的情况；（四）依法选举、罢免职工董事、职工监事以及参加集体协商的职工方代表；（五）依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权。
逐项职权核对
-/
def check_450c1c9ee4cc_27 : Rule := ⟨.power, "本条例第二十六条规定以外的其他企业职工代表大会行使下列职权:", ["听取企业关于经营管理情况、职工社会保险费缴纳情况、企业制定规章制度情况以及履行集体合同、工资协议等专项集体合同情况的报告，并提出意见和建议", "依照法律、法规规定，审议通过或者否决集体合同草案、工资协议等专项集体合同草案以及劳动安全卫生措施计划", "监督企业实施劳动法律、法规和履行集体合同、工资协议等专项集体合同的情况", "依法选举、罢免职工董事、职工监事以及参加集体协商的职工方代表", "依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_450c1c9ee4cc_27 (e : Evidence) (k : Nat) (s : String) (h : check_450c1c9ee4cc_27.items[k]? = some s) :
    (review check_450c1c9ee4cc_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_450c1c9ee4cc_27 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_450c1c9ee4cc_27 e k s h, applicable check_450c1c9ee4cc_27 e k s h⟩
example : probes check_450c1c9ee4cc_27 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第三十三条（节选）　非公有制企业应当公开下列事项:（一）订立、履行集体合同和工资协议等专项集体合同情况，执行工资指导线情况；（二）直接涉及职工切身利益的规章制度；（三）单位缴纳社会保险费和住房公积金情况；（四）职工培训计划，劳动保护、职业病防治措施，安全事故发生情况及其处理结果；（五）评选先进和推荐劳动模范的条件、数量和结果；（六）工会与单位经营者或者管理者经过协商同意公开的事项；（七）依照法律、法规规定应当公开的其他事项。
逐项履行核对
-/
def check_450c1c9ee4cc_33 : Rule := ⟨.duty, "非公有制企业应当公开下列事项:", ["订立、履行集体合同和工资协议等专项集体合同情况，执行工资指导线情况", "直接涉及职工切身利益的规章制度", "单位缴纳社会保险费和住房公积金情况", "职工培训计划，劳动保护、职业病防治措施，安全事故发生情况及其处理结果", "评选先进和推荐劳动模范的条件、数量和结果", "工会与单位经营者或者管理者经过协商同意公开的事项", "依照法律、法规规定应当公开的其他事项"]⟩
theorem rule_450c1c9ee4cc_33 (e : Evidence) (k : Nat) (s : String) (h : check_450c1c9ee4cc_33.items[k]? = some s) :
    (review check_450c1c9ee4cc_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_450c1c9ee4cc_33 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_450c1c9ee4cc_33 e k s h, applicable check_450c1c9ee4cc_33 e k s h⟩
example : probes check_450c1c9ee4cc_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第五条（节选）　市、区县人民政府地方史志工作机构主管本行政区域内的地方史志工作，履行下列职责:（一）贯彻执行地方史志工作法律、法规；（二）组织、指导、督促、检查地方史志工作；（三）拟定地方史志工作规划和编纂方案；（四）制定地方史志编纂业务规范；（五）编纂、审查、验收地方史志文稿；（六）建设地情网站和方志馆，开发利用地方史志资源；（七）组织整理旧志，征集、保存地方史志文献；（八）组织开展地方史志学术研究、业务培训；（九）完成本级人民政府和上级业务部门交办的其他任务。
逐项分工核对
-/
def check_8b1025dee55c_5 : Rule := ⟨.responsibility, "市、区县人民政府地方史志工作机构主管本行政区域内的地方史志工作，履行下列职责:", ["贯彻执行地方史志工作法律、法规", "组织、指导、督促、检查地方史志工作", "拟定地方史志工作规划和编纂方案", "制定地方史志编纂业务规范", "编纂、审查、验收地方史志文稿", "建设地情网站和方志馆，开发利用地方史志资源", "组织整理旧志，征集、保存地方史志文献", "组织开展地方史志学术研究、业务培训", "完成本级人民政府和上级业务部门交办的其他任务"]⟩
theorem rule_8b1025dee55c_5 (e : Evidence) (k : Nat) (s : String) (h : check_8b1025dee55c_5.items[k]? = some s) :
    (review check_8b1025dee55c_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8b1025dee55c_5 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_8b1025dee55c_5 e k s h, applicable check_8b1025dee55c_5 e k s h⟩
example : probes check_8b1025dee55c_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十九条（节选）　市、区县人民政府应当为符合条件的老年人提供下列服务：（一）为六十五周岁以上老年人建立健康档案、每年免费提供一次健康管理服务；（二）为残疾老年人发放困难残疾人生活补贴和重度残疾人护理补贴；（三）为经济困难老年人发放生活补贴，为符合条件的经济困难老年人发放护理补贴；（四）为特殊困难老年人提供探访关爱、优先入住公办养老机构等服务；（五）落实高龄津贴、长寿补贴制度；（六）国家、省和市规定的其他基本公共服务。
逐项履行核对
-/
def check_027ede070cb1_19 : Rule := ⟨.duty, "市、区县人民政府应当为符合条件的老年人提供下列服务：", ["为六十五周岁以上老年人建立健康档案、每年免费提供一次健康管理服务", "为残疾老年人发放困难残疾人生活补贴和重度残疾人护理补贴", "为经济困难老年人发放生活补贴，为符合条件的经济困难老年人发放护理补贴", "为特殊困难老年人提供探访关爱、优先入住公办养老机构等服务", "落实高龄津贴、长寿补贴制度", "国家、省和市规定的其他基本公共服务"]⟩
theorem rule_027ede070cb1_19 (e : Evidence) (k : Nat) (s : String) (h : check_027ede070cb1_19.items[k]? = some s) :
    (review check_027ede070cb1_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_027ede070cb1_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_027ede070cb1_19 e k s h, applicable check_027ede070cb1_19 e k s h⟩
example : probes check_027ede070cb1_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十七条（节选）　资格预审公告或者招标公告应当载明下列事项:（一）招标人以及招标代理机构的名称、地址和联系方式；（二）招标项目名称，项目审批、核准或者备案机关名称，批文名称及编号；（三）招标项目的建设规模、建设内容、资金来源以及落实情况、建设地点和时间等；（四）获取资格预审文件或者招标文件的地点和时间；（五）递交资格预审申请文件或者投标文件的截止时间；（六）对投标人的要求。
逐项履行核对
-/
def check_c4f65ec0abb4_17 : Rule := ⟨.duty, "资格预审公告或者招标公告应当载明下列事项:", ["招标人以及招标代理机构的名称、地址和联系方式", "招标项目名称，项目审批、核准或者备案机关名称，批文名称及编号", "招标项目的建设规模、建设内容、资金来源以及落实情况、建设地点和时间等", "获取资格预审文件或者招标文件的地点和时间", "递交资格预审申请文件或者投标文件的截止时间", "对投标人的要求"]⟩
theorem rule_c4f65ec0abb4_17 (e : Evidence) (k : Nat) (s : String) (h : check_c4f65ec0abb4_17.items[k]? = some s) :
    (review check_c4f65ec0abb4_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c4f65ec0abb4_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c4f65ec0abb4_17 e k s h, applicable check_c4f65ec0abb4_17 e k s h⟩
example : probes check_c4f65ec0abb4_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第五十一条（节选）　行政监督部门工作人员对招标投标活动进行监督检查，可以采取下列方式:（一）检查项目审批程序、资金拨付等资料和文件；（二）检查招标公告、投标邀请书、资格预审公告、资格预审申请文件、招标文件、投标文件，核查投标单位的资质等级和资信等情况；（三）监督开标、评标；（四）向招标人、投标人、招标代理机构、有关部门调查了解情况，听取意见；（五）审阅招标投标情况报告、合同以及有关文件；（六）现场查验，调查、核实招标结果执行情况。
逐项权限核对
-/
def check_c4f65ec0abb4_51 : Rule := ⟨.option, "行政监督部门工作人员对招标投标活动进行监督检查，可以采取下列方式:", ["检查项目审批程序、资金拨付等资料和文件", "检查招标公告、投标邀请书、资格预审公告、资格预审申请文件、招标文件、投标文件，核查投标单位的资质等级和资信等情况", "监督开标、评标", "向招标人、投标人、招标代理机构、有关部门调查了解情况，听取意见", "审阅招标投标情况报告、合同以及有关文件", "现场查验，调查、核实招标结果执行情况"]⟩
theorem rule_c4f65ec0abb4_51 (e : Evidence) (k : Nat) (s : String) (h : check_c4f65ec0abb4_51.items[k]? = some s) :
    (review check_c4f65ec0abb4_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c4f65ec0abb4_51 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_c4f65ec0abb4_51 e k s h, applicable check_c4f65ec0abb4_51 e k s h⟩
example : probes check_c4f65ec0abb4_51 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十九条（节选）　业主在物业管理活动中，享有下列权利：（一）自行管理物业；（二）要求物业服务人按照物业服务合同的约定提供服务；（三）提议召开业主大会会议，并就物业服务的有关事项提出建议；（四）提出制定和修改临时管理规约、管理规约、业主大会议事规则的建议；（五）参加业主大会会议，行使投票权；（六）选举业主委员会成员，并享有被选举权；（七）监督业主大会筹备组、业主委员会或者物业管理委员会的工作；（八）监督物业服务人履行物业服务合同；（九）对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权；（十）监督专项维修资金的管理和使用；（十一）法律、法规规定的其他权利。
逐项权利核对
-/
def check_a19fcb1ab656_19 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["自行管理物业", "要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会会议，并就物业服务的有关事项提出建议", "提出制定和修改临时管理规约、管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主大会筹备组、业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_a19fcb1ab656_19 (e : Evidence) (k : Nat) (s : String) (h : check_a19fcb1ab656_19.items[k]? = some s) :
    (review check_a19fcb1ab656_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a19fcb1ab656_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a19fcb1ab656_19 e k s h, applicable check_a19fcb1ab656_19 e k s h⟩
example : probes check_a19fcb1ab656_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四十七条（节选）　物业服务人应当保存下列资料并建立档案：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、分户验收等竣工验收资料；（二）小区监控系统、门禁系统、电梯、消防、水泵、体育设施、充电设施、有限空间等共用部位、共用设施设备资料及其管理、运行、维修、养护记录；（三）物业服务区域划分文件、物业质量保修文件和物业使用说明文件；（四）小区共有部分经营管理资料；（五）水箱清洗记录以及水箱水质检测报告；（六）住宅装饰装修管理资料；（七）业主名册；（八）签订的供水、供电、垃圾清运等书面协议；（九）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_a19fcb1ab656_47 : Rule := ⟨.duty, "物业服务人应当保存下列资料并建立档案：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、分户验收等竣工验收资料", "小区监控系统、门禁系统、电梯、消防、水泵、体育设施、充电设施、有限空间等共用部位、共用设施设备资料及其管理、运行、维修、养护记录", "物业服务区域划分文件、物业质量保修文件和物业使用说明文件", "小区共有部分经营管理资料", "水箱清洗记录以及水箱水质检测报告", "住宅装饰装修管理资料", "业主名册", "签订的供水、供电、垃圾清运等书面协议", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_a19fcb1ab656_47 (e : Evidence) (k : Nat) (s : String) (h : check_a19fcb1ab656_47.items[k]? = some s) :
    (review check_a19fcb1ab656_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a19fcb1ab656_47 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a19fcb1ab656_47 e k s h, applicable check_a19fcb1ab656_47 e k s h⟩
example : probes check_a19fcb1ab656_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
