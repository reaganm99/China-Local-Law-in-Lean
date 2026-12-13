import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三十一条（节选）　下列情形之一的，城乡规划主管部门不得批准临时建设用地规划手续:（一）占压道路红线、河道蓝线或者铁路、公路建设控制范围内的土地且影响近期规划实施的；（二）影响城市道路或者公路交通的；（三）已按规划建成或者在近期将按规划建设的区域或者地段；（四）侵占城市绿地、广场、公共停车场（库）、文物保护单位的保护范围或者其他公共活动场地的；（五）侵占输电线路走廊、压占地下管线或者影响近期管线敷设的；（六）影响城市景观、公共安全或者损害公共利益的；（七）法律、法规规定的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_9bed9089730c_31 : Rule :=
  ⟨"下列情形之一的，城乡规划主管部门不得批准临时建设用地规划手续:", .prohibited, ["占压道路红线、河道蓝线或者铁路、公路建设控制范围内的土地且影响近期规划实施的", "影响城市道路或者公路交通的", "已按规划建成或者在近期将按规划建设的区域或者地段", "侵占城市绿地、广场、公共停车场（库）、文物保护单位的保护范围或者其他公共活动场地的", "侵占输电线路走廊、压占地下管线或者影响近期管线敷设的", "影响城市景观、公共安全或者损害公共利益的", "法律、法规规定的其他情形"]⟩
theorem rule_9bed9089730c_31 (e : Evidence) :
    confirmed check_9bed9089730c_31 e = true ↔ e.sameCase = true ∧ e.common check_9bed9089730c_31.head = .yes ∧
      (∃ s ∈ check_9bed9089730c_31.items, matched check_9bed9089730c_31 e s = true) ∧
      (requiresAll check_9bed9089730c_31.mode = true → ∀ s ∈ check_9bed9089730c_31.items, accounted check_9bed9089730c_31 e s = true) :=
  confirmed_iff check_9bed9089730c_31 e
set_option maxRecDepth 4096 in
example : tests check_9bed9089730c_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十七条（节选）　需要向供热单位移交的供热设施，按照下列规定移交：（一）由热用户投资新建的供热设施，竣工验收合格后连同相关资料一并移交供热单位；（二）原有供热设施新加入城市集中供热的，应按供热单位的要求进行整改后，将供热设施及相关资料一并移交供热单位；（三）供热用热双方在入网合同中就设施移交问题另有约定的，按照合同约定执行。
连续编号分项核对·列举事项的分项归属
-/
def check_f0c5a083d1f8_27 : Rule :=
  ⟨"需要向供热单位移交的供热设施，按照下列规定移交：", .candidate, ["由热用户投资新建的供热设施，竣工验收合格后连同相关资料一并移交供热单位", "原有供热设施新加入城市集中供热的，应按供热单位的要求进行整改后，将供热设施及相关资料一并移交供热单位", "供热用热双方在入网合同中就设施移交问题另有约定的，按照合同约定执行"]⟩
theorem rule_f0c5a083d1f8_27 (e : Evidence) :
    confirmed check_f0c5a083d1f8_27 e = true ↔ e.sameCase = true ∧ e.common check_f0c5a083d1f8_27.head = .yes ∧
      (∃ s ∈ check_f0c5a083d1f8_27.items, matched check_f0c5a083d1f8_27 e s = true) ∧
      (requiresAll check_f0c5a083d1f8_27.mode = true → ∀ s ∈ check_f0c5a083d1f8_27.items, accounted check_f0c5a083d1f8_27 e s = true) :=
  confirmed_iff check_f0c5a083d1f8_27 e
