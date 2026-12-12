import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第十一条（节选）　禁止下列损害引黄工程设施的行为:（一）侵占、拆除、损毁工程设施;（二）移动、覆盖、涂改、损毁标志物;（三）在专用输电、通信线路上架线和接线。
逐项禁令核对
-/
def check_8e94426cd2ad_11 : Rule := ⟨.prohibition, "禁止下列损害引黄工程设施的行为:", ["侵占、拆除、损毁工程设施", "移动、覆盖、涂改、损毁标志物", "在专用输电、通信线路上架线和接线"]⟩
theorem rule_8e94426cd2ad_11 (e : Evidence) (k : Nat) (s : String) (h : check_8e94426cd2ad_11.items[k]? = some s) :
    (review check_8e94426cd2ad_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8e94426cd2ad_11 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8e94426cd2ad_11 e k s h, applicable check_8e94426cd2ad_11 e k s h⟩
example : probes check_8e94426cd2ad_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第八条（节选）　设立人才中介服务机构应当具备下列条件:（一）有规范的名称、明确的业务范围、健全的工作章程和管理制度;（二）有与业务规模相适应的固定场所和设施;（三）有不少于10万元的注册资金和不少于5万元的人才中介服务保证金;（四）有5名以上具有专科以上高等学历，并取得省级以上人民政府人事行政部门颁发的人才中介服务资格证的专职工作人员;（五）能够独立承担民事责任;（六）法律、法规规定的其他条件。
逐项履行核对
-/
def check_e0cc60f4ad96_8 : Rule := ⟨.duty, "设立人才中介服务机构应当具备下列条件:", ["有规范的名称、明确的业务范围、健全的工作章程和管理制度", "有与业务规模相适应的固定场所和设施", "有不少于10万元的注册资金和不少于5万元的人才中介服务保证金", "有5名以上具有专科以上高等学历，并取得省级以上人民政府人事行政部门颁发的人才中介服务资格证的专职工作人员", "能够独立承担民事责任", "法律、法规规定的其他条件"]⟩
theorem rule_e0cc60f4ad96_8 (e : Evidence) (k : Nat) (s : String) (h : check_e0cc60f4ad96_8.items[k]? = some s) :
    (review check_e0cc60f4ad96_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e0cc60f4ad96_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e0cc60f4ad96_8 e k s h, applicable check_e0cc60f4ad96_8 e k s h⟩
example : probes check_e0cc60f4ad96_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十四条（节选）　举办人才交流会应当具备下列条件:（一）持有人才中介服务许可证，并符合其业务范围;（二）有与人才交流会规模相适应的场所、工作人员和服务设施;（三）有完善的组织方案和安全保障措施。
逐项履行核对
-/
def check_e0cc60f4ad96_24 : Rule := ⟨.duty, "举办人才交流会应当具备下列条件:", ["持有人才中介服务许可证，并符合其业务范围", "有与人才交流会规模相适应的场所、工作人员和服务设施", "有完善的组织方案和安全保障措施"]⟩
theorem rule_e0cc60f4ad96_24 (e : Evidence) (k : Nat) (s : String) (h : check_e0cc60f4ad96_24.items[k]? = some s) :
    (review check_e0cc60f4ad96_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e0cc60f4ad96_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e0cc60f4ad96_24 e k s h, applicable check_e0cc60f4ad96_24 e k s h⟩
example : probes check_e0cc60f4ad96_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三十条（节选）　用人单位在招聘人才时不得有下列行为:（一）发布虚假的招聘信息;（二）向应聘人员收取报名费、保证金、押金等费用;（三）扣押应聘人员的身份证、毕业证、学位证、资格证等证件;（四）泄露应聘人员的隐私，丢弃其个人资料;（五）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_e0cc60f4ad96_30 : Rule := ⟨.prohibition, "用人单位在招聘人才时不得有下列行为:", ["发布虚假的招聘信息", "向应聘人员收取报名费、保证金、押金等费用", "扣押应聘人员的身份证、毕业证、学位证、资格证等证件", "泄露应聘人员的隐私，丢弃其个人资料", "法律、法规禁止的其他行为"]⟩
theorem rule_e0cc60f4ad96_30 (e : Evidence) (k : Nat) (s : String) (h : check_e0cc60f4ad96_30.items[k]? = some s) :
    (review check_e0cc60f4ad96_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e0cc60f4ad96_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e0cc60f4ad96_30 e k s h, applicable check_e0cc60f4ad96_30 e k s h⟩
example : probes check_e0cc60f4ad96_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第五条（节选）　省人民代表大会各专门委员会、常务委员会各工作机构和办事机构应当树立为代表服务的意识，按照本机构的职责和建设代表机关的要求，为代表议案的提出和处理提供下列服务保障：（一）主动联系代表参与调研、座谈会、征求意见会、论证会等活动，协助代表提出议案；（二）按照职责分工处理代表议案，提出审议或者处理意见；（三）确定处理议案的负责人，对负责处理的议案，负责人应当与代表面对面沟通，听取意见；（四）其他服务保障工作。
逐项履行核对
-/
def check_fdab52b8d9b8_5 : Rule := ⟨.duty, "省人民代表大会各专门委员会、常务委员会各工作机构和办事机构应当树立为代表服务的意识，按照本机构的职责和建设代表机关的要求，为代表议案的提出和处理提供下列服务保障：", ["主动联系代表参与调研、座谈会、征求意见会、论证会等活动，协助代表提出议案", "按照职责分工处理代表议案，提出审议或者处理意见", "确定处理议案的负责人，对负责处理的议案，负责人应当与代表面对面沟通，听取意见", "其他服务保障工作"]⟩
theorem rule_fdab52b8d9b8_5 (e : Evidence) (k : Nat) (s : String) (h : check_fdab52b8d9b8_5.items[k]? = some s) :
    (review check_fdab52b8d9b8_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fdab52b8d9b8_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fdab52b8d9b8_5 e k s h, applicable check_fdab52b8d9b8_5 e k s h⟩
example : probes check_fdab52b8d9b8_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十一条（节选）　企业应当依法承担社会责任，履行下列义务:（一）遵守法律、法规、规章和依法制定的企业章程;（二）遵守社会公德、商业道德、市场信用，依法纳税;（三）保护环境、节约资源和能源;（四）依法与职工签订劳动合同，为职工办理社会保险，加强劳动保护，加强安全生产管理，保障职工的合法权益;（五）向社会提供合格的商品和服务，公平竞争，不得扰乱市场秩序，不得损害社会公共利益。
逐项履行核对
-/
def check_375bd5577111_11 : Rule := ⟨.duty, "企业应当依法承担社会责任，履行下列义务:", ["遵守法律、法规、规章和依法制定的企业章程", "遵守社会公德、商业道德、市场信用，依法纳税", "保护环境、节约资源和能源", "依法与职工签订劳动合同，为职工办理社会保险，加强劳动保护，加强安全生产管理，保障职工的合法权益", "向社会提供合格的商品和服务，公平竞争，不得扰乱市场秩序，不得损害社会公共利益"]⟩
theorem rule_375bd5577111_11 (e : Evidence) (k : Nat) (s : String) (h : check_375bd5577111_11.items[k]? = some s) :
    (review check_375bd5577111_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_375bd5577111_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_375bd5577111_11 e k s h, applicable check_375bd5577111_11 e k s h⟩
example : probes check_375bd5577111_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十二条（节选）　任何组织和个人不得有下列侵害企业合法权益的行为:（一）违法收费、集资、罚款、没收财物;（二）违法暂扣或者吊销许可证、执照;（三）向企业摊派、索要赞助，无偿占用企业的财物，在企业报销各种费用;（四）强制企业参加不必要的学术研讨、培训、考核、评比和协会、学会、研究会等;（五）强制企业刊登广告、订购报刊、进行有偿新闻报道，强制企业购买指定产品、接受指定服务等;（六）非因法定事由，中断供电、供水、供气、供热;（七）其他侵害企业合法权益的行为。
逐项禁令核对
-/
def check_375bd5577111_12 : Rule := ⟨.prohibition, "任何组织和个人不得有下列侵害企业合法权益的行为:", ["违法收费、集资、罚款、没收财物", "违法暂扣或者吊销许可证、执照", "向企业摊派、索要赞助，无偿占用企业的财物，在企业报销各种费用", "强制企业参加不必要的学术研讨、培训、考核、评比和协会、学会、研究会等", "强制企业刊登广告、订购报刊、进行有偿新闻报道，强制企业购买指定产品、接受指定服务等", "非因法定事由，中断供电、供水、供气、供热", "其他侵害企业合法权益的行为"]⟩
theorem rule_375bd5577111_12 (e : Evidence) (k : Nat) (s : String) (h : check_375bd5577111_12.items[k]? = some s) :
    (review check_375bd5577111_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_375bd5577111_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_375bd5577111_12 e k s h, applicable check_375bd5577111_12 e k s h⟩
example : probes check_375bd5577111_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十三条（节选）　职工代表享有下列权利:（一）在职工（代表）大会上有选举权、被选举权和表决权;（二）参加职工（代表）大会及其工作机构组织的民主管理活动;（三）因参加职工（代表）大会及其工作机构组织的活动而占用生产或者工作时间时，按照正常出勤对待，享受应得待遇。
逐项权利核对
-/
def check_eae9ad3893a9_13 : Rule := ⟨.right, "职工代表享有下列权利:", ["在职工（代表）大会上有选举权、被选举权和表决权", "参加职工（代表）大会及其工作机构组织的民主管理活动", "因参加职工（代表）大会及其工作机构组织的活动而占用生产或者工作时间时，按照正常出勤对待，享受应得待遇"]⟩
theorem rule_eae9ad3893a9_13 (e : Evidence) (k : Nat) (s : String) (h : check_eae9ad3893a9_13.items[k]? = some s) :
    (review check_eae9ad3893a9_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_eae9ad3893a9_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_eae9ad3893a9_13 e k s h, applicable check_eae9ad3893a9_13 e k s h⟩
example : probes check_eae9ad3893a9_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十四条（节选）　职工代表应当履行下列义务:（一）学习并模范遵守法律、法规、政策、企业的规章制度，提高自身素质和参与企业民主管理的能力;（二）密切联系职工，代表职工利益，反映职工的意见和要求;（三）每年向本选区职工述职，并接受评议;（四）认真执行职工（代表）大会的决议，完成职工（代表）大会交付的任务。
逐项履行核对
-/
def check_eae9ad3893a9_14 : Rule := ⟨.duty, "职工代表应当履行下列义务:", ["学习并模范遵守法律、法规、政策、企业的规章制度，提高自身素质和参与企业民主管理的能力", "密切联系职工，代表职工利益，反映职工的意见和要求", "每年向本选区职工述职，并接受评议", "认真执行职工（代表）大会的决议，完成职工（代表）大会交付的任务"]⟩
theorem rule_eae9ad3893a9_14 (e : Evidence) (k : Nat) (s : String) (h : check_eae9ad3893a9_14.items[k]? = some s) :
    (review check_eae9ad3893a9_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_eae9ad3893a9_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_eae9ad3893a9_14 e k s h, applicable check_eae9ad3893a9_14 e k s h⟩
example : probes check_eae9ad3893a9_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十六条（节选）　各级人民政府和有关部门及其工作人员不得有下列损害营商环境、侵害市场主体合法权益的行为：（一）滥用权力袒护有关市场主体进行不正当竞争；（二）未按照规定落实对市场主体的优惠政策；（三）强制市场主体购买指定商品，接受指定服务；（四）强制市场主体无偿或者廉价提供商品、劳务或者技术；（五）强制市场主体接受法律、法规规定之外的有偿培训；（六）借用管理和服务对象的财物；（七）要求市场主体接受有偿宣传，征订报刊、图书、音像资料等；（八）要求市场主体为其他单位和个人提供借款或者担保；（九）向市场主体摊派、索要赞助或者强制市场主体捐赠捐献、参加商业保险；（十）侵犯市场主体知识产权或者泄露涉及市场主体商业秘密的信息；（十一）其他损害营商环境、侵害市场主体合法权益的行为。
逐项禁令核对
-/
def check_1d01b2bea735_56 : Rule := ⟨.prohibition, "各级人民政府和有关部门及其工作人员不得有下列损害营商环境、侵害市场主体合法权益的行为：", ["滥用权力袒护有关市场主体进行不正当竞争", "未按照规定落实对市场主体的优惠政策", "强制市场主体购买指定商品，接受指定服务", "强制市场主体无偿或者廉价提供商品、劳务或者技术", "强制市场主体接受法律、法规规定之外的有偿培训", "借用管理和服务对象的财物", "要求市场主体接受有偿宣传，征订报刊、图书、音像资料等", "要求市场主体为其他单位和个人提供借款或者担保", "向市场主体摊派、索要赞助或者强制市场主体捐赠捐献、参加商业保险", "侵犯市场主体知识产权或者泄露涉及市场主体商业秘密的信息", "其他损害营商环境、侵害市场主体合法权益的行为"]⟩
theorem rule_1d01b2bea735_56 (e : Evidence) (k : Nat) (s : String) (h : check_1d01b2bea735_56.items[k]? = some s) :
    (review check_1d01b2bea735_56 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1d01b2bea735_56 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1d01b2bea735_56 e k s h, applicable check_1d01b2bea735_56 e k s h⟩
example : probes check_1d01b2bea735_56 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十九条（节选）　公共图书馆应当免费向公众提供下列服务：（一）文献信息的查询、咨询、借阅；（二）阅览室、自习室等公共空间设施场地的开放；（三）公益讲座、阅读推广、培训、展览等社会教育活动；（四）提供饮用水、无线网络接入等便民服务；（五）国家和省规定的其他服务。
逐项履行核对
-/
def check_64d1420e8d2b_29 : Rule := ⟨.duty, "公共图书馆应当免费向公众提供下列服务：", ["文献信息的查询、咨询、借阅", "阅览室、自习室等公共空间设施场地的开放", "公益讲座、阅读推广、培训、展览等社会教育活动", "提供饮用水、无线网络接入等便民服务", "国家和省规定的其他服务"]⟩
theorem rule_64d1420e8d2b_29 (e : Evidence) (k : Nat) (s : String) (h : check_64d1420e8d2b_29.items[k]? = some s) :
    (review check_64d1420e8d2b_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64d1420e8d2b_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_64d1420e8d2b_29 e k s h, applicable check_64d1420e8d2b_29 e k s h⟩
example : probes check_64d1420e8d2b_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十六条（节选）　任何单位和个人不得在历史文化名城、名镇、名村和街区保护范围内从事下列活动：（一）《历史文化名城名镇名村保护条例》第二十四条规定的禁止行为；（二）违反保护规划和当地有关规定的生产经营活动；（三）擅自迁移、拆除景观环境设施；（四）未经许可进行房屋、场所和各项设施建设。
逐项禁令核对
-/
def check_19d203796cb7_36 : Rule := ⟨.prohibition, "任何单位和个人不得在历史文化名城、名镇、名村和街区保护范围内从事下列活动：", ["《历史文化名城名镇名村保护条例》第二十四条规定的禁止行为", "违反保护规划和当地有关规定的生产经营活动", "擅自迁移、拆除景观环境设施", "未经许可进行房屋、场所和各项设施建设"]⟩
theorem rule_19d203796cb7_36 (e : Evidence) (k : Nat) (s : String) (h : check_19d203796cb7_36.items[k]? = some s) :
    (review check_19d203796cb7_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_19d203796cb7_36 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_19d203796cb7_36 e k s h, applicable check_19d203796cb7_36 e k s h⟩
example : probes check_19d203796cb7_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十七条（节选）　任何单位和个人不得对历史建筑有下列行为：（一）非法拆卸、转让历史建筑构件；（二）擅自对历史建筑进行修缮装饰、添加设施等；（三）擅自迁移、拆除历史建筑；（四）在历史建筑上刻划、涂污；（五）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_19d203796cb7_37 : Rule := ⟨.prohibition, "任何单位和个人不得对历史建筑有下列行为：", ["非法拆卸、转让历史建筑构件", "擅自对历史建筑进行修缮装饰、添加设施等", "擅自迁移、拆除历史建筑", "在历史建筑上刻划、涂污", "法律、法规禁止的其他行为"]⟩
theorem rule_19d203796cb7_37 (e : Evidence) (k : Nat) (s : String) (h : check_19d203796cb7_37.items[k]? = some s) :
    (review check_19d203796cb7_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_19d203796cb7_37 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_19d203796cb7_37 e k s h, applicable check_19d203796cb7_37 e k s h⟩
example : probes check_19d203796cb7_37 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第四条（节选）　县级以上人民政府负责地方志工作的机构主管本行政区域的地方志工作，主要履行下列职责:（一）宣传、贯彻、执行有关地方志工作的法律、法规、规章和相关政策;（二）组织、指导、督促和检查地方志工作;（三）拟定地方志工作规划和编纂方案;（四）组织编纂地方志书、地方综合年鉴、地情文献;（五）征集、保存地方志文献和资料;（六）组织整理旧志;（七）开展地方志理论研究;（八）组织开发利用地方志资源;（九）培训地方志编纂人员。
逐项分工核对
-/
def check_9b2b97be4d2e_4 : Rule := ⟨.responsibility, "县级以上人民政府负责地方志工作的机构主管本行政区域的地方志工作，主要履行下列职责:", ["宣传、贯彻、执行有关地方志工作的法律、法规、规章和相关政策", "组织、指导、督促和检查地方志工作", "拟定地方志工作规划和编纂方案", "组织编纂地方志书、地方综合年鉴、地情文献", "征集、保存地方志文献和资料", "组织整理旧志", "开展地方志理论研究", "组织开发利用地方志资源", "培训地方志编纂人员"]⟩
theorem rule_9b2b97be4d2e_4 (e : Evidence) (k : Nat) (s : String) (h : check_9b2b97be4d2e_4.items[k]? = some s) :
    (review check_9b2b97be4d2e_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9b2b97be4d2e_4 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_9b2b97be4d2e_4 e k s h, applicable check_9b2b97be4d2e_4 e k s h⟩
example : probes check_9b2b97be4d2e_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十一条（节选）　以出让方式取得土地使用权的，转让房地产时，应当符合下列条件:（一）按照出让合同约定已经支付全部土地使用权出让金，并取得土地使用权证书;（二）按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的25%以上，属于成片开发土地的，形成工业用地或者其他建设用地条件。
逐项履行核对
-/
def check_f9c337ff9d6b_11 : Rule := ⟨.duty, "以出让方式取得土地使用权的，转让房地产时，应当符合下列条件:", ["按照出让合同约定已经支付全部土地使用权出让金，并取得土地使用权证书", "按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的25%以上，属于成片开发土地的，形成工业用地或者其他建设用地条件"]⟩
theorem rule_f9c337ff9d6b_11 (e : Evidence) (k : Nat) (s : String) (h : check_f9c337ff9d6b_11.items[k]? = some s) :
    (review check_f9c337ff9d6b_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f9c337ff9d6b_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f9c337ff9d6b_11 e k s h, applicable check_f9c337ff9d6b_11 e k s h⟩
example : probes check_f9c337ff9d6b_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）获得依法执行代表职务所需的信息和各项保障；（七）法律规定的其他权利。
逐项权利核对
-/
def check_7c3410b654ad_3 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律规定的其他权利"]⟩
theorem rule_7c3410b654ad_3 (e : Evidence) (k : Nat) (s : String) (h : check_7c3410b654ad_3.items[k]? = some s) :
    (review check_7c3410b654ad_3 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7c3410b654ad_3 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7c3410b654ad_3 e k s h, applicable check_7c3410b654ad_3 e k s h⟩
example : probes check_7c3410b654ad_3 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十一条（节选）　选举工作领导组在选举中履行下列职责:（一）对有选举权的居民进行登记、公布;（二）根据多数居民的意见，公布居民委员会成员候选人名单;（三）规定选举日期，主持召开选举会议;（四）拟定选举办法草案，并提交选举会议;（五）确定选举结果是否有效，公布当选的居民委员会成员名单;（六）整理选举档案，并移交新一届居民委员会保存。
逐项分工核对
-/
def check_01a905e14c02_11 : Rule := ⟨.responsibility, "选举工作领导组在选举中履行下列职责:", ["对有选举权的居民进行登记、公布", "根据多数居民的意见，公布居民委员会成员候选人名单", "规定选举日期，主持召开选举会议", "拟定选举办法草案，并提交选举会议", "确定选举结果是否有效，公布当选的居民委员会成员名单", "整理选举档案，并移交新一届居民委员会保存"]⟩
theorem rule_01a905e14c02_11 (e : Evidence) (k : Nat) (s : String) (h : check_01a905e14c02_11.items[k]? = some s) :
    (review check_01a905e14c02_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_01a905e14c02_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_01a905e14c02_11 e k s h, applicable check_01a905e14c02_11 e k s h⟩
example : probes check_01a905e14c02_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十二条（节选）　对家庭暴力投诉、反映或者求助的处理,实行首接负责制，首接单位应当做好下列工作:（一）劝阻、制止家庭暴力行为,对加害人进行批评教育,告知其可能承担的法律责任;（二）做好登记工作，倾听受害人诉求,抚慰疏导情绪,告知其法律救济途径;（三）优先保护或者予以隔离家庭暴力现场的未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者;（四）协助受害人报案、就医、伤情鉴定、庇护救助等。
逐项履行核对
-/
def check_81c2dab4fc19_12 : Rule := ⟨.duty, "对家庭暴力投诉、反映或者求助的处理,实行首接负责制，首接单位应当做好下列工作:", ["劝阻、制止家庭暴力行为,对加害人进行批评教育,告知其可能承担的法律责任", "做好登记工作，倾听受害人诉求,抚慰疏导情绪,告知其法律救济途径", "优先保护或者予以隔离家庭暴力现场的未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者", "协助受害人报案、就医、伤情鉴定、庇护救助等"]⟩
theorem rule_81c2dab4fc19_12 (e : Evidence) (k : Nat) (s : String) (h : check_81c2dab4fc19_12.items[k]? = some s) :
    (review check_81c2dab4fc19_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_81c2dab4fc19_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_81c2dab4fc19_12 e k s h, applicable check_81c2dab4fc19_12 e k s h⟩
example : probes check_81c2dab4fc19_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第十九条（节选）　公共就业服务机构应当免费为劳动者提供下列服务:（一）就业法律、法规、政策宣传和咨询;（二）职业供求、市场工资指导价位和职业培训信息的发布;（三）职业指导和职业介绍;（四）建立就业困难人员专门台账，组织实施就业援助;（五）就业、失业登记;（六）其他公共就业服务。
逐项履行核对
-/
def check_6a0607183667_19 : Rule := ⟨.duty, "公共就业服务机构应当免费为劳动者提供下列服务:", ["就业法律、法规、政策宣传和咨询", "职业供求、市场工资指导价位和职业培训信息的发布", "职业指导和职业介绍", "建立就业困难人员专门台账，组织实施就业援助", "就业、失业登记", "其他公共就业服务"]⟩
theorem rule_6a0607183667_19 (e : Evidence) (k : Nat) (s : String) (h : check_6a0607183667_19.items[k]? = some s) :
    (review check_6a0607183667_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6a0607183667_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6a0607183667_19 e k s h, applicable check_6a0607183667_19 e k s h⟩
example : probes check_6a0607183667_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十五条（节选）　禁止下列投标人串通投标报价行为:（一）投标人之间相互约定，抬高或者压低投标报价;（二）投标人之间相互约定，分别以高、中、低价位报价;（三）投标人之间进行内部竞价，先内定中标人，再参加投标;（四）投标人之间其他串通投标报价行为。
逐项禁令核对
-/
def check_18b91f7b3923_15 : Rule := ⟨.prohibition, "禁止下列投标人串通投标报价行为:", ["投标人之间相互约定，抬高或者压低投标报价", "投标人之间相互约定，分别以高、中、低价位报价", "投标人之间进行内部竞价，先内定中标人，再参加投标", "投标人之间其他串通投标报价行为"]⟩
theorem rule_18b91f7b3923_15 (e : Evidence) (k : Nat) (s : String) (h : check_18b91f7b3923_15.items[k]? = some s) :
    (review check_18b91f7b3923_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_18b91f7b3923_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_18b91f7b3923_15 e k s h, applicable check_18b91f7b3923_15 e k s h⟩
example : probes check_18b91f7b3923_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第十五条（节选）　古城区内不得擅自进行下列活动：（一）复建、改建、修缮建（构）筑物；（二）拆除历史建筑以外的建（构）筑物；（三）拆除历史建筑中砖雕、石雕、木雕等建筑构件；（四）装修、装饰沿街建筑外立面，占用街巷道路空间、沿街建筑外墙空间和庭院公共空间；（五）悬挂、安装、设置各类广告、招牌、设施设备；（六）接入市政基础设施和公共服务设施；（七）设立景区、景点；（八）开展各类生产经营。
逐项禁令核对
-/
def check_5b7b12dccc7e_15 : Rule := ⟨.prohibition, "古城区内不得擅自进行下列活动：", ["复建、改建、修缮建（构）筑物", "拆除历史建筑以外的建（构）筑物", "拆除历史建筑中砖雕、石雕、木雕等建筑构件", "装修、装饰沿街建筑外立面，占用街巷道路空间、沿街建筑外墙空间和庭院公共空间", "悬挂、安装、设置各类广告、招牌、设施设备", "接入市政基础设施和公共服务设施", "设立景区、景点", "开展各类生产经营"]⟩
theorem rule_5b7b12dccc7e_15 (e : Evidence) (k : Nat) (s : String) (h : check_5b7b12dccc7e_15.items[k]? = some s) :
    (review check_5b7b12dccc7e_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5b7b12dccc7e_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_5b7b12dccc7e_15 e k s h, applicable check_5b7b12dccc7e_15 e k s h⟩
example : probes check_5b7b12dccc7e_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十三条（节选）　监督检查建设工程抗震设防情况时，可以采取下列措施：（一）要求被检查单位提供建设工程抗震设防的资料；（二）进入被检查单位的现场进行检查；（三）发现有违反本条例行为的，责令停止违法行为，并采取整改补救措施。
逐项权限核对
-/
def check_638e27c35494_33 : Rule := ⟨.option, "监督检查建设工程抗震设防情况时，可以采取下列措施：", ["要求被检查单位提供建设工程抗震设防的资料", "进入被检查单位的现场进行检查", "发现有违反本条例行为的，责令停止违法行为，并采取整改补救措施"]⟩
theorem rule_638e27c35494_33 (e : Evidence) (k : Nat) (s : String) (h : check_638e27c35494_33.items[k]? = some s) :
    (review check_638e27c35494_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_638e27c35494_33 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_638e27c35494_33 e k s h, applicable check_638e27c35494_33 e k s h⟩
example : probes check_638e27c35494_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十四条（节选）　禁止在开发区建设下列项目：（一）采用国家和省明令淘汰的落后工艺技术、装备的；（二）生产国家和省明令淘汰产品的；（三）国家和省明令禁止的其他项目。
逐项禁令核对
-/
def check_ce976d69f611_24 : Rule := ⟨.prohibition, "禁止在开发区建设下列项目：", ["采用国家和省明令淘汰的落后工艺技术、装备的", "生产国家和省明令淘汰产品的", "国家和省明令禁止的其他项目"]⟩
theorem rule_ce976d69f611_24 (e : Evidence) (k : Nat) (s : String) (h : check_ce976d69f611_24.items[k]? = some s) :
    (review check_ce976d69f611_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ce976d69f611_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ce976d69f611_24 e k s h, applicable check_ce976d69f611_24 e k s h⟩
example : probes check_ce976d69f611_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第六条（节选）　志愿者享有下列权利：（一）选择参加志愿服务项目；（二）获得所参加志愿服务活动真实、准确、完整的信息；（三）获得所参加志愿服务活动相关专业知识、技能培训和必要的物质和安全保障；（四）对志愿服务工作提出批评和建议；（五）拒绝提供超出其自身能力或者约定范围的志愿服务；（六）无偿获得志愿服务记录证明；（七）自愿加入或者退出志愿服务组织；（八）有困难时优先获得志愿服务；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_ff656b7e3f30_6 : Rule := ⟨.right, "志愿者享有下列权利：", ["选择参加志愿服务项目", "获得所参加志愿服务活动真实、准确、完整的信息", "获得所参加志愿服务活动相关专业知识、技能培训和必要的物质和安全保障", "对志愿服务工作提出批评和建议", "拒绝提供超出其自身能力或者约定范围的志愿服务", "无偿获得志愿服务记录证明", "自愿加入或者退出志愿服务组织", "有困难时优先获得志愿服务", "法律、法规规定的其他权利"]⟩
theorem rule_ff656b7e3f30_6 (e : Evidence) (k : Nat) (s : String) (h : check_ff656b7e3f30_6.items[k]? = some s) :
    (review check_ff656b7e3f30_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff656b7e3f30_6 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ff656b7e3f30_6 e k s h, applicable check_ff656b7e3f30_6 e k s h⟩
example : probes check_ff656b7e3f30_6 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第十九条（节选）　教育督导机构实施教育督导，可以行使下列职权：（一）查阅、复制有关资料；（二）要求被督导单位就有关问题作出说明；（三）开展督导调查；（四）对整改情况进行监督、检查；（五）提出奖惩建议。
逐项职权核对
-/
def check_27bb3d4d71c2_19 : Rule := ⟨.power, "教育督导机构实施教育督导，可以行使下列职权：", ["查阅、复制有关资料", "要求被督导单位就有关问题作出说明", "开展督导调查", "对整改情况进行监督、检查", "提出奖惩建议"]⟩
theorem rule_27bb3d4d71c2_19 (e : Evidence) (k : Nat) (s : String) (h : check_27bb3d4d71c2_19.items[k]? = some s) :
    (review check_27bb3d4d71c2_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_27bb3d4d71c2_19 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_27bb3d4d71c2_19 e k s h, applicable check_27bb3d4d71c2_19 e k s h⟩
example : probes check_27bb3d4d71c2_19 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十二条（节选）　村民选举委员会履行下列职责:（一）开展选举的宣传工作;（二）拟订选举工作实施方案、选举细则，提请村民会议或者村民代表会议讨论通过后公布;（三）确定和培训本村选举工作人员;（四）登记选民，审查、确认选民资格，公布选民名单，发放选民证;（五）公布选举方式、时间和地点;（六）依法组织产生候选人，公布候选人、竞选人名单，组织候选人、竞选人介绍履行职责设想;（七）主持投票选举，公布选举结果;（八）解答选民询问，受理选民申诉;（九）总结、上报选举情况，整理、移交选举档案;（十）办理有关选举工作的其他事项。
逐项分工核对
-/
def check_f0dd1ae32a6b_12 : Rule := ⟨.responsibility, "村民选举委员会履行下列职责:", ["开展选举的宣传工作", "拟订选举工作实施方案、选举细则，提请村民会议或者村民代表会议讨论通过后公布", "确定和培训本村选举工作人员", "登记选民，审查、确认选民资格，公布选民名单，发放选民证", "公布选举方式、时间和地点", "依法组织产生候选人，公布候选人、竞选人名单，组织候选人、竞选人介绍履行职责设想", "主持投票选举，公布选举结果", "解答选民询问，受理选民申诉", "总结、上报选举情况，整理、移交选举档案", "办理有关选举工作的其他事项"]⟩
theorem rule_f0dd1ae32a6b_12 (e : Evidence) (k : Nat) (s : String) (h : check_f0dd1ae32a6b_12.items[k]? = some s) :
    (review check_f0dd1ae32a6b_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0dd1ae32a6b_12 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f0dd1ae32a6b_12 e k s h, applicable check_f0dd1ae32a6b_12 e k s h⟩
example : probes check_f0dd1ae32a6b_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第三十六条（节选）　各级人民政府应当将符合城乡居民最低生活保障条件的残疾人全部纳入最低生活保障范围，对享受最低生活保障待遇后生活仍有困难的残疾人和残疾人家庭，采取下列措施保障其基本生活:（一）对贫困残疾人家庭给予生活救助;（二）对重度残疾人给予生活救助;（三）建立残疾人护理补贴等生活补助金制度;（四）对城镇特困无房残疾人家庭或者人均住房建筑面积低于当地廉租住房标准的贫困残疾人家庭，应当在廉租房或经济适用房整体计划中安排一定比例给予解决;（五）对住房困难的农村贫困残疾人，优先落实救助措施;（六）其他措施。
逐项履行核对
-/
def check_1f7b732711b3_36 : Rule := ⟨.duty, "各级人民政府应当将符合城乡居民最低生活保障条件的残疾人全部纳入最低生活保障范围，对享受最低生活保障待遇后生活仍有困难的残疾人和残疾人家庭，采取下列措施保障其基本生活:", ["对贫困残疾人家庭给予生活救助", "对重度残疾人给予生活救助", "建立残疾人护理补贴等生活补助金制度", "对城镇特困无房残疾人家庭或者人均住房建筑面积低于当地廉租住房标准的贫困残疾人家庭，应当在廉租房或经济适用房整体计划中安排一定比例给予解决", "对住房困难的农村贫困残疾人，优先落实救助措施", "其他措施"]⟩
theorem rule_1f7b732711b3_36 (e : Evidence) (k : Nat) (s : String) (h : check_1f7b732711b3_36.items[k]? = some s) :
    (review check_1f7b732711b3_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1f7b732711b3_36 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1f7b732711b3_36 e k s h, applicable check_1f7b732711b3_36 e k s h⟩
example : probes check_1f7b732711b3_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第九条（节选）　气候资源开发利用和保护规划应当包括下列内容:（一）规划编制的背景;（二）指导思想、原则和目标;（三）气候资源的特点及其分析评价;（四）气候资源开发利用的方向和保护的重点;（五）气候资源可持续利用的保障措施;（六）其他应当列入的内容。
逐项履行核对
-/
def check_8722c52b9c5c_9 : Rule := ⟨.duty, "气候资源开发利用和保护规划应当包括下列内容:", ["规划编制的背景", "指导思想、原则和目标", "气候资源的特点及其分析评价", "气候资源开发利用的方向和保护的重点", "气候资源可持续利用的保障措施", "其他应当列入的内容"]⟩
theorem rule_8722c52b9c5c_9 (e : Evidence) (k : Nat) (s : String) (h : check_8722c52b9c5c_9.items[k]? = some s) :
    (review check_8722c52b9c5c_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8722c52b9c5c_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8722c52b9c5c_9 e k s h, applicable check_8722c52b9c5c_9 e k s h⟩
example : probes check_8722c52b9c5c_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第十条（节选）　气象灾害防御规划应当包括下列内容:（一）气象灾害现状、发展趋势预测;（二）气象灾害易发区域和重点防御区域的划定;（三）气象灾害防御的目标、措施和责任;（四）气象灾害综合监测系统建设;（五）气象灾害预报、预警系统建设;（六）气象灾害防御指挥系统等相关设施建设;（七）法律、法规规定的其他内容。
逐项履行核对
-/
def check_19e7972f0834_10 : Rule := ⟨.duty, "气象灾害防御规划应当包括下列内容:", ["气象灾害现状、发展趋势预测", "气象灾害易发区域和重点防御区域的划定", "气象灾害防御的目标、措施和责任", "气象灾害综合监测系统建设", "气象灾害预报、预警系统建设", "气象灾害防御指挥系统等相关设施建设", "法律、法规规定的其他内容"]⟩
theorem rule_19e7972f0834_10 (e : Evidence) (k : Nat) (s : String) (h : check_19e7972f0834_10.items[k]? = some s) :
    (review check_19e7972f0834_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_19e7972f0834_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_19e7972f0834_10 e k s h, applicable check_19e7972f0834_10 e k s h⟩
example : probes check_19e7972f0834_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第十条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）通过服务窗口、电话、网络等方式解答法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_5b0efa5aada2_10 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["通过服务窗口、电话、网络等方式解答法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_5b0efa5aada2_10 (e : Evidence) (k : Nat) (s : String) (h : check_5b0efa5aada2_10.items[k]? = some s) :
    (review check_5b0efa5aada2_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5b0efa5aada2_10 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_5b0efa5aada2_10 e k s h, applicable check_5b0efa5aada2_10 e k s h⟩
example : probes check_5b0efa5aada2_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第七条（节选）　消费者在购买、使用商品或者接受服务时，依法享有下列权利：（一）人身、财产安全不受损害的权利；（二）知悉其购买、使用的商品或者接受服务的真实情况的权利；（三）自主选择商品或者服务的权利；（四）公平交易的权利；（五）受到人身、财产损害时，依法获得赔偿的权利；（六）人格尊严、民族风俗习惯得到尊重的权利；（七）个人信息依法得到保护的权利；（八）法律、行政法规规定的其他权利。
逐项权利核对
-/
def check_1e40c6ff9d63_7 : Rule := ⟨.right, "消费者在购买、使用商品或者接受服务时，依法享有下列权利：", ["人身、财产安全不受损害的权利", "知悉其购买、使用的商品或者接受服务的真实情况的权利", "自主选择商品或者服务的权利", "公平交易的权利", "受到人身、财产损害时，依法获得赔偿的权利", "人格尊严、民族风俗习惯得到尊重的权利", "个人信息依法得到保护的权利", "法律、行政法规规定的其他权利"]⟩
theorem rule_1e40c6ff9d63_7 (e : Evidence) (k : Nat) (s : String) (h : check_1e40c6ff9d63_7.items[k]? = some s) :
    (review check_1e40c6ff9d63_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1e40c6ff9d63_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1e40c6ff9d63_7 e k s h, applicable check_1e40c6ff9d63_7 e k s h⟩
example : probes check_1e40c6ff9d63_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第二十八条（节选）　任何单位或者个人不得擅自从事下列行为：（一）改变用电类别；（二）超过供用电合同约定的容量用电；（三）使用已经办理暂停手续的电力设备；（四）迁移、更动、操作供电企业的用电计量装置、电力负荷控制装置、供电设施以及约定由供电企业调度的用户受电设备或者加装其他影响计量的装置；（五）引入、供出电源或者并网自备电源。
逐项禁令核对
-/
def check_4992678c1e0e_28 : Rule := ⟨.prohibition, "任何单位或者个人不得擅自从事下列行为：", ["改变用电类别", "超过供用电合同约定的容量用电", "使用已经办理暂停手续的电力设备", "迁移、更动、操作供电企业的用电计量装置、电力负荷控制装置、供电设施以及约定由供电企业调度的用户受电设备或者加装其他影响计量的装置", "引入、供出电源或者并网自备电源"]⟩
theorem rule_4992678c1e0e_28 (e : Evidence) (k : Nat) (s : String) (h : check_4992678c1e0e_28.items[k]? = some s) :
    (review check_4992678c1e0e_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4992678c1e0e_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4992678c1e0e_28 e k s h, applicable check_4992678c1e0e_28 e k s h⟩
example : probes check_4992678c1e0e_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十六条（节选）　禁止任何单位和个人实施下列行为：（一）携带电动自行车、蓄电池进入电梯轿厢或者入户充电，违反用电安全要求私拉电线充电；（二）在民用建筑的公共门厅、疏散通道、楼梯间、安全出口以及其他不符合消防安全要求的地下车库和地下室、半地下室、架空层等场所停放电动自行车或者充换电；（三）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_dadaa28b07cc_26 : Rule := ⟨.prohibition, "禁止任何单位和个人实施下列行为：", ["携带电动自行车、蓄电池进入电梯轿厢或者入户充电，违反用电安全要求私拉电线充电", "在民用建筑的公共门厅、疏散通道、楼梯间、安全出口以及其他不符合消防安全要求的地下车库和地下室、半地下室、架空层等场所停放电动自行车或者充换电", "法律、法规禁止的其他行为"]⟩
theorem rule_dadaa28b07cc_26 (e : Evidence) (k : Nat) (s : String) (h : check_dadaa28b07cc_26.items[k]? = some s) :
    (review check_dadaa28b07cc_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dadaa28b07cc_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_dadaa28b07cc_26 e k s h, applicable check_dadaa28b07cc_26 e k s h⟩
example : probes check_dadaa28b07cc_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第二十条（节选）　禁止任何单位或者个人从事下列活动：（一）对畜禽、畜禽产品注水或者注入其他物质；（二）屠宰注水或者注入其他物质的畜禽；（三）屠宰病死及死因不明的畜禽；（四）为违法从事畜禽屠宰活动的单位或者个人提供屠宰场所、产品储存设施；（五）为对畜禽、畜禽产品注水或者注入其他物质的单位或者个人提供场所；（六）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_0bf1c96b9d2f_20 : Rule := ⟨.prohibition, "禁止任何单位或者个人从事下列活动：", ["对畜禽、畜禽产品注水或者注入其他物质", "屠宰注水或者注入其他物质的畜禽", "屠宰病死及死因不明的畜禽", "为违法从事畜禽屠宰活动的单位或者个人提供屠宰场所、产品储存设施", "为对畜禽、畜禽产品注水或者注入其他物质的单位或者个人提供场所", "法律、法规禁止的其他活动"]⟩
theorem rule_0bf1c96b9d2f_20 (e : Evidence) (k : Nat) (s : String) (h : check_0bf1c96b9d2f_20.items[k]? = some s) :
    (review check_0bf1c96b9d2f_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0bf1c96b9d2f_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0bf1c96b9d2f_20 e k s h, applicable check_0bf1c96b9d2f_20 e k s h⟩
example : probes check_0bf1c96b9d2f_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第九条（节选）　探矿权申请人取得探矿权，应当具备下列条件:（一）申请勘查的区块范围符合国家规定;（二）勘查施工单位应当具有与申请的勘查项目相符的勘查资格;（三）有勘查工作计划、勘查合同或者委托勘查的证明文件;（四）有完成勘查项目所需的资金;（五）有与完成勘查工作任务相符的勘查设计或者施工方案;（六）国务院地质矿产主管部门和省人民政府规定的其他条件。
逐项履行核对
-/
def check_d758c040305c_9 : Rule := ⟨.duty, "探矿权申请人取得探矿权，应当具备下列条件:", ["申请勘查的区块范围符合国家规定", "勘查施工单位应当具有与申请的勘查项目相符的勘查资格", "有勘查工作计划、勘查合同或者委托勘查的证明文件", "有完成勘查项目所需的资金", "有与完成勘查工作任务相符的勘查设计或者施工方案", "国务院地质矿产主管部门和省人民政府规定的其他条件"]⟩
theorem rule_d758c040305c_9 (e : Evidence) (k : Nat) (s : String) (h : check_d758c040305c_9.items[k]? = some s) :
    (review check_d758c040305c_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d758c040305c_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d758c040305c_9 e k s h, applicable check_d758c040305c_9 e k s h⟩
example : probes check_d758c040305c_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十八条（节选）　使用计量器具不得有下列行为:（一）破坏计量器具准确度;（二）弄虚作假，伪造数据;（三）使用超过检定周期或者经检定不合格的计量器具;（四）使用国家明令淘汰或者失去应有准确度的计量器具;（五）使用以欺骗消费者为目的的计量器具。
逐项禁令核对
-/
def check_e2127be64680_18 : Rule := ⟨.prohibition, "使用计量器具不得有下列行为:", ["破坏计量器具准确度", "弄虚作假，伪造数据", "使用超过检定周期或者经检定不合格的计量器具", "使用国家明令淘汰或者失去应有准确度的计量器具", "使用以欺骗消费者为目的的计量器具"]⟩
theorem rule_e2127be64680_18 (e : Evidence) (k : Nat) (s : String) (h : check_e2127be64680_18.items[k]? = some s) :
    (review check_e2127be64680_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e2127be64680_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e2127be64680_18 e k s h, applicable check_e2127be64680_18 e k s h⟩
example : probes check_e2127be64680_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十三条（节选）　计量监督行政执法人员在监督检查过程中，可以行使下列职权:（一）查阅、复制有关的支票、账册、合同、凭证、业务函电等资料，采用摄影、摄像、录音等手段进行现场勘验调查;（二）进入计量器具生产、经营场地和存放地进行检查;（三）对制造、修理、销售违反计量法律、法规规定的计量器具，依照《中华人民共和国计量法实施细则》的规定封存;（四）对事实清楚、情节较轻的计量违法行为，依照《中华人民共和国行政处罚法》的规定现场处罚。
逐项职权核对
-/
def check_e2127be64680_23 : Rule := ⟨.power, "计量监督行政执法人员在监督检查过程中，可以行使下列职权:", ["查阅、复制有关的支票、账册、合同、凭证、业务函电等资料，采用摄影、摄像、录音等手段进行现场勘验调查", "进入计量器具生产、经营场地和存放地进行检查", "对制造、修理、销售违反计量法律、法规规定的计量器具，依照《中华人民共和国计量法实施细则》的规定封存", "对事实清楚、情节较轻的计量违法行为，依照《中华人民共和国行政处罚法》的规定现场处罚"]⟩
theorem rule_e2127be64680_23 (e : Evidence) (k : Nat) (s : String) (h : check_e2127be64680_23.items[k]? = some s) :
    (review check_e2127be64680_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e2127be64680_23 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_e2127be64680_23 e k s h, applicable check_e2127be64680_23 e k s h⟩
example : probes check_e2127be64680_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第三十五条（节选）　道路运输以及相关业务经营者不得有下列违反安全规定的行为：（一）使用未经年审或者年审不合格的车辆从事道路运输；（二）使用未经安全例检或者经安全例检不符合要求的车辆从事道路运输；（三）使用非法改装的车辆或者报废车辆从事道路运输；（四）使用未取得从业资格证的人员、与所驾车型不符的从业人员驾驶营运车辆，或者使用未经安全生产培训合格的从业人员上岗作业；（五）法律、法规规定的违反安全规定的其他行为。
逐项禁令核对
-/
def check_299b4f41a4cb_35 : Rule := ⟨.prohibition, "道路运输以及相关业务经营者不得有下列违反安全规定的行为：", ["使用未经年审或者年审不合格的车辆从事道路运输", "使用未经安全例检或者经安全例检不符合要求的车辆从事道路运输", "使用非法改装的车辆或者报废车辆从事道路运输", "使用未取得从业资格证的人员、与所驾车型不符的从业人员驾驶营运车辆，或者使用未经安全生产培训合格的从业人员上岗作业", "法律、法规规定的违反安全规定的其他行为"]⟩
theorem rule_299b4f41a4cb_35 (e : Evidence) (k : Nat) (s : String) (h : check_299b4f41a4cb_35.items[k]? = some s) :
    (review check_299b4f41a4cb_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_299b4f41a4cb_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_299b4f41a4cb_35 e k s h, applicable check_299b4f41a4cb_35 e k s h⟩
example : probes check_299b4f41a4cb_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第二十三条（节选）　邮政企业及其从业人员不得有下列行为:（一）擅自将普遍服务自办网点改为代办网点，致使提供的普遍服务不符合邮政普遍服务标准;（二）擅自停止办理或者限制办理邮政普遍服务和特殊服务;（三）擅自变更邮政普遍服务和特殊服务业务收费标准或者增加收费项目;（四）强迫、误导用户使用高资费邮政业务或者邮政延伸服务项目;（五）转让、出借、出租带有邮政专用标志的专用车辆、邮政专用标志、邮政专用品;（六）泄露用户使用邮政服务的信息;（七）冒领、私拆、隐匿、毁弃、盗窃邮件;（八）冒领用户款物;（九）扣留、故意延误投递邮件;（十）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_0a109722ec7b_23 : Rule := ⟨.prohibition, "邮政企业及其从业人员不得有下列行为:", ["擅自将普遍服务自办网点改为代办网点，致使提供的普遍服务不符合邮政普遍服务标准", "擅自停止办理或者限制办理邮政普遍服务和特殊服务", "擅自变更邮政普遍服务和特殊服务业务收费标准或者增加收费项目", "强迫、误导用户使用高资费邮政业务或者邮政延伸服务项目", "转让、出借、出租带有邮政专用标志的专用车辆、邮政专用标志、邮政专用品", "泄露用户使用邮政服务的信息", "冒领、私拆、隐匿、毁弃、盗窃邮件", "冒领用户款物", "扣留、故意延误投递邮件", "法律、法规禁止的其他行为"]⟩
theorem rule_0a109722ec7b_23 (e : Evidence) (k : Nat) (s : String) (h : check_0a109722ec7b_23.items[k]? = some s) :
    (review check_0a109722ec7b_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0a109722ec7b_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0a109722ec7b_23 e k s h, applicable check_0a109722ec7b_23 e k s h⟩
example : probes check_0a109722ec7b_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十条（节选）　快递企业及其从业人员不得有下列行为:（一）擅自中止快递业务;（二）转让、出借、出租带有快递专用标志的专用车辆、快递专用标志;（三）泄露用户使用快递服务的信息;（四）冒领、私拆、隐匿、毁弃、盗窃快件;（五）扣留、故意延误投递快件;（六）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_0a109722ec7b_30 : Rule := ⟨.prohibition, "快递企业及其从业人员不得有下列行为:", ["擅自中止快递业务", "转让、出借、出租带有快递专用标志的专用车辆、快递专用标志", "泄露用户使用快递服务的信息", "冒领、私拆、隐匿、毁弃、盗窃快件", "扣留、故意延误投递快件", "法律、法规禁止的其他行为"]⟩
theorem rule_0a109722ec7b_30 (e : Evidence) (k : Nat) (s : String) (h : check_0a109722ec7b_30.items[k]? = some s) :
    (review check_0a109722ec7b_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0a109722ec7b_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0a109722ec7b_30 e k s h, applicable check_0a109722ec7b_30 e k s h⟩
example : probes check_0a109722ec7b_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十条（节选）　县级以上地震工作主管部门在防震减灾工作中应履行下列主要职责：（一）实施防震减灾的法律、法规和规章；（二）会同有关部门编制防震减灾规划和拟订破坏性地震应急预案，报同级人民政府批准后实施；（三）拟订防震减灾年度计划并组织实施；（四）管理地震监测预报工作，提出地震趋势预报意见；（五）管理震害预测、震情和灾情速报及地震灾害损失评估；（六）参与震区救灾和制定重建规划；（七）会同有关部门开展防震减灾知识的宣传教育工作；（八）负责建设工程抗震设防要求和地震安全性评价工作的管理、监督。
逐项分工核对
-/
def check_b45f786b6136_10 : Rule := ⟨.responsibility, "县级以上地震工作主管部门在防震减灾工作中应履行下列主要职责：", ["实施防震减灾的法律、法规和规章", "会同有关部门编制防震减灾规划和拟订破坏性地震应急预案，报同级人民政府批准后实施", "拟订防震减灾年度计划并组织实施", "管理地震监测预报工作，提出地震趋势预报意见", "管理震害预测、震情和灾情速报及地震灾害损失评估", "参与震区救灾和制定重建规划", "会同有关部门开展防震减灾知识的宣传教育工作", "负责建设工程抗震设防要求和地震安全性评价工作的管理、监督"]⟩
theorem rule_b45f786b6136_10 (e : Evidence) (k : Nat) (s : String) (h : check_b45f786b6136_10.items[k]? = some s) :
    (review check_b45f786b6136_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b45f786b6136_10 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b45f786b6136_10 e k s h, applicable check_b45f786b6136_10 e k s h⟩
example : probes check_b45f786b6136_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十五条（节选）　县级以上人民政府有关部门应当定期向本级人民代表大会常务委员会有关工作机构提供下列资料：（一）反映预算收支、政府债务等有关情况的预算执行报表；（二）部门预算执行、宏观经济、金融、审计、税务、社会保障、国有资产等方面政策制度和数据信息；（三）预算联网监督系统要求提供的有关报表；（四）其他与预算执行有关的资料。
逐项履行核对
-/
def check_b4b156ea0d40_25 : Rule := ⟨.duty, "县级以上人民政府有关部门应当定期向本级人民代表大会常务委员会有关工作机构提供下列资料：", ["反映预算收支、政府债务等有关情况的预算执行报表", "部门预算执行、宏观经济、金融、审计、税务、社会保障、国有资产等方面政策制度和数据信息", "预算联网监督系统要求提供的有关报表", "其他与预算执行有关的资料"]⟩
theorem rule_b4b156ea0d40_25 (e : Evidence) (k : Nat) (s : String) (h : check_b4b156ea0d40_25.items[k]? = some s) :
    (review check_b4b156ea0d40_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b4b156ea0d40_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b4b156ea0d40_25 e k s h, applicable check_b4b156ea0d40_25 e k s h⟩
example : probes check_b4b156ea0d40_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十二条（节选）　国家机关、国有公司、企业、事业单位、人民团体及有关单位应当履行下列职责:（一）制定预防职务犯罪工作方案，建立和完善工作机制，对隶属单位的预防职务犯罪工作进行指导、监督;（二）开展预防职务犯罪教育、培训、宣传活动;（三）实行转任、轮岗、回避、经济责任审计、领导干部个人重大事项报告等制度;（四）实行公务公开制度;（五）发现职务犯罪隐患，及时采取预防措施;（六）预防职务犯罪的其他职责。
逐项履行核对
-/
def check_cbf45a24c78a_12 : Rule := ⟨.duty, "国家机关、国有公司、企业、事业单位、人民团体及有关单位应当履行下列职责:", ["制定预防职务犯罪工作方案，建立和完善工作机制，对隶属单位的预防职务犯罪工作进行指导、监督", "开展预防职务犯罪教育、培训、宣传活动", "实行转任、轮岗、回避、经济责任审计、领导干部个人重大事项报告等制度", "实行公务公开制度", "发现职务犯罪隐患，及时采取预防措施", "预防职务犯罪的其他职责"]⟩
theorem rule_cbf45a24c78a_12 (e : Evidence) (k : Nat) (s : String) (h : check_cbf45a24c78a_12.items[k]? = some s) :
    (review check_cbf45a24c78a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cbf45a24c78a_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cbf45a24c78a_12 e k s h, applicable check_cbf45a24c78a_12 e k s h⟩
example : probes check_cbf45a24c78a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十三条（节选）　检察机关履行下列指导、监督职责:（一）建立健全预防职务犯罪工作联系机制，指导、监督、检查有关单位制定、落实预防职务犯罪工作计划;（二）对本行政区域内的重大经济活动和执法活动进行监督;（三）开展预防职务犯罪法制宣传和警示教育，提供法律咨询;（四）针对职务犯罪发生的原因、特点和规律进行预防调查，提出预防对策和检察建议;（五）收集、分析、处理职务犯罪信息，受理行贿犯罪档案查询;（六）预防职务犯罪的其他职责。
逐项分工核对
-/
def check_cbf45a24c78a_13 : Rule := ⟨.responsibility, "检察机关履行下列指导、监督职责:", ["建立健全预防职务犯罪工作联系机制，指导、监督、检查有关单位制定、落实预防职务犯罪工作计划", "对本行政区域内的重大经济活动和执法活动进行监督", "开展预防职务犯罪法制宣传和警示教育，提供法律咨询", "针对职务犯罪发生的原因、特点和规律进行预防调查，提出预防对策和检察建议", "收集、分析、处理职务犯罪信息，受理行贿犯罪档案查询", "预防职务犯罪的其他职责"]⟩
theorem rule_cbf45a24c78a_13 (e : Evidence) (k : Nat) (s : String) (h : check_cbf45a24c78a_13.items[k]? = some s) :
    (review check_cbf45a24c78a_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cbf45a24c78a_13 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_cbf45a24c78a_13 e k s h, applicable check_cbf45a24c78a_13 e k s h⟩
example : probes check_cbf45a24c78a_13 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十四条（节选）　监察机关履行下列指导、监督职责:（一）检查行政监察对象依法履行职责的情况;（二）提出廉政制度和措施的建议;（三）对本行政区域内的重大改革措施开展廉政风险评估;（四）收集、分析有关职务犯罪的信息，提出预防对策，建立预警机制;（五）调查处理行政违纪案件，开展警示教育;（六）预防职务犯罪的其他职责。
逐项分工核对
-/
def check_cbf45a24c78a_14 : Rule := ⟨.responsibility, "监察机关履行下列指导、监督职责:", ["检查行政监察对象依法履行职责的情况", "提出廉政制度和措施的建议", "对本行政区域内的重大改革措施开展廉政风险评估", "收集、分析有关职务犯罪的信息，提出预防对策，建立预警机制", "调查处理行政违纪案件，开展警示教育", "预防职务犯罪的其他职责"]⟩
theorem rule_cbf45a24c78a_14 (e : Evidence) (k : Nat) (s : String) (h : check_cbf45a24c78a_14.items[k]? = some s) :
    (review check_cbf45a24c78a_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cbf45a24c78a_14 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_cbf45a24c78a_14 e k s h, applicable check_cbf45a24c78a_14 e k s h⟩
example : probes check_cbf45a24c78a_14 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十五条（节选）　审计机关履行下列指导、监督职责:（一）依法对国家机关预算执行情况和决算及其他财政收支情况，对政府投资和以政府投资为主的建设项目预算执行情况和决算，对国有公司、企业、事业单位、人民团体的财务收支情况进行审计;（二）依法对国家机关和属于审计监督对象的其他单位的主要负责人进行经济责任审计;（三）开展财经法制宣传和教育;（四）指导、监督内部审计工作;（五）针对职务犯罪隐患提出预防对策和审计建议;（六）预防职务犯罪的其他职责。
逐项分工核对
-/
def check_cbf45a24c78a_15 : Rule := ⟨.responsibility, "审计机关履行下列指导、监督职责:", ["依法对国家机关预算执行情况和决算及其他财政收支情况，对政府投资和以政府投资为主的建设项目预算执行情况和决算，对国有公司、企业、事业单位、人民团体的财务收支情况进行审计", "依法对国家机关和属于审计监督对象的其他单位的主要负责人进行经济责任审计", "开展财经法制宣传和教育", "指导、监督内部审计工作", "针对职务犯罪隐患提出预防对策和审计建议", "预防职务犯罪的其他职责"]⟩
theorem rule_cbf45a24c78a_15 (e : Evidence) (k : Nat) (s : String) (h : check_cbf45a24c78a_15.items[k]? = some s) :
    (review check_cbf45a24c78a_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cbf45a24c78a_15 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_cbf45a24c78a_15 e k s h, applicable check_cbf45a24c78a_15 e k s h⟩
example : probes check_cbf45a24c78a_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十四条（节选）　市场监督管理部门和其他监督管理部门按照职责分工，对食品小作坊、小经营店和小摊点可以采取下列措施实施监督检查：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品等进行抽样检验，也可以采用快速检测方法进行抽查检测；（三）查阅、复制有关票据、记录以及其他有关资料，向有关人员了解相关情况；（四）依法查封、扣押有证据证明不符合食品安全要求的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的工具、设备等物品;（五）依法查封违法从事食品生产经营活动的场所。
逐项权限核对
-/
def check_e87f9fb5337d_34 : Rule := ⟨.option, "市场监督管理部门和其他监督管理部门按照职责分工，对食品小作坊、小经营店和小摊点可以采取下列措施实施监督检查：", ["进入生产经营场所实施现场检查", "对生产经营的食品等进行抽样检验，也可以采用快速检测方法进行抽查检测", "查阅、复制有关票据、记录以及其他有关资料，向有关人员了解相关情况", "依法查封、扣押有证据证明不符合食品安全要求的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的工具、设备等物品", "依法查封违法从事食品生产经营活动的场所"]⟩
theorem rule_e87f9fb5337d_34 (e : Evidence) (k : Nat) (s : String) (h : check_e87f9fb5337d_34.items[k]? = some s) :
    (review check_e87f9fb5337d_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e87f9fb5337d_34 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_e87f9fb5337d_34 e k s h, applicable check_e87f9fb5337d_34 e k s h⟩
example : probes check_e87f9fb5337d_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
