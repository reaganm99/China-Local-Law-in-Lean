import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第三十五条（节选）　县级以上人民政府专利行政主管部门可以采用下列方式处理专利侵权纠纷案件：（一）经调解达成协议的，制作调解书；（二）构成侵犯专利权的，作出责令停止侵权行为的决定；（三）不构成侵犯专利权的，作出驳回请求的决定；（四）专利权被宣告无效的，或者请求人撤回请求，经专利行政主管部门审查同意的，作出撤销案件的决定。
逐项权限核对
-/
def check_8ba98cc32898_35 : Rule := ⟨.option, "县级以上人民政府专利行政主管部门可以采用下列方式处理专利侵权纠纷案件：", ["经调解达成协议的，制作调解书", "构成侵犯专利权的，作出责令停止侵权行为的决定", "不构成侵犯专利权的，作出驳回请求的决定", "专利权被宣告无效的，或者请求人撤回请求，经专利行政主管部门审查同意的，作出撤销案件的决定"]⟩
theorem rule_8ba98cc32898_35 (e : Evidence) (k : Nat) (s : String) (h : check_8ba98cc32898_35.items[k]? = some s) :
    (review check_8ba98cc32898_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ba98cc32898_35 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_8ba98cc32898_35 e k s h, applicable check_8ba98cc32898_35 e k s h⟩
example : probes check_8ba98cc32898_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第二十二条（节选）　公共人力资源服务机构应当免费提供下列服务：（一）人力资源供求、市场工资指导价位、职业培训、见习岗位等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和劳动用工、人才政策法规咨询；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）办理高等学校、中等职业学校、技工学校毕业生接收手续；（七）流动人员人事档案管理；（八）公共就业服务专项活动；（九）县级以上人民政府确定的其他服务。
逐项履行核对
-/
def check_e3d8dc5376ba_22 : Rule := ⟨.duty, "公共人力资源服务机构应当免费提供下列服务：", ["人力资源供求、市场工资指导价位、职业培训、见习岗位等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和劳动用工、人才政策法规咨询", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续", "流动人员人事档案管理", "公共就业服务专项活动", "县级以上人民政府确定的其他服务"]⟩
theorem rule_e3d8dc5376ba_22 (e : Evidence) (k : Nat) (s : String) (h : check_e3d8dc5376ba_22.items[k]? = some s) :
    (review check_e3d8dc5376ba_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e3d8dc5376ba_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e3d8dc5376ba_22 e k s h, applicable check_e3d8dc5376ba_22 e k s h⟩
example : probes check_e3d8dc5376ba_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第二十八条（节选）　任何单位和个人不得对经营主体实施下列行为：（一）占用依法应当划拨给经营主体的财政性拨款、扶持经营主体的专项资金以及依法应当退还经营主体的税金、收费、财物等；（二）强制或者变相强制经营主体参加各类社会团体，缴纳会费、活动经费以及其他费用；（三）强制或变相强制经营主体接受培训；（四）强制经营主体购买指定商品，接受指定服务；（五）强制经营主体无偿或者廉价提供商品、劳务或者技术；（六）向经营主体违法罚款、违法违规收费、摊派、索要赞助以及强制经营主体捐赠捐献和参加商业保险；（七）要求经营主体为其他单位和个人的金融借款提供担保或者借款给其他单位和个人使用；（八）违法违规对经营主体进行考核、排名、评比、评优、达标、鉴定、考试等活动；（九）违法强制或者变相强制经营主体停产、停业；（十）其他侵害经营主体合法权益、妨碍经营主体正常生产经营活动的行为。
逐项禁令核对
-/
def check_f3f86511181f_28 : Rule := ⟨.prohibition, "任何单位和个人不得对经营主体实施下列行为：", ["占用依法应当划拨给经营主体的财政性拨款、扶持经营主体的专项资金以及依法应当退还经营主体的税金、收费、财物等", "强制或者变相强制经营主体参加各类社会团体，缴纳会费、活动经费以及其他费用", "强制或变相强制经营主体接受培训", "强制经营主体购买指定商品，接受指定服务", "强制经营主体无偿或者廉价提供商品、劳务或者技术", "向经营主体违法罚款、违法违规收费、摊派、索要赞助以及强制经营主体捐赠捐献和参加商业保险", "要求经营主体为其他单位和个人的金融借款提供担保或者借款给其他单位和个人使用", "违法违规对经营主体进行考核、排名、评比、评优、达标、鉴定、考试等活动", "违法强制或者变相强制经营主体停产、停业", "其他侵害经营主体合法权益、妨碍经营主体正常生产经营活动的行为"]⟩
theorem rule_f3f86511181f_28 (e : Evidence) (k : Nat) (s : String) (h : check_f3f86511181f_28.items[k]? = some s) :
    (review check_f3f86511181f_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f3f86511181f_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f3f86511181f_28 e k s h, applicable check_f3f86511181f_28 e k s h⟩
example : probes check_f3f86511181f_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十五条（节选）　任何单位和个人不得从事下列侵犯科技企业权益的活动：（一）剽窃、篡改、假冒或者以其他方式侵犯科技企业知识产权和其他科技成果所有权；（二）侵犯科技企业的技术经济权益或者泄露商业秘密；（三）侵占、挪用科技企业的财产及各类专项资金；（四）违反法律、法规的规定，要求科技企业提供人力、物力、财力；（五）侵犯科技企业其他合法权益。
逐项禁令核对
-/
def check_8abb7fa66e9d_15 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列侵犯科技企业权益的活动：", ["剽窃、篡改、假冒或者以其他方式侵犯科技企业知识产权和其他科技成果所有权", "侵犯科技企业的技术经济权益或者泄露商业秘密", "侵占、挪用科技企业的财产及各类专项资金", "违反法律、法规的规定，要求科技企业提供人力、物力、财力", "侵犯科技企业其他合法权益"]⟩
theorem rule_8abb7fa66e9d_15 (e : Evidence) (k : Nat) (s : String) (h : check_8abb7fa66e9d_15.items[k]? = some s) :
    (review check_8abb7fa66e9d_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8abb7fa66e9d_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8abb7fa66e9d_15 e k s h, applicable check_8abb7fa66e9d_15 e k s h⟩
example : probes check_8abb7fa66e9d_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第十九条（节选）　科技成果持有者可以采用下列方式进行科技成果转化:（一）自行投资实施转化；（二）向他人转让该科技成果；（三）许可他人使用该科技成果；（四）以该科技成果作为合作条件，与他人共同实施转化；（五）以该科技成果作价投资，折算股份或者出资比例；（六）其他协商确定的方式。
逐项权限核对
-/
def check_4624ad00a18e_19 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化:", ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_4624ad00a18e_19 (e : Evidence) (k : Nat) (s : String) (h : check_4624ad00a18e_19.items[k]? = some s) :
    (review check_4624ad00a18e_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4624ad00a18e_19 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_4624ad00a18e_19 e k s h, applicable check_4624ad00a18e_19 e k s h⟩
example : probes check_4624ad00a18e_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十六条（节选）　公路养护作业单位应当具备下列资质条件:（一）有一定数量的符合要求的技术人员；（二）有与公路养护作业相适应的技术设备；（三）有与公路养护作业相适应的作业经历；（四）符合国务院交通运输主管部门规定的其他条件。
逐项履行核对
-/
def check_7a7bb120f123_26 : Rule := ⟨.duty, "公路养护作业单位应当具备下列资质条件:", ["有一定数量的符合要求的技术人员", "有与公路养护作业相适应的技术设备", "有与公路养护作业相适应的作业经历", "符合国务院交通运输主管部门规定的其他条件"]⟩
theorem rule_7a7bb120f123_26 (e : Evidence) (k : Nat) (s : String) (h : check_7a7bb120f123_26.items[k]? = some s) :
    (review check_7a7bb120f123_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7a7bb120f123_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7a7bb120f123_26 e k s h, applicable check_7a7bb120f123_26 e k s h⟩
example : probes check_7a7bb120f123_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第十一条（节选）　省人民政府农业农村主管部门应当根据需要建立种质资源库（圃）、种质资源保护区和种质资源保护地，重点保护下列种质资源：（一）列入国家和省重点保护名录的天然种质资源；（二）珍稀、濒危和本省特有的种质资源；（三）具有特色优势或者特殊价值的种质资源；（四）其他需要重点保护的种质资源。
逐项履行核对
-/
def check_77ac511e913e_11 : Rule := ⟨.duty, "省人民政府农业农村主管部门应当根据需要建立种质资源库（圃）、种质资源保护区和种质资源保护地，重点保护下列种质资源：", ["列入国家和省重点保护名录的天然种质资源", "珍稀、濒危和本省特有的种质资源", "具有特色优势或者特殊价值的种质资源", "其他需要重点保护的种质资源"]⟩
theorem rule_77ac511e913e_11 (e : Evidence) (k : Nat) (s : String) (h : check_77ac511e913e_11.items[k]? = some s) :
    (review check_77ac511e913e_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_77ac511e913e_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_77ac511e913e_11 e k s h, applicable check_77ac511e913e_11 e k s h⟩
example : probes check_77ac511e913e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十三条（节选）　在承包合同中，对于承包的生产资料的质量，应当作出下列有关规定：（一）质量等级的评定办法和标准；（二）承包前的质量等级；（三）承包后的质量等级要求；（四）承包期间的保养、维护要求和检验办法；（五）根据承包后质量等级的变化情况，向对方支付投资补偿费和损失赔偿费的办法。
逐项履行核对
-/
def check_4d9ebb1a4ac5_13 : Rule := ⟨.duty, "在承包合同中，对于承包的生产资料的质量，应当作出下列有关规定：", ["质量等级的评定办法和标准", "承包前的质量等级", "承包后的质量等级要求", "承包期间的保养、维护要求和检验办法", "根据承包后质量等级的变化情况，向对方支付投资补偿费和损失赔偿费的办法"]⟩
theorem rule_4d9ebb1a4ac5_13 (e : Evidence) (k : Nat) (s : String) (h : check_4d9ebb1a4ac5_13.items[k]? = some s) :
    (review check_4d9ebb1a4ac5_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4d9ebb1a4ac5_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4d9ebb1a4ac5_13 e k s h, applicable check_4d9ebb1a4ac5_13 e k s h⟩
example : probes check_4d9ebb1a4ac5_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第九条（节选）　劳动保障主管部门应当履行下列监察职责：（一）监督检查用人单位、就业中介服务机构遵守劳动保障法律、法规的情况；（二）受理违反劳动保障法律、法规行为的举报；（三）依法查处和纠正违反劳动保障法律、法规的行为；（四）依法应当履行的其他监督检查职责。
逐项履行核对
-/
def check_83574a9fca6b_9 : Rule := ⟨.duty, "劳动保障主管部门应当履行下列监察职责：", ["监督检查用人单位、就业中介服务机构遵守劳动保障法律、法规的情况", "受理违反劳动保障法律、法规行为的举报", "依法查处和纠正违反劳动保障法律、法规的行为", "依法应当履行的其他监督检查职责"]⟩
theorem rule_83574a9fca6b_9 (e : Evidence) (k : Nat) (s : String) (h : check_83574a9fca6b_9.items[k]? = some s) :
    (review check_83574a9fca6b_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_83574a9fca6b_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_83574a9fca6b_9 e k s h, applicable check_83574a9fca6b_9 e k s h⟩
example : probes check_83574a9fca6b_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十八条（节选）　县级以上人民政府古树名木主管部门依照本条例规定，按照职责分工对古树名木保护管理等活动进行监督检查，有权采取下列措施：（一）询问被检查单位、个人，要求其对与监督检查事项有关的情况作出说明；（二）进行现场检查；（三）查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存；（四）查封、扣押涉嫌违法活动的场所、设施或者财物。
逐项权利核对
-/
def check_0a1b5ce57a17_38 : Rule := ⟨.right, "县级以上人民政府古树名木主管部门依照本条例规定，按照职责分工对古树名木保护管理等活动进行监督检查，有权采取下列措施：", ["询问被检查单位、个人，要求其对与监督检查事项有关的情况作出说明", "进行现场检查", "查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存", "查封、扣押涉嫌违法活动的场所、设施或者财物"]⟩
theorem rule_0a1b5ce57a17_38 (e : Evidence) (k : Nat) (s : String) (h : check_0a1b5ce57a17_38.items[k]? = some s) :
    (review check_0a1b5ce57a17_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0a1b5ce57a17_38 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0a1b5ce57a17_38 e k s h, applicable check_0a1b5ce57a17_38 e k s h⟩
example : probes check_0a1b5ce57a17_38 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十七条（节选）　土地违法案件的立案，应当符合下列条件:（一）有明确的违法行为人；（二）有违反土地法规的事实；（三）依照土地法规应当追究行为人的法律责任；（四）属于本部门所管辖的范围。
逐项履行核对
-/
def check_f912aa76fab2_17 : Rule := ⟨.duty, "土地违法案件的立案，应当符合下列条件:", ["有明确的违法行为人", "有违反土地法规的事实", "依照土地法规应当追究行为人的法律责任", "属于本部门所管辖的范围"]⟩
theorem rule_f912aa76fab2_17 (e : Evidence) (k : Nat) (s : String) (h : check_f912aa76fab2_17.items[k]? = some s) :
    (review check_f912aa76fab2_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f912aa76fab2_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f912aa76fab2_17 e k s h, applicable check_f912aa76fab2_17 e k s h⟩
example : probes check_f912aa76fab2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十六条（节选）　城镇体系规划应当包括下列内容:（一）城镇发展战略；（二）城镇空间布局和规模控制；（三）区域空间的城镇功能结构和规划要求；（四）为保护自然和文化资源、民族特色和传统风貌、生态环境等需要严格控制的区域；（五）重大基础设施和公共服务设施的布局；（六）保障规划实施的政策和措施等。
逐项履行核对
-/
def check_65f2c8c814b3_16 : Rule := ⟨.duty, "城镇体系规划应当包括下列内容:", ["城镇发展战略", "城镇空间布局和规模控制", "区域空间的城镇功能结构和规划要求", "为保护自然和文化资源、民族特色和传统风貌、生态环境等需要严格控制的区域", "重大基础设施和公共服务设施的布局", "保障规划实施的政策和措施等"]⟩
theorem rule_65f2c8c814b3_16 (e : Evidence) (k : Nat) (s : String) (h : check_65f2c8c814b3_16.items[k]? = some s) :
    (review check_65f2c8c814b3_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_65f2c8c814b3_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_65f2c8c814b3_16 e k s h, applicable check_65f2c8c814b3_16 e k s h⟩
example : probes check_65f2c8c814b3_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三十一条（节选）　开发经营企业申请办理《商品房预售许可证》，应当提交下列证件及资料:（一）《营业执照》；（二）《房地产开发企业资质等级证书》；（三）建设项目的投资立项、规划、用地和施工等批准文件或证件；（四）工程施工进度计划；（五）投入开发建设的资金已达工程建设总投资的25%以上的证明；（六）商品房预售方案，包括商品房的座落、装修标准、交付使用日期、预售总面积、交付使用后的物业管理、商品房预售总平面图等；（七）拟向境外预售商品房的，应当同时提交允许向境外预售的批准文件。
逐项履行核对
-/
def check_3c433f1e91c9_31 : Rule := ⟨.duty, "开发经营企业申请办理《商品房预售许可证》，应当提交下列证件及资料:", ["《营业执照》", "《房地产开发企业资质等级证书》", "建设项目的投资立项、规划、用地和施工等批准文件或证件", "工程施工进度计划", "投入开发建设的资金已达工程建设总投资的25%以上的证明", "商品房预售方案，包括商品房的座落、装修标准、交付使用日期、预售总面积、交付使用后的物业管理、商品房预售总平面图等", "拟向境外预售商品房的，应当同时提交允许向境外预售的批准文件"]⟩
theorem rule_3c433f1e91c9_31 (e : Evidence) (k : Nat) (s : String) (h : check_3c433f1e91c9_31.items[k]? = some s) :
    (review check_3c433f1e91c9_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3c433f1e91c9_31 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3c433f1e91c9_31 e k s h, applicable check_3c433f1e91c9_31 e k s h⟩
example : probes check_3c433f1e91c9_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第二十九条（节选）　设立学前教育机构应当具备下列基本条件:（一）举办地点安全、无污染；（二）有符合消防、卫生标准的园舍、设施、设备；（三）有必备的资金和稳定的经费来源；（四）有符合国家和省从业条件、要求的工作人员；（五）法律、法规规定的其他条件。
逐项履行核对
-/
def check_fa9cb7ce2361_29 : Rule := ⟨.duty, "设立学前教育机构应当具备下列基本条件:", ["举办地点安全、无污染", "有符合消防、卫生标准的园舍、设施、设备", "有必备的资金和稳定的经费来源", "有符合国家和省从业条件、要求的工作人员", "法律、法规规定的其他条件"]⟩
theorem rule_fa9cb7ce2361_29 (e : Evidence) (k : Nat) (s : String) (h : check_fa9cb7ce2361_29.items[k]? = some s) :
    (review check_fa9cb7ce2361_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fa9cb7ce2361_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fa9cb7ce2361_29 e k s h, applicable check_fa9cb7ce2361_29 e k s h⟩
example : probes check_fa9cb7ce2361_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门及其水政监督检查人员在进行监督检查时，有权采取下列措施：（一）进行现场检查、勘测；（二）要求被检查单位或者个人提供与监督检查有关的情况和资料；（三）要求被检查单位或者个人就有关问题作出说明；（四）制止违法行为，关停违法设施；（五）法律、法规规定的其他措施。
逐项权利核对
-/
def check_417957edae3a_33 : Rule := ⟨.right, "县级以上人民政府水行政主管部门及其水政监督检查人员在进行监督检查时，有权采取下列措施：", ["进行现场检查、勘测", "要求被检查单位或者个人提供与监督检查有关的情况和资料", "要求被检查单位或者个人就有关问题作出说明", "制止违法行为，关停违法设施", "法律、法规规定的其他措施"]⟩
theorem rule_417957edae3a_33 (e : Evidence) (k : Nat) (s : String) (h : check_417957edae3a_33.items[k]? = some s) :
    (review check_417957edae3a_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_417957edae3a_33 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_417957edae3a_33 e k s h, applicable check_417957edae3a_33 e k s h⟩
example : probes check_417957edae3a_33 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十五条（节选）　行人不得有下列行为:（一）在道路上乞讨、发放广告、销售商品等妨碍车辆、行人通行；（二）在城市道路和公路上赶放牲畜影响车辆通行；（三）进入高速公路和设有行人禁行标志的城市快速路。
逐项禁令核对
-/
def check_cf489207f45e_65 : Rule := ⟨.prohibition, "行人不得有下列行为:", ["在道路上乞讨、发放广告、销售商品等妨碍车辆、行人通行", "在城市道路和公路上赶放牲畜影响车辆通行", "进入高速公路和设有行人禁行标志的城市快速路"]⟩
theorem rule_cf489207f45e_65 (e : Evidence) (k : Nat) (s : String) (h : check_cf489207f45e_65.items[k]? = some s) :
    (review check_cf489207f45e_65 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cf489207f45e_65 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_cf489207f45e_65 e k s h, applicable check_cf489207f45e_65 e k s h⟩
example : probes check_cf489207f45e_65 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第三十二条（节选）　公共就业服务机构应当为劳动者免费提供下列公益性就业服务：（一）就业法律法规政策咨询；（二）发布职业供求信息、市场工资指导价位信息和职业培训信息；（三）职业指导和职业介绍；（四）就业登记和失业登记；（五）对就业困难人员实施就业援助；（六）人才评价服务；（七）职业技能训练；（八）创业服务；（九）其他公共就业服务。
逐项履行核对
-/
def check_e90f7417c287_32 : Rule := ⟨.duty, "公共就业服务机构应当为劳动者免费提供下列公益性就业服务：", ["就业法律法规政策咨询", "发布职业供求信息、市场工资指导价位信息和职业培训信息", "职业指导和职业介绍", "就业登记和失业登记", "对就业困难人员实施就业援助", "人才评价服务", "职业技能训练", "创业服务", "其他公共就业服务"]⟩
theorem rule_e90f7417c287_32 (e : Evidence) (k : Nat) (s : String) (h : check_e90f7417c287_32.items[k]? = some s) :
    (review check_e90f7417c287_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e90f7417c287_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e90f7417c287_32 e k s h, applicable check_e90f7417c287_32 e k s h⟩
example : probes check_e90f7417c287_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第三十六条（节选）　职业中介机构不得从事下列活动：（一）提供虚假就业信息；（二）以暴力、胁迫、欺骗或其他非法手段从事职业中介活动；（三）为无合法证照的用人单位提供职业中介服务；（四）伪造、涂改、转让职业中介许可证；（五）扣押劳动者的居民身份证和其他证件，或者向劳动者收取抵押金；（六）与用人单位恶意串通损害求职者合法权益；（七）违反法律、法规规定的其他活动。
逐项禁令核对
-/
def check_e90f7417c287_36 : Rule := ⟨.prohibition, "职业中介机构不得从事下列活动：", ["提供虚假就业信息", "以暴力、胁迫、欺骗或其他非法手段从事职业中介活动", "为无合法证照的用人单位提供职业中介服务", "伪造、涂改、转让职业中介许可证", "扣押劳动者的居民身份证和其他证件，或者向劳动者收取抵押金", "与用人单位恶意串通损害求职者合法权益", "违反法律、法规规定的其他活动"]⟩
theorem rule_e90f7417c287_36 (e : Evidence) (k : Nat) (s : String) (h : check_e90f7417c287_36.items[k]? = some s) :
    (review check_e90f7417c287_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e90f7417c287_36 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e90f7417c287_36 e k s h, applicable check_e90f7417c287_36 e k s h⟩
example : probes check_e90f7417c287_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十五条（节选）　旅游者依法享有下列权利：（一）自主选择旅游经营者及其所提供的服务，自主选择服务类型或者服务项目，拒绝旅游经营者强行交易行为；（二）知悉服务内容、项目、规格、费用等真实情况，并按照约定获得质价相符的旅游服务；（三）因旅游经营者的过错导致旅游者人身、财产权益受到损害的，获得相应的赔偿；（四）人格尊严、民族风俗习惯和宗教信仰受到尊重；（五）法律、法规规定的和旅游合同约定的其他权利。
逐项权利核对
-/
def check_919056f00d1e_55 : Rule := ⟨.right, "旅游者依法享有下列权利：", ["自主选择旅游经营者及其所提供的服务，自主选择服务类型或者服务项目，拒绝旅游经营者强行交易行为", "知悉服务内容、项目、规格、费用等真实情况，并按照约定获得质价相符的旅游服务", "因旅游经营者的过错导致旅游者人身、财产权益受到损害的，获得相应的赔偿", "人格尊严、民族风俗习惯和宗教信仰受到尊重", "法律、法规规定的和旅游合同约定的其他权利"]⟩
theorem rule_919056f00d1e_55 (e : Evidence) (k : Nat) (s : String) (h : check_919056f00d1e_55.items[k]? = some s) :
    (review check_919056f00d1e_55 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_919056f00d1e_55 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_919056f00d1e_55 e k s h, applicable check_919056f00d1e_55 e k s h⟩
example : probes check_919056f00d1e_55 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第九条（节选）　村民选举委员会履行下列职责:（一）开展选举宣传工作；（二）拟定并公布选举实施方案；（三）培训本村选举工作人员；（四）登记参加选举的村民，审查参加选举的村民资格，公布参加选举的村民名单；（五）组织推选村民代表；（六）组织候选人的提名，审查候选人资格，公布候选人名单；（七）主持村民委员会的投票选举，公布选举结果；（八）总结选举工作，建立选举档案；（九）主持上一届村民委员会与新一届村民委员会的工作移交；（十）受理有关选举工作的申诉和举报，协调处理有关异议；（十一）办理选举工作中的其他事项。
逐项分工核对
-/
def check_7844bf58a150_9 : Rule := ⟨.responsibility, "村民选举委员会履行下列职责:", ["开展选举宣传工作", "拟定并公布选举实施方案", "培训本村选举工作人员", "登记参加选举的村民，审查参加选举的村民资格，公布参加选举的村民名单", "组织推选村民代表", "组织候选人的提名，审查候选人资格，公布候选人名单", "主持村民委员会的投票选举，公布选举结果", "总结选举工作，建立选举档案", "主持上一届村民委员会与新一届村民委员会的工作移交", "受理有关选举工作的申诉和举报，协调处理有关异议", "办理选举工作中的其他事项"]⟩
theorem rule_7844bf58a150_9 (e : Evidence) (k : Nat) (s : String) (h : check_7844bf58a150_9.items[k]? = some s) :
    (review check_7844bf58a150_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7844bf58a150_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_7844bf58a150_9 e k s h, applicable check_7844bf58a150_9 e k s h⟩
example : probes check_7844bf58a150_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第十八条（节选）　村民代表会议在选举期间主要履行下列职责:（一）讨论决定选举实施方案；（二）监督村民委员会选举工作；（三）通过监票人、计票人、唱票人、发票人、登记人和选票代写人等选举工作人员名单；（四）讨论决定是否在选举会场之外另设投票站；（五）讨论通过本村村民委员会选举工作经费预决算；（六）撤销或者变更村民选举委员会不适当的决定；（七）讨论决定村民选举委员会提出的其他事项。
逐项分工核对
-/
def check_7844bf58a150_18 : Rule := ⟨.responsibility, "村民代表会议在选举期间主要履行下列职责:", ["讨论决定选举实施方案", "监督村民委员会选举工作", "通过监票人、计票人、唱票人、发票人、登记人和选票代写人等选举工作人员名单", "讨论决定是否在选举会场之外另设投票站", "讨论通过本村村民委员会选举工作经费预决算", "撤销或者变更村民选举委员会不适当的决定", "讨论决定村民选举委员会提出的其他事项"]⟩
theorem rule_7844bf58a150_18 (e : Evidence) (k : Nat) (s : String) (h : check_7844bf58a150_18.items[k]? = some s) :
    (review check_7844bf58a150_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7844bf58a150_18 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_7844bf58a150_18 e k s h, applicable check_7844bf58a150_18 e k s h⟩
example : probes check_7844bf58a150_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十条（节选）　村民提名村民委员会成员候选人，应当从全体村民利益出发，推荐具备下列条件的人员:（一）遵守宪法、法律、法规和国家政策；（二）品行良好、公道正派；（三）热心公益、能够为村民服务、维护村民合法权益；（四）具有一定文化水平和工作能力。
逐项履行核对
-/
def check_7844bf58a150_20 : Rule := ⟨.duty, "村民提名村民委员会成员候选人，应当从全体村民利益出发，推荐具备下列条件的人员:", ["遵守宪法、法律、法规和国家政策", "品行良好、公道正派", "热心公益、能够为村民服务、维护村民合法权益", "具有一定文化水平和工作能力"]⟩
theorem rule_7844bf58a150_20 (e : Evidence) (k : Nat) (s : String) (h : check_7844bf58a150_20.items[k]? = some s) :
    (review check_7844bf58a150_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7844bf58a150_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7844bf58a150_20 e k s h, applicable check_7844bf58a150_20 e k s h⟩
example : probes check_7844bf58a150_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十九条（节选）　在机场内禁止下列违反道路管理规定的行为:（一）擅自占用、挖掘道路；（二）擅自进行有损道路设施的各种作业；（三）擅自建设各种地上、地下建筑物、构筑物；（四）未在道路施工现场设置明显标志和安全防护设施。
逐项禁令核对
-/
def check_91b31d7a41ce_39 : Rule := ⟨.prohibition, "在机场内禁止下列违反道路管理规定的行为:", ["擅自占用、挖掘道路", "擅自进行有损道路设施的各种作业", "擅自建设各种地上、地下建筑物、构筑物", "未在道路施工现场设置明显标志和安全防护设施"]⟩
theorem rule_91b31d7a41ce_39 (e : Evidence) (k : Nat) (s : String) (h : check_91b31d7a41ce_39.items[k]? = some s) :
    (review check_91b31d7a41ce_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_91b31d7a41ce_39 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_91b31d7a41ce_39 e k s h, applicable check_91b31d7a41ce_39 e k s h⟩
example : probes check_91b31d7a41ce_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十条（节选）　在机场内禁止下列违反绿化管理规定的行为:（一）侵占、破坏绿地、绿化设施；（二）擅自改变绿地、绿化设施用途；（三）临时使用绿地，未按照规定时间归还；（四）擅自移植、砍伐树木。
逐项禁令核对
-/
def check_91b31d7a41ce_40 : Rule := ⟨.prohibition, "在机场内禁止下列违反绿化管理规定的行为:", ["侵占、破坏绿地、绿化设施", "擅自改变绿地、绿化设施用途", "临时使用绿地，未按照规定时间归还", "擅自移植、砍伐树木"]⟩
theorem rule_91b31d7a41ce_40 (e : Evidence) (k : Nat) (s : String) (h : check_91b31d7a41ce_40.items[k]? = some s) :
    (review check_91b31d7a41ce_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_91b31d7a41ce_40 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_91b31d7a41ce_40 e k s h, applicable check_91b31d7a41ce_40 e k s h⟩
example : probes check_91b31d7a41ce_40 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十一条（节选）　在机场内禁止下列违反场容和环境卫生管理规定的行为:（一）随地吐痰、便溺，乱扔杂物，乱倒污物；（二）在建筑物、构筑物、公共设施和树木上涂写、刻画或者擅自悬挂、张贴宣传品等物品；（三）不履行环境卫生责任区清扫保洁责任；（四）运输垃圾、工程渣土以及其他散体、流体不作覆盖、密封，造成遗撒、泄漏；（五）建筑施工未采取相应措施，影响环境卫生；（六）随意倾倒、抛撒或者堆放建筑垃圾；（七）擅自设置户外广告。
逐项禁令核对
-/
def check_91b31d7a41ce_41 : Rule := ⟨.prohibition, "在机场内禁止下列违反场容和环境卫生管理规定的行为:", ["随地吐痰、便溺，乱扔杂物，乱倒污物", "在建筑物、构筑物、公共设施和树木上涂写、刻画或者擅自悬挂、张贴宣传品等物品", "不履行环境卫生责任区清扫保洁责任", "运输垃圾、工程渣土以及其他散体、流体不作覆盖、密封，造成遗撒、泄漏", "建筑施工未采取相应措施，影响环境卫生", "随意倾倒、抛撒或者堆放建筑垃圾", "擅自设置户外广告"]⟩
theorem rule_91b31d7a41ce_41 (e : Evidence) (k : Nat) (s : String) (h : check_91b31d7a41ce_41.items[k]? = some s) :
    (review check_91b31d7a41ce_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_91b31d7a41ce_41 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_91b31d7a41ce_41 e k s h, applicable check_91b31d7a41ce_41 e k s h⟩
example : probes check_91b31d7a41ce_41 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十七条（节选）　禁止实施下列危害高空气象观测站探测环境的行为:（一）在距放球点50米范围内，设置阻挡气象气球升空或者可能影响准确获取观测资料的障碍物；（二）民用建筑物、构筑物和铁路、道路与制氢室、储（用）氢室的防火间距小于25米，重要建筑物、构筑物和火源与制氢室、储（用）氢室的防火间距小于50米；（三）架空电力线与制氢室、储（用）氢室的防火间距小于1.5倍电杆高度；（四）使用卫星导航系统的高空气象观测站，其地面接收设备周围100米范围内，设置对电磁波反射强烈的物体和修建水库；（五）采用定向天线探测系统（雷达、无线电经纬仪）的高空气象观测站高空盛行风下风方向正负60度方位范围内的障碍物对探测系统的天线形成的遮挡仰角大于2度，四周障碍物对探测系统天线形成的遮挡仰角大于5度；（六）使用卫星导航系统的高空气象观测站，其四周的障碍物对卫星导航系统接收天线形成的遮挡仰角大于10度；（七）高空气象观测站四周电磁干扰源的防护不符合《对空情报雷达站电磁环境防护要求》（GB13618－1992）的相关规定。
逐项禁令核对
-/
def check_0821c50c221d_17 : Rule := ⟨.prohibition, "禁止实施下列危害高空气象观测站探测环境的行为:", ["在距放球点50米范围内，设置阻挡气象气球升空或者可能影响准确获取观测资料的障碍物", "民用建筑物、构筑物和铁路、道路与制氢室、储（用）氢室的防火间距小于25米，重要建筑物、构筑物和火源与制氢室、储（用）氢室的防火间距小于50米", "架空电力线与制氢室、储（用）氢室的防火间距小于1.5倍电杆高度", "使用卫星导航系统的高空气象观测站，其地面接收设备周围100米范围内，设置对电磁波反射强烈的物体和修建水库", "采用定向天线探测系统（雷达、无线电经纬仪）的高空气象观测站高空盛行风下风方向正负60度方位范围内的障碍物对探测系统的天线形成的遮挡仰角大于2度，四周障碍物对探测系统天线形成的遮挡仰角大于5度", "使用卫星导航系统的高空气象观测站，其四周的障碍物对卫星导航系统接收天线形成的遮挡仰角大于10度", "高空气象观测站四周电磁干扰源的防护不符合《对空情报雷达站电磁环境防护要求》（GB13618－1992）的相关规定"]⟩
theorem rule_0821c50c221d_17 (e : Evidence) (k : Nat) (s : String) (h : check_0821c50c221d_17.items[k]? = some s) :
    (review check_0821c50c221d_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0821c50c221d_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0821c50c221d_17 e k s h, applicable check_0821c50c221d_17 e k s h⟩
example : probes check_0821c50c221d_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十八条（节选）　禁止实施下列危害天气雷达站探测环境的行为:（一）障碍物对天气雷达造成的回波强度损失大于1分贝；（二）不可避免的有源干扰造成的雷达接收机灵敏度损失大于1分贝；（三）天气雷达站周边，其他电子设备在雷达工作频点及所占频谱范围内的干扰电压的容限值超过国家规定标准；（四）天气雷达站与典型的干扰源的最小防护间距大于国家规定的标准；（五）一级保护区内，存在对天气雷达探测造成遮挡的障碍物；（六）二级保护区内，周边所有障碍物的总遮挡方位角大于5度，障碍物的海拔高度、遮挡仰角、遮挡方位角、方位宽度不符合国家规定的标准。
逐项禁令核对
-/
def check_0821c50c221d_18 : Rule := ⟨.prohibition, "禁止实施下列危害天气雷达站探测环境的行为:", ["障碍物对天气雷达造成的回波强度损失大于1分贝", "不可避免的有源干扰造成的雷达接收机灵敏度损失大于1分贝", "天气雷达站周边，其他电子设备在雷达工作频点及所占频谱范围内的干扰电压的容限值超过国家规定标准", "天气雷达站与典型的干扰源的最小防护间距大于国家规定的标准", "一级保护区内，存在对天气雷达探测造成遮挡的障碍物", "二级保护区内，周边所有障碍物的总遮挡方位角大于5度，障碍物的海拔高度、遮挡仰角、遮挡方位角、方位宽度不符合国家规定的标准"]⟩
theorem rule_0821c50c221d_18 (e : Evidence) (k : Nat) (s : String) (h : check_0821c50c221d_18.items[k]? = some s) :
    (review check_0821c50c221d_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0821c50c221d_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0821c50c221d_18 e k s h, applicable check_0821c50c221d_18 e k s h⟩
example : probes check_0821c50c221d_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十二条（节选）　法律援助人员在办理法律援助案件中享有下列权利：（一）要求受援人提供与法律援助案件有关的证据或者材料；（二）请求法律援助机构和法律服务机构出具所需的证明或者材料；（三）要求有关国家机关和单位依法给予协助；（四）依法获得法律援助办案补贴；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_b04da6b8ebff_42 : Rule := ⟨.right, "法律援助人员在办理法律援助案件中享有下列权利：", ["要求受援人提供与法律援助案件有关的证据或者材料", "请求法律援助机构和法律服务机构出具所需的证明或者材料", "要求有关国家机关和单位依法给予协助", "依法获得法律援助办案补贴", "法律、法规规定的其他权利"]⟩
theorem rule_b04da6b8ebff_42 (e : Evidence) (k : Nat) (s : String) (h : check_b04da6b8ebff_42.items[k]? = some s) :
    (review check_b04da6b8ebff_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b04da6b8ebff_42 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b04da6b8ebff_42 e k s h, applicable check_b04da6b8ebff_42 e k s h⟩
example : probes check_b04da6b8ebff_42 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十五条（节选）　受援人应当承担下列义务：（一）如实陈述相关事实，提供有关证据或者材料，并对其真实性负责；（二）积极协助、配合法律援助人员实施法律援助；（三）在案件情况发生变化时，及时告知法律援助人员;（四）法律、法规规定的其他义务。
逐项履行核对
-/
def check_b04da6b8ebff_45 : Rule := ⟨.duty, "受援人应当承担下列义务：", ["如实陈述相关事实，提供有关证据或者材料，并对其真实性负责", "积极协助、配合法律援助人员实施法律援助", "在案件情况发生变化时，及时告知法律援助人员", "法律、法规规定的其他义务"]⟩
theorem rule_b04da6b8ebff_45 (e : Evidence) (k : Nat) (s : String) (h : check_b04da6b8ebff_45.items[k]? = some s) :
    (review check_b04da6b8ebff_45 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b04da6b8ebff_45 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b04da6b8ebff_45 e k s h, applicable check_b04da6b8ebff_45 e k s h⟩
example : probes check_b04da6b8ebff_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第五条（节选）　协助计划生育具体工作的单位，应当开展下列工作：（一）计划生育宣传教育；（二）配合乡（镇）人民政府或者街道办事处和计划生育行政管理部门，对已婚育龄流动人口开展孕情检查，落实避孕节育措施；（三）发现违反计划生育规定的行为，及时向乡（镇）人民政府或者街道办事处和计划生育行政管理部门报告。
逐项履行核对
-/
def check_8531d98ee642_5 : Rule := ⟨.duty, "协助计划生育具体工作的单位，应当开展下列工作：", ["计划生育宣传教育", "配合乡（镇）人民政府或者街道办事处和计划生育行政管理部门，对已婚育龄流动人口开展孕情检查，落实避孕节育措施", "发现违反计划生育规定的行为，及时向乡（镇）人民政府或者街道办事处和计划生育行政管理部门报告"]⟩
theorem rule_8531d98ee642_5 (e : Evidence) (k : Nat) (s : String) (h : check_8531d98ee642_5.items[k]? = some s) :
    (review check_8531d98ee642_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8531d98ee642_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8531d98ee642_5 e k s h, applicable check_8531d98ee642_5 e k s h⟩
example : probes check_8531d98ee642_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第二十一条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同约定，接受物业服务人提供的服务；（二）提议成立业主大会，提议召开业主大会会议，并就物业管理的相关事项提出建议；（三）提出制定和修改业主大会议事规则、管理规约的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督首次业主大会会议筹备组、业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_98bb4f2a7df6_21 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同约定，接受物业服务人提供的服务", "提议成立业主大会，提议召开业主大会会议，并就物业管理的相关事项提出建议", "提出制定和修改业主大会议事规则、管理规约的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督首次业主大会会议筹备组、业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_98bb4f2a7df6_21 (e : Evidence) (k : Nat) (s : String) (h : check_98bb4f2a7df6_21.items[k]? = some s) :
    (review check_98bb4f2a7df6_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_98bb4f2a7df6_21 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_98bb4f2a7df6_21 e k s h, applicable check_98bb4f2a7df6_21 e k s h⟩
example : probes check_98bb4f2a7df6_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十二条（节选）　物业服务人应当建立、保存下列物业服务档案和资料：（一）业主共有部分经营管理档案；（二）共用部位、共用设施设备档案及其运行、维修、养护记录；（三）水箱清洗记录及水箱水质检测报告；（四）业主名册；（五）签订的供水、供电、垃圾清运等书面协议；（六）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_98bb4f2a7df6_82 : Rule := ⟨.duty, "物业服务人应当建立、保存下列物业服务档案和资料：", ["业主共有部分经营管理档案", "共用部位、共用设施设备档案及其运行、维修、养护记录", "水箱清洗记录及水箱水质检测报告", "业主名册", "签订的供水、供电、垃圾清运等书面协议", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_98bb4f2a7df6_82 (e : Evidence) (k : Nat) (s : String) (h : check_98bb4f2a7df6_82.items[k]? = some s) :
    (review check_98bb4f2a7df6_82 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_98bb4f2a7df6_82 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_98bb4f2a7df6_82 e k s h, applicable check_98bb4f2a7df6_82 e k s h⟩
example : probes check_98bb4f2a7df6_82 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第十三条（节选）　探矿权申请人申领勘查许可证时，应当按照国家有关规定向有管理权的登记管理机关提交下列材料:（一）勘查申请登记书和申请的区块范围图；（二）省以上地质矿产主管部门核发的地质勘查单位资格证书及其复印件；（三）勘查工作计划、勘查项目合同或者委托勘查的证明文件；（四）勘查工作实施方案；（五）勘查登记管理机关规定提交的其他材料。
逐项履行核对
-/
def check_14d6367da2ce_13 : Rule := ⟨.duty, "探矿权申请人申领勘查许可证时，应当按照国家有关规定向有管理权的登记管理机关提交下列材料:", ["勘查申请登记书和申请的区块范围图", "省以上地质矿产主管部门核发的地质勘查单位资格证书及其复印件", "勘查工作计划、勘查项目合同或者委托勘查的证明文件", "勘查工作实施方案", "勘查登记管理机关规定提交的其他材料"]⟩
theorem rule_14d6367da2ce_13 (e : Evidence) (k : Nat) (s : String) (h : check_14d6367da2ce_13.items[k]? = some s) :
    (review check_14d6367da2ce_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14d6367da2ce_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14d6367da2ce_13 e k s h, applicable check_14d6367da2ce_13 e k s h⟩
example : probes check_14d6367da2ce_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十五条（节选）　县级以上人民政府统计机构在调查统计违法行为或者核查统计数据时，根据需要有权采取下列措施：（一）发出统计检查查询书，向检查对象查询有关事项；（二）要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；（三）就与检查有关的事项询问有关人员；（四）进入检查对象的业务场所和统计数据处理信息系统进行检查、核对；（五）经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；（六）对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制。
逐项权利核对
-/
def check_b0296096f321_35 : Rule := ⟨.right, "县级以上人民政府统计机构在调查统计违法行为或者核查统计数据时，根据需要有权采取下列措施：", ["发出统计检查查询书，向检查对象查询有关事项", "要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料", "就与检查有关的事项询问有关人员", "进入检查对象的业务场所和统计数据处理信息系统进行检查、核对", "经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料", "对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制"]⟩
theorem rule_b0296096f321_35 (e : Evidence) (k : Nat) (s : String) (h : check_b0296096f321_35.items[k]? = some s) :
    (review check_b0296096f321_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b0296096f321_35 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b0296096f321_35 e k s h, applicable check_b0296096f321_35 e k s h⟩
example : probes check_b0296096f321_35 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十五条（节选）　县级以上人民政府应当制定和落实农业扶持政策，采取财政和技术、工程等综合配套措施，组织开展下列农田基础设施建设：（一）农田水利设施；（二）农田防护林；（三）农田监测设施；（四）田间用电设施；（五）田间道路；（六）植物保护设施；（七）农田机械设施；（八）农田生产保护性设施；（九）其他有利于提高和保护耕地质量的农田基础设施。
逐项履行核对
-/
def check_aed8d7f8c4bc_15 : Rule := ⟨.duty, "县级以上人民政府应当制定和落实农业扶持政策，采取财政和技术、工程等综合配套措施，组织开展下列农田基础设施建设：", ["农田水利设施", "农田防护林", "农田监测设施", "田间用电设施", "田间道路", "植物保护设施", "农田机械设施", "农田生产保护性设施", "其他有利于提高和保护耕地质量的农田基础设施"]⟩
theorem rule_aed8d7f8c4bc_15 (e : Evidence) (k : Nat) (s : String) (h : check_aed8d7f8c4bc_15.items[k]? = some s) :
    (review check_aed8d7f8c4bc_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aed8d7f8c4bc_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_aed8d7f8c4bc_15 e k s h, applicable check_aed8d7f8c4bc_15 e k s h⟩
example : probes check_aed8d7f8c4bc_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十二条（节选）　财政部门应当加强对会计信息质量的监督，重点监督下列行为：（一）伪造、变造会计凭证、会计账簿以及其他会计资料；（二）虚构经济业务；（三）滥用会计准则进行不当盈余管理；（四）隐瞒或者虚列资产、负债、所有者权益。
逐项履行核对
-/
def check_1dc403572e10_12 : Rule := ⟨.duty, "财政部门应当加强对会计信息质量的监督，重点监督下列行为：", ["伪造、变造会计凭证、会计账簿以及其他会计资料", "虚构经济业务", "滥用会计准则进行不当盈余管理", "隐瞒或者虚列资产、负债、所有者权益"]⟩
theorem rule_1dc403572e10_12 (e : Evidence) (k : Nat) (s : String) (h : check_1dc403572e10_12.items[k]? = some s) :
    (review check_1dc403572e10_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1dc403572e10_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1dc403572e10_12 e k s h, applicable check_1dc403572e10_12 e k s h⟩
example : probes check_1dc403572e10_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十三条（节选）　财政部门、有关部门应当按照职责加强对会计师事务所、资产评估机构、税务师事务所、代理记账机构的执业监督，重点监督下列行为：（一）无证经营、超范围经营；（二）挂名执业、超出胜任能力执业；（三）在未履行必要程序、未获取充分适当证据的情况下出具报告；（四）出具虚假或者存在重大遗漏的报告。
逐项履行核对
-/
def check_1dc403572e10_13 : Rule := ⟨.duty, "财政部门、有关部门应当按照职责加强对会计师事务所、资产评估机构、税务师事务所、代理记账机构的执业监督，重点监督下列行为：", ["无证经营、超范围经营", "挂名执业、超出胜任能力执业", "在未履行必要程序、未获取充分适当证据的情况下出具报告", "出具虚假或者存在重大遗漏的报告"]⟩
theorem rule_1dc403572e10_13 (e : Evidence) (k : Nat) (s : String) (h : check_1dc403572e10_13.items[k]? = some s) :
    (review check_1dc403572e10_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1dc403572e10_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1dc403572e10_13 e k s h, applicable check_1dc403572e10_13 e k s h⟩
example : probes check_1dc403572e10_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十六条（节选）　计量行政执法人员在执法中具有下列职权：（一）对当事人、证人和有关单位进行询问；（二）进入经营场地和产品、商品存放地检查，并可依法抽取样品；（三）查阅、复制与被检查计量行为有关的票据、帐本、合同、凭证、文件、业务函电等资料；（四）使用录音、摄像等技术手段提取证据；（五）法律、法规规定的其他职权。
逐项职权核对
-/
def check_b7724ec948d2_16 : Rule := ⟨.power, "计量行政执法人员在执法中具有下列职权：", ["对当事人、证人和有关单位进行询问", "进入经营场地和产品、商品存放地检查，并可依法抽取样品", "查阅、复制与被检查计量行为有关的票据、帐本、合同、凭证、文件、业务函电等资料", "使用录音、摄像等技术手段提取证据", "法律、法规规定的其他职权"]⟩
theorem rule_b7724ec948d2_16 (e : Evidence) (k : Nat) (s : String) (h : check_b7724ec948d2_16.items[k]? = some s) :
    (review check_b7724ec948d2_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b7724ec948d2_16 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_b7724ec948d2_16 e k s h, applicable check_b7724ec948d2_16 e k s h⟩
example : probes check_b7724ec948d2_16 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第十五条（节选）　禁止任何组织或者个人从事下列活动：（一）擅自越过边境拦阻设施；（二）私自动用界江上的漂流木、流筏木排等；（三）越界从事采集、狩猎、捕捞和其他活动；（四）在界江（湖）中炸鱼、电鱼、毒鱼及进行危及人身安全的作业；（五）其他危害边境秩序及安全的活动。
逐项禁令核对
-/
def check_002ece5ef011_15 : Rule := ⟨.prohibition, "禁止任何组织或者个人从事下列活动：", ["擅自越过边境拦阻设施", "私自动用界江上的漂流木、流筏木排等", "越界从事采集、狩猎、捕捞和其他活动", "在界江（湖）中炸鱼、电鱼、毒鱼及进行危及人身安全的作业", "其他危害边境秩序及安全的活动"]⟩
theorem rule_002ece5ef011_15 (e : Evidence) (k : Nat) (s : String) (h : check_002ece5ef011_15.items[k]? = some s) :
    (review check_002ece5ef011_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_002ece5ef011_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_002ece5ef011_15 e k s h, applicable check_002ece5ef011_15 e k s h⟩
example : probes check_002ece5ef011_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第三十一条（节选）　客运站不得从事下列活动：（一）向客运经营者和旅客违法收费、摊派、推销各类物品；（二）对客运经营者实行不公平的服务；（三）不及时结算或者占用、挪用客运经营者的票款；（四）违反有关规定或者合同约定，对客运经营者扣罚票款或者收取违约金；（五）强迫客运经营者提前或者延缓发车；（六）在站外拦车检查；（七）以提供虚假信息等手段干扰旅客自由选择承运人。
逐项禁令核对
-/
def check_116a26f32e0c_31 : Rule := ⟨.prohibition, "客运站不得从事下列活动：", ["向客运经营者和旅客违法收费、摊派、推销各类物品", "对客运经营者实行不公平的服务", "不及时结算或者占用、挪用客运经营者的票款", "违反有关规定或者合同约定，对客运经营者扣罚票款或者收取违约金", "强迫客运经营者提前或者延缓发车", "在站外拦车检查", "以提供虚假信息等手段干扰旅客自由选择承运人"]⟩
theorem rule_116a26f32e0c_31 (e : Evidence) (k : Nat) (s : String) (h : check_116a26f32e0c_31.items[k]? = some s) :
    (review check_116a26f32e0c_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_116a26f32e0c_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_116a26f32e0c_31 e k s h, applicable check_116a26f32e0c_31 e k s h⟩
example : probes check_116a26f32e0c_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十条（节选）　检察机关应当依法履行下列职责:（一）建立健全预防职务犯罪工作联系协调机制，指导、监督、检查有关单位制定、落实预防职务犯罪工作计划；（二）对职务犯罪多发、易发的行业和领域以及重点部门、重大工程或者项目，开展专项预防和系统预防工作；（三）开展预防职务犯罪法制宣传和警示教育，提供法律咨询；（四）针对职务犯罪发生的原因、特点和规律进行预防调查，提出预防对策和检察建议；（五）收集、分析、处理职务犯罪信息，受理行贿犯罪档案查询；（六）预防职务犯罪的其他职责。
逐项履行核对
-/
def check_8459f33416d3_10 : Rule := ⟨.duty, "检察机关应当依法履行下列职责:", ["建立健全预防职务犯罪工作联系协调机制，指导、监督、检查有关单位制定、落实预防职务犯罪工作计划", "对职务犯罪多发、易发的行业和领域以及重点部门、重大工程或者项目，开展专项预防和系统预防工作", "开展预防职务犯罪法制宣传和警示教育，提供法律咨询", "针对职务犯罪发生的原因、特点和规律进行预防调查，提出预防对策和检察建议", "收集、分析、处理职务犯罪信息，受理行贿犯罪档案查询", "预防职务犯罪的其他职责"]⟩
theorem rule_8459f33416d3_10 (e : Evidence) (k : Nat) (s : String) (h : check_8459f33416d3_10.items[k]? = some s) :
    (review check_8459f33416d3_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8459f33416d3_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8459f33416d3_10 e k s h, applicable check_8459f33416d3_10 e k s h⟩
example : probes check_8459f33416d3_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十一条（节选）　监察机关应当依法履行下列职责:（一）检查行政监察对象履行职责的情况；（二）提出完善廉政制度的措施和建议；（三）受理对行政监察对象违反行政纪律的控告、检举；（四）收集、分析有关违反行政纪律行为的原因、特点和发展趋势信息，提出预防对策，建立预警机制；（五）调查处理违反行政纪律的案件，开展警示教育；（六）预防职务犯罪的其他职责。
逐项履行核对
-/
def check_8459f33416d3_11 : Rule := ⟨.duty, "监察机关应当依法履行下列职责:", ["检查行政监察对象履行职责的情况", "提出完善廉政制度的措施和建议", "受理对行政监察对象违反行政纪律的控告、检举", "收集、分析有关违反行政纪律行为的原因、特点和发展趋势信息，提出预防对策，建立预警机制", "调查处理违反行政纪律的案件，开展警示教育", "预防职务犯罪的其他职责"]⟩
theorem rule_8459f33416d3_11 (e : Evidence) (k : Nat) (s : String) (h : check_8459f33416d3_11.items[k]? = some s) :
    (review check_8459f33416d3_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8459f33416d3_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8459f33416d3_11 e k s h, applicable check_8459f33416d3_11 e k s h⟩
example : probes check_8459f33416d3_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十三条（节选）　国家机关、国有公司、企业、事业单位、人民团体应当履行下列职责:（一）制定预防职务犯罪工作方案，建立和完善工作机制，对所属单位的预防职务犯罪工作进行指导、监督；（二）开展预防职务犯罪的教育、宣传活动；（三）在职责范围内处理违纪违法行为，发现涉嫌职务犯罪的，及时移交司法机关；（四）对下级单位的预防职务犯罪工作进行检查、指导；（五）接受有关国家机关的监督、指导，如实提供有关情况和资料；（六）预防职务犯罪的其他职责。
逐项履行核对
-/
def check_8459f33416d3_13 : Rule := ⟨.duty, "国家机关、国有公司、企业、事业单位、人民团体应当履行下列职责:", ["制定预防职务犯罪工作方案，建立和完善工作机制，对所属单位的预防职务犯罪工作进行指导、监督", "开展预防职务犯罪的教育、宣传活动", "在职责范围内处理违纪违法行为，发现涉嫌职务犯罪的，及时移交司法机关", "对下级单位的预防职务犯罪工作进行检查、指导", "接受有关国家机关的监督、指导，如实提供有关情况和资料", "预防职务犯罪的其他职责"]⟩
theorem rule_8459f33416d3_13 (e : Evidence) (k : Nat) (s : String) (h : check_8459f33416d3_13.items[k]? = some s) :
    (review check_8459f33416d3_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8459f33416d3_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8459f33416d3_13 e k s h, applicable check_8459f33416d3_13 e k s h⟩
example : probes check_8459f33416d3_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