set_option maxRecDepth 4096 in
example : tests check_f0c5a083d1f8_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十四条（节选）　城市树木所有权按下列规定确认：（一）园林、公路、水利、铁路部门在规定的用地范围内种植和管理维护的树木，分别归该部门所有；（二）国家机关、社会团体、部队、企业、事业单位在其法定用地范围内种植和管理的树木，分别归该单位所有；（三）房屋管理部门或者街道办事机构在其居住区种植和管理的树木，归房屋管理部门或者街道办事机构所有；（四）单位在自管的公房区域内种植和管理的树木，归房屋产权单位所有；（五）城市居民在自有房屋的庭院内种植的树木，归居民个人所有。
连续编号分项核对·列举事项的分项归属
-/
def check_1639ddf492bc_24 : Rule :=
  ⟨"城市树木所有权按下列规定确认：", .candidate, ["园林、公路、水利、铁路部门在规定的用地范围内种植和管理维护的树木，分别归该部门所有", "国家机关、社会团体、部队、企业、事业单位在其法定用地范围内种植和管理的树木，分别归该单位所有", "房屋管理部门或者街道办事机构在其居住区种植和管理的树木，归房屋管理部门或者街道办事机构所有", "单位在自管的公房区域内种植和管理的树木，归房屋产权单位所有", "城市居民在自有房屋的庭院内种植的树木，归居民个人所有"]⟩
theorem rule_1639ddf492bc_24 (e : Evidence) :
    confirmed check_1639ddf492bc_24 e = true ↔ e.sameCase = true ∧ e.common check_1639ddf492bc_24.head = .yes ∧
      (∃ s ∈ check_1639ddf492bc_24.items, matched check_1639ddf492bc_24 e s = true) ∧
      (requiresAll check_1639ddf492bc_24.mode = true → ∀ s ∈ check_1639ddf492bc_24.items, accounted check_1639ddf492bc_24 e s = true) :=
  confirmed_iff check_1639ddf492bc_24 e
set_option maxRecDepth 4096 in
example : tests check_1639ddf492bc_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第三十一条（节选）　本条例所称下列用语的含义：（一）住址证明，包括已备案的房屋租赁合同、房屋产权证明文件、已备案的商品房买卖合同，或者房屋出借人、用人单位、就读学校出具的住宿证明等；（二）就业证明，包括营业执照、劳动合同、用人单位出具的劳动关系证明，或者其他能够证明有合法稳定就业的材料等；（三）就读证明，包括学生证、学籍证明、在读证明，或者就读学校出具的其他能够证明连续就读的材料等。
连续编号分项核对·列举事项的分项归属
-/
def check_6a37607592b5_31 : Rule :=
  ⟨"本条例所称下列用语的含义：", .candidate, ["住址证明，包括已备案的房屋租赁合同、房屋产权证明文件、已备案的商品房买卖合同，或者房屋出借人、用人单位、就读学校出具的住宿证明等", "就业证明，包括营业执照、劳动合同、用人单位出具的劳动关系证明，或者其他能够证明有合法稳定就业的材料等", "就读证明，包括学生证、学籍证明、在读证明，或者就读学校出具的其他能够证明连续就读的材料等"]⟩
theorem rule_6a37607592b5_31 (e : Evidence) :
    confirmed check_6a37607592b5_31 e = true ↔ e.sameCase = true ∧ e.common check_6a37607592b5_31.head = .yes ∧
      (∃ s ∈ check_6a37607592b5_31.items, matched check_6a37607592b5_31 e s = true) ∧
      (requiresAll check_6a37607592b5_31.mode = true → ∀ s ∈ check_6a37607592b5_31.items, accounted check_6a37607592b5_31 e s = true) :=
  confirmed_iff check_6a37607592b5_31 e
