import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三十条（节选）　用水户应当节约用水，并遵守下列规定：（一）按时交纳水费，不得拖欠或者拒付；（二）不得擅自改变用水性质；（三）不得盗用或者擅自向其他单位和个人转供用水；（四）不得在饮用水供水管道上安装其他取水设施；（五）保证计量设施的正常使用，管理好入户设施，防止漏水、爆管，做好防冻保暖；（六）变更、暂停或者终止用水的，应当及时告知供水单位。
逐项履行和适用性核对
-/
def check_8a8a1fd97796_30 : Rule :=
  ⟨"用水户应当节约用水，并遵守下列规定：", .joint, "按时交纳水费，不得拖欠或者拒付", "不得擅自改变用水性质", ["不得盗用或者擅自向其他单位和个人转供用水",
   "不得在饮用水供水管道上安装其他取水设施",
   "保证计量设施的正常使用，管理好入户设施，防止漏水、爆管，做好防冻保暖",
   "变更、暂停或者终止用水的，应当及时告知供水单位"]⟩
theorem rule_8a8a1fd97796_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8a8a1fd97796_30 s xs = hit check_8a8a1fd97796_30.mode ↔
      s = .yes ∧ xs.length = count check_8a8a1fd97796_30 ∧ witness check_8a8a1fd97796_30.mode ∈ xs :=
  hit_iff check_8a8a1fd97796_30 s xs
example : tests check_8a8a1fd97796_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十六条（节选）　餐饮服务提供者应当建立健全反餐饮浪费制度，提升餐饮供给质量，严格执行国家标准、行业标准、地方标准和服务规范，并自觉遵守下列规定：（一）根据消费者需求提供小份、小量等不同规格、不同份量、不同组合的餐品；（二）在醒目位置张贴或者摆放反餐饮浪费标识，并由服务人员主动提示、提醒和说明，引导消费者按需适量点餐、取餐；（三）在菜单中标注餐品规格、建议食用人数等信息内容，为消费者提供点餐提示；（四）提供团体用餐服务的，将反餐饮浪费理念纳入菜单设计和服务流程，按照用餐人数科学合理配置菜品和主食；（五）提供自助餐服务的，主动告知消费规则和反餐饮浪费要求，提供不同规格餐具，提醒消费者按需适量取餐；（六）在消费者用餐后提示消费者打包剩余饭菜，配备卫生环保的餐盒、餐袋等用具，提供打包服务；（七）推进厨余垃圾减量化、资源化、无害化处理；（八）法律法规规定应当遵守的其他规定。
逐项履行和适用性核对
-/
def check_6576b4bf35c6_16 : Rule :=
  ⟨"餐饮服务提供者应当建立健全反餐饮浪费制度，提升餐饮供给质量，严格执行国家标准、行业标准、地方标准和服务规范，并自觉遵守下列规定：", .joint, "根据消费者需求提供小份、小量等不同规格、不同份量、不同组合的餐品", "在醒目位置张贴或者摆放反餐饮浪费标识，并由服务人员主动提示、提醒和说明，引导消费者按需适量点餐、取餐", ["在菜单中标注餐品规格、建议食用人数等信息内容，为消费者提供点餐提示",
   "提供团体用餐服务的，将反餐饮浪费理念纳入菜单设计和服务流程，按照用餐人数科学合理配置菜品和主食",
   "提供自助餐服务的，主动告知消费规则和反餐饮浪费要求，提供不同规格餐具，提醒消费者按需适量取餐",
   "在消费者用餐后提示消费者打包剩余饭菜，配备卫生环保的餐盒、餐袋等用具，提供打包服务",
   "推进厨余垃圾减量化、资源化、无害化处理",
   "法律法规规定应当遵守的其他规定"]⟩
theorem rule_6576b4bf35c6_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6576b4bf35c6_16 s xs = hit check_6576b4bf35c6_16.mode ↔
      s = .yes ∧ xs.length = count check_6576b4bf35c6_16 ∧ witness check_6576b4bf35c6_16.mode ∈ xs :=
  hit_iff check_6576b4bf35c6_16 s xs
example : tests check_6576b4bf35c6_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十七条（节选）　经审查，认为规范性文件不存在本条例第二十三条所列情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_d8449a05defa_37 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第二十三条所列情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_d8449a05defa_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d8449a05defa_37 s xs = hit check_d8449a05defa_37.mode ↔
      s = .yes ∧ xs.length = count check_d8449a05defa_37 ∧ witness check_d8449a05defa_37.mode ∈ xs :=
  hit_iff check_d8449a05defa_37 s xs
