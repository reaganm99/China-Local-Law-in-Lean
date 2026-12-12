import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第二十三条（节选）　职工代表享有下列权利：（一）选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构组织的培训和企业民主管理活动；（三）对企业执行职工代表大会决议情况进行监督、检查；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_3d9a3046d31d_23 : Rule := ⟨.right, "职工代表享有下列权利：", ["选举权、被选举权和表决权", "参加职工代表大会及其工作机构组织的培训和企业民主管理活动", "对企业执行职工代表大会决议情况进行监督、检查", "法律、法规规定的其他权利"]⟩
theorem rule_3d9a3046d31d_23 (e : Evidence) (k : Nat) (s : String) (h : check_3d9a3046d31d_23.items[k]? = some s) :
    (review check_3d9a3046d31d_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3d9a3046d31d_23 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3d9a3046d31d_23 e k s h, applicable check_3d9a3046d31d_23 e k s h⟩
example : probes check_3d9a3046d31d_23 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十条（节选）　县级以上人民政府及有关部门应当组织实施下列居家社区养老服务工作：（一）按照养老服务设施规划，建设居家社区养老服务设施；（二）支持机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务；（三）落实政府购买服务、经费补贴等扶持政策措施；（四）鼓励支持居家适老化改造、设立家庭养老床位，由养老服务机构以及其他组织和个人提供上门照护服务，对符合条件的特殊困难老年人家庭适老化改造给予适当补贴；（五）鼓励农村集体经济组织和个人利用闲置的校舍、集体用房、民房等有效资源，开展居家社区养老服务；（六）组织、指导乡镇人民政府、街道办事处以及机关、企业事业单位、社会组织和个人参与居家社区养老服务。
逐项履行核对
-/
def check_0fd56186d8c8_10 : Rule := ⟨.duty, "县级以上人民政府及有关部门应当组织实施下列居家社区养老服务工作：", ["按照养老服务设施规划，建设居家社区养老服务设施", "支持机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务", "落实政府购买服务、经费补贴等扶持政策措施", "鼓励支持居家适老化改造、设立家庭养老床位，由养老服务机构以及其他组织和个人提供上门照护服务，对符合条件的特殊困难老年人家庭适老化改造给予适当补贴", "鼓励农村集体经济组织和个人利用闲置的校舍、集体用房、民房等有效资源，开展居家社区养老服务", "组织、指导乡镇人民政府、街道办事处以及机关、企业事业单位、社会组织和个人参与居家社区养老服务"]⟩
theorem rule_0fd56186d8c8_10 (e : Evidence) (k : Nat) (s : String) (h : check_0fd56186d8c8_10.items[k]? = some s) :
    (review check_0fd56186d8c8_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0fd56186d8c8_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0fd56186d8c8_10 e k s h, applicable check_0fd56186d8c8_10 e k s h⟩
example : probes check_0fd56186d8c8_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第二十五条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用水质符合国家标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）法律法规规定的其他权利。
逐项权利核对
-/
def check_f50b929bac03_25 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用水质符合国家标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "法律法规规定的其他权利"]⟩
theorem rule_f50b929bac03_25 (e : Evidence) (k : Nat) (s : String) (h : check_f50b929bac03_25.items[k]? = some s) :
    (review check_f50b929bac03_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f50b929bac03_25 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f50b929bac03_25 e k s h, applicable check_f50b929bac03_25 e k s h⟩
example : probes check_f50b929bac03_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十九条（节选）　当事人可以依法自主选择下列途径化解纠纷：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）法律法规规定的其他途径。
逐项权限核对
-/
def check_efdd6ec6e3bf_19 : Rule := ⟨.option, "当事人可以依法自主选择下列途径化解纠纷：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "诉讼", "法律法规规定的其他途径"]⟩
theorem rule_efdd6ec6e3bf_19 (e : Evidence) (k : Nat) (s : String) (h : check_efdd6ec6e3bf_19.items[k]? = some s) :
    (review check_efdd6ec6e3bf_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_efdd6ec6e3bf_19 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_efdd6ec6e3bf_19 e k s h, applicable check_efdd6ec6e3bf_19 e k s h⟩
example : probes check_efdd6ec6e3bf_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十八条（节选）　施工单位应当根据施工承包合同制定具体的扬尘污染防治实施方案，落实下列扬尘污染防治措施：（一）在施工工地设置硬质封闭围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施；（二）在施工工地公示扬尘污染防治措施、负责人及扬尘监督管理主管部门等信息；（三）在施工工地出口设置高压冲洗车辆设施和沉淀过滤设施，施工车辆冲洗干净后方可上路行驶；（四）工程渣土等建筑垃圾、建筑土方应当及时清运，在场地内堆存的，应当采用密闭式防尘网遮盖，工程渣土等建筑垃圾应当进行资源化处理；（五）道路挖掘施工过程中，及时覆盖破损路面，并采取洒水等措施防治扬尘污染，道路挖掘施工完成后及时修复路面；（六）城市规划区内建设工程应当按照国家和本省有关规定使用预拌混凝土；（七）施工工地建筑结构脚手架外侧设置密目式防尘网，在建筑物、构筑物上运送散装物料，应当采用密闭方式清运，禁止高空抛掷、扬撒；（八）施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法进行切割；（九）法律、法规和省人民政府规定的其他扬尘污染防治措施。
逐项履行核对
-/
def check_2d7c3fc23df0_28 : Rule := ⟨.duty, "施工单位应当根据施工承包合同制定具体的扬尘污染防治实施方案，落实下列扬尘污染防治措施：", ["在施工工地设置硬质封闭围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施", "在施工工地公示扬尘污染防治措施、负责人及扬尘监督管理主管部门等信息", "在施工工地出口设置高压冲洗车辆设施和沉淀过滤设施，施工车辆冲洗干净后方可上路行驶", "工程渣土等建筑垃圾、建筑土方应当及时清运，在场地内堆存的，应当采用密闭式防尘网遮盖，工程渣土等建筑垃圾应当进行资源化处理", "道路挖掘施工过程中，及时覆盖破损路面，并采取洒水等措施防治扬尘污染，道路挖掘施工完成后及时修复路面", "城市规划区内建设工程应当按照国家和本省有关规定使用预拌混凝土", "施工工地建筑结构脚手架外侧设置密目式防尘网，在建筑物、构筑物上运送散装物料，应当采用密闭方式清运，禁止高空抛掷、扬撒", "施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法进行切割", "法律、法规和省人民政府规定的其他扬尘污染防治措施"]⟩
theorem rule_2d7c3fc23df0_28 (e : Evidence) (k : Nat) (s : String) (h : check_2d7c3fc23df0_28.items[k]? = some s) :
    (review check_2d7c3fc23df0_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2d7c3fc23df0_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2d7c3fc23df0_28 e k s h, applicable check_2d7c3fc23df0_28 e k s h⟩
example : probes check_2d7c3fc23df0_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第三十五条（节选）　机动车停车不得有下列情形：（一）在设有禁停标志、标线的路段或者人行横道、施工地段停车；（二）在交叉路口、铁路道口、急弯路、宽度不足4米的窄路、桥梁、陡坡、隧道以及距离上述地点50米以内的路段停车；（三）在公共汽车站、急救站、加油站、消防栓或者消防队（站）门前以及距离上述地点30米以内的路段内，非使用上述设施停车；（四）法律、法规、规章规定的其他情形。
逐项禁令核对
-/
def check_e83476478a4d_35 : Rule := ⟨.prohibition, "机动车停车不得有下列情形：", ["在设有禁停标志、标线的路段或者人行横道、施工地段停车", "在交叉路口、铁路道口、急弯路、宽度不足4米的窄路、桥梁、陡坡、隧道以及距离上述地点50米以内的路段停车", "在公共汽车站、急救站、加油站、消防栓或者消防队（站）门前以及距离上述地点30米以内的路段内，非使用上述设施停车", "法律、法规、规章规定的其他情形"]⟩
theorem rule_e83476478a4d_35 (e : Evidence) (k : Nat) (s : String) (h : check_e83476478a4d_35.items[k]? = some s) :
    (review check_e83476478a4d_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e83476478a4d_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e83476478a4d_35 e k s h, applicable check_e83476478a4d_35 e k s h⟩
example : probes check_e83476478a4d_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十四条（节选）　志愿者享有下列权利：（一）根据自己的意愿参加志愿服务活动；（二）获得与所从事志愿服务活动相关的信息和培训；（三）获得与所从事志愿服务活动的必要条件或安全保障；（四）向组织开展志愿服务活动的志愿服务组织、国家机关、人民团体、企业事业单位和其他组织（以下统称志愿服务活动的组织者）提出意见和建议；（五）自身有志愿服务需求时优先获得志愿服务；（六）依法享有的其他权利。
逐项权利核对
-/
def check_6f1dcee04ca7_14 : Rule := ⟨.right, "志愿者享有下列权利：", ["根据自己的意愿参加志愿服务活动", "获得与所从事志愿服务活动相关的信息和培训", "获得与所从事志愿服务活动的必要条件或安全保障", "向组织开展志愿服务活动的志愿服务组织、国家机关、人民团体、企业事业单位和其他组织（以下统称志愿服务活动的组织者）提出意见和建议", "自身有志愿服务需求时优先获得志愿服务", "依法享有的其他权利"]⟩
theorem rule_6f1dcee04ca7_14 (e : Evidence) (k : Nat) (s : String) (h : check_6f1dcee04ca7_14.items[k]? = some s) :
    (review check_6f1dcee04ca7_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6f1dcee04ca7_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6f1dcee04ca7_14 e k s h, applicable check_6f1dcee04ca7_14 e k s h⟩
example : probes check_6f1dcee04ca7_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二十七条（节选）　任何单位和个人不得有下列违反政府非税收入票据管理的行为：（一）违反规定印制政府非税收入票据；（二）转让、出借、串用、代开政府非税收入票据；（三）伪造、变造、买卖、擅自销毁政府非税收入票据；（四）伪造、使用伪造的政府非税收入票据监制章；（五）使用非法票据；（六）法律、法规、规章、规范性文件规定的其他行为。
逐项禁令核对
-/
def check_0c926f0b3f59_27 : Rule := ⟨.prohibition, "任何单位和个人不得有下列违反政府非税收入票据管理的行为：", ["违反规定印制政府非税收入票据", "转让、出借、串用、代开政府非税收入票据", "伪造、变造、买卖、擅自销毁政府非税收入票据", "伪造、使用伪造的政府非税收入票据监制章", "使用非法票据", "法律、法规、规章、规范性文件规定的其他行为"]⟩
theorem rule_0c926f0b3f59_27 (e : Evidence) (k : Nat) (s : String) (h : check_0c926f0b3f59_27.items[k]? = some s) :
    (review check_0c926f0b3f59_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c926f0b3f59_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0c926f0b3f59_27 e k s h, applicable check_0c926f0b3f59_27 e k s h⟩
example : probes check_0c926f0b3f59_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第二十七条（节选）　旅游景区经营者不得向旅游者提供下列游览项目:（一）含有损害国家利益和民族尊严内容的；（二）含有民族、种族、宗教、性别等歧视内容的；（三）含有淫秽、低俗、迷信、赌博、涉毒内容的；（四）含有法律、法规禁止的其他内容。
逐项禁令核对
-/
def check_1b2cdf90fd3b_27 : Rule := ⟨.prohibition, "旅游景区经营者不得向旅游者提供下列游览项目:", ["含有损害国家利益和民族尊严内容的", "含有民族、种族、宗教、性别等歧视内容的", "含有淫秽、低俗、迷信、赌博、涉毒内容的", "含有法律、法规禁止的其他内容"]⟩
theorem rule_1b2cdf90fd3b_27 (e : Evidence) (k : Nat) (s : String) (h : check_1b2cdf90fd3b_27.items[k]? = some s) :
    (review check_1b2cdf90fd3b_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b2cdf90fd3b_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1b2cdf90fd3b_27 e k s h, applicable check_1b2cdf90fd3b_27 e k s h⟩
example : probes check_1b2cdf90fd3b_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十条（节选）　省人民政府无线电主管部门进行监督检查时，有权采取下列措施：（一）进行现场检查、勘验、取证；（二）要求被检查、调查的单位或者个人提供有关资料；（三）询问当事人和证人，制作询问笔录；（四）责令停止使用；（五）实施必要的技术性措施，制止或者阻断非法无线电发射；（六）依法查封、暂扣非法或者产生有害干扰的无线电台（站）、无线电发射设备或者可以辐射无线电波的非无线电设备。
逐项权利核对
-/
def check_f42452526143_50 : Rule := ⟨.right, "省人民政府无线电主管部门进行监督检查时，有权采取下列措施：", ["进行现场检查、勘验、取证", "要求被检查、调查的单位或者个人提供有关资料", "询问当事人和证人，制作询问笔录", "责令停止使用", "实施必要的技术性措施，制止或者阻断非法无线电发射", "依法查封、暂扣非法或者产生有害干扰的无线电台（站）、无线电发射设备或者可以辐射无线电波的非无线电设备"]⟩
theorem rule_f42452526143_50 (e : Evidence) (k : Nat) (s : String) (h : check_f42452526143_50.items[k]? = some s) :
    (review check_f42452526143_50 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f42452526143_50 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f42452526143_50 e k s h, applicable check_f42452526143_50 e k s h⟩
example : probes check_f42452526143_50 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第十九条（节选）　提名推荐候选人，应当从全体村民利益出发，推荐具备下列条件的选民为候选人：（一）拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益，有工作能力；（二）一般具有初中以上文化程度；（三）具有能够正常履行职责的身体条件；（四）现任村党组织和村民委员会成员在任期和离任经济责任审计中未发现严重违法违纪违规问题；（五）现任村党组织和村民委员会成员在任期五年内，年度考核或者民主评议没有两次被评为不称职；（六）具备法律、法规规定的其他条件。
逐项履行核对
-/
def check_95be9d924bec_19 : Rule := ⟨.duty, "提名推荐候选人，应当从全体村民利益出发，推荐具备下列条件的选民为候选人：", ["拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益，有工作能力", "一般具有初中以上文化程度", "具有能够正常履行职责的身体条件", "现任村党组织和村民委员会成员在任期和离任经济责任审计中未发现严重违法违纪违规问题", "现任村党组织和村民委员会成员在任期五年内，年度考核或者民主评议没有两次被评为不称职", "具备法律、法规规定的其他条件"]⟩
theorem rule_95be9d924bec_19 (e : Evidence) (k : Nat) (s : String) (h : check_95be9d924bec_19.items[k]? = some s) :
    (review check_95be9d924bec_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95be9d924bec_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_95be9d924bec_19 e k s h, applicable check_95be9d924bec_19 e k s h⟩
example : probes check_95be9d924bec_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十条（节选）　任何单位和个人不得有下列假冒授权品种的行为：（一）使用伪造的新品种权证书与权号；（二）使用已经被终止或者被宣告无效新品种权的证书、权号；（三）以非授权品种冒充授权品种；（四）以此种授权品种冒充他种授权品种；（五）其他足以使他人将非授权品种误认为授权品种的行为。
逐项禁令核对
-/
def check_b74b4ce88ee8_20 : Rule := ⟨.prohibition, "任何单位和个人不得有下列假冒授权品种的行为：", ["使用伪造的新品种权证书与权号", "使用已经被终止或者被宣告无效新品种权的证书、权号", "以非授权品种冒充授权品种", "以此种授权品种冒充他种授权品种", "其他足以使他人将非授权品种误认为授权品种的行为"]⟩
theorem rule_b74b4ce88ee8_20 (e : Evidence) (k : Nat) (s : String) (h : check_b74b4ce88ee8_20.items[k]? = some s) :
    (review check_b74b4ce88ee8_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b74b4ce88ee8_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b74b4ce88ee8_20 e k s h, applicable check_b74b4ce88ee8_20 e k s h⟩
example : probes check_b74b4ce88ee8_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十八条（节选）　本规定实施前，生态保护红线内已依法批准对生态环境有不利影响的建设项目，应当根据对生态环境影响的程度，分别采取下列方式进行处理：（一）对已建成或者在建的项目，县级以上人民政府应当建立退出机制，引导项目进行改造或者产业转型升级，逐步调整为与生态环境不相抵触的适宜用途;（二）对尚未开工的项目，应当调整为资源消耗低、环境影响小的项目，并严格控制开发强度和用地功能。
逐项履行核对
-/
def check_5b94af03ea2b_18 : Rule := ⟨.duty, "本规定实施前，生态保护红线内已依法批准对生态环境有不利影响的建设项目，应当根据对生态环境影响的程度，分别采取下列方式进行处理：", ["对已建成或者在建的项目，县级以上人民政府应当建立退出机制，引导项目进行改造或者产业转型升级，逐步调整为与生态环境不相抵触的适宜用途", "对尚未开工的项目，应当调整为资源消耗低、环境影响小的项目，并严格控制开发强度和用地功能"]⟩
theorem rule_5b94af03ea2b_18 (e : Evidence) (k : Nat) (s : String) (h : check_5b94af03ea2b_18.items[k]? = some s) :
    (review check_5b94af03ea2b_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5b94af03ea2b_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5b94af03ea2b_18 e k s h, applicable check_5b94af03ea2b_18 e k s h⟩
example : probes check_5b94af03ea2b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第三十五条（节选）　县级以上人民政府及有关部门对建设、运行绿色建筑或者对既有民用建筑进行绿色化改造的，可以实施下列激励措施：（一）绿色建筑新技术、新工艺、新产品、新设备的研发费用，可以按照国家有关规定享受税收优惠;（二）二星级以上绿色建筑、超低能耗建筑、近零能耗建筑、低碳建筑、零碳建筑、绿色市政基础设施工程等项目，在各类建筑工程奖项评审中予以优先；（三）引导金融机构在绿色建筑的全寿命期内提供绿色建筑质量保证保险、绿色信贷、绿色债券、碳金融等金融服务；（四）对在绿色建筑工作中做出显著成绩的单位和个人，由县级以上人民政府按照国家及本省有关规定给予表彰和奖励；（五）其他激励措施。
逐项权限核对
-/
def check_6f95e019e52d_35 : Rule := ⟨.option, "县级以上人民政府及有关部门对建设、运行绿色建筑或者对既有民用建筑进行绿色化改造的，可以实施下列激励措施：", ["绿色建筑新技术、新工艺、新产品、新设备的研发费用，可以按照国家有关规定享受税收优惠", "二星级以上绿色建筑、超低能耗建筑、近零能耗建筑、低碳建筑、零碳建筑、绿色市政基础设施工程等项目，在各类建筑工程奖项评审中予以优先", "引导金融机构在绿色建筑的全寿命期内提供绿色建筑质量保证保险、绿色信贷、绿色债券、碳金融等金融服务", "对在绿色建筑工作中做出显著成绩的单位和个人，由县级以上人民政府按照国家及本省有关规定给予表彰和奖励", "其他激励措施"]⟩
theorem rule_6f95e019e52d_35 (e : Evidence) (k : Nat) (s : String) (h : check_6f95e019e52d_35.items[k]? = some s) :
    (review check_6f95e019e52d_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6f95e019e52d_35 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_6f95e019e52d_35 e k s h, applicable check_6f95e019e52d_35 e k s h⟩
example : probes check_6f95e019e52d_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十五条（节选）　计量行政部门在计量监督检查中，可以行使下列职权：（一）进入生产、经营场地和产品存放地检查；（二）要求被检查人提供有效的产品检验报告或者合格证明；（三）查阅、复制有关发票、账册、凭证、文件、业务电函和其他有关资料，使用照相、录像等手段取得所需的证明材料；（四）询问被检查的当事人、利害关系人、证明人，并要求其提供证明材料和有关资料；（五）现场发现被检查人违法制造、销售计量器具的，有权责令其停止生产、销售，并提供生产、销售及库存产品的数量和其他有关情况。
逐项职权核对
-/
def check_80853f44d315_25 : Rule := ⟨.power, "计量行政部门在计量监督检查中，可以行使下列职权：", ["进入生产、经营场地和产品存放地检查", "要求被检查人提供有效的产品检验报告或者合格证明", "查阅、复制有关发票、账册、凭证、文件、业务电函和其他有关资料，使用照相、录像等手段取得所需的证明材料", "询问被检查的当事人、利害关系人、证明人，并要求其提供证明材料和有关资料", "现场发现被检查人违法制造、销售计量器具的，有权责令其停止生产、销售，并提供生产、销售及库存产品的数量和其他有关情况"]⟩
theorem rule_80853f44d315_25 (e : Evidence) (k : Nat) (s : String) (h : check_80853f44d315_25.items[k]? = some s) :
    (review check_80853f44d315_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_80853f44d315_25 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_80853f44d315_25 e k s h, applicable check_80853f44d315_25 e k s h⟩
example : probes check_80853f44d315_25 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第十八条（节选）　邮政企业及其从业人员不得有下列行为：（一）冒领用户邮件、汇款；（二）强迫用户使用高资费业务或者购买指定物品；（三）擅自改变资费标准或者增加收费项目;（四）不履行已公开作出的承诺或者进行虚假宣传;（五）刁难用户或者对投诉用户进行打击报复；（六）故意延误邮件传递时间；（七）拒绝办理依法应当办理的邮政业务；（八）违法提供用户使用邮政业务的信息资料；（九）利用带有邮政专用标志的车辆从事邮件运递以外的经营性活动，或者转让、出租、出借带有邮政专用标志的车辆；（十）转让、出借、出租邮政日戳、邮资机、邮袋、邮政业务单据、邮政夹钳等邮政专用品，或者用于其他用途；（十一）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_54f7ec134c97_18 : Rule := ⟨.prohibition, "邮政企业及其从业人员不得有下列行为：", ["冒领用户邮件、汇款", "强迫用户使用高资费业务或者购买指定物品", "擅自改变资费标准或者增加收费项目", "不履行已公开作出的承诺或者进行虚假宣传", "刁难用户或者对投诉用户进行打击报复", "故意延误邮件传递时间", "拒绝办理依法应当办理的邮政业务", "违法提供用户使用邮政业务的信息资料", "利用带有邮政专用标志的车辆从事邮件运递以外的经营性活动，或者转让、出租、出借带有邮政专用标志的车辆", "转让、出借、出租邮政日戳、邮资机、邮袋、邮政业务单据、邮政夹钳等邮政专用品，或者用于其他用途", "法律、法规禁止的其他行为"]⟩
theorem rule_54f7ec134c97_18 (e : Evidence) (k : Nat) (s : String) (h : check_54f7ec134c97_18.items[k]? = some s) :
    (review check_54f7ec134c97_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_54f7ec134c97_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_54f7ec134c97_18 e k s h, applicable check_54f7ec134c97_18 e k s h⟩
example : probes check_54f7ec134c97_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