set_option maxRecDepth 4096 in
example : tests check_6a37607592b5_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第七条（节选）　本市推广使用以下新型墙体材料、建筑保温材料和相关技术：（一）页岩烧结砖、煤矸石烧结砖、建筑垃圾砖；（二）蒸压加气混凝土砌块、轻集料混凝土空心砌块、建筑垃圾空心砌块；（三）轻质隔墙板、轻质复合保温墙板、复合保温外模板；（四）保温与装饰一体化建筑保温材料；（五）建筑保温与结构一体化技术；（六）国家和省鼓励发展的其他新型墙体材料、建筑保温材料和相关技术。
连续编号分项核对·列举事项的分项归属
-/
def check_7c5832d1aa36_7 : Rule :=
  ⟨"本市推广使用以下新型墙体材料、建筑保温材料和相关技术：", .candidate, ["页岩烧结砖、煤矸石烧结砖、建筑垃圾砖", "蒸压加气混凝土砌块、轻集料混凝土空心砌块、建筑垃圾空心砌块", "轻质隔墙板、轻质复合保温墙板、复合保温外模板", "保温与装饰一体化建筑保温材料", "建筑保温与结构一体化技术", "国家和省鼓励发展的其他新型墙体材料、建筑保温材料和相关技术"]⟩
theorem rule_7c5832d1aa36_7 (e : Evidence) :
    confirmed check_7c5832d1aa36_7 e = true ↔ e.sameCase = true ∧ e.common check_7c5832d1aa36_7.head = .yes ∧
      (∃ s ∈ check_7c5832d1aa36_7.items, matched check_7c5832d1aa36_7 e s = true) ∧
      (requiresAll check_7c5832d1aa36_7.mode = true → ∀ s ∈ check_7c5832d1aa36_7.items, accounted check_7c5832d1aa36_7 e s = true) :=
  confirmed_iff check_7c5832d1aa36_7 e
set_option maxRecDepth 4096 in
example : tests check_7c5832d1aa36_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第六条（节选）　水网供水水源是指下列水源：（一）岳城水库向水网供水的水源、东武仕水库水源；（二）从卫河（卫运河）引提水用于水网供水的水源；（三）从水网外引调的境外水源；（四）经过处理达到国家规定标准、排入水网工程的中水水源；（五）汛期河渠雨洪径流、采矿疏干水等排入水网工程的水源；（六）通过水网进行调配的其他水源。
连续编号分项核对·列举事项的分项归属
-/
def check_f6018a5a9fe2_6 : Rule :=
  ⟨"水网供水水源是指下列水源：", .candidate, ["岳城水库向水网供水的水源、东武仕水库水源", "从卫河（卫运河）引提水用于水网供水的水源", "从水网外引调的境外水源", "经过处理达到国家规定标准、排入水网工程的中水水源", "汛期河渠雨洪径流、采矿疏干水等排入水网工程的水源", "通过水网进行调配的其他水源"]⟩
theorem rule_f6018a5a9fe2_6 (e : Evidence) :
    confirmed check_f6018a5a9fe2_6 e = true ↔ e.sameCase = true ∧ e.common check_f6018a5a9fe2_6.head = .yes ∧
      (∃ s ∈ check_f6018a5a9fe2_6.items, matched check_f6018a5a9fe2_6 e s = true) ∧
      (requiresAll check_f6018a5a9fe2_6.mode = true → ∀ s ∈ check_f6018a5a9fe2_6.items, accounted check_f6018a5a9fe2_6 e s = true) :=
  confirmed_iff check_f6018a5a9fe2_6 e
set_option maxRecDepth 4096 in
example : tests check_f6018a5a9fe2_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第十条（节选）　公安机关交通管理部门应当履行下列消防车通道管理职责：（一）城市道路设置临时停车泊位时，统一设置交通标志标线，规范车辆停放，不得妨碍消防车通行；（二）依法查处在城市道路上占用消防车通道的机动车；（三）依法提供车主联系信息，配合消防救援机构查处机动车占用、堵塞、封闭消防车通道的违法行为。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_27c0784fdc5b_10 : Rule :=
  ⟨"公安机关交通管理部门应当履行下列消防车通道管理职责：", .role, ["城市道路设置临时停车泊位时，统一设置交通标志标线，规范车辆停放，不得妨碍消防车通行", "依法查处在城市道路上占用消防车通道的机动车", "依法提供车主联系信息，配合消防救援机构查处机动车占用、堵塞、封闭消防车通道的违法行为"]⟩
