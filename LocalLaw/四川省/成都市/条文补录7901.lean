import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第十二条（节选）　有下列情形之一的，民政部门可以根据管理权限按照第十条规定的程序启动更名程序：（一）在市辖区和市人民政府确定的特定区域范围内或者其他区域县级行政区划范围内同类地名同音，或者地名使用多音字、生僻字和容易产生歧义的字；（二）派生地名与主地名不一致的；（三）因规划调整需要变更道路名称的；（四）在项目建设施工前或者施工中因开发建设主体发生变更，需要变更建筑物名称的，或者已建成建筑物所有权发生整体转移，需要变更建筑物名称的；（五）因自然变化和城市建设等原因导致地域上的地理实体被改造、被拆除或者消失，造成原标准地名与改变后情况不符的；（六）依照法律法规可以依法更名的其他情形。
择一事由和适用性核对
-/
def check_9d4a7a2729ee_12 : Rule :=
  ⟨"有下列情形之一的，民政部门可以根据管理权限按照第十条规定的程序启动更名程序：", .trigger, "在市辖区和市人民政府确定的特定区域范围内或者其他区域县级行政区划范围内同类地名同音，或者地名使用多音字、生僻字和容易产生歧义的字", "派生地名与主地名不一致的", ["因规划调整需要变更道路名称的",
   "在项目建设施工前或者施工中因开发建设主体发生变更，需要变更建筑物名称的，或者已建成建筑物所有权发生整体转移，需要变更建筑物名称的",
   "因自然变化和城市建设等原因导致地域上的地理实体被改造、被拆除或者消失，造成原标准地名与改变后情况不符的",
   "依照法律法规可以依法更名的其他情形"]⟩
theorem rule_9d4a7a2729ee_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9d4a7a2729ee_12 s xs = hit check_9d4a7a2729ee_12.mode ↔
      s = .yes ∧ xs.length = count check_9d4a7a2729ee_12 ∧ witness check_9d4a7a2729ee_12.mode ∈ xs :=
  hit_iff check_9d4a7a2729ee_12 s xs
example : tests check_9d4a7a2729ee_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第三十五条（节选）　经营者应当加强驾驶员和营运车辆管理，遵守下列规定：（一）依法与驾驶员签订劳动合同、经营合同或者协议，明确双方权利义务，开展有关法律法规、职业道德、服务规范、安全生产等方面的培训及考核；（二）按规定对营运车辆进行维护、年度审验，保证营运车辆技术状况良好；（三）营运车辆车身外观、标志设施符合规定，从事巡游车经营的，保持计程计价设备完好、准确，按规定向计量部门申请检定，从事网约车经营的，保持服务平台计程计时设施设备的完好、准确；（四）实时准确传输车辆营运数据至交通运输主管部门监管系统；（五）提供服务的营运车辆持有效车辆运输证、提供服务的驾驶员持有效从业资格证，并按规定办理注册或者报备手续；（六）在服务平台显著位置显示营运车辆与驾驶员的许可证件信息；（七）营运证件、专用标志、专用设施遗失或者损毁的，经营者或者驾驶员应当在二十四小时内向交通运输主管部门报告并申请补办，专用设施补办期间，相关车辆不得从事营运活动；（八）法律、法规、规章规定的其他要求。
逐项履行和适用性核对
-/
def check_113683b3c590_35 : Rule :=
  ⟨"经营者应当加强驾驶员和营运车辆管理，遵守下列规定：", .joint, "依法与驾驶员签订劳动合同、经营合同或者协议，明确双方权利义务，开展有关法律法规、职业道德、服务规范、安全生产等方面的培训及考核", "按规定对营运车辆进行维护、年度审验，保证营运车辆技术状况良好", ["营运车辆车身外观、标志设施符合规定，从事巡游车经营的，保持计程计价设备完好、准确，按规定向计量部门申请检定，从事网约车经营的，保持服务平台计程计时设施设备的完好、准确",
   "实时准确传输车辆营运数据至交通运输主管部门监管系统",
   "提供服务的营运车辆持有效车辆运输证、提供服务的驾驶员持有效从业资格证，并按规定办理注册或者报备手续",
   "在服务平台显著位置显示营运车辆与驾驶员的许可证件信息",
   "营运证件、专用标志、专用设施遗失或者损毁的，经营者或者驾驶员应当在二十四小时内向交通运输主管部门报告并申请补办，专用设施补办期间，相关车辆不得从事营运活动",
   "法律、法规、规章规定的其他要求"]⟩
theorem rule_113683b3c590_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_113683b3c590_35 s xs = hit check_113683b3c590_35.mode ↔
      s = .yes ∧ xs.length = count check_113683b3c590_35 ∧ witness check_113683b3c590_35.mode ∈ xs :=
  hit_iff check_113683b3c590_35 s xs
