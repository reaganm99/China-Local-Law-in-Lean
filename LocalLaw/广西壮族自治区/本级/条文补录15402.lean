import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十七条（节选）　从事道路运输车辆综合性能检测的机构，应当具备下列条件：（一）有与其经营业务相适应的场地和检测厂房；（二）有符合国家标准并经自治区市场监督管理部门计量检定合格的检测设备、仪器；（三）有相应的专业技术人员和管理人员；（四）有健全的道路运输车辆检测管理制度；（五）取得自治区市场监督管理部门的计量认证合格证。
连续编号分项核对·逐项要求的履行记录
-/
def check_80f6237fcd7d_27 : Rule :=
  ⟨"从事道路运输车辆综合性能检测的机构，应当具备下列条件：", .duty, ["有与其经营业务相适应的场地和检测厂房", "有符合国家标准并经自治区市场监督管理部门计量检定合格的检测设备、仪器", "有相应的专业技术人员和管理人员", "有健全的道路运输车辆检测管理制度", "取得自治区市场监督管理部门的计量认证合格证"]⟩
theorem rule_80f6237fcd7d_27 (e : Evidence) :
    confirmed check_80f6237fcd7d_27 e = true ↔ e.sameCase = true ∧ e.common check_80f6237fcd7d_27.head = .yes ∧
      (∃ s ∈ check_80f6237fcd7d_27.items, matched check_80f6237fcd7d_27 e s = true) ∧
      (requiresAll check_80f6237fcd7d_27.mode = true → ∀ s ∈ check_80f6237fcd7d_27.items, accounted check_80f6237fcd7d_27 e s = true) :=
  confirmed_iff check_80f6237fcd7d_27 e
set_option maxRecDepth 4096 in
example : tests check_80f6237fcd7d_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十二条（节选）　有下列情形之一的，由原许可机关吊销经营许可或者收缴道路运输证、客运标志牌：（一）道路运输企业使用不合格车辆或者聘用不符合条件的驾驶员从事道路运输经营的；（二）道路运输车辆或者驾驶员在十二个月内因超限超载被有关部门查处三次以上的；（三）客运驾驶员发生重大以上交通责任事故的；（四）运输企业发生一次死亡十人以上特大交通责任事故，经整改不合格的；（五）危险货物运输发生重大责任事故的。
连续编号分项核对·择一事由的触发
-/
def check_80f6237fcd7d_32 : Rule :=
  ⟨"有下列情形之一的，由原许可机关吊销经营许可或者收缴道路运输证、客运标志牌：", .reason, ["道路运输企业使用不合格车辆或者聘用不符合条件的驾驶员从事道路运输经营的", "道路运输车辆或者驾驶员在十二个月内因超限超载被有关部门查处三次以上的", "客运驾驶员发生重大以上交通责任事故的", "运输企业发生一次死亡十人以上特大交通责任事故，经整改不合格的", "危险货物运输发生重大责任事故的"]⟩
theorem rule_80f6237fcd7d_32 (e : Evidence) :
    confirmed check_80f6237fcd7d_32 e = true ↔ e.sameCase = true ∧ e.common check_80f6237fcd7d_32.head = .yes ∧
      (∃ s ∈ check_80f6237fcd7d_32.items, matched check_80f6237fcd7d_32 e s = true) ∧
      (requiresAll check_80f6237fcd7d_32.mode = true → ∀ s ∈ check_80f6237fcd7d_32.items, accounted check_80f6237fcd7d_32 e s = true) :=
  confirmed_iff check_80f6237fcd7d_32 e
set_option maxRecDepth 4096 in
example : tests check_80f6237fcd7d_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十八条（节选）　申请猎捕国家二级保护野生动物、自治区重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的，应当提供以下材料：（一）申请表；（二）猎捕方案，包括猎捕目的、数量、地点、期限、方法、工具以及安全措施等；（三）法律法规规定的其他材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_f0b12360e673_18 : Rule :=
  ⟨"申请猎捕国家二级保护野生动物、自治区重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的，应当提供以下材料：", .duty, ["申请表", "猎捕方案，包括猎捕目的、数量、地点、期限、方法、工具以及安全措施等", "法律法规规定的其他材料"]⟩