theorem rule_27c0784fdc5b_10 (e : Evidence) :
    confirmed check_27c0784fdc5b_10 e = true ↔ e.sameCase = true ∧ e.common check_27c0784fdc5b_10.head = .yes ∧
      (∃ s ∈ check_27c0784fdc5b_10.items, matched check_27c0784fdc5b_10 e s = true) ∧
      (requiresAll check_27c0784fdc5b_10.mode = true → ∀ s ∈ check_27c0784fdc5b_10.items, accounted check_27c0784fdc5b_10 e s = true) :=
  confirmed_iff check_27c0784fdc5b_10 e
set_option maxRecDepth 4096 in
example : tests check_27c0784fdc5b_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十二条（节选）　倡导公民主动学习健康知识和技能，提高健康素养，加强健康管理，践行文明健康、绿色环保生活方式：（一）保持个人卫生、室内经常通风、不随地吐痰、不乱扔垃圾，注重咳嗽礼仪、科学佩戴口罩、保持社交距离；（二）注重合理膳食、坚持适量运动、保证充足睡眠，戒烟限酒、心态平和、积极乐观；（三）定期开展卫生大扫除，搞好单位、家居卫生，绿化美化环境，参与消除病媒生物活动；（四）开展生活垃圾分类，践行简约适度生活，绿色低碳出行，减少使用一次性餐具和塑料制品；（五）尊重自然、顺应自然、保护自然，不食用、不购买野生动物及其制品。
连续编号分项核对·列举事项的分项归属
-/
def check_6106e8ddad70_12 : Rule :=
  ⟨"倡导公民主动学习健康知识和技能，提高健康素养，加强健康管理，践行文明健康、绿色环保生活方式：", .candidate, ["保持个人卫生、室内经常通风、不随地吐痰、不乱扔垃圾，注重咳嗽礼仪、科学佩戴口罩、保持社交距离", "注重合理膳食、坚持适量运动、保证充足睡眠，戒烟限酒、心态平和、积极乐观", "定期开展卫生大扫除，搞好单位、家居卫生，绿化美化环境，参与消除病媒生物活动", "开展生活垃圾分类，践行简约适度生活，绿色低碳出行，减少使用一次性餐具和塑料制品", "尊重自然、顺应自然、保护自然，不食用、不购买野生动物及其制品"]⟩
theorem rule_6106e8ddad70_12 (e : Evidence) :
    confirmed check_6106e8ddad70_12 e = true ↔ e.sameCase = true ∧ e.common check_6106e8ddad70_12.head = .yes ∧
      (∃ s ∈ check_6106e8ddad70_12.items, matched check_6106e8ddad70_12 e s = true) ∧
      (requiresAll check_6106e8ddad70_12.mode = true → ∀ s ∈ check_6106e8ddad70_12.items, accounted check_6106e8ddad70_12 e s = true) :=
  confirmed_iff check_6106e8ddad70_12 e
set_option maxRecDepth 4096 in
example : tests check_6106e8ddad70_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第四十四条（节选）　特种设备安全监督管理部门应当重点对以下电梯实施安全监督检查：（一）位于学校、幼儿园、医院、车站、机场、轨道交通、商场、体育场馆、展览馆、公园等人员密集的公共场所的;（二）故障频率较高或者投诉举报较多的。
连续编号分项核对·列举事项的分项归属
-/
def check_27b225a0a9f6_44 : Rule :=
  ⟨"特种设备安全监督管理部门应当重点对以下电梯实施安全监督检查：", .candidate, ["位于学校、幼儿园、医院、车站、机场、轨道交通、商场、体育场馆、展览馆、公园等人员密集的公共场所的", "故障频率较高或者投诉举报较多的"]⟩
