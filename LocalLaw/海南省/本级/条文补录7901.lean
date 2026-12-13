import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第十一条（节选）　有下列情形之一的，应当向省民政部门提出许可申请:（一）境外组织和个人独资或者与境内组织和个人合资、合作设立养老机构的；（二）省级以上政府财政资金投资兴办养老机构的。
择一事由和适用性核对
-/
def check_0d894aa28dd8_11 : Rule :=
  ⟨"有下列情形之一的，应当向省民政部门提出许可申请:", .trigger, "境外组织和个人独资或者与境内组织和个人合资、合作设立养老机构的", "省级以上政府财政资金投资兴办养老机构的", []⟩
theorem rule_0d894aa28dd8_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0d894aa28dd8_11 s xs = hit check_0d894aa28dd8_11.mode ↔
      s = .yes ∧ xs.length = count check_0d894aa28dd8_11 ∧ witness check_0d894aa28dd8_11.mode ∈ xs :=
  hit_iff check_0d894aa28dd8_11 s xs
example : tests check_0d894aa28dd8_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十八条（节选）　经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，法制工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_df5c3177541b_38 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，法制工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_df5c3177541b_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_df5c3177541b_38 s xs = hit check_df5c3177541b_38.mode ↔
      s = .yes ∧ xs.length = count check_df5c3177541b_38 ∧ witness check_df5c3177541b_38.mode ∈ xs :=
  hit_iff check_df5c3177541b_38 s xs
example : tests check_df5c3177541b_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十一条（节选）　公民应当自觉维护公共秩序，遵守下列规定：（一）在公共场所着装整洁得体，言行举止文明，不在公共场所大声喧哗；（二）等候公共服务、使用公共设施、参加公共活动、乘坐公共交通工具时，依次排队；（三）在公共场所、公共交通工具内控制手机及其他电子设备音量；（四）观看体育比赛、文艺演出、电影、展览等，服从现场管理，遵守场馆秩序，爱护场馆设施；（五）在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范；（六）在公共场所进行娱乐、集会、经营等活动时，遵守环境噪声管理有关规定。
逐项履行和适用性核对
-/
def check_d75aef215379_11 : Rule :=
  ⟨"公民应当自觉维护公共秩序，遵守下列规定：", .joint, "在公共场所着装整洁得体，言行举止文明，不在公共场所大声喧哗", "等候公共服务、使用公共设施、参加公共活动、乘坐公共交通工具时，依次排队", ["在公共场所、公共交通工具内控制手机及其他电子设备音量",
   "观看体育比赛、文艺演出、电影、展览等，服从现场管理，遵守场馆秩序，爱护场馆设施",
   "在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范",
   "在公共场所进行娱乐、集会、经营等活动时，遵守环境噪声管理有关规定"]⟩
theorem rule_d75aef215379_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d75aef215379_11 s xs = hit check_d75aef215379_11.mode ↔
      s = .yes ∧ xs.length = count check_d75aef215379_11 ∧ witness check_d75aef215379_11.mode ∈ xs :=
  hit_iff check_d75aef215379_11 s xs
example : tests check_d75aef215379_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十六条（节选）　公民应当文明旅游，遵守下列规定：（一）尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰；（二）爱护风景名胜等旅游资源和公共设施，爱护文物古迹；（三）服从旅游经营者管理，遵守旅游文明行为公约。
逐项履行和适用性核对
-/
def check_d75aef215379_16 : Rule :=
  ⟨"公民应当文明旅游，遵守下列规定：", .joint, "尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰", "爱护风景名胜等旅游资源和公共设施，爱护文物古迹", ["服从旅游经营者管理，遵守旅游文明行为公约"]⟩
theorem rule_d75aef215379_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d75aef215379_16 s xs = hit check_d75aef215379_16.mode ↔
      s = .yes ∧ xs.length = count check_d75aef215379_16 ∧ witness check_d75aef215379_16.mode ∈ xs :=
  hit_iff check_d75aef215379_16 s xs
