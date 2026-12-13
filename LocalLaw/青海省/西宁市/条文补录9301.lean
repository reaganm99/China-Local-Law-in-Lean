import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三十三条（节选）　城市园林绿地按照下列规定进行养护管理：（一）公共绿地由市、县（区）园林绿化行政主管部门、园区建设管理机构和其他授权管理的单位负责养护管理；（二）单位附属绿地由单位负责养护管理；（三）居住区绿地由业主或者物业服务人负责养护管理；（四）生产绿地由所有权人负责养护管理。
按项核对办理规定
-/
def check_1afd785b7837_33 : Rule :=
  ⟨"城市园林绿地按照下列规定进行养护管理：", .standard, ["公共绿地由市、县（区）园林绿化行政主管部门、园区建设管理机构和其他授权管理的单位负责养护管理", "单位附属绿地由单位负责养护管理", "居住区绿地由业主或者物业服务人负责养护管理", "生产绿地由所有权人负责养护管理"]⟩
theorem rule_1afd785b7837_33 (i : Nat) (e : Evidence) :
    review check_1afd785b7837_33 i e = positive check_1afd785b7837_33.mode ↔
    e.scope check_1afd785b7837_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1afd785b7837_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1afd785b7837_33 i e
example : tests check_1afd785b7837_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十二条（节选）　市、县（区）人民政府应当在下列生态功能区域，建立以资金补偿为主，以实物、技术、政策、智力补偿为辅的多元化生态补偿机制：（一）自然保护区、风景名胜区；（二）饮用水水源保护区；（三）基本农田保护区；（四）河流流域；（五）生态公益林、森林公园、湿地公园；（六）市人民政府确定的其他进行生态保护补偿的区域。
按项核对办理要求
-/
def check_1445905ad4fa_42 : Rule :=
  ⟨"市、县（区）人民政府应当在下列生态功能区域，建立以资金补偿为主，以实物、技术、政策、智力补偿为辅的多元化生态补偿机制：", .duty, ["自然保护区、风景名胜区", "饮用水水源保护区", "基本农田保护区", "河流流域", "生态公益林、森林公园、湿地公园", "市人民政府确定的其他进行生态保护补偿的区域"]⟩
theorem rule_1445905ad4fa_42 (i : Nat) (e : Evidence) :
    review check_1445905ad4fa_42 i e = positive check_1445905ad4fa_42.mode ↔
    e.scope check_1445905ad4fa_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1445905ad4fa_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1445905ad4fa_42 i e
example : tests check_1445905ad4fa_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十六条（节选）　建设文明校园，遵守下列规定：（一）开展中华优秀传统文化、文明行为、文明礼仪教育，加强学生的思想政治和道德教育，培养良好的文明行为习惯；（二）加强师德师风建设，尊重爱护学生；（三）不得传播违背国家法律法规、教育方针和对学生有不良影响的言论；（四）防止校园欺凌，建设安全校园。
按项核对办理规定
-/
def check_c36ce0762149_16 : Rule :=
  ⟨"建设文明校园，遵守下列规定：", .standard, ["开展中华优秀传统文化、文明行为、文明礼仪教育，加强学生的思想政治和道德教育，培养良好的文明行为习惯", "加强师德师风建设，尊重爱护学生", "不得传播违背国家法律法规、教育方针和对学生有不良影响的言论", "防止校园欺凌，建设安全校园"]⟩
theorem rule_c36ce0762149_16 (i : Nat) (e : Evidence) :
    review check_c36ce0762149_16 i e = positive check_c36ce0762149_16.mode ↔
    e.scope check_c36ce0762149_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36ce0762149_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36ce0762149_16 i e
example : tests check_c36ce0762149_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十条（节选）　诉求人对办理情况或者办理结果不满意的，由承办单位按照下列规定进行处理：（一）应当办理而未办理的，补充办理；（二）诉求不符合法律、法规、规章及其他规范性文件规定的，承办单位应当向诉求人作出解释。
按项核对办理规定
-/
def check_2940e00c9d87_20 : Rule :=
  ⟨"诉求人对办理情况或者办理结果不满意的，由承办单位按照下列规定进行处理：", .standard, ["应当办理而未办理的，补充办理", "诉求不符合法律、法规、规章及其他规范性文件规定的，承办单位应当向诉求人作出解释"]⟩
theorem rule_2940e00c9d87_20 (i : Nat) (e : Evidence) :
    review check_2940e00c9d87_20 i e = positive check_2940e00c9d87_20.mode ↔
    e.scope check_2940e00c9d87_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2940e00c9d87_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2940e00c9d87_20 i e
example : tests check_2940e00c9d87_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十二条（节选）　承办单位应当采取下列措施，主动发现并解决问题：（一）预判同一事项在一定时间内被多次投诉举报具有普遍性、重复性特征的问题，制定工作预案，做好应对准备；（二）研究新业态、新领域问题，加强服务指导和监督管理。
按项核对办理要求
-/
def check_2940e00c9d87_22 : Rule :=
  ⟨"承办单位应当采取下列措施，主动发现并解决问题：", .duty, ["预判同一事项在一定时间内被多次投诉举报具有普遍性、重复性特征的问题，制定工作预案，做好应对准备", "研究新业态、新领域问题，加强服务指导和监督管理"]⟩
theorem rule_2940e00c9d87_22 (i : Nat) (e : Evidence) :
    review check_2940e00c9d87_22 i e = positive check_2940e00c9d87_22.mode ↔
    e.scope check_2940e00c9d87_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2940e00c9d87_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2940e00c9d87_22 i e