theorem rule_27b225a0a9f6_44 (e : Evidence) :
    confirmed check_27b225a0a9f6_44 e = true ↔ e.sameCase = true ∧ e.common check_27b225a0a9f6_44.head = .yes ∧
      (∃ s ∈ check_27b225a0a9f6_44.items, matched check_27b225a0a9f6_44 e s = true) ∧
      (requiresAll check_27b225a0a9f6_44.mode = true → ∀ s ∈ check_27b225a0a9f6_44.items, accounted check_27b225a0a9f6_44 e s = true) :=
  confirmed_iff check_27b225a0a9f6_44 e
set_option maxRecDepth 4096 in
example : tests check_27b225a0a9f6_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第九条（节选）　行为人在法定职责、法定义务或者约定义务之外，不顾个人安危，挺身而出，具有下列情形之一的，应当确认为见义勇为人员：（一）制止正在实施的危害国家安全和公共安全、妨害社会秩序或者侵害国有财产、集体财产和他人的人身、财产安全的违法犯罪行为的；（二）主动抓获或者协助有关国家机关追捕犯罪嫌疑人、罪犯，并做出重要贡献的；（三）在抢险、救灾、救人活动中表现突出的；（四）其他能够确认为见义勇为行为人的情形。
连续编号分项核对·择一事由的触发
-/
def check_4c1e339b97ca_9 : Rule :=
  ⟨"行为人在法定职责、法定义务或者约定义务之外，不顾个人安危，挺身而出，具有下列情形之一的，应当确认为见义勇为人员：", .reason, ["制止正在实施的危害国家安全和公共安全、妨害社会秩序或者侵害国有财产、集体财产和他人的人身、财产安全的违法犯罪行为的", "主动抓获或者协助有关国家机关追捕犯罪嫌疑人、罪犯，并做出重要贡献的", "在抢险、救灾、救人活动中表现突出的", "其他能够确认为见义勇为行为人的情形"]⟩
theorem rule_4c1e339b97ca_9 (e : Evidence) :
    confirmed check_4c1e339b97ca_9 e = true ↔ e.sameCase = true ∧ e.common check_4c1e339b97ca_9.head = .yes ∧
      (∃ s ∈ check_4c1e339b97ca_9.items, matched check_4c1e339b97ca_9 e s = true) ∧
      (requiresAll check_4c1e339b97ca_9.mode = true → ∀ s ∈ check_4c1e339b97ca_9.items, accounted check_4c1e339b97ca_9 e s = true) :=
  confirmed_iff check_4c1e339b97ca_9 e
set_option maxRecDepth 4096 in
example : tests check_4c1e339b97ca_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十一条（节选）　申报、举荐确认见义勇为人员，应当自见义勇为行为发生之日起一年内提出，有连续或者继续状态的，自行为终了之日起计算，并如实提供下列材料：（一）申报、举荐人的身份证明；（二）书面申报、举荐材料；（三）可以证明见义勇为事实的材料；（四）确认部门要求提供的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_4c1e339b97ca_11 : Rule :=
  ⟨"申报、举荐确认见义勇为人员，应当自见义勇为行为发生之日起一年内提出，有连续或者继续状态的，自行为终了之日起计算，并如实提供下列材料：", .candidate, ["申报、举荐人的身份证明", "书面申报、举荐材料", "可以证明见义勇为事实的材料", "确认部门要求提供的其他材料"]⟩
theorem rule_4c1e339b97ca_11 (e : Evidence) :
    confirmed check_4c1e339b97ca_11 e = true ↔ e.sameCase = true ∧ e.common check_4c1e339b97ca_11.head = .yes ∧
      (∃ s ∈ check_4c1e339b97ca_11.items, matched check_4c1e339b97ca_11 e s = true) ∧
      (requiresAll check_4c1e339b97ca_11.mode = true → ∀ s ∈ check_4c1e339b97ca_11.items, accounted check_4c1e339b97ca_11 e s = true) :=
  confirmed_iff check_4c1e339b97ca_11 e
set_option maxRecDepth 4096 in
example : tests check_4c1e339b97ca_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