example : tests check_d75aef215379_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十条（节选）　森林、林木、林地的经营单位和个人，应当根据实际需要配备专职或者兼职护林员，承担下列森林防火职责：（一）宣传森林防火法律、法规和森林防火安全知识；（二）巡山护林，管理野外用火，制止违反规定的野外用火行为，消除火灾隐患；（三）及时报告火情，参加森林火灾扑救，协助调查森林火灾案件。
逐项履行和适用性核对
-/
def check_e9152350f818_30 : Rule :=
  ⟨"森林、林木、林地的经营单位和个人，应当根据实际需要配备专职或者兼职护林员，承担下列森林防火职责：", .joint, "宣传森林防火法律、法规和森林防火安全知识", "巡山护林，管理野外用火，制止违反规定的野外用火行为，消除火灾隐患", ["及时报告火情，参加森林火灾扑救，协助调查森林火灾案件"]⟩
theorem rule_e9152350f818_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e9152350f818_30 s xs = hit check_e9152350f818_30.mode ↔
      s = .yes ∧ xs.length = count check_e9152350f818_30 ∧ witness check_e9152350f818_30.mode ∈ xs :=
  hit_iff check_e9152350f818_30 s xs
example : tests check_e9152350f818_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第二十二条（节选）　县级以上人民政府水行政主管部门及其工作人员履行河道采砂管理监督检查职责时，有权采取下列措施：（一）查阅采砂单位或者个人的有关文件、证照、台账、资料；（二）进入采砂单位或者个人生产场所进行调查；（三）其他必要的合法监督检查措施。
逐项可选行为核对
-/
def check_b021d08ccdaf_22 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其工作人员履行河道采砂管理监督检查职责时，有权采取下列措施：", .option, "查阅采砂单位或者个人的有关文件、证照、台账、资料", "进入采砂单位或者个人生产场所进行调查", ["其他必要的合法监督检查措施"]⟩
theorem rule_b021d08ccdaf_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b021d08ccdaf_22 s xs = hit check_b021d08ccdaf_22.mode ↔
      s = .yes ∧ xs.length = count check_b021d08ccdaf_22 ∧ witness check_b021d08ccdaf_22.mode ∈ xs :=
  hit_iff check_b021d08ccdaf_22 s xs
example : tests check_b021d08ccdaf_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第三十五条（节选）　有下列情形之一的，供电企业可以按照规定程序中止供电：（一）供电企业向其他用户接驳供电或者恢复供电的；（二）逾期未交付电费超过三十日，经催交在合理期限内仍未交付的；（三）供电企业更换或者检查用电计量装置的；（四）危害供用电安全，扰乱供用电秩序的；（五）用户的用电设备注入电网的谐波电流超过国家规定标准，或者用户的冲击负荷、非对称负荷对电能质量产生干扰与妨碍，收到供电企业通知后拒不改正的；（六）用户设备故障影响其他用户用电，未按规定及时消除设备安全隐患且拒不安装故障隔离装置的；（七）用户有擅自接驳受电设施用电，或者不按供电企业要求拆除私增用电容量，或者私自向第三方转供电等行为，收到供电企业通知后拒不改正的；（八）在电力设施保护区内作业可能危及电力设施，收到供电企业通知后拒不改正的；（九）供电企业执行行政机关、司法机关依法作出的停电指令的；（十）法律法规规定的其他情形。
择一事由和适用性核对
-/
def check_b939f600d908_35 : Rule :=
  ⟨"有下列情形之一的，供电企业可以按照规定程序中止供电：", .trigger, "供电企业向其他用户接驳供电或者恢复供电的", "逾期未交付电费超过三十日，经催交在合理期限内仍未交付的", ["供电企业更换或者检查用电计量装置的",
   "危害供用电安全，扰乱供用电秩序的",
   "用户的用电设备注入电网的谐波电流超过国家规定标准，或者用户的冲击负荷、非对称负荷对电能质量产生干扰与妨碍，收到供电企业通知后拒不改正的",
   "用户设备故障影响其他用户用电，未按规定及时消除设备安全隐患且拒不安装故障隔离装置的",
   "用户有擅自接驳受电设施用电，或者不按供电企业要求拆除私增用电容量，或者私自向第三方转供电等行为，收到供电企业通知后拒不改正的",
   "在电力设施保护区内作业可能危及电力设施，收到供电企业通知后拒不改正的",
   "供电企业执行行政机关、司法机关依法作出的停电指令的",
   "法律法规规定的其他情形"]⟩
theorem rule_b939f600d908_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b939f600d908_35 s xs = hit check_b939f600d908_35.mode ↔
      s = .yes ∧ xs.length = count check_b939f600d908_35 ∧ witness check_b939f600d908_35.mode ∈ xs :=
  hit_iff check_b939f600d908_35 s xs
example : tests check_b939f600d908_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
