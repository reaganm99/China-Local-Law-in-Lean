import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三十一条（节选）　乡镇人民代表大会代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）获得依法执行代表职务所需的信息和各项保障；（七）法律规定的其他权利。
逐项权利核对
-/
def check_a5e50f10c443_31 : Rule := ⟨.right, "乡镇人民代表大会代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律规定的其他权利"]⟩
theorem rule_a5e50f10c443_31 (e : Evidence) (k : Nat) (s : String) (h : check_a5e50f10c443_31.items[k]? = some s) :
    (review check_a5e50f10c443_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a5e50f10c443_31 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a5e50f10c443_31 e k s h, applicable check_a5e50f10c443_31 e k s h⟩
example : probes check_a5e50f10c443_31 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十四条（节选）　国有及国有控股企业职工代表大会行使下列职权：（一）听取企业的经营规划或者计划,财务会计报告,改组、改制、破产和裁员方案，职工培训计划,履行集体合同和业务招待费使用等情况,并提出意见和建议;（二）审议通过企业改组、改制和破产时职工的安置方案，职工工资调整、奖金分配方案，劳动安全卫生和女职工特殊保护措施，集体合同草案、工资协议草案、专项集体合同草案，公开管理措施，职工奖惩办法及其他重要规章制度；（三）审议决定有关职工生活福利的重大事项；（四）评议、监督单位的领导人员，并提出奖惩和任免建议；（五）选举、罢免职工董事、职工监事、职工协商代表；（六）推荐劳动模范和先进工作者候选人。
逐项职权核对
-/
def check_6093593b1cdf_24 : Rule := ⟨.power, "国有及国有控股企业职工代表大会行使下列职权：", ["听取企业的经营规划或者计划,财务会计报告,改组、改制、破产和裁员方案，职工培训计划,履行集体合同和业务招待费使用等情况,并提出意见和建议", "审议通过企业改组、改制和破产时职工的安置方案，职工工资调整、奖金分配方案，劳动安全卫生和女职工特殊保护措施，集体合同草案、工资协议草案、专项集体合同草案，公开管理措施，职工奖惩办法及其他重要规章制度", "审议决定有关职工生活福利的重大事项", "评议、监督单位的领导人员，并提出奖惩和任免建议", "选举、罢免职工董事、职工监事、职工协商代表", "推荐劳动模范和先进工作者候选人"]⟩
theorem rule_6093593b1cdf_24 (e : Evidence) (k : Nat) (s : String) (h : check_6093593b1cdf_24.items[k]? = some s) :
    (review check_6093593b1cdf_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6093593b1cdf_24 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6093593b1cdf_24 e k s h, applicable check_6093593b1cdf_24 e k s h⟩
example : probes check_6093593b1cdf_24 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十六条（节选）　国有及国有控股企业、集体企业以外的企业的职工代表大会行使下列职权：（一）对企业生产经营管理和重大技术改造等情况提出合理化建议；（二）审议通过集体合同草案、工资协议草案；（三）审议职工奖惩办法草案，企业劳动合同和集体合同的履行、工资标准的制定和执行、社会保险费的缴纳、公开管理措施的落实以及其他劳动安全卫生法律法规的执行等情况，提出意见和建议；（四）选举、罢免职工董事、职工监事、职工协商代表；（五）推荐劳动模范和先进工作者候选人。
逐项职权核对
-/
def check_6093593b1cdf_26 : Rule := ⟨.power, "国有及国有控股企业、集体企业以外的企业的职工代表大会行使下列职权：", ["对企业生产经营管理和重大技术改造等情况提出合理化建议", "审议通过集体合同草案、工资协议草案", "审议职工奖惩办法草案，企业劳动合同和集体合同的履行、工资标准的制定和执行、社会保险费的缴纳、公开管理措施的落实以及其他劳动安全卫生法律法规的执行等情况，提出意见和建议", "选举、罢免职工董事、职工监事、职工协商代表", "推荐劳动模范和先进工作者候选人"]⟩
theorem rule_6093593b1cdf_26 (e : Evidence) (k : Nat) (s : String) (h : check_6093593b1cdf_26.items[k]? = some s) :
    (review check_6093593b1cdf_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6093593b1cdf_26 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6093593b1cdf_26 e k s h, applicable check_6093593b1cdf_26 e k s h⟩
example : probes check_6093593b1cdf_26 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十三条（节选）　省商务主管部门应当会同发展改革、外事、知识产权主管部门以及国际贸易促进委员会等单位，为市场主体提供下列服务：（一）搭建对外交流平台；（二）提供进出口、投资国家和地区相关政策法规以及国际惯例信息等方面的帮助；（三）预警、通报有关国家和地区政治、经济、法律和社会重大风险以及预警信息，并提供应对指导；（四）组织对外贸易、境外投资、贸易摩擦应对、知识产权、法律等方面的培训；（五）与对外交流相关的其他服务。
逐项履行核对
-/
def check_d525f3e32ae3_73 : Rule := ⟨.duty, "省商务主管部门应当会同发展改革、外事、知识产权主管部门以及国际贸易促进委员会等单位，为市场主体提供下列服务：", ["搭建对外交流平台", "提供进出口、投资国家和地区相关政策法规以及国际惯例信息等方面的帮助", "预警、通报有关国家和地区政治、经济、法律和社会重大风险以及预警信息，并提供应对指导", "组织对外贸易、境外投资、贸易摩擦应对、知识产权、法律等方面的培训", "与对外交流相关的其他服务"]⟩
theorem rule_d525f3e32ae3_73 (e : Evidence) (k : Nat) (s : String) (h : check_d525f3e32ae3_73.items[k]? = some s) :
    (review check_d525f3e32ae3_73 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d525f3e32ae3_73 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d525f3e32ae3_73 e k s h, applicable check_d525f3e32ae3_73 e k s h⟩
example : probes check_d525f3e32ae3_73 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十三条（节选）　各级人民政府及其有关部门、单位不得实施下列侵犯中小企业合法权益的行为：（一）以非法占有或者无偿使用等方式侵犯中小企业财产及其合法收益的；（二）执行目录清单之外的行政事业性收费，或者擅自设立收费项目、提高收费标准、扩大收费范围的；（三）向中小企业摊派财物、违法收取费用或者实施没有法律、法规依据的罚款的；（四）强制或者变相强制中小企业赞助捐赠、订购报刊、加入社团、购买指定产品以及接受指定服务的；（五）强制或者变相强制中小企业参加考核、评比、表彰、培训、达标、升级等活动的；（六）截留、挪用、侵占、贪污扶持中小企业发展资金或者中小企业发展基金的；（七）违法干扰、阻碍、限制中小企业生产经营活动的；（八）拒不执行国家以及省促进中小企业发展政策的；（九）违反有关规定对中小企业实施监督检查的；（十）对中小企业的举报、投诉事项拖延、推诿或者不予办理的；（十一）其他侵犯中小企业合法权益的行为。
逐项禁令核对
-/
def check_579466a734db_23 : Rule := ⟨.prohibition, "各级人民政府及其有关部门、单位不得实施下列侵犯中小企业合法权益的行为：", ["以非法占有或者无偿使用等方式侵犯中小企业财产及其合法收益的", "执行目录清单之外的行政事业性收费，或者擅自设立收费项目、提高收费标准、扩大收费范围的", "向中小企业摊派财物、违法收取费用或者实施没有法律、法规依据的罚款的", "强制或者变相强制中小企业赞助捐赠、订购报刊、加入社团、购买指定产品以及接受指定服务的", "强制或者变相强制中小企业参加考核、评比、表彰、培训、达标、升级等活动的", "截留、挪用、侵占、贪污扶持中小企业发展资金或者中小企业发展基金的", "违法干扰、阻碍、限制中小企业生产经营活动的", "拒不执行国家以及省促进中小企业发展政策的", "违反有关规定对中小企业实施监督检查的", "对中小企业的举报、投诉事项拖延、推诿或者不予办理的", "其他侵犯中小企业合法权益的行为"]⟩
theorem rule_579466a734db_23 (e : Evidence) (k : Nat) (s : String) (h : check_579466a734db_23.items[k]? = some s) :
    (review check_579466a734db_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_579466a734db_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_579466a734db_23 e k s h, applicable check_579466a734db_23 e k s h⟩
example : probes check_579466a734db_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十二条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）签订技术转让合同，向他人转让该科技成果的所有权；（三）签订技术许可合同，许可他人使用该科技成果；（四）签订技术开发合同，研究开发新技术、新产品、新工艺或者新材料及其系统；（五）签订技术咨询合同，就特定技术项目提供可行性论证、技术预测、专题技术调查、分析评价报告；（六）签订技术服务合同，以技术知识解决特定技术问题；（七）以该科技成果作为合作条件，与他人共同实施转化；（八）以该科技成果作价投资，折算股份或者出资比例；（九）其他协商确定的方式。
逐项权限核对
-/
def check_e2406d99cb28_12 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "签订技术转让合同，向他人转让该科技成果的所有权", "签订技术许可合同，许可他人使用该科技成果", "签订技术开发合同，研究开发新技术、新产品、新工艺或者新材料及其系统", "签订技术咨询合同，就特定技术项目提供可行性论证、技术预测、专题技术调查、分析评价报告", "签订技术服务合同，以技术知识解决特定技术问题", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_e2406d99cb28_12 (e : Evidence) (k : Nat) (s : String) (h : check_e2406d99cb28_12.items[k]? = some s) :
    (review check_e2406d99cb28_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e2406d99cb28_12 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_e2406d99cb28_12 e k s h, applicable check_e2406d99cb28_12 e k s h⟩
example : probes check_e2406d99cb28_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第二十三条（节选）　辅警享有下列权利：（一）获得履行岗位职责必要的工作条件；（二）获得工作报酬，享受福利和保险、保障待遇；（三）享有带薪年休假、产假、婚丧假、探亲假、陪护假等各项休假权利；（四）接受岗位所需的知识培训；（五）对本单位工作提出意见和建议；（六）依法提出申诉和控告；（七）依法解除劳动关系；（八）法律法规规定和劳动合同约定的其他权利。
逐项权利核对
-/
def check_1c05df9149d2_23 : Rule := ⟨.right, "辅警享有下列权利：", ["获得履行岗位职责必要的工作条件", "获得工作报酬，享受福利和保险、保障待遇", "享有带薪年休假、产假、婚丧假、探亲假、陪护假等各项休假权利", "接受岗位所需的知识培训", "对本单位工作提出意见和建议", "依法提出申诉和控告", "依法解除劳动关系", "法律法规规定和劳动合同约定的其他权利"]⟩
theorem rule_1c05df9149d2_23 (e : Evidence) (k : Nat) (s : String) (h : check_1c05df9149d2_23.items[k]? = some s) :
    (review check_1c05df9149d2_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1c05df9149d2_23 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1c05df9149d2_23 e k s h, applicable check_1c05df9149d2_23 e k s h⟩
example : probes check_1c05df9149d2_23 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第七条（节选）　经营者不得实施下列假冒他人注册商标的行为:（一）未经注册商标所有人的许可，在同一种商品或者类似商品上使用与其注册商标相同或者近似的商标的;（二）伪造、擅自制造他人注册商标标识的;（三）给他人的注册商标专用权造成其他损害的。
逐项禁令核对
-/
def check_edfff2d48ad5_7 : Rule := ⟨.prohibition, "经营者不得实施下列假冒他人注册商标的行为:", ["未经注册商标所有人的许可，在同一种商品或者类似商品上使用与其注册商标相同或者近似的商标的", "伪造、擅自制造他人注册商标标识的", "给他人的注册商标专用权造成其他损害的"]⟩
theorem rule_edfff2d48ad5_7 (e : Evidence) (k : Nat) (s : String) (h : check_edfff2d48ad5_7.items[k]? = some s) :
    (review check_edfff2d48ad5_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_edfff2d48ad5_7 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_edfff2d48ad5_7 e k s h, applicable check_edfff2d48ad5_7 e k s h⟩
example : probes check_edfff2d48ad5_7 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二十一条（节选）　投标者不得从事下列串通投标行为:（一）投标者之间相互约定，一致抬高或者压低投标报价;（二）投标者之间相互约定，在招标项目中轮流以高价位或者低价位中标;（三）投标者之间先进行内部竞价，内定中标人，然后再参加投标;（四）投标者之间其他串通投标行为。
逐项禁令核对
-/
def check_edfff2d48ad5_21 : Rule := ⟨.prohibition, "投标者不得从事下列串通投标行为:", ["投标者之间相互约定，一致抬高或者压低投标报价", "投标者之间相互约定，在招标项目中轮流以高价位或者低价位中标", "投标者之间先进行内部竞价，内定中标人，然后再参加投标", "投标者之间其他串通投标行为"]⟩
theorem rule_edfff2d48ad5_21 (e : Evidence) (k : Nat) (s : String) (h : check_edfff2d48ad5_21.items[k]? = some s) :
    (review check_edfff2d48ad5_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_edfff2d48ad5_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_edfff2d48ad5_21 e k s h, applicable check_edfff2d48ad5_21 e k s h⟩
example : probes check_edfff2d48ad5_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三十四条（节选）　电力监督检查人员进行反窃电监督检查时，可以行使下列职权：（一）进入供电企业或者用电户的供用电现场进行检查；（二）查阅、复制有关资料；（三）调查、询问当事人或者证人；（四）采用录音、录相、拍照等手段收集证据；（五）对涉嫌窃电的工具、装置和有关资料先行登记保存。
逐项职权核对
-/
def check_ad98c66443ab_34 : Rule := ⟨.power, "电力监督检查人员进行反窃电监督检查时，可以行使下列职权：", ["进入供电企业或者用电户的供用电现场进行检查", "查阅、复制有关资料", "调查、询问当事人或者证人", "采用录音、录相、拍照等手段收集证据", "对涉嫌窃电的工具、装置和有关资料先行登记保存"]⟩
theorem rule_ad98c66443ab_34 (e : Evidence) (k : Nat) (s : String) (h : check_ad98c66443ab_34.items[k]? = some s) :
    (review check_ad98c66443ab_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ad98c66443ab_34 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_ad98c66443ab_34 e k s h, applicable check_ad98c66443ab_34 e k s h⟩
example : probes check_ad98c66443ab_34 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_84ad85b43a94_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_84ad85b43a94_7 (e : Evidence) (k : Nat) (s : String) (h : check_84ad85b43a94_7.items[k]? = some s) :
    (review check_84ad85b43a94_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_84ad85b43a94_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_84ad85b43a94_7 e k s h, applicable check_84ad85b43a94_7 e k s h⟩
example : probes check_84ad85b43a94_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十条（节选）　县级以上人民政府应当采取措施，推动社会力量依法开展下列居家和社区养老服务：（一）利用居住区附近的闲置设施开展服务；（二）支持家政、物业等市场主体为老年人提供多层次、多样化服务；（三）倡导政府及其组成部门、直属机构、人民团体、企业事业单位和社会组织开放所属场所，为老年人提供就餐、娱乐、健身等服务；（四）探索建立志愿养老服务信息系统，运用互联网、云计算、大数据、区块链、人工智能等现代化技术自动匹配、对接居家和社区养老服务，并记录志愿者服务时间和项目。
逐项履行核对
-/
def check_fce799a30c2e_20 : Rule := ⟨.duty, "县级以上人民政府应当采取措施，推动社会力量依法开展下列居家和社区养老服务：", ["利用居住区附近的闲置设施开展服务", "支持家政、物业等市场主体为老年人提供多层次、多样化服务", "倡导政府及其组成部门、直属机构、人民团体、企业事业单位和社会组织开放所属场所，为老年人提供就餐、娱乐、健身等服务", "探索建立志愿养老服务信息系统，运用互联网、云计算、大数据、区块链、人工智能等现代化技术自动匹配、对接居家和社区养老服务，并记录志愿者服务时间和项目"]⟩
theorem rule_fce799a30c2e_20 (e : Evidence) (k : Nat) (s : String) (h : check_fce799a30c2e_20.items[k]? = some s) :
    (review check_fce799a30c2e_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fce799a30c2e_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fce799a30c2e_20 e k s h, applicable check_fce799a30c2e_20 e k s h⟩
example : probes check_fce799a30c2e_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第四十一条（节选）　县级以上人民政府民政部门以及其他有关部门依法对居家和社区养老服务组织和个人实施监督检查，可以采取下列措施：（一）向居家和社区养老服务组织和个人及其工作人员了解情况；（二）进入涉嫌欺老、虐老等违法的居家和社区养老服务组织进行现场检查；（三）查阅或者复制有关合同、票据、账簿以及其他有关资料。
逐项权限核对
-/
def check_fce799a30c2e_41 : Rule := ⟨.option, "县级以上人民政府民政部门以及其他有关部门依法对居家和社区养老服务组织和个人实施监督检查，可以采取下列措施：", ["向居家和社区养老服务组织和个人及其工作人员了解情况", "进入涉嫌欺老、虐老等违法的居家和社区养老服务组织进行现场检查", "查阅或者复制有关合同、票据、账簿以及其他有关资料"]⟩
theorem rule_fce799a30c2e_41 (e : Evidence) (k : Nat) (s : String) (h : check_fce799a30c2e_41.items[k]? = some s) :
    (review check_fce799a30c2e_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fce799a30c2e_41 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_fce799a30c2e_41 e k s h, applicable check_fce799a30c2e_41 e k s h⟩
example : probes check_fce799a30c2e_41 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第十二条（节选）　发包人不得有下列违法发包行为：（一）将工程发包给个人或者不具备相应资质条件的单位；（二）依法必须招标发包而未招标或者未按照法定招标程序发包；（三）将应当由一个承包人完成的单位工程支解成若干部分发包给数个承包人；（四）法律、行政法规规定的其他行为。
逐项禁令核对
-/
def check_ad3088d52116_12 : Rule := ⟨.prohibition, "发包人不得有下列违法发包行为：", ["将工程发包给个人或者不具备相应资质条件的单位", "依法必须招标发包而未招标或者未按照法定招标程序发包", "将应当由一个承包人完成的单位工程支解成若干部分发包给数个承包人", "法律、行政法规规定的其他行为"]⟩
theorem rule_ad3088d52116_12 (e : Evidence) (k : Nat) (s : String) (h : check_ad3088d52116_12.items[k]? = some s) :
    (review check_ad3088d52116_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ad3088d52116_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ad3088d52116_12 e k s h, applicable check_ad3088d52116_12 e k s h⟩
example : probes check_ad3088d52116_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第十三条（节选）　承包人不得有下列转包行为：（一）将其承包的全部工程转包给第三人；（二）将其承包的全部工程支解以后以分包的名义分别转包给第三人；（三）国家明确规定应当认定为转包的行为；（四）法律、行政法规规定的其他行为。
逐项禁令核对
-/
def check_ad3088d52116_13 : Rule := ⟨.prohibition, "承包人不得有下列转包行为：", ["将其承包的全部工程转包给第三人", "将其承包的全部工程支解以后以分包的名义分别转包给第三人", "国家明确规定应当认定为转包的行为", "法律、行政法规规定的其他行为"]⟩
theorem rule_ad3088d52116_13 (e : Evidence) (k : Nat) (s : String) (h : check_ad3088d52116_13.items[k]? = some s) :
    (review check_ad3088d52116_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ad3088d52116_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ad3088d52116_13 e k s h, applicable check_ad3088d52116_13 e k s h⟩
example : probes check_ad3088d52116_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第五条（节选）　工程质量监督机构履行下列职责：（一）贯彻有关建设工程质量方面的法律、法规；（二）执行国家和省有关建设工程质量方面的规范、标准；（三）对建设工程质量责任主体的质量行为实施监督；（四）对下级工程质量监督机构实行层级监督和业务指导；（五）组织建设工程质量执法检查；（六）巡查、抽查建设工程实体质量；（七）参与建设工程质量事故处理；（八）调解在建建设工程和保修期内的建设工程质量纠纷，受理对建设工程质量的投诉;（九）监督建设工程竣工验收活动，办理建设工程竣工验收备案手续。
逐项分工核对
-/
def check_751d72f078e2_5 : Rule := ⟨.responsibility, "工程质量监督机构履行下列职责：", ["贯彻有关建设工程质量方面的法律、法规", "执行国家和省有关建设工程质量方面的规范、标准", "对建设工程质量责任主体的质量行为实施监督", "对下级工程质量监督机构实行层级监督和业务指导", "组织建设工程质量执法检查", "巡查、抽查建设工程实体质量", "参与建设工程质量事故处理", "调解在建建设工程和保修期内的建设工程质量纠纷，受理对建设工程质量的投诉", "监督建设工程竣工验收活动，办理建设工程竣工验收备案手续"]⟩
theorem rule_751d72f078e2_5 (e : Evidence) (k : Nat) (s : String) (h : check_751d72f078e2_5.items[k]? = some s) :
    (review check_751d72f078e2_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_751d72f078e2_5 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_751d72f078e2_5 e k s h, applicable check_751d72f078e2_5 e k s h⟩
example : probes check_751d72f078e2_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十四条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿参与与其自身能力相适应的志愿服务活动；（三）获知所参与志愿服务活动的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险；（四）参加与志愿服务有关的知识、技能和安全教育培训；（五）获得所参与志愿服务活动的必要物质条件和安全保障；（六）无偿获得志愿服务记录证明；（七）对志愿服务工作提出意见和建议；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_73d48fc7b4ed_14 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿参与与其自身能力相适应的志愿服务活动", "获知所参与志愿服务活动的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险", "参加与志愿服务有关的知识、技能和安全教育培训", "获得所参与志愿服务活动的必要物质条件和安全保障", "无偿获得志愿服务记录证明", "对志愿服务工作提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_73d48fc7b4ed_14 (e : Evidence) (k : Nat) (s : String) (h : check_73d48fc7b4ed_14.items[k]? = some s) :
    (review check_73d48fc7b4ed_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_73d48fc7b4ed_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_73d48fc7b4ed_14 e k s h, applicable check_73d48fc7b4ed_14 e k s h⟩
example : probes check_73d48fc7b4ed_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十七条（节选）　县级以上教育督导机构实施教育督导，可以行使下列职权：（一）查阅、复制财务账目和与教育督导有关的其他文件、资料；（二）要求被督导单位就督导事项有关问题作出说明；（三）就督导事项有关问题开展调查；（四）督促被督导单位进行问题整改，对被督导单位的整改情况进行监督、检查；（五）向有关人民政府或者主管部门提出对被督导单位或者其相关负责人给予奖惩的建议；（六）对教育评估监测活动进行监管；（七）指导学校开展自我督导活动，优化学校内部治理；（八）组织社会公众以及有关组织参与督导活动；（九）法律、法规、规章规定的其他职权。
逐项职权核对
-/
def check_48947e66ee34_27 : Rule := ⟨.power, "县级以上教育督导机构实施教育督导，可以行使下列职权：", ["查阅、复制财务账目和与教育督导有关的其他文件、资料", "要求被督导单位就督导事项有关问题作出说明", "就督导事项有关问题开展调查", "督促被督导单位进行问题整改，对被督导单位的整改情况进行监督、检查", "向有关人民政府或者主管部门提出对被督导单位或者其相关负责人给予奖惩的建议", "对教育评估监测活动进行监管", "指导学校开展自我督导活动，优化学校内部治理", "组织社会公众以及有关组织参与督导活动", "法律、法规、规章规定的其他职权"]⟩
theorem rule_48947e66ee34_27 (e : Evidence) (k : Nat) (s : String) (h : check_48947e66ee34_27.items[k]? = some s) :
    (review check_48947e66ee34_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_48947e66ee34_27 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_48947e66ee34_27 e k s h, applicable check_48947e66ee34_27 e k s h⟩
example : probes check_48947e66ee34_27 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十三条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理，协助符合经济困难条件的未成年人、重度残疾人、计划生育特殊家庭老年人立案；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_f3f7af0b30d0_13 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理，协助符合经济困难条件的未成年人、重度残疾人、计划生育特殊家庭老年人立案", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_f3f7af0b30d0_13 (e : Evidence) (k : Nat) (s : String) (h : check_f3f7af0b30d0_13.items[k]? = some s) :
    (review check_f3f7af0b30d0_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f3f7af0b30d0_13 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_f3f7af0b30d0_13 e k s h, applicable check_f3f7af0b30d0_13 e k s h⟩
example : probes check_f3f7af0b30d0_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十三条（节选）　公众聚集场所的电梯使用单位，应当在人流高峰期设置专人开展下列工作：（一）宣传安全乘梯知识；（二）引导乘客文明有序乘梯；（三）劝阻影响电梯安全运行的不良行为；（四）及时处理突发事件。
逐项履行核对
-/
def check_d706d33accc0_23 : Rule := ⟨.duty, "公众聚集场所的电梯使用单位，应当在人流高峰期设置专人开展下列工作：", ["宣传安全乘梯知识", "引导乘客文明有序乘梯", "劝阻影响电梯安全运行的不良行为", "及时处理突发事件"]⟩
theorem rule_d706d33accc0_23 (e : Evidence) (k : Nat) (s : String) (h : check_d706d33accc0_23.items[k]? = some s) :
    (review check_d706d33accc0_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d706d33accc0_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d706d33accc0_23 e k s h, applicable check_d706d33accc0_23 e k s h⟩
example : probes check_d706d33accc0_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三条（节选）　社会矛盾纠纷多元化解应当遵循下列原则：（一）不违背法律、法规，遵循公序良俗，诚实信用，不得损害国家利益、社会公共利益和他人合法权益；（二）和解、调解优先，多种纠纷化解途径有机衔接；（三）坚持政府主导、综合治理部门协调、司法指导、部门联动和社会参与，及时、就地化解矛盾纠纷;（四）坚持属地管理和谁主管谁负责相结合，坚持预防和化解相结合。
逐项履行核对
-/
def check_982cf178c284_3 : Rule := ⟨.duty, "社会矛盾纠纷多元化解应当遵循下列原则：", ["不违背法律、法规，遵循公序良俗，诚实信用，不得损害国家利益、社会公共利益和他人合法权益", "和解、调解优先，多种纠纷化解途径有机衔接", "坚持政府主导、综合治理部门协调、司法指导、部门联动和社会参与，及时、就地化解矛盾纠纷", "坚持属地管理和谁主管谁负责相结合，坚持预防和化解相结合"]⟩
theorem rule_982cf178c284_3 (e : Evidence) (k : Nat) (s : String) (h : check_982cf178c284_3.items[k]? = some s) :
    (review check_982cf178c284_3 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_982cf178c284_3 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_982cf178c284_3 e k s h, applicable check_982cf178c284_3 e k s h⟩
example : probes check_982cf178c284_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四条（节选）　当事人在纠纷化解活动中享有下列权利：（一）依法自愿选择纠纷化解途径；（二）自主表达真实意愿；（三）自愿达成协议，不受胁迫。
逐项权利核对
-/
def check_982cf178c284_4 : Rule := ⟨.right, "当事人在纠纷化解活动中享有下列权利：", ["依法自愿选择纠纷化解途径", "自主表达真实意愿", "自愿达成协议，不受胁迫"]⟩
theorem rule_982cf178c284_4 (e : Evidence) (k : Nat) (s : String) (h : check_982cf178c284_4.items[k]? = some s) :
    (review check_982cf178c284_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_982cf178c284_4 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_982cf178c284_4 e k s h, applicable check_982cf178c284_4 e k s h⟩
example : probes check_982cf178c284_4 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十八条（节选）　县级以上人民政府应当组织开展下列耕地基础设施建设：（一）农田水利以及水土保持设施；（二）田间道路；（三）田间用电设施；（四）农田监测设施；（五）植物保护设施；（六）农田机械临时存放设施；（七）其他有利于保护耕地和提高耕地质量的相关配套基础设施。
逐项履行核对
-/
def check_cb770fcd9e39_18 : Rule := ⟨.duty, "县级以上人民政府应当组织开展下列耕地基础设施建设：", ["农田水利以及水土保持设施", "田间道路", "田间用电设施", "农田监测设施", "植物保护设施", "农田机械临时存放设施", "其他有利于保护耕地和提高耕地质量的相关配套基础设施"]⟩
theorem rule_cb770fcd9e39_18 (e : Evidence) (k : Nat) (s : String) (h : check_cb770fcd9e39_18.items[k]? = some s) :
    (review check_cb770fcd9e39_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cb770fcd9e39_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cb770fcd9e39_18 e k s h, applicable check_cb770fcd9e39_18 e k s h⟩
example : probes check_cb770fcd9e39_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第十三条（节选）　行政机关应当在办公场所、办理场所和有关政府网站公开下列行政许可信息：（一）事项名称、设定依据、数量、受理和决定机关；（二）条件、材料、程序、期限及依据；（三）收费标准、定期检验周期及依据；（四）咨询和投诉方式；（五）其他依照法律、法规和国家有关规定应当公开的信息。
逐项履行核对
-/
def check_5c0b07f7e66c_13 : Rule := ⟨.duty, "行政机关应当在办公场所、办理场所和有关政府网站公开下列行政许可信息：", ["事项名称、设定依据、数量、受理和决定机关", "条件、材料、程序、期限及依据", "收费标准、定期检验周期及依据", "咨询和投诉方式", "其他依照法律、法规和国家有关规定应当公开的信息"]⟩
theorem rule_5c0b07f7e66c_13 (e : Evidence) (k : Nat) (s : String) (h : check_5c0b07f7e66c_13.items[k]? = some s) :
    (review check_5c0b07f7e66c_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5c0b07f7e66c_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5c0b07f7e66c_13 e k s h, applicable check_5c0b07f7e66c_13 e k s h⟩
example : probes check_5c0b07f7e66c_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第五十四条（节选）　用于租赁的车辆应当符合下列要求:（一）车辆号牌、行驶证齐全有效;（二）已按照国家规定办理相应的保险;（三）随车配备有效的车用灭火器、故障车警示标志牌和必要的维修工具；（四）八座以下（含驾驶员）。
逐项履行核对
-/
def check_12453068b92d_54 : Rule := ⟨.duty, "用于租赁的车辆应当符合下列要求:", ["车辆号牌、行驶证齐全有效", "已按照国家规定办理相应的保险", "随车配备有效的车用灭火器、故障车警示标志牌和必要的维修工具", "八座以下（含驾驶员）"]⟩
theorem rule_12453068b92d_54 (e : Evidence) (k : Nat) (s : String) (h : check_12453068b92d_54.items[k]? = some s) :
    (review check_12453068b92d_54 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_12453068b92d_54 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_12453068b92d_54 e k s h, applicable check_12453068b92d_54 e k s h⟩
example : probes check_12453068b92d_54 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第十九条（节选）　代表性传承人享有下列权利：（一）开展传艺、技艺展示、艺术创作、讲学及学术研究等活动；（二）获得传承、传播工作或者开展相关活动的报酬；（三）提出非物质文化遗产保护工作的意见、建议；（四）开展传承活动有困难的，可以向文化主管部门申请扶持；（五）其他与代表性项目保护相关的权利。
逐项权利核对
-/
def check_6ca64c738f2d_19 : Rule := ⟨.right, "代表性传承人享有下列权利：", ["开展传艺、技艺展示、艺术创作、讲学及学术研究等活动", "获得传承、传播工作或者开展相关活动的报酬", "提出非物质文化遗产保护工作的意见、建议", "开展传承活动有困难的，可以向文化主管部门申请扶持", "其他与代表性项目保护相关的权利"]⟩
theorem rule_6ca64c738f2d_19 (e : Evidence) (k : Nat) (s : String) (h : check_6ca64c738f2d_19.items[k]? = some s) :
    (review check_6ca64c738f2d_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ca64c738f2d_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6ca64c738f2d_19 e k s h, applicable check_6ca64c738f2d_19 e k s h⟩
example : probes check_6ca64c738f2d_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十四条（节选）　预算草案初步方案应当包括下列内容:（一）上一年预算执行基本情况；（二）政府债务情况；（三）预算的指导思想、编制原则、政策要求；（四）预算收入预测情况；（五）支出预算总量与结构基本情况；（六）重点支出和重大投资项目安排情况；（七）上级转移支付和对下级转移支付提前告知情况；（八）本级人民代表大会常务委员会或者乡级人民代表大会主席团要求的其他内容。
逐项履行核对
-/
def check_8cc466d56f62_14 : Rule := ⟨.duty, "预算草案初步方案应当包括下列内容:", ["上一年预算执行基本情况", "政府债务情况", "预算的指导思想、编制原则、政策要求", "预算收入预测情况", "支出预算总量与结构基本情况", "重点支出和重大投资项目安排情况", "上级转移支付和对下级转移支付提前告知情况", "本级人民代表大会常务委员会或者乡级人民代表大会主席团要求的其他内容"]⟩
theorem rule_8cc466d56f62_14 (e : Evidence) (k : Nat) (s : String) (h : check_8cc466d56f62_14.items[k]? = some s) :
    (review check_8cc466d56f62_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8cc466d56f62_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8cc466d56f62_14 e k s h, applicable check_8cc466d56f62_14 e k s h⟩
example : probes check_8cc466d56f62_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十八条（节选）　县级以上人民代表大会应当加强对部门预算草案的审查，重点审查下列内容：（一）将部门各项收支全部编入预算的情况；（二）部门预算落实党中央相关重大方针政策和决策部署的情况，项目支出预算与支出政策的衔接匹配情况；（三）部门重点支出、重大项目绩效目标设立及其科学性、合理性情况，绩效评价结果与预算安排及政策调整有机衔接的情况；（四）部门基本支出预算按照定员定额编制、满足部门履行职能需要的情况；（五）项目库建设情况，项目支出预算实行项目标准化管理的情况；（六）部门上年结转资金构成及其与年度预算统筹使用情况；（七）其他与部门预算有关的重要情况。
逐项履行核对
-/
def check_8cc466d56f62_18 : Rule := ⟨.duty, "县级以上人民代表大会应当加强对部门预算草案的审查，重点审查下列内容：", ["将部门各项收支全部编入预算的情况", "部门预算落实党中央相关重大方针政策和决策部署的情况，项目支出预算与支出政策的衔接匹配情况", "部门重点支出、重大项目绩效目标设立及其科学性、合理性情况，绩效评价结果与预算安排及政策调整有机衔接的情况", "部门基本支出预算按照定员定额编制、满足部门履行职能需要的情况", "项目库建设情况，项目支出预算实行项目标准化管理的情况", "部门上年结转资金构成及其与年度预算统筹使用情况", "其他与部门预算有关的重要情况"]⟩
theorem rule_8cc466d56f62_18 (e : Evidence) (k : Nat) (s : String) (h : check_8cc466d56f62_18.items[k]? = some s) :
    (review check_8cc466d56f62_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8cc466d56f62_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8cc466d56f62_18 e k s h, applicable check_8cc466d56f62_18 e k s h⟩
example : probes check_8cc466d56f62_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十条（节选）　车辆通过高速公路收费站时，不得有下列妨碍高速公路交费通行秩序的行为：（一）逃交、少交、拒交车辆通行费；（二）调换或者使用伪造的高速公路通行凭证；（三）强行冲闯高速公路收费站；（四）故意堵塞高速公路收费道口；（五）侮辱、威胁、殴打高速公路收费人员；（六）以各种非法方式妨碍计量器具正常计重或者干扰联网收费系统正常运行；（七）其他妨碍高速公路交费通行秩序的行为。
逐项禁令核对
-/
def check_41a05fc83c29_20 : Rule := ⟨.prohibition, "车辆通过高速公路收费站时，不得有下列妨碍高速公路交费通行秩序的行为：", ["逃交、少交、拒交车辆通行费", "调换或者使用伪造的高速公路通行凭证", "强行冲闯高速公路收费站", "故意堵塞高速公路收费道口", "侮辱、威胁、殴打高速公路收费人员", "以各种非法方式妨碍计量器具正常计重或者干扰联网收费系统正常运行", "其他妨碍高速公路交费通行秩序的行为"]⟩
theorem rule_41a05fc83c29_20 (e : Evidence) (k : Nat) (s : String) (h : check_41a05fc83c29_20.items[k]? = some s) :
    (review check_41a05fc83c29_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_41a05fc83c29_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_41a05fc83c29_20 e k s h, applicable check_41a05fc83c29_20 e k s h⟩
example : probes check_41a05fc83c29_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