theorem rule_f0b12360e673_18 (e : Evidence) :
    confirmed check_f0b12360e673_18 e = true ↔ e.sameCase = true ∧ e.common check_f0b12360e673_18.head = .yes ∧
      (∃ s ∈ check_f0b12360e673_18.items, matched check_f0b12360e673_18 e s = true) ∧
      (requiresAll check_f0b12360e673_18.mode = true → ∀ s ∈ check_f0b12360e673_18.items, accounted check_f0b12360e673_18 e s = true) :=
  confirmed_iff check_f0b12360e673_18 e
set_option maxRecDepth 4096 in
example : tests check_f0b12360e673_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十三条（节选）　禁止在铁路线路安全保护区内实施以下危及铁路安全的行为：（一）烧荒，放养牲畜，排污，倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质；（二）种植影响铁路安全和行车瞭望的树木等植物；（三）采用彩钢瓦、铁皮、塑料薄膜等轻质材料搭建板房、彩钢棚、塑料大棚，悬挂广告牌（匾）；（四）燃放烟花、焰火或者焚烧垃圾、祭品等排放烟雾、粉尘、火焰、废气的物质；（五）法律法规禁止的其他危及铁路安全的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_2defe9659d0d_23 : Rule :=
  ⟨"禁止在铁路线路安全保护区内实施以下危及铁路安全的行为：", .candidate, ["烧荒，放养牲畜，排污，倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质", "种植影响铁路安全和行车瞭望的树木等植物", "采用彩钢瓦、铁皮、塑料薄膜等轻质材料搭建板房、彩钢棚、塑料大棚，悬挂广告牌（匾）", "燃放烟花、焰火或者焚烧垃圾、祭品等排放烟雾、粉尘、火焰、废气的物质", "法律法规禁止的其他危及铁路安全的行为"]⟩
theorem rule_2defe9659d0d_23 (e : Evidence) :
    confirmed check_2defe9659d0d_23 e = true ↔ e.sameCase = true ∧ e.common check_2defe9659d0d_23.head = .yes ∧
      (∃ s ∈ check_2defe9659d0d_23.items, matched check_2defe9659d0d_23 e s = true) ∧
      (requiresAll check_2defe9659d0d_23.mode = true → ∀ s ∈ check_2defe9659d0d_23.items, accounted check_2defe9659d0d_23 e s = true) :=
  confirmed_iff check_2defe9659d0d_23 e
set_option maxRecDepth 4096 in
example : tests check_2defe9659d0d_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十二条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）开展技艺传授、技艺展示、艺术创作、学术研究等活动；（二）自主选择、培养传承人；（三）合理利用非物质文化遗产代表性项目；（四）依法获取补助经费；（五）与非物质文化遗产保护相关的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_f7666d3403b1_22 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人享有下列权利：", .candidate, ["开展技艺传授、技艺展示、艺术创作、学术研究等活动", "自主选择、培养传承人", "合理利用非物质文化遗产代表性项目", "依法获取补助经费", "与非物质文化遗产保护相关的其他权利"]⟩
theorem rule_f7666d3403b1_22 (e : Evidence) :
    confirmed check_f7666d3403b1_22 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_22.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_22.items, matched check_f7666d3403b1_22 e s = true) ∧
      (requiresAll check_f7666d3403b1_22.mode = true → ∀ s ∈ check_f7666d3403b1_22.items, accounted check_f7666d3403b1_22 e s = true) :=
  confirmed_iff check_f7666d3403b1_22 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十三条（节选）　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：（一）开展传承活动，培养后继人才；（二）妥善保存相关的实物、资料；（三）配合县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查；（四）参与非物质文化遗产公益性宣传；（五）与非物质文化遗产保护相关的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_f7666d3403b1_23 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当履行下列义务：", .duty, ["开展传承活动，培养后继人才", "妥善保存相关的实物、资料", "配合县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查", "参与非物质文化遗产公益性宣传", "与非物质文化遗产保护相关的其他义务"]⟩
