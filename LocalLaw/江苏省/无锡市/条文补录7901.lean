import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十条（节选）　有以下情形之一的，申请人可以一并申请登记：（一）预购商品房预告登记与预购商品房抵押预告登记；（二）预购商品房预告登记转房屋所有权登记与预购商品房抵押预告登记转抵押权登记；（三）不动产转移登记与抵押权登记；（四）不动产变更登记导致抵押权变更的，不动产变更登记与抵押权变更登记；（五）不动产变更、转移登记致使地役权变更、转移的，不动产变更登记、转移登记与地役权变更、转移登记；（六）不动产坐落、界址、用途、面积等状况发生变化的变更登记与其他登记；（七）继承人将自己的不动产份额转让给其他继承人，涉及的继承转移登记与其他转移登记；（八）法律、法规规定可以一并申请登记的其他情形。
择一事由和适用性核对
-/
def check_adf5ac18c003_10 : Rule :=
  ⟨"有以下情形之一的，申请人可以一并申请登记：", .trigger, "预购商品房预告登记与预购商品房抵押预告登记", "预购商品房预告登记转房屋所有权登记与预购商品房抵押预告登记转抵押权登记", ["不动产转移登记与抵押权登记",
   "不动产变更登记导致抵押权变更的，不动产变更登记与抵押权变更登记",
   "不动产变更、转移登记致使地役权变更、转移的，不动产变更登记、转移登记与地役权变更、转移登记",
   "不动产坐落、界址、用途、面积等状况发生变化的变更登记与其他登记",
   "继承人将自己的不动产份额转让给其他继承人，涉及的继承转移登记与其他转移登记",
   "法律、法规规定可以一并申请登记的其他情形"]⟩
theorem rule_adf5ac18c003_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_adf5ac18c003_10 s xs = hit check_adf5ac18c003_10.mode ↔
      s = .yes ∧ xs.length = count check_adf5ac18c003_10 ∧ witness check_adf5ac18c003_10.mode ∈ xs :=
  hit_iff check_adf5ac18c003_10 s xs
example : tests check_adf5ac18c003_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第十条（节选）　从事客运、货运出租汽车经营的企业，应当具备下列条件：（一）具备企业法人资格且注册资本达到规定标准；（二）用于运营业务的车辆等级达到一级车况；（三）具有五十辆以上的运营车辆或者相应的资金；（四）除固定资产外，具有不少于车辆总价值百分之五的流动资金；（五）车辆及配套设施、设备、标志符合国家标准、行业标准和市人民政府的有关规定；（六）有与经营规模相适应的经营用房和停车场地;（七）有良好的银行资信、财务状况及相应的偿债能力；（八）有与经营业务相适应的并经考试合格的驾驶员；（九）有与经营业务相适应的技术、财务和经营管理人员。
逐项履行和适用性核对
-/
def check_75b813b18933_10 : Rule :=
  ⟨"从事客运、货运出租汽车经营的企业，应当具备下列条件：", .joint, "具备企业法人资格且注册资本达到规定标准", "用于运营业务的车辆等级达到一级车况", ["具有五十辆以上的运营车辆或者相应的资金",
   "除固定资产外，具有不少于车辆总价值百分之五的流动资金",
   "车辆及配套设施、设备、标志符合国家标准、行业标准和市人民政府的有关规定",
   "有与经营规模相适应的经营用房和停车场地",
   "有良好的银行资信、财务状况及相应的偿债能力",
   "有与经营业务相适应的并经考试合格的驾驶员",
   "有与经营业务相适应的技术、财务和经营管理人员"]⟩
theorem rule_75b813b18933_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_75b813b18933_10 s xs = hit check_75b813b18933_10.mode ↔
      s = .yes ∧ xs.length = count check_75b813b18933_10 ∧ witness check_75b813b18933_10.mode ∈ xs :=
  hit_iff check_75b813b18933_10 s xs