example : tests check_d8449a05defa_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十条（节选）　生产经营单位将生产经营项目、场所、设备发包或者出租的，应当与承包方或者承租方签订安全生产管理协议，明确各自的安全生产责任，并履行下列安全生产管理职责：（一）向承包方、承租方书面告知发包项目、出租场所及相关设备的基本情况和安全生产要求；（二）统一协调、管理同一生产经营项目、场所的多个承包方、承租方的安全生产工作；（三）定期检查承包方、承租方的安全生产状况，发现问题及时督促整改。
逐项履行和适用性核对
-/
def check_2c9bd9d35166_30 : Rule :=
  ⟨"生产经营单位将生产经营项目、场所、设备发包或者出租的，应当与承包方或者承租方签订安全生产管理协议，明确各自的安全生产责任，并履行下列安全生产管理职责：", .joint, "向承包方、承租方书面告知发包项目、出租场所及相关设备的基本情况和安全生产要求", "统一协调、管理同一生产经营项目、场所的多个承包方、承租方的安全生产工作", ["定期检查承包方、承租方的安全生产状况，发现问题及时督促整改"]⟩
theorem rule_2c9bd9d35166_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2c9bd9d35166_30 s xs = hit check_2c9bd9d35166_30.mode ↔
      s = .yes ∧ xs.length = count check_2c9bd9d35166_30 ∧ witness check_2c9bd9d35166_30.mode ∈ xs :=
  hit_iff check_2c9bd9d35166_30 s xs
example : tests check_2c9bd9d35166_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十四条（节选）　举行大型宗教活动，应当由宗教团体或者寺观教堂提出申请，并符合下列条件：（一）活动内容符合国家法律、法规、规章的规定，符合宗教仪轨和宗教传统习惯；（二）活动不会对道路交通安全秩序和社会公共秩序造成严重影响；（三）确有举办大型宗教活动的需要，并具备组织大型宗教活动的能力和必要的条件；（四）活动的场所建筑、设施、场地符合安全要求；（五）有责任人和安全措施;（六）三年内举办的大型宗教活动没有不良安全信息记录；（七）按照国家规定应当经政府有关部门事先批准的，取得政府有关部门的批准。
逐项履行和适用性核对
-/
def check_4bc68c1b298e_54 : Rule :=
  ⟨"举行大型宗教活动，应当由宗教团体或者寺观教堂提出申请，并符合下列条件：", .joint, "活动内容符合国家法律、法规、规章的规定，符合宗教仪轨和宗教传统习惯", "活动不会对道路交通安全秩序和社会公共秩序造成严重影响", ["确有举办大型宗教活动的需要，并具备组织大型宗教活动的能力和必要的条件",
   "活动的场所建筑、设施、场地符合安全要求",
   "有责任人和安全措施",
   "三年内举办的大型宗教活动没有不良安全信息记录",
   "按照国家规定应当经政府有关部门事先批准的，取得政府有关部门的批准"]⟩
theorem rule_4bc68c1b298e_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4bc68c1b298e_54 s xs = hit check_4bc68c1b298e_54.mode ↔
      s = .yes ∧ xs.length = count check_4bc68c1b298e_54 ∧ witness check_4bc68c1b298e_54.mode ∈ xs :=
  hit_iff check_4bc68c1b298e_54 s xs
example : tests check_4bc68c1b298e_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第六十二条（节选）　县级以上人民政府林业主管部门履行森林资源保护监督检查职责，有权采取下列措施：（一）进入生产经营场所进行现场检查；（二）查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存；（三）查封、扣押有证据证明来源非法的林木以及从事破坏森林资源活动的工具、设备或者财物；（四）查封与破坏森林资源活动有关的场所。
逐项可选行为核对
-/
def check_f705b04fed9c_62 : Rule :=
  ⟨"县级以上人民政府林业主管部门履行森林资源保护监督检查职责，有权采取下列措施：", .option, "进入生产经营场所进行现场检查", "查阅、复制有关文件、资料，对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存", ["查封、扣押有证据证明来源非法的林木以及从事破坏森林资源活动的工具、设备或者财物",
   "查封与破坏森林资源活动有关的场所"]⟩
theorem rule_f705b04fed9c_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f705b04fed9c_62 s xs = hit check_f705b04fed9c_62.mode ↔
      s = .yes ∧ xs.length = count check_f705b04fed9c_62 ∧ witness check_f705b04fed9c_62.mode ∈ xs :=
  hit_iff check_f705b04fed9c_62 s xs