theorem rule_f7666d3403b1_23 (e : Evidence) :
    confirmed check_f7666d3403b1_23 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_23.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_23.items, matched check_f7666d3403b1_23 e s = true) ∧
      (requiresAll check_f7666d3403b1_23.mode = true → ∀ s ∈ check_f7666d3403b1_23.items, accounted check_f7666d3403b1_23 e s = true) :=
  confirmed_iff check_f7666d3403b1_23 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十八条（节选）　食品摊贩不得有下列行为：（一）经营来源不明的食品；（二）使用不符合食品安全标准或者要求的食品原料制作食品；（三）超范围、超限量使用食品添加剂或者使用食品添加剂以外的化学物质制作食品；（四）经营超过保质期的食品；（五）违反食品安全法律、法规的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_a5651f64cedf_28 : Rule :=
  ⟨"食品摊贩不得有下列行为：", .prohibited, ["经营来源不明的食品", "使用不符合食品安全标准或者要求的食品原料制作食品", "超范围、超限量使用食品添加剂或者使用食品添加剂以外的化学物质制作食品", "经营超过保质期的食品", "违反食品安全法律、法规的其他行为"]⟩
theorem rule_a5651f64cedf_28 (e : Evidence) :
    confirmed check_a5651f64cedf_28 e = true ↔ e.sameCase = true ∧ e.common check_a5651f64cedf_28.head = .yes ∧
      (∃ s ∈ check_a5651f64cedf_28.items, matched check_a5651f64cedf_28 e s = true) ∧
      (requiresAll check_a5651f64cedf_28.mode = true → ∀ s ∈ check_a5651f64cedf_28.items, accounted check_a5651f64cedf_28 e s = true) :=
  confirmed_iff check_a5651f64cedf_28 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十一条（节选）　县级以上人民政府市场监督管理部门对食品小作坊、小餐饮和食品摊贩履行食品安全监督管理职责时，有权采取下列措施：（一）对生产经营场所、摊点实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料；（四）查封、扣押有证据证明不符合食品安全标准或者存在安全隐患的食品、食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的工具、设备；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_a5651f64cedf_31 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门对食品小作坊、小餐饮和食品摊贩履行食品安全监督管理职责时，有权采取下列措施：", .candidate, ["对生产经营场所、摊点实施现场检查", "对生产经营的食品进行抽样检验", "查阅、复制有关合同、票据、账簿以及其他有关资料", "查封、扣押有证据证明不符合食品安全标准或者存在安全隐患的食品、食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的工具、设备", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_a5651f64cedf_31 (e : Evidence) :
    confirmed check_a5651f64cedf_31 e = true ↔ e.sameCase = true ∧ e.common check_a5651f64cedf_31.head = .yes ∧
      (∃ s ∈ check_a5651f64cedf_31.items, matched check_a5651f64cedf_31 e s = true) ∧
      (requiresAll check_a5651f64cedf_31.mode = true → ∀ s ∈ check_a5651f64cedf_31.items, accounted check_a5651f64cedf_31 e s = true) :=
  confirmed_iff check_a5651f64cedf_31 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十四条（节选）　车辆驾驶人及同乘人员不得有下列妨碍高速公路交费通行秩序的行为：（一）拒交、逃交、少交车辆通行费；（二）强行冲卡；（三）故意堵塞收费道口；（四）侮辱、威胁、殴打收费人员；（五）破坏收费设施设备、干扰收费系统正常运行；（六）屏蔽、调换通行卡或者使用伪造的通行卡；（七）使用伪造、变造的通行费优惠证明文件；（八）冒充享受通行费减免政策车辆；（九）其他妨碍高速公路交费通行秩序的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_a940fc36abe8_24 : Rule :=
  ⟨"车辆驾驶人及同乘人员不得有下列妨碍高速公路交费通行秩序的行为：", .prohibited, ["拒交、逃交、少交车辆通行费", "强行冲卡", "故意堵塞收费道口", "侮辱、威胁、殴打收费人员", "破坏收费设施设备、干扰收费系统正常运行", "屏蔽、调换通行卡或者使用伪造的通行卡", "使用伪造、变造的通行费优惠证明文件", "冒充享受通行费减免政策车辆", "其他妨碍高速公路交费通行秩序的行为"]⟩
theorem rule_a940fc36abe8_24 (e : Evidence) :
    confirmed check_a940fc36abe8_24 e = true ↔ e.sameCase = true ∧ e.common check_a940fc36abe8_24.head = .yes ∧
      (∃ s ∈ check_a940fc36abe8_24.items, matched check_a940fc36abe8_24 e s = true) ∧
      (requiresAll check_a940fc36abe8_24.mode = true → ∀ s ∈ check_a940fc36abe8_24.items, accounted check_a940fc36abe8_24 e s = true) :=
  confirmed_iff check_a940fc36abe8_24 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