example : tests check_75b813b18933_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第二十六条（节选）　车辆租赁服务经营企业应当建立、健全车辆租赁服务管理制度，并遵守下列规定：（一）按照批准的经营范围营业；（二）按照市物价部门核定的标准收费；（三）使用税务部门监制的车费发票。
逐项履行和适用性核对
-/
def check_75b813b18933_26 : Rule :=
  ⟨"车辆租赁服务经营企业应当建立、健全车辆租赁服务管理制度，并遵守下列规定：", .joint, "按照批准的经营范围营业", "按照市物价部门核定的标准收费", ["使用税务部门监制的车费发票"]⟩
theorem rule_75b813b18933_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_75b813b18933_26 s xs = hit check_75b813b18933_26.mode ↔
      s = .yes ∧ xs.length = count check_75b813b18933_26 ∧ witness check_75b813b18933_26.mode ∈ xs :=
  hit_iff check_75b813b18933_26 s xs
example : tests check_75b813b18933_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_277a9dd402aa_51 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_277a9dd402aa_51 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_277a9dd402aa_51 s xs = hit check_277a9dd402aa_51.mode ↔
      s = .yes ∧ xs.length = count check_277a9dd402aa_51 ∧ witness check_277a9dd402aa_51.mode ∈ xs :=
  hit_iff check_277a9dd402aa_51 s xs
example : tests check_277a9dd402aa_51 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十五条（节选）　生活垃圾处理单位应当按照有关规定和技术标准处理生活垃圾，并遵守下列规定：（一）按照规定配置处理设施以及管理、操作人员；（二）配备污染物治理设施并保持其正常运行，按照规定及时处理废水、废气、废渣、噪声等，防止对周边环境造成污染；（三）安装污染物排放在线监测系统和超标报警装置，在线监测系统应当与环境卫生行政管理部门、生态环境行政管理部门监管系统联网，并及时报送主要污染物排放数据；（四）建立环境信息公开制度，依法向社会公开年度环境报告书、生活垃圾处理设施主要污染物排放数据、环境监测等信息；（五）做好场（厂）区道路、厂房和垃圾处理设施设备及其辅助设施设备的定期保养和维护，确保设施、设备状况良好，外观整洁；（六）健全安全管理制度，配备安全设施，确保处理设施安全稳定运行；（七）建立管理台账，对每日接收和处理的生活垃圾进行计量，按照要求将统计数据和报表报送所在地环境卫生行政管理部门；（八）有关生活垃圾分类处理的其他规定。
逐项履行和适用性核对
-/
def check_9e42d22ba14c_35 : Rule :=
  ⟨"生活垃圾处理单位应当按照有关规定和技术标准处理生活垃圾，并遵守下列规定：", .joint, "按照规定配置处理设施以及管理、操作人员", "配备污染物治理设施并保持其正常运行，按照规定及时处理废水、废气、废渣、噪声等，防止对周边环境造成污染", ["安装污染物排放在线监测系统和超标报警装置，在线监测系统应当与环境卫生行政管理部门、生态环境行政管理部门监管系统联网，并及时报送主要污染物排放数据",
   "建立环境信息公开制度，依法向社会公开年度环境报告书、生活垃圾处理设施主要污染物排放数据、环境监测等信息",
   "做好场（厂）区道路、厂房和垃圾处理设施设备及其辅助设施设备的定期保养和维护，确保设施、设备状况良好，外观整洁",
   "健全安全管理制度，配备安全设施，确保处理设施安全稳定运行",
   "建立管理台账，对每日接收和处理的生活垃圾进行计量，按照要求将统计数据和报表报送所在地环境卫生行政管理部门",
   "有关生活垃圾分类处理的其他规定"]⟩
theorem rule_9e42d22ba14c_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9e42d22ba14c_35 s xs = hit check_9e42d22ba14c_35.mode ↔
      s = .yes ∧ xs.length = count check_9e42d22ba14c_35 ∧ witness check_9e42d22ba14c_35.mode ∈ xs :=
  hit_iff check_9e42d22ba14c_35 s xs
example : tests check_9e42d22ba14c_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