example : tests check_f705b04fed9c_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第二十二条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；（五）其他破坏湿地及其生态功能的行为。
逐项禁止与行为发生核对
-/
def check_33c0bf768101_22 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .ban, "开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", ["排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物",
   "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为",
   "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_33c0bf768101_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_33c0bf768101_22 s xs = hit check_33c0bf768101_22.mode ↔
      s = .yes ∧ xs.length = count check_33c0bf768101_22 ∧ witness check_33c0bf768101_22.mode ∈ xs :=
  hit_iff check_33c0bf768101_22 s xs
example : tests check_33c0bf768101_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十九条（节选）　设计文件应当满足国家规定的深度要求，并符合下列规定：（一）对建设工程本体可能存在的重大风险控制进行专项设计；（二）对涉及工程质量和安全的重点部位和环节进行标注；（三）采用新技术、新工艺、新材料、新设备的，明确质量和安全的保障措施；（四）根据建设工程勘察文件和建设单位提供的调查资料，选用有利于保护毗邻建筑物、构筑物、管线和设施安全的技术、工艺、材料和设备；（五）明确建设工程本体以及毗邻建筑物、构筑物、管线和设施的监测要求及监测控制限值。
逐项履行和适用性核对
-/
def check_40eb5e28222a_19 : Rule :=
  ⟨"设计文件应当满足国家规定的深度要求，并符合下列规定：", .joint, "对建设工程本体可能存在的重大风险控制进行专项设计", "对涉及工程质量和安全的重点部位和环节进行标注", ["采用新技术、新工艺、新材料、新设备的，明确质量和安全的保障措施",
   "根据建设工程勘察文件和建设单位提供的调查资料，选用有利于保护毗邻建筑物、构筑物、管线和设施安全的技术、工艺、材料和设备",
   "明确建设工程本体以及毗邻建筑物、构筑物、管线和设施的监测要求及监测控制限值"]⟩
theorem rule_40eb5e28222a_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_40eb5e28222a_19 s xs = hit check_40eb5e28222a_19.mode ↔
      s = .yes ∧ xs.length = count check_40eb5e28222a_19 ∧ witness check_40eb5e28222a_19.mode ∈ xs :=
  hit_iff check_40eb5e28222a_19 s xs
example : tests check_40eb5e28222a_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十一条（节选）　施工单位应当按照法律、法规、技术标准、施工图设计文件及施工合同约定组织施工，对建设工程的施工质量和安全生产负责，并履行下列责任和义务：（一）建立健全质量和安全保证体系，设置质量、安全生产管理机构，按照合同约定及有关规定配备与工程项目规模和技术难度相适应的，并取得相应资格证书的项目、技术、质量和安全负责人，以及质量检查员、安全员等施工管理人员；（二）建立健全质量责任制、安全生产责任制和重大危险源监管、隐患排查、安全生产教育培训等质量和安全生产管理制度；（三）建立建筑材料、建筑构配件、预拌混凝土和设备的进场检验制度，进场验收应当由材料设备管理人员、质量检查员及监理人员共同进行；（四）严格工序管理和施工质量检查验收，按照规定对工序、隐蔽工程、检验批、分项、分部及单位工程进行自检。
逐项履行和适用性核对
-/
def check_40eb5e28222a_21 : Rule :=
  ⟨"施工单位应当按照法律、法规、技术标准、施工图设计文件及施工合同约定组织施工，对建设工程的施工质量和安全生产负责，并履行下列责任和义务：", .joint, "建立健全质量和安全保证体系，设置质量、安全生产管理机构，按照合同约定及有关规定配备与工程项目规模和技术难度相适应的，并取得相应资格证书的项目、技术、质量和安全负责人，以及质量检查员、安全员等施工管理人员", "建立健全质量责任制、安全生产责任制和重大危险源监管、隐患排查、安全生产教育培训等质量和安全生产管理制度", ["建立建筑材料、建筑构配件、预拌混凝土和设备的进场检验制度，进场验收应当由材料设备管理人员、质量检查员及监理人员共同进行",
   "严格工序管理和施工质量检查验收，按照规定对工序、隐蔽工程、检验批、分项、分部及单位工程进行自检"]⟩
theorem rule_40eb5e28222a_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_40eb5e28222a_21 s xs = hit check_40eb5e28222a_21.mode ↔
      s = .yes ∧ xs.length = count check_40eb5e28222a_21 ∧ witness check_40eb5e28222a_21.mode ∈ xs :=
  hit_iff check_40eb5e28222a_21 s xs
example : tests check_40eb5e28222a_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十条（节选）　单位和个人应当维护公共秩序，自觉遵守下列规定：（一）经营活动、个人活动不妨碍公共秩序和公共交通；（二）开展娱乐、健身、商业宣传等活动应当合理使用场地、音响器材等设施设备，不影响他人工作和生活；（三）在公共场所着装得体，举止文明；（四）参加集会，观看文艺演出、体育比赛、各类展览等，服从现场管理，不影响他人和公共秩序；（五）恪尽监护责任，避免未成年人在公共场所影响他人；（六）乘坐公共交通工具有序上下，乘坐直梯先出后进、乘坐扶梯靠右侧站立；（七）购买商品或者等候服务遵守秩序，依次排队；（八）不在禁烟场所（区域）吸烟；（九）不在公共场所酗酒滋事；（十）不在公共场所大声喧哗；（十一）不高空抛物，防止高空坠物；（十二）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_7b990d1ddba2_10 : Rule :=
  ⟨"单位和个人应当维护公共秩序，自觉遵守下列规定：", .joint, "经营活动、个人活动不妨碍公共秩序和公共交通", "开展娱乐、健身、商业宣传等活动应当合理使用场地、音响器材等设施设备，不影响他人工作和生活", ["在公共场所着装得体，举止文明",
   "参加集会，观看文艺演出、体育比赛、各类展览等，服从现场管理，不影响他人和公共秩序",
   "恪尽监护责任，避免未成年人在公共场所影响他人",
   "乘坐公共交通工具有序上下，乘坐直梯先出后进、乘坐扶梯靠右侧站立",
   "购买商品或者等候服务遵守秩序，依次排队",
   "不在禁烟场所（区域）吸烟",
   "不在公共场所酗酒滋事",
   "不在公共场所大声喧哗",
   "不高空抛物，防止高空坠物",
   "法律、法规的其他规定"]⟩
theorem rule_7b990d1ddba2_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7b990d1ddba2_10 s xs = hit check_7b990d1ddba2_10.mode ↔
      s = .yes ∧ xs.length = count check_7b990d1ddba2_10 ∧ witness check_7b990d1ddba2_10.mode ∈ xs :=
  hit_iff check_7b990d1ddba2_10 s xs
example : tests check_7b990d1ddba2_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十三条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）遵守旅游管理规定，尊重当地风俗习惯和信教群众的宗教信仰；（二）保护生态环境，不破坏、毁损公共设施和文物古迹、风景名胜等旅游资源；（三）爱护英雄烈士纪念设施，不得有有损纪念英雄烈士环境和氛围的行为；（四）服从景区景点引导、管理，不得有危及他人以及自身人身财产安全的行为；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_7b990d1ddba2_13 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "遵守旅游管理规定，尊重当地风俗习惯和信教群众的宗教信仰", "保护生态环境，不破坏、毁损公共设施和文物古迹、风景名胜等旅游资源", ["爱护英雄烈士纪念设施，不得有有损纪念英雄烈士环境和氛围的行为",
   "服从景区景点引导、管理，不得有危及他人以及自身人身财产安全的行为",
   "法律、法规的其他规定"]⟩
theorem rule_7b990d1ddba2_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7b990d1ddba2_13 s xs = hit check_7b990d1ddba2_13.mode ↔
      s = .yes ∧ xs.length = count check_7b990d1ddba2_13 ∧ witness check_7b990d1ddba2_13.mode ∈ xs :=
  hit_iff check_7b990d1ddba2_13 s xs
example : tests check_7b990d1ddba2_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十九条（节选）　地方标准复审周期一般不超过五年，但有下列情形之一的，应当及时复审：（一）法律、行政法规和国家有关规定发生重大变化的；（二）涉及的国家标准、行业标准、地方标准发生重大变化的；（三）关键技术、适用条件发生重大变化的；（四）应当及时复审的其他情形。
择一事由和适用性核对
-/
def check_b3cc62ac21d0_29 : Rule :=
  ⟨"地方标准复审周期一般不超过五年，但有下列情形之一的，应当及时复审：", .trigger, "法律、行政法规和国家有关规定发生重大变化的", "涉及的国家标准、行业标准、地方标准发生重大变化的", ["关键技术、适用条件发生重大变化的",
   "应当及时复审的其他情形"]⟩
theorem rule_b3cc62ac21d0_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b3cc62ac21d0_29 s xs = hit check_b3cc62ac21d0_29.mode ↔
      s = .yes ∧ xs.length = count check_b3cc62ac21d0_29 ∧ witness check_b3cc62ac21d0_29.mode ∈ xs :=
  hit_iff check_b3cc62ac21d0_29 s xs
example : tests check_b3cc62ac21d0_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第二十二条（节选）　法律援助人员在法律援助过程中享有下列权利：（一）要求受援人提供与法律援助事项有关的材料；（二）发现受援人具有本条例第二十五条规定情形之一的，可以向法律援助机构申请终止法律援助；（三）按照有关规定领取法律援助补贴。
逐项权利行使核对
-/
def check_a6b504e9dcdb_22 : Rule :=
  ⟨"法律援助人员在法律援助过程中享有下列权利：", .right, "要求受援人提供与法律援助事项有关的材料", "发现受援人具有本条例第二十五条规定情形之一的，可以向法律援助机构申请终止法律援助", ["按照有关规定领取法律援助补贴"]⟩
theorem rule_a6b504e9dcdb_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a6b504e9dcdb_22 s xs = hit check_a6b504e9dcdb_22.mode ↔
      s = .yes ∧ xs.length = count check_a6b504e9dcdb_22 ∧ witness check_a6b504e9dcdb_22.mode ∈ xs :=
  hit_iff check_a6b504e9dcdb_22 s xs
example : tests check_a6b504e9dcdb_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十九条（节选）　消费者和经营者发生消费者权益争议的，消费者可以依法通过下列途径解决：（一）与经营者协商和解；（二）请求消费者协会或者依法成立的其他调解组织调解；（三）向有关行政部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_f0d85173c229_59 : Rule :=
  ⟨"消费者和经营者发生消费者权益争议的，消费者可以依法通过下列途径解决：", .option, "与经营者协商和解", "请求消费者协会或者依法成立的其他调解组织调解", ["向有关行政部门投诉",
   "根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_f0d85173c229_59 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f0d85173c229_59 s xs = hit check_f0d85173c229_59.mode ↔
      s = .yes ∧ xs.length = count check_f0d85173c229_59 ∧ witness check_f0d85173c229_59.mode ∈ xs :=
  hit_iff check_f0d85173c229_59 s xs
example : tests check_f0d85173c229_59 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第二十五条（节选）　化解矛盾纠纷，可以通过下列途径进行：（一）和解；（二）调解；（三）公证；（四）行政裁决；（五）行政复议；（六）仲裁；（七）诉讼；（八）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_0a64da2d4846_25 : Rule :=
  ⟨"化解矛盾纠纷，可以通过下列途径进行：", .option, "和解", "调解", ["公证",
   "行政裁决",
   "行政复议",
   "仲裁",
   "诉讼",
   "法律、法规规定的其他途径"]⟩
theorem rule_0a64da2d4846_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0a64da2d4846_25 s xs = hit check_0a64da2d4846_25.mode ↔
      s = .yes ∧ xs.length = count check_0a64da2d4846_25 ∧ witness check_0a64da2d4846_25.mode ∈ xs :=
  hit_iff check_0a64da2d4846_25 s xs
example : tests check_0a64da2d4846_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十五条（节选）　从事巡游出租汽车经营的，应当在取得所在市（州）或者县（市、区）巡游出租汽车车辆经营权后向相应的人民政府交通运输主管部门提出申请，并具备下列条件：（一）有符合国家、地方规定的巡游出租汽车技术条件的车辆，或者提供保证满足规定条件的车辆承诺书;（二）有取得符合要求的从业资格证件的驾驶人员；（三）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；（四）有固定的经营场所和停车场地。
逐项履行和适用性核对
-/
def check_1e792596ecdc_35 : Rule :=
  ⟨"从事巡游出租汽车经营的，应当在取得所在市（州）或者县（市、区）巡游出租汽车车辆经营权后向相应的人民政府交通运输主管部门提出申请，并具备下列条件：", .joint, "有符合国家、地方规定的巡游出租汽车技术条件的车辆，或者提供保证满足规定条件的车辆承诺书", "有取得符合要求的从业资格证件的驾驶人员", ["有健全的经营管理制度、安全生产管理制度和服务质量保障制度",
   "有固定的经营场所和停车场地"]⟩
theorem rule_1e792596ecdc_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1e792596ecdc_35 s xs = hit check_1e792596ecdc_35.mode ↔
      s = .yes ∧ xs.length = count check_1e792596ecdc_35 ∧ witness check_1e792596ecdc_35.mode ∈ xs :=
  hit_iff check_1e792596ecdc_35 s xs
example : tests check_1e792596ecdc_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