example : tests check_113683b3c590_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十二条（节选）　因举办大型文化、旅游、体育、公益活动或者商品交易会、展销会等需要设置临时户外广告的，应当提前五日向载体所在地的区（市）县城市管理行政主管部门提出申请，并提供下列材料：（一）申请书；（二）企业、事业单位的营业执照或者组织机构代码证的复印件；（三）市或者区（市）县人民政府的批准文件；（四）临时户外广告设置的形式和范围；（五）法律、法规规定的其他材料。
逐项履行和适用性核对
-/
def check_1d3a7abe210d_22 : Rule :=
  ⟨"因举办大型文化、旅游、体育、公益活动或者商品交易会、展销会等需要设置临时户外广告的，应当提前五日向载体所在地的区（市）县城市管理行政主管部门提出申请，并提供下列材料：", .joint, "申请书", "企业、事业单位的营业执照或者组织机构代码证的复印件", ["市或者区（市）县人民政府的批准文件",
   "临时户外广告设置的形式和范围",
   "法律、法规规定的其他材料"]⟩
theorem rule_1d3a7abe210d_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1d3a7abe210d_22 s xs = hit check_1d3a7abe210d_22.mode ↔
      s = .yes ∧ xs.length = count check_1d3a7abe210d_22 ∧ witness check_1d3a7abe210d_22.mode ∈ xs :=
  hit_iff check_1d3a7abe210d_22 s xs
example : tests check_1d3a7abe210d_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二十八条（节选）　申请《房屋结构安全批准书》，应当提交下列资料：（一）房屋权属证明文件；（二）原设计单位或者具有相应资质条件的设计单位提出的设计方案、施工图。
逐项履行和适用性核对
-/
def check_fdf4e9e1e583_28 : Rule :=
  ⟨"申请《房屋结构安全批准书》，应当提交下列资料：", .joint, "房屋权属证明文件", "原设计单位或者具有相应资质条件的设计单位提出的设计方案、施工图", []⟩
theorem rule_fdf4e9e1e583_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fdf4e9e1e583_28 s xs = hit check_fdf4e9e1e583_28.mode ↔
      s = .yes ∧ xs.length = count check_fdf4e9e1e583_28 ∧ witness check_fdf4e9e1e583_28.mode ∈ xs :=
  hit_iff check_fdf4e9e1e583_28 s xs
example : tests check_fdf4e9e1e583_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第四十八条（节选）　物业服务人及其工作人员不得有下列行为：（一）挪用、侵占业主共有资金；（二）擅自改变物业共有部分用途；（三）泄露业主信息或者将业主信息用于与物业服务无关的活动；（四）法律、法规、规章规定的其他损害业主利益的行为。
逐项禁止与行为发生核对
-/
def check_82d30cd49249_48 : Rule :=
  ⟨"物业服务人及其工作人员不得有下列行为：", .ban, "挪用、侵占业主共有资金", "擅自改变物业共有部分用途", ["泄露业主信息或者将业主信息用于与物业服务无关的活动",
   "法律、法规、规章规定的其他损害业主利益的行为"]⟩
theorem rule_82d30cd49249_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_82d30cd49249_48 s xs = hit check_82d30cd49249_48.mode ↔
      s = .yes ∧ xs.length = count check_82d30cd49249_48 ∧ witness check_82d30cd49249_48.mode ∈ xs :=
  hit_iff check_82d30cd49249_48 s xs
example : tests check_82d30cd49249_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第五十六条（节选）　科学技术计划项目评审人或者奖励评审人在科学技术计划项目评审或者奖励评审活动中有下列行为之一的，取消从事评审工作的资格：（一）提出虚假意见或者泄露评审信息，造成严重后果的；（二）泄露国家秘密或者泄露企业商业秘密侵犯企业合法权益的。
择一事由和适用性核对
-/
def check_dc9e860d555c_56 : Rule :=
  ⟨"科学技术计划项目评审人或者奖励评审人在科学技术计划项目评审或者奖励评审活动中有下列行为之一的，取消从事评审工作的资格：", .trigger, "提出虚假意见或者泄露评审信息，造成严重后果的", "泄露国家秘密或者泄露企业商业秘密侵犯企业合法权益的", []⟩
theorem rule_dc9e860d555c_56 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_dc9e860d555c_56 s xs = hit check_dc9e860d555c_56.mode ↔
      s = .yes ∧ xs.length = count check_dc9e860d555c_56 ∧ witness check_dc9e860d555c_56.mode ∈ xs :=
  hit_iff check_dc9e860d555c_56 s xs
example : tests check_dc9e860d555c_56 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