example : tests check_2940e00c9d87_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第二十二条（节选）　业主大会会议决定下列事项：（一）制定和修改管理规约、业主大会议事规则；（二）选举业主委员会或者更换业主委员会委员和候补委员；（三）选聘、解聘物业服务人；（四）筹集建筑物及其附属设施的维修资金；（五）使用建筑物及其附属设施的维修资金；（六）改建、重建建筑物及其附属设施；（七）改变共有部分的用途或者利用共有部分从事经营活动；（八）确定或者调整物业服务方式、服务内容、服务标准和服务价格；（九）确定业主大会、业主委员会工作经费和业主委员会委员工作补贴标准；（十）改变或者撤销业主委员会作出的与业主大会决定相抵触的决议；（十一）有关共有和共同管理权利的其他重大事项。
按项核对审议与决定事项
-/
def check_0e50ab69a8e7_22 : Rule :=
  ⟨"业主大会会议决定下列事项：", .agenda, ["制定和修改管理规约、业主大会议事规则", "选举业主委员会或者更换业主委员会委员和候补委员", "选聘、解聘物业服务人", "筹集建筑物及其附属设施的维修资金", "使用建筑物及其附属设施的维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "确定或者调整物业服务方式、服务内容、服务标准和服务价格", "确定业主大会、业主委员会工作经费和业主委员会委员工作补贴标准", "改变或者撤销业主委员会作出的与业主大会决定相抵触的决议", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_0e50ab69a8e7_22 (i : Nat) (e : Evidence) :
    review check_0e50ab69a8e7_22 i e = positive check_0e50ab69a8e7_22.mode ↔
    e.scope check_0e50ab69a8e7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e50ab69a8e7_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e50ab69a8e7_22 i e
example : tests check_0e50ab69a8e7_22 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十四条（节选）　生活垃圾的分类收集、运输应当按照下列规定执行：（一）有害垃圾应当按照国家相关标准收集、运输，并交由经核准的有害垃圾处置单位进行无害化处置。（二）可回收物交由符合规定的回收处理服务单位进行利用处置。（三）厨余垃圾和其他垃圾按照市、县（区）城市管理主管部门指定的时间、路线和要求，及时运输至符合规定的处置场所，进行无害化处置和资源化利用，做到日产日清。
按项核对办理要求
-/
def check_31c67b253720_34 : Rule :=
  ⟨"生活垃圾的分类收集、运输应当按照下列规定执行：", .duty, ["有害垃圾应当按照国家相关标准收集、运输，并交由经核准的有害垃圾处置单位进行无害化处置", "可回收物交由符合规定的回收处理服务单位进行利用处置", "厨余垃圾和其他垃圾按照市、县（区）城市管理主管部门指定的时间、路线和要求，及时运输至符合规定的处置场所，进行无害化处置和资源化利用，做到日产日清"]⟩
theorem rule_31c67b253720_34 (i : Nat) (e : Evidence) :
    review check_31c67b253720_34 i e = positive check_31c67b253720_34.mode ↔
    e.scope check_31c67b253720_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31c67b253720_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31c67b253720_34 i e
example : tests check_31c67b253720_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十条（节选）　下列用水单位、个人应当纳入计划用水管理：（一）纳入取水许可管理使用自建供水设施用水的；（二）月用水量达到有关规定标准的；（三）从事洗车、洗浴、游泳、水上娱乐等高耗水服务业的；（四）其他法律法规规定应当纳入计划用水管理的。
按项核对办理要求
-/
def check_10aa276102e6_10 : Rule :=
  ⟨"下列用水单位、个人应当纳入计划用水管理：", .duty, ["纳入取水许可管理使用自建供水设施用水的", "月用水量达到有关规定标准的", "从事洗车、洗浴、游泳、水上娱乐等高耗水服务业的", "其他法律法规规定应当纳入计划用水管理的"]⟩
theorem rule_10aa276102e6_10 (i : Nat) (e : Evidence) :
    review check_10aa276102e6_10 i e = positive check_10aa276102e6_10.mode ↔
    e.scope check_10aa276102e6_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_10aa276102e6_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_10aa276102e6_10 i e
example : tests check_10aa276102e6_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十三条（节选）　计划用水单位和个人超计划用水加价水费和加价水资源费，由市、县（区）人民政府水行政主管部门按照下列规定依法核定:（一）超出计划量不足百分之三十的部分，按照水资源费和同一用水性质水价标准加价一倍收取；（二）超出计划量百分之三十以上不足百分之五十的部分，按照水资源费和同一用水性质水价标准加价二倍收取；（三）超出计划量百分之五十以上的部分，按照水资源费和同一用水性质水价标准加价三倍收取。
按项核对办理规定
-/
def check_10aa276102e6_13 : Rule :=
  ⟨"计划用水单位和个人超计划用水加价水费和加价水资源费，由市、县（区）人民政府水行政主管部门按照下列规定依法核定:", .standard, ["超出计划量不足百分之三十的部分，按照水资源费和同一用水性质水价标准加价一倍收取", "超出计划量百分之三十以上不足百分之五十的部分，按照水资源费和同一用水性质水价标准加价二倍收取", "超出计划量百分之五十以上的部分，按照水资源费和同一用水性质水价标准加价三倍收取"]⟩
theorem rule_10aa276102e6_13 (i : Nat) (e : Evidence) :
    review check_10aa276102e6_13 i e = positive check_10aa276102e6_13.mode ↔
    e.scope check_10aa276102e6_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_10aa276102e6_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_10aa276102e6_13 i e
example : tests check_10aa276102e6_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
