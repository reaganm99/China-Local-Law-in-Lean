import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第八条（节选）　建设单位在依法办理交通建设工程施工许可或者开工备案前，应当办理工程质量和安全生产监督手续并提交下列材料：（一）项目概况说明书，包括工程项目名称、地点、建设单位、联系方式等内容；（二）初步设计、施工图批复文件；（三）勘察、设计、施工、监理等合同；（四）勘察、设计、施工、监理单位的资质证明材料；（五）法律、法规规定的其他材料。
逐项履行核对
-/
def check_80fadcb6927e_8 : Rule := ⟨.duty, "建设单位在依法办理交通建设工程施工许可或者开工备案前，应当办理工程质量和安全生产监督手续并提交下列材料：", ["项目概况说明书，包括工程项目名称、地点、建设单位、联系方式等内容", "初步设计、施工图批复文件", "勘察、设计、施工、监理等合同", "勘察、设计、施工、监理单位的资质证明材料", "法律、法规规定的其他材料"]⟩
theorem rule_80fadcb6927e_8 (e : Evidence) (k : Nat) (s : String) (h : check_80fadcb6927e_8.items[k]? = some s) :
    (review check_80fadcb6927e_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_80fadcb6927e_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_80fadcb6927e_8 e k s h, applicable check_80fadcb6927e_8 e k s h⟩
example : probes check_80fadcb6927e_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十条（节选）　人民调解委员会可以采用下列形式设立：（一）由村民委员会、居民委员会设立人民调解委员会；（二）由乡镇人民政府、街道办事处设立人民调解委员会；（三）由企业事业单位根据需要设立人民调解委员会；（四）根据需要由区域性、行业性组织设立人民调解委员会。
逐项权限核对
-/
def check_dffff1f9936f_10 : Rule := ⟨.option, "人民调解委员会可以采用下列形式设立：", ["由村民委员会、居民委员会设立人民调解委员会", "由乡镇人民政府、街道办事处设立人民调解委员会", "由企业事业单位根据需要设立人民调解委员会", "根据需要由区域性、行业性组织设立人民调解委员会"]⟩
theorem rule_dffff1f9936f_10 (e : Evidence) (k : Nat) (s : String) (h : check_dffff1f9936f_10.items[k]? = some s) :
    (review check_dffff1f9936f_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dffff1f9936f_10 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_dffff1f9936f_10 e k s h, applicable check_dffff1f9936f_10 e k s h⟩
example : probes check_dffff1f9936f_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第四十条（节选）　在人民调解活动中，纠纷当事人享有下列权利：（一）委托特别授权的代理人提出申请、参加调解和订立人民调解协议；（二）自主决定接受、不接受或者终止调解；（三）要求有关调解人员回避；（四）不受压制强迫，表达真实意愿，提出合理要求；（五）自愿达成调解协议。
逐项权利核对
-/
def check_dffff1f9936f_40 : Rule := ⟨.right, "在人民调解活动中，纠纷当事人享有下列权利：", ["委托特别授权的代理人提出申请、参加调解和订立人民调解协议", "自主决定接受、不接受或者终止调解", "要求有关调解人员回避", "不受压制强迫，表达真实意愿，提出合理要求", "自愿达成调解协议"]⟩
theorem rule_dffff1f9936f_40 (e : Evidence) (k : Nat) (s : String) (h : check_dffff1f9936f_40.items[k]? = some s) :
    (review check_dffff1f9936f_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dffff1f9936f_40 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_dffff1f9936f_40 e k s h, applicable check_dffff1f9936f_40 e k s h⟩
example : probes check_dffff1f9936f_40 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第三十二条（节选）　驾驶员在从事巡游出租车服务过程中不得有下列拒绝载客的行为：（一）空车待租状态下，停车问询、得知乘客去向后，拒绝载客的；（二）空车待租状态下，在乘客集散点或者路边拒绝载客的；（三）在经营区域内以自定营运目的地等方式挑选乘客的；（四）接受电召服务预约后，未按照承诺提供服务的；（五）其他无正当理由拒绝载客的。
逐项禁令核对
-/
def check_4aceeae286f2_32 : Rule := ⟨.prohibition, "驾驶员在从事巡游出租车服务过程中不得有下列拒绝载客的行为：", ["空车待租状态下，停车问询、得知乘客去向后，拒绝载客的", "空车待租状态下，在乘客集散点或者路边拒绝载客的", "在经营区域内以自定营运目的地等方式挑选乘客的", "接受电召服务预约后，未按照承诺提供服务的", "其他无正当理由拒绝载客的"]⟩
theorem rule_4aceeae286f2_32 (e : Evidence) (k : Nat) (s : String) (h : check_4aceeae286f2_32.items[k]? = some s) :
    (review check_4aceeae286f2_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4aceeae286f2_32 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4aceeae286f2_32 e k s h, applicable check_4aceeae286f2_32 e k s h⟩
example : probes check_4aceeae286f2_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十条（节选）　特许经营者依法享有下列权利：（一）独立经营管理的权利，国家机关、社会团体和其他组织不得非法干预其正常经营活动；（二）根据特许经营协议的约定，通过对提供的公共产品或者服务收费以及市政府合理补偿或者法律、法规规定的其他方式取得合理收益；（三）请求市政府及其有关部门制止和排除侵害特许经营权的行为；（四）对发展规划和价格等的调整提出建议；（五）享受有关的优惠政策和财政补贴；（六）法律、法规、规章规定和特许经营协议约定的其他权利。
逐项权利核对
-/
def check_e7856c8760e3_20 : Rule := ⟨.right, "特许经营者依法享有下列权利：", ["独立经营管理的权利，国家机关、社会团体和其他组织不得非法干预其正常经营活动", "根据特许经营协议的约定，通过对提供的公共产品或者服务收费以及市政府合理补偿或者法律、法规规定的其他方式取得合理收益", "请求市政府及其有关部门制止和排除侵害特许经营权的行为", "对发展规划和价格等的调整提出建议", "享受有关的优惠政策和财政补贴", "法律、法规、规章规定和特许经营协议约定的其他权利"]⟩
theorem rule_e7856c8760e3_20 (e : Evidence) (k : Nat) (s : String) (h : check_e7856c8760e3_20.items[k]? = some s) :
    (review check_e7856c8760e3_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e7856c8760e3_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e7856c8760e3_20 e k s h, applicable check_e7856c8760e3_20 e k s h⟩
example : probes check_e7856c8760e3_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第十六条（节选）　施工单位应当加强施工现场管理，采取下列措施规范建筑垃圾的排放：（一）在施工现场公示建筑垃圾的产生量、种类、运输单位、清运工期、利用处置去向等内容；（二）按照相关规定在施工工地出口设置车辆冲洗和排水、沉淀设施并确保其正常使用；（三）按照建筑垃圾处置核准文件要求处置建筑垃圾；（四）法律、法规的其他规定。
逐项履行核对
-/
def check_e93747391600_16 : Rule := ⟨.duty, "施工单位应当加强施工现场管理，采取下列措施规范建筑垃圾的排放：", ["在施工现场公示建筑垃圾的产生量、种类、运输单位、清运工期、利用处置去向等内容", "按照相关规定在施工工地出口设置车辆冲洗和排水、沉淀设施并确保其正常使用", "按照建筑垃圾处置核准文件要求处置建筑垃圾", "法律、法规的其他规定"]⟩
theorem rule_e93747391600_16 (e : Evidence) (k : Nat) (s : String) (h : check_e93747391600_16.items[k]? = some s) :
    (review check_e93747391600_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e93747391600_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e93747391600_16 e k s h, applicable check_e93747391600_16 e k s h⟩
example : probes check_e93747391600_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十九条（节选）　旅游经营者及其从业人员不得有下列侵害旅游者权益的行为：（一）不依法履行与旅游者签订的旅游合同；（二）降低服务标准；（三）对提供的商品和服务的范围、内容、标准等作虚假宣传，或者使用模糊的信息欺骗和误导旅游者；（四）与其他单位或者个人恶意串通，采取欺骗、胁迫、误导等手段招徕旅游者；（五）其他侵害旅游者权益的行为。
逐项禁令核对
-/
def check_03816d55ea45_39 : Rule := ⟨.prohibition, "旅游经营者及其从业人员不得有下列侵害旅游者权益的行为：", ["不依法履行与旅游者签订的旅游合同", "降低服务标准", "对提供的商品和服务的范围、内容、标准等作虚假宣传，或者使用模糊的信息欺骗和误导旅游者", "与其他单位或者个人恶意串通，采取欺骗、胁迫、误导等手段招徕旅游者", "其他侵害旅游者权益的行为"]⟩
theorem rule_03816d55ea45_39 (e : Evidence) (k : Nat) (s : String) (h : check_03816d55ea45_39.items[k]? = some s) :
    (review check_03816d55ea45_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_03816d55ea45_39 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_03816d55ea45_39 e k s h, applicable check_03816d55ea45_39 e k s h⟩
example : probes check_03816d55ea45_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十八条（节选）　公民应当自觉维护公共卫生，遵守下列社会卫生规范：（一）不随地吐痰、便溺；（二）不乱扔、乱倒垃圾、污物；（三）不在禁止吸烟的公共场所吸烟；（四）不从事其他有碍社会卫生的活动。
逐项履行核对
-/
def check_e7f66d2f8b24_18 : Rule := ⟨.duty, "公民应当自觉维护公共卫生，遵守下列社会卫生规范：", ["不随地吐痰、便溺", "不乱扔、乱倒垃圾、污物", "不在禁止吸烟的公共场所吸烟", "不从事其他有碍社会卫生的活动"]⟩
theorem rule_e7f66d2f8b24_18 (e : Evidence) (k : Nat) (s : String) (h : check_e7f66d2f8b24_18.items[k]? = some s) :
    (review check_e7f66d2f8b24_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e7f66d2f8b24_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e7f66d2f8b24_18 e k s h, applicable check_e7f66d2f8b24_18 e k s h⟩
example : probes check_e7f66d2f8b24_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第十四条（节选）　业主在物业管理活动中，依法享有下列权利：（一）提议召开业主大会会议；（二）参加业主大会会议，行使投票权；（三）就制定或者修改管理规约、业主大会议事规则，选聘、解聘物业服务人以及其他物业管理事项提出意见和建议；（四）选举业主委员会成员、候补成员，享有被选举权；（五）监督业主委员会、物业管理委员会的工作；（六）按照物业服务合同的约定，接受物业服务人提供的服务，监督物业服务人履行物业服务合同；（七）就选举、表决、共有收入等事项享有知情权；（八）监督共有部分的管理、使用；（九）监督建筑物及其附属设施的维修资金（以下简称物业专项维修资金）、业主共有收入的管理、使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_2b7f3803d975_14 : Rule := ⟨.right, "业主在物业管理活动中，依法享有下列权利：", ["提议召开业主大会会议", "参加业主大会会议，行使投票权", "就制定或者修改管理规约、业主大会议事规则，选聘、解聘物业服务人以及其他物业管理事项提出意见和建议", "选举业主委员会成员、候补成员，享有被选举权", "监督业主委员会、物业管理委员会的工作", "按照物业服务合同的约定，接受物业服务人提供的服务，监督物业服务人履行物业服务合同", "就选举、表决、共有收入等事项享有知情权", "监督共有部分的管理、使用", "监督建筑物及其附属设施的维修资金（以下简称物业专项维修资金）、业主共有收入的管理、使用", "法律、法规规定的其他权利"]⟩
theorem rule_2b7f3803d975_14 (e : Evidence) (k : Nat) (s : String) (h : check_2b7f3803d975_14.items[k]? = some s) :
    (review check_2b7f3803d975_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b7f3803d975_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2b7f3803d975_14 e k s h, applicable check_2b7f3803d975_14 e k s h⟩
example : probes check_2b7f3803d975_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十七条（节选）　市容环卫主管部门履行下列生活垃圾监督管理职责：（一）制定相关生活垃圾管理制度；（二）对生活垃圾处理单位的作业水平、服务质量、安全生产等情况进行监督检查，必要时可以向生活垃圾处理单位派驻监督员；（三）紧急情况下对生活垃圾收集、运输单位、处理单位进行应急管理和调度；（四）受理、处理社会公众对生活垃圾管理活动的投诉；（五）法律、法规规定的其他监督管理职责。
逐项分工核对
-/
def check_29d522835563_57 : Rule := ⟨.responsibility, "市容环卫主管部门履行下列生活垃圾监督管理职责：", ["制定相关生活垃圾管理制度", "对生活垃圾处理单位的作业水平、服务质量、安全生产等情况进行监督检查，必要时可以向生活垃圾处理单位派驻监督员", "紧急情况下对生活垃圾收集、运输单位、处理单位进行应急管理和调度", "受理、处理社会公众对生活垃圾管理活动的投诉", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_29d522835563_57 (e : Evidence) (k : Nat) (s : String) (h : check_29d522835563_57.items[k]? = some s) :
    (review check_29d522835563_57 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29d522835563_57 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_29d522835563_57 e k s h, applicable check_29d522835563_57 e k s h⟩
example : probes check_29d522835563_57 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
