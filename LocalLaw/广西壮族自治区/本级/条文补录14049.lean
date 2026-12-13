import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第六条（节选）　保护资金来源包括：（一）各级人民政府安排的资金；（二）社会各界捐赠的资金；（三）骑楼街区保护和综合整治项目业主单位通过骑楼街区内合理的商业运作方式获得的部分收益；（四）其他依法筹集的资金。
列举事项的分项归属
-/
def check_224adb9e9170_6 : Rule :=
  ⟨"保护资金来源包括：", .candidate, ["各级人民政府安排的资金", "社会各界捐赠的资金", "骑楼街区保护和综合整治项目业主单位通过骑楼街区内合理的商业运作方式获得的部分收益", "其他依法筹集的资金"]⟩
theorem rule_224adb9e9170_6 (e : Evidence) :
    confirmed check_224adb9e9170_6 e = true ↔ e.sameCase = true ∧ e.common check_224adb9e9170_6.head = .yes ∧
      (∃ s ∈ check_224adb9e9170_6.items, matched check_224adb9e9170_6 e s = true) ∧
      (requiresAll check_224adb9e9170_6.mode = true → ∀ s ∈ check_224adb9e9170_6.items, accounted check_224adb9e9170_6 e s = true) :=
  confirmed_iff check_224adb9e9170_6 e
set_option maxRecDepth 4096 in
example : tests check_224adb9e9170_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十五条（节选）　土葬区内不得有下列行为：（一）占用耕地、林地作墓地；（二）炒卖、出租、转让墓地或者墓穴使用权；（三）恢复或者建立宗族墓地；（四）对国家建设或者农田基本建设中已迁移、平毁的坟墓进行返迁或者重建；（五）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_357a4e09601b_15 : Rule :=
  ⟨"土葬区内不得有下列行为：", .prohibited, ["占用耕地、林地作墓地", "炒卖、出租、转让墓地或者墓穴使用权", "恢复或者建立宗族墓地", "对国家建设或者农田基本建设中已迁移、平毁的坟墓进行返迁或者重建", "法律、法规禁止的其他行为"]⟩
theorem rule_357a4e09601b_15 (e : Evidence) :
    confirmed check_357a4e09601b_15 e = true ↔ e.sameCase = true ∧ e.common check_357a4e09601b_15.head = .yes ∧
      (∃ s ∈ check_357a4e09601b_15.items, matched check_357a4e09601b_15 e s = true) ∧
      (requiresAll check_357a4e09601b_15.mode = true → ∀ s ∈ check_357a4e09601b_15.items, accounted check_357a4e09601b_15 e s = true) :=
  confirmed_iff check_357a4e09601b_15 e
set_option maxRecDepth 4096 in
example : tests check_357a4e09601b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十六条（节选）　禁止在下列地区建造坟墓：（一）耕地、林地；（二）城市公园、风景名胜区和文物保护区；（三）水库及河流堤坝附近和水源保护区；（四）铁路、公路主干线两侧。
列举禁令的行为命中
-/
def check_357a4e09601b_16 : Rule :=
  ⟨"禁止在下列地区建造坟墓：", .prohibited, ["耕地、林地", "城市公园、风景名胜区和文物保护区", "水库及河流堤坝附近和水源保护区", "铁路、公路主干线两侧"]⟩
theorem rule_357a4e09601b_16 (e : Evidence) :
    confirmed check_357a4e09601b_16 e = true ↔ e.sameCase = true ∧ e.common check_357a4e09601b_16.head = .yes ∧
      (∃ s ∈ check_357a4e09601b_16.items, matched check_357a4e09601b_16 e s = true) ∧
      (requiresAll check_357a4e09601b_16.mode = true → ∀ s ∈ check_357a4e09601b_16.items, accounted check_357a4e09601b_16 e s = true) :=
  confirmed_iff check_357a4e09601b_16 e
set_option maxRecDepth 4096 in
example : tests check_357a4e09601b_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十五条（节选）　从事乡镇客运渡船运输的经营者有下列情形之一的，应当自变更之日起十日内向原备案部门变更备案：（一）变更船员；（二）变更运力；（三）变更经营航线。
择一事由的触发
-/
def check_df6a4cf76645_15 : Rule :=
  ⟨"从事乡镇客运渡船运输的经营者有下列情形之一的，应当自变更之日起十日内向原备案部门变更备案：", .reason, ["变更船员", "变更运力", "变更经营航线"]⟩
theorem rule_df6a4cf76645_15 (e : Evidence) :
    confirmed check_df6a4cf76645_15 e = true ↔ e.sameCase = true ∧ e.common check_df6a4cf76645_15.head = .yes ∧
      (∃ s ∈ check_df6a4cf76645_15.items, matched check_df6a4cf76645_15 e s = true) ∧
      (requiresAll check_df6a4cf76645_15.mode = true → ∀ s ∈ check_df6a4cf76645_15.items, accounted check_df6a4cf76645_15 e s = true) :=
  confirmed_iff check_df6a4cf76645_15 e
set_option maxRecDepth 4096 in
example : tests check_df6a4cf76645_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十五条（节选）　旅客、货物运输船舶有下列情形之一的，县级以上人民政府负责水路运输管理的部门可以暂时留存船舶营运证件，同时签发待理证，允许船舶继续航行，并告知经营者在规定的期限内到指定的负责水路运输管理的部门接受处理：（一）违法行为需要作进一步调查核实的；（二）违法行为应当移交船籍所在地负责水路运输管理的部门处理的。
择一事由的触发
-/
def check_df6a4cf76645_25 : Rule :=
  ⟨"旅客、货物运输船舶有下列情形之一的，县级以上人民政府负责水路运输管理的部门可以暂时留存船舶营运证件，同时签发待理证，允许船舶继续航行，并告知经营者在规定的期限内到指定的负责水路运输管理的部门接受处理：", .reason, ["违法行为需要作进一步调查核实的", "违法行为应当移交船籍所在地负责水路运输管理的部门处理的"]⟩
theorem rule_df6a4cf76645_25 (e : Evidence) :
    confirmed check_df6a4cf76645_25 e = true ↔ e.sameCase = true ∧ e.common check_df6a4cf76645_25.head = .yes ∧
      (∃ s ∈ check_df6a4cf76645_25.items, matched check_df6a4cf76645_25 e s = true) ∧
      (requiresAll check_df6a4cf76645_25.mode = true → ∀ s ∈ check_df6a4cf76645_25.items, accounted check_df6a4cf76645_25 e s = true) :=
  confirmed_iff check_df6a4cf76645_25 e
set_option maxRecDepth 4096 in
example : tests check_df6a4cf76645_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十条（节选）　河道采砂规划应当包括下列内容:（一）砂石储量、分布与补给分析;（二）禁采区和可采区;（三）禁采期和可采期;（四）年度采砂控制总量和开采深度;（五）采砂作业方式和可采区内采砂机具的控制数量;（六）沿河两岸堆砂场的控制数量及布局;（七）弃料处理和现场清理、平整要求;（八）采砂影响评价;（九）规划实施与管理。
逐项要求的履行记录
-/
def check_ef0837f3a3ad_10 : Rule :=
  ⟨"河道采砂规划应当包括下列内容:", .duty, ["砂石储量、分布与补给分析", "禁采区和可采区", "禁采期和可采期", "年度采砂控制总量和开采深度", "采砂作业方式和可采区内采砂机具的控制数量", "沿河两岸堆砂场的控制数量及布局", "弃料处理和现场清理、平整要求", "采砂影响评价", "规划实施与管理"]⟩
theorem rule_ef0837f3a3ad_10 (e : Evidence) :
    confirmed check_ef0837f3a3ad_10 e = true ↔ e.sameCase = true ∧ e.common check_ef0837f3a3ad_10.head = .yes ∧
      (∃ s ∈ check_ef0837f3a3ad_10.items, matched check_ef0837f3a3ad_10 e s = true) ∧
      (requiresAll check_ef0837f3a3ad_10.mode = true → ∀ s ∈ check_ef0837f3a3ad_10.items, accounted check_ef0837f3a3ad_10 e s = true) :=
  confirmed_iff check_ef0837f3a3ad_10 e
set_option maxRecDepth 4096 in
example : tests check_ef0837f3a3ad_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十八条（节选）　县级以上人民政府水行政主管部门及其工作人员履行河道采砂监督管理职责时，有权采取下列措施:（一）进入采砂单位的生产、运输、存放场所进行调查、取证;（二）要求采砂单位如实提供与河道采砂有关的文件、证照、资料;（三）责令采砂单位停止违法采砂行为;拒不停止违法行为的，可以扣押实施违法行为的采砂机具。
列举事项的分项归属
-/
def check_ef0837f3a3ad_28 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其工作人员履行河道采砂监督管理职责时，有权采取下列措施:", .candidate, ["进入采砂单位的生产、运输、存放场所进行调查、取证", "要求采砂单位如实提供与河道采砂有关的文件、证照、资料", "责令采砂单位停止违法采砂行为;拒不停止违法行为的，可以扣押实施违法行为的采砂机具"]⟩
theorem rule_ef0837f3a3ad_28 (e : Evidence) :
    confirmed check_ef0837f3a3ad_28 e = true ↔ e.sameCase = true ∧ e.common check_ef0837f3a3ad_28.head = .yes ∧
      (∃ s ∈ check_ef0837f3a3ad_28.items, matched check_ef0837f3a3ad_28 e s = true) ∧
      (requiresAll check_ef0837f3a3ad_28.mode = true → ∀ s ∈ check_ef0837f3a3ad_28.items, accounted check_ef0837f3a3ad_28 e s = true) :=
  confirmed_iff check_ef0837f3a3ad_28 e
set_option maxRecDepth 4096 in
example : tests check_ef0837f3a3ad_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十六条（节选）　有下列情形之一的，法律援助机构应当作出终止法律援助的决定：（一）受援人以欺骗或者其他不正当手段获得法律援助；（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据；（三）受援人利用法律援助从事违法活动；（四）受援人的经济状况发生变化，不再符合法律援助条件；（五）案件终止审理或者已经被撤销；（六）受援人自行委托律师或者其他代理人；（七）受援人有正当理由要求终止法律援助；（八）依申请提供法律援助的案件，受援人无正当理由拒绝法律援助机构指派的法律援助人员为其辩护或者代理；（九）受援人要求法律援助人员提出没有事实和法律依据的请求，或者干扰、妨碍法律援助人员办理法律援助事项，或者不协助、不配合法律援助人员导致法律援助难以开展；（十）受援人失去联系或者死亡，无法继续为其提供法律援助；（十一）法律、法规规定的其他情形。
择一事由的触发
-/
def check_0418f6275e43_26 : Rule :=
  ⟨"有下列情形之一的，法律援助机构应当作出终止法律援助的决定：", .reason, ["受援人以欺骗或者其他不正当手段获得法律援助", "受援人故意隐瞒与案件有关的重要事实或者提供虚假证据", "受援人利用法律援助从事违法活动", "受援人的经济状况发生变化，不再符合法律援助条件", "案件终止审理或者已经被撤销", "受援人自行委托律师或者其他代理人", "受援人有正当理由要求终止法律援助", "依申请提供法律援助的案件，受援人无正当理由拒绝法律援助机构指派的法律援助人员为其辩护或者代理", "受援人要求法律援助人员提出没有事实和法律依据的请求，或者干扰、妨碍法律援助人员办理法律援助事项，或者不协助、不配合法律援助人员导致法律援助难以开展", "受援人失去联系或者死亡，无法继续为其提供法律援助", "法律、法规规定的其他情形"]⟩
theorem rule_0418f6275e43_26 (e : Evidence) :
    confirmed check_0418f6275e43_26 e = true ↔ e.sameCase = true ∧ e.common check_0418f6275e43_26.head = .yes ∧
      (∃ s ∈ check_0418f6275e43_26.items, matched check_0418f6275e43_26 e s = true) ∧
      (requiresAll check_0418f6275e43_26.mode = true → ∀ s ∈ check_0418f6275e43_26.items, accounted check_0418f6275e43_26 e s = true) :=
  confirmed_iff check_0418f6275e43_26 e
set_option maxRecDepth 4096 in
example : tests check_0418f6275e43_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十三条（节选）　法律援助人员享有下列权利：（一）人身安全和职业尊严受法律保护；（二）对任何干涉法律援助人员履行职责的行为有权拒绝；（三）要求受援人提供与法律援助案件有关的证据或者材料；（四）要求法律援助机构出具必要的函件；（五）要求有关单位依法予以协助；（六）法律、法规、规章规定的其他权利。
列举事项的分项归属
-/
def check_0418f6275e43_33 : Rule :=
  ⟨"法律援助人员享有下列权利：", .candidate, ["人身安全和职业尊严受法律保护", "对任何干涉法律援助人员履行职责的行为有权拒绝", "要求受援人提供与法律援助案件有关的证据或者材料", "要求法律援助机构出具必要的函件", "要求有关单位依法予以协助", "法律、法规、规章规定的其他权利"]⟩
theorem rule_0418f6275e43_33 (e : Evidence) :
    confirmed check_0418f6275e43_33 e = true ↔ e.sameCase = true ∧ e.common check_0418f6275e43_33.head = .yes ∧
      (∃ s ∈ check_0418f6275e43_33.items, matched check_0418f6275e43_33 e s = true) ∧
      (requiresAll check_0418f6275e43_33.mode = true → ∀ s ∈ check_0418f6275e43_33.items, accounted check_0418f6275e43_33 e s = true) :=
  confirmed_iff check_0418f6275e43_33 e
set_option maxRecDepth 4096 in
example : tests check_0418f6275e43_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十五条（节选）　经营者有下列行为之一的，应当自消费者提出退学退款要求之日起五日内，退还全部或者部分学费、培训费以及其他费用，并依法承担其他民事责任：（一）不具备法定招生资格而进行招生的；（二）以虚假的教学、生活设施条件，保证升学或者就业等欺诈手段诱骗消费者的；（三）擅自提高收费标准或者增加收费项目的；（四）降低教学水平，安排不合格的教师从事教学活动，不提供相应的教学场所、设施、设备或者教学场所、设施、设备不符合安全、卫生规定的；（五）以不正当手段迫使受教育者提前终止或者迟延学业的；（六）有辱骂、体罚学员等严重违反教育规范行为的。
择一事由的触发
-/
def check_806d2f66e240_45 : Rule :=
  ⟨"经营者有下列行为之一的，应当自消费者提出退学退款要求之日起五日内，退还全部或者部分学费、培训费以及其他费用，并依法承担其他民事责任：", .reason, ["不具备法定招生资格而进行招生的", "以虚假的教学、生活设施条件，保证升学或者就业等欺诈手段诱骗消费者的", "擅自提高收费标准或者增加收费项目的", "降低教学水平，安排不合格的教师从事教学活动，不提供相应的教学场所、设施、设备或者教学场所、设施、设备不符合安全、卫生规定的", "以不正当手段迫使受教育者提前终止或者迟延学业的", "有辱骂、体罚学员等严重违反教育规范行为的"]⟩
theorem rule_806d2f66e240_45 (e : Evidence) :
    confirmed check_806d2f66e240_45 e = true ↔ e.sameCase = true ∧ e.common check_806d2f66e240_45.head = .yes ∧
      (∃ s ∈ check_806d2f66e240_45.items, matched check_806d2f66e240_45 e s = true) ∧
      (requiresAll check_806d2f66e240_45.mode = true → ∀ s ∈ check_806d2f66e240_45.items, accounted check_806d2f66e240_45 e s = true) :=
  confirmed_iff check_806d2f66e240_45 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十七条（节选）　港口经营人享有下列权利：（一）自主经营；（二）拒绝摊派，拒绝违法收取费用；（三）接受政府及相关部门提供的信息服务；（四）合法权利受到侵害时请求保护；（五）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_e68db408a5d3_27 : Rule :=
  ⟨"港口经营人享有下列权利：", .candidate, ["自主经营", "拒绝摊派，拒绝违法收取费用", "接受政府及相关部门提供的信息服务", "合法权利受到侵害时请求保护", "法律、法规规定的其他权利"]⟩
theorem rule_e68db408a5d3_27 (e : Evidence) :
    confirmed check_e68db408a5d3_27 e = true ↔ e.sameCase = true ∧ e.common check_e68db408a5d3_27.head = .yes ∧
      (∃ s ∈ check_e68db408a5d3_27.items, matched check_e68db408a5d3_27 e s = true) ∧
      (requiresAll check_e68db408a5d3_27.mode = true → ∀ s ∈ check_e68db408a5d3_27.items, accounted check_e68db408a5d3_27 e s = true) :=
  confirmed_iff check_e68db408a5d3_27 e
set_option maxRecDepth 4096 in
example : tests check_e68db408a5d3_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十七条（节选）　从事瓶装燃气经营活动的个人应当具备下列条件：（一）有符合安全要求的固定经营场所；（二）有合法的瓶装燃气供应渠道；（三）有完善的安全管理制度；（四）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_b298f7706940_17 : Rule :=
  ⟨"从事瓶装燃气经营活动的个人应当具备下列条件：", .duty, ["有符合安全要求的固定经营场所", "有合法的瓶装燃气供应渠道", "有完善的安全管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_b298f7706940_17 (e : Evidence) :
    confirmed check_b298f7706940_17 e = true ↔ e.sameCase = true ∧ e.common check_b298f7706940_17.head = .yes ∧
      (∃ s ∈ check_b298f7706940_17.items, matched check_b298f7706940_17 e s = true) ∧
      (requiresAll check_b298f7706940_17.mode = true → ∀ s ∈ check_b298f7706940_17.items, accounted check_b298f7706940_17 e s = true) :=
  confirmed_iff check_b298f7706940_17 e
set_option maxRecDepth 4096 in
example : tests check_b298f7706940_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议、业主小组会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议、业主小组会议，行使投票权；（五）推选业主代表，选举业主委员会委员、业主监督委员会委员，并享有被选举权；（六）监督业主大会筹备组、业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督物业专项维修资金和公共收益的管理和使用；（十）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_d2c63f5fc350_9 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .candidate, ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议、业主小组会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议、业主小组会议，行使投票权", "推选业主代表，选举业主委员会委员、业主监督委员会委员，并享有被选举权", "监督业主大会筹备组、业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督物业专项维修资金和公共收益的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_d2c63f5fc350_9 (e : Evidence) :
    confirmed check_d2c63f5fc350_9 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_9.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_9.items, matched check_d2c63f5fc350_9 e s = true) ∧
      (requiresAll check_d2c63f5fc350_9.mode = true → ∀ s ∈ check_d2c63f5fc350_9.items, accounted check_d2c63f5fc350_9 e s = true) :=
  confirmed_iff check_d2c63f5fc350_9 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十五条（节选）　物业管理区域符合下列条件之一的，应当召开首次业主大会会议，成立业主大会：（一）交付使用的专有部分建筑面积达到物业管理区域内建筑物总建筑面积三分之二以上；（二）交付使用的专有部分业主人数达到物业管理区域内业主总人数的三分之二以上；（三）首套房屋交付使用满两年。
择一事由的触发
-/
def check_d2c63f5fc350_15 : Rule :=
  ⟨"物业管理区域符合下列条件之一的，应当召开首次业主大会会议，成立业主大会：", .reason, ["交付使用的专有部分建筑面积达到物业管理区域内建筑物总建筑面积三分之二以上", "交付使用的专有部分业主人数达到物业管理区域内业主总人数的三分之二以上", "首套房屋交付使用满两年"]⟩
theorem rule_d2c63f5fc350_15 (e : Evidence) :
    confirmed check_d2c63f5fc350_15 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_15.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_15.items, matched check_d2c63f5fc350_15 e s = true) ∧
      (requiresAll check_d2c63f5fc350_15.mode = true → ∀ s ∈ check_d2c63f5fc350_15.items, accounted check_d2c63f5fc350_15 e s = true) :=
  confirmed_iff check_d2c63f5fc350_15 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十一条（节选）　下列事项由业主共同决定：（一）制定和修改管理规约、业主大会议事规则；（二）选举、更换、罢免业主委员会委员，决定业主委员会的任期；（三）选聘、续聘、解聘物业服务人或者决定自行管理；（四）确定或者调整物业服务内容、标准以及物业服务收费方案；（五）使用物业专项维修资金；（六）筹集物业专项维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分的用途或者利用共有部分从事经营活动以及经营收益的分配与使用；（九）业主大会、业主委员会工作经费以及业主委员会委员工作津贴的筹集、管理和使用；（十）改变和撤销业主委员会不适当的决定；（十一）成立业主监督委员会，选举、更换业主监督委员会委员，决定业主监督委员会委员任期、职责、工作规则；（十二）法律、法规或者管理规约确定应当由业主共同决定的其他事项。
列举事项的分项归属
-/
def check_d2c63f5fc350_21 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改管理规约、业主大会议事规则", "选举、更换、罢免业主委员会委员，决定业主委员会的任期", "选聘、续聘、解聘物业服务人或者决定自行管理", "确定或者调整物业服务内容、标准以及物业服务收费方案", "使用物业专项维修资金", "筹集物业专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动以及经营收益的分配与使用", "业主大会、业主委员会工作经费以及业主委员会委员工作津贴的筹集、管理和使用", "改变和撤销业主委员会不适当的决定", "成立业主监督委员会，选举、更换业主监督委员会委员，决定业主监督委员会委员任期、职责、工作规则", "法律、法规或者管理规约确定应当由业主共同决定的其他事项"]⟩
theorem rule_d2c63f5fc350_21 (e : Evidence) :
    confirmed check_d2c63f5fc350_21 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_21.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_21.items, matched check_d2c63f5fc350_21 e s = true) ∧
      (requiresAll check_d2c63f5fc350_21.mode = true → ∀ s ∈ check_d2c63f5fc350_21.items, accounted check_d2c63f5fc350_21 e s = true) :=
  confirmed_iff check_d2c63f5fc350_21 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十三条（节选）　业主小组履行下列职责：（一）推选业主代表参加业主大会会议；（二）推选本小组代表作为业主委员会委员候选人；（三）决定本小组范围内物业共用部位、共用设施设备的维修、更新、改造和养护；（四）决定本小组范围内的其他公共事项。
职责清单中适用项目的记录
-/
def check_d2c63f5fc350_23 : Rule :=
  ⟨"业主小组履行下列职责：", .role, ["推选业主代表参加业主大会会议", "推选本小组代表作为业主委员会委员候选人", "决定本小组范围内物业共用部位、共用设施设备的维修、更新、改造和养护", "决定本小组范围内的其他公共事项"]⟩
theorem rule_d2c63f5fc350_23 (e : Evidence) :
    confirmed check_d2c63f5fc350_23 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_23.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_23.items, matched check_d2c63f5fc350_23 e s = true) ∧
      (requiresAll check_d2c63f5fc350_23.mode = true → ∀ s ∈ check_d2c63f5fc350_23.items, accounted check_d2c63f5fc350_23 e s = true) :=
  confirmed_iff check_d2c63f5fc350_23 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十五条（节选）　经业主大会决定，可以从下列渠道筹集经费用于业主委员会开展工作：（一）从业主共有部分经营所得收益中提取；（二）业主自愿捐赠；（三）其他合法方式。
列举事项的分项归属
-/
def check_d2c63f5fc350_35 : Rule :=
  ⟨"经业主大会决定，可以从下列渠道筹集经费用于业主委员会开展工作：", .candidate, ["从业主共有部分经营所得收益中提取", "业主自愿捐赠", "其他合法方式"]⟩
theorem rule_d2c63f5fc350_35 (e : Evidence) :
    confirmed check_d2c63f5fc350_35 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_35.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_35.items, matched check_d2c63f5fc350_35 e s = true) ∧
      (requiresAll check_d2c63f5fc350_35.mode = true → ∀ s ∈ check_d2c63f5fc350_35.items, accounted check_d2c63f5fc350_35 e s = true) :=
  confirmed_iff check_d2c63f5fc350_35 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十三条（节选）　有下列情形之一的，街道办事处或者乡镇人民政府可以组建由业主代表、居（村）民委员会代表等组成的物业管理委员会：（一）不具备成立业主大会条件的；（二）具备成立业主大会条件但因各种原因未成立的；（三）业主大会成立后，未能选举产生业主委员会的。
择一事由的触发
-/
def check_d2c63f5fc350_43 : Rule :=
  ⟨"有下列情形之一的，街道办事处或者乡镇人民政府可以组建由业主代表、居（村）民委员会代表等组成的物业管理委员会：", .reason, ["不具备成立业主大会条件的", "具备成立业主大会条件但因各种原因未成立的", "业主大会成立后，未能选举产生业主委员会的"]⟩
theorem rule_d2c63f5fc350_43 (e : Evidence) :
    confirmed check_d2c63f5fc350_43 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_43.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_43.items, matched check_d2c63f5fc350_43 e s = true) ∧
      (requiresAll check_d2c63f5fc350_43.mode = true → ∀ s ∈ check_d2c63f5fc350_43.items, accounted check_d2c63f5fc350_43 e s = true) :=
  confirmed_iff check_d2c63f5fc350_43 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十条（节选）　物业服务人享有下列权利：（一）根据法律、法规规定，临时管理规约、管理规约、物业服务合同等约定，对物业及其环境、秩序进行管理；（二）依照物业服务合同约定收取物业费；（三）法律、法规规定，临时管理规约、管理规约、物业服务合同等约定的其他权利。
列举事项的分项归属
-/
def check_d2c63f5fc350_60 : Rule :=
  ⟨"物业服务人享有下列权利：", .candidate, ["根据法律、法规规定，临时管理规约、管理规约、物业服务合同等约定，对物业及其环境、秩序进行管理", "依照物业服务合同约定收取物业费", "法律、法规规定，临时管理规约、管理规约、物业服务合同等约定的其他权利"]⟩
theorem rule_d2c63f5fc350_60 (e : Evidence) :
    confirmed check_d2c63f5fc350_60 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_60.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_60.items, matched check_d2c63f5fc350_60 e s = true) ∧
      (requiresAll check_d2c63f5fc350_60.mode = true → ∀ s ∈ check_d2c63f5fc350_60.items, accounted check_d2c63f5fc350_60 e s = true) :=
  confirmed_iff check_d2c63f5fc350_60 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十条（节选）　业主自行管理方案包括下列内容：（一）自行管理的执行人或者负责人及其权利和责任；（二）管理的事项、费用、期限；（三）选聘专业性服务机构的类型、资格条件及选聘的方式，选聘劳务人员的数量、资格条件及选聘的方式；（四）业主支付物业费的标准和方式；（五）自行管理的其他事项。
列举事项的分项归属
-/
def check_d2c63f5fc350_70 : Rule :=
  ⟨"业主自行管理方案包括下列内容：", .candidate, ["自行管理的执行人或者负责人及其权利和责任", "管理的事项、费用、期限", "选聘专业性服务机构的类型、资格条件及选聘的方式，选聘劳务人员的数量、资格条件及选聘的方式", "业主支付物业费的标准和方式", "自行管理的其他事项"]⟩
theorem rule_d2c63f5fc350_70 (e : Evidence) :
    confirmed check_d2c63f5fc350_70 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_70.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_70.items, matched check_d2c63f5fc350_70 e s = true) ∧
      (requiresAll check_d2c63f5fc350_70.mode = true → ∀ s ∈ check_d2c63f5fc350_70.items, accounted check_d2c63f5fc350_70 e s = true) :=
  confirmed_iff check_d2c63f5fc350_70 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_70 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十九条（节选）　县级以上人民政府住房城乡建设主管部门履行下列职责：（一）研究制定物业管理活动相关政策；（二）对物业服务企业实施分类监管，加强对物业服务质量监督检查；（三）对物业服务人及其从业人员、业主大会筹备组成员、业主委员会委员进行业务指导、培训和监督管理；（四）指导监督物业管理招投标活动；（五）对物业承接查验、物业服务人退出交接活动进行指导和监督；（六）制定临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同等与物业管理有关的示范文本和指导规则；（七）处理物业管理活动中的投诉、举报；（八）对物业专项维修资金交存、管理和使用情况以及公共收益收支情况进行监督管理；（九）对物业服务人及其从业人员开展信用评价管理；（十）指导监督与物业管理有关的第三方评估；（十一）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_d2c63f5fc350_89 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门履行下列职责：", .role, ["研究制定物业管理活动相关政策", "对物业服务企业实施分类监管，加强对物业服务质量监督检查", "对物业服务人及其从业人员、业主大会筹备组成员、业主委员会委员进行业务指导、培训和监督管理", "指导监督物业管理招投标活动", "对物业承接查验、物业服务人退出交接活动进行指导和监督", "制定临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同等与物业管理有关的示范文本和指导规则", "处理物业管理活动中的投诉、举报", "对物业专项维修资金交存、管理和使用情况以及公共收益收支情况进行监督管理", "对物业服务人及其从业人员开展信用评价管理", "指导监督与物业管理有关的第三方评估", "法律、法规规定的其他职责"]⟩
theorem rule_d2c63f5fc350_89 (e : Evidence) :
    confirmed check_d2c63f5fc350_89 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_89.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_89.items, matched check_d2c63f5fc350_89 e s = true) ∧
      (requiresAll check_d2c63f5fc350_89.mode = true → ∀ s ∈ check_d2c63f5fc350_89.items, accounted check_d2c63f5fc350_89 e s = true) :=
  confirmed_iff check_d2c63f5fc350_89 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_89 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十二条（节选）　居（村）民委员会依法协助街道办事处、乡镇人民政府开展物业管理相关的下列工作：（一）配合开展物业管理区域的划分工作；（二）参与首次业主大会会议筹备工作，推荐业主委员会委员人选；（三）指导、监督业主大会、业主委员会依法开展工作；（四）依法参加业主大会、业主委员会会议；（五）调解物业管理活动中的矛盾和纠纷；（六）法律、法规规定的其他职责。
列举事项的分项归属
-/
def check_d2c63f5fc350_92 : Rule :=
  ⟨"居（村）民委员会依法协助街道办事处、乡镇人民政府开展物业管理相关的下列工作：", .candidate, ["配合开展物业管理区域的划分工作", "参与首次业主大会会议筹备工作，推荐业主委员会委员人选", "指导、监督业主大会、业主委员会依法开展工作", "依法参加业主大会、业主委员会会议", "调解物业管理活动中的矛盾和纠纷", "法律、法规规定的其他职责"]⟩
theorem rule_d2c63f5fc350_92 (e : Evidence) :
    confirmed check_d2c63f5fc350_92 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_92.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_92.items, matched check_d2c63f5fc350_92 e s = true) ∧
      (requiresAll check_d2c63f5fc350_92.mode = true → ∀ s ∈ check_d2c63f5fc350_92.items, accounted check_d2c63f5fc350_92 e s = true) :=
  confirmed_iff check_d2c63f5fc350_92 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_92 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第四条（节选）　自治区各级人民政府领导本行政区域的献血工作，其主要职责是：（一）制定本行政区域的献血规划和年度献血计划，并组织实施；（二）组织、协调、检查和督促有关部门做好献血工作；（三）保障献血工作必须的经费；（四）开展献血工作的宣传教育；（五）监督检查下级政府完成献血计划情况；（六）奖励在献血工作中做出显著成绩的单位和个人。
职责清单中适用项目的记录
-/
def check_7bc53df7de51_4 : Rule :=
  ⟨"自治区各级人民政府领导本行政区域的献血工作，其主要职责是：", .role, ["制定本行政区域的献血规划和年度献血计划，并组织实施", "组织、协调、检查和督促有关部门做好献血工作", "保障献血工作必须的经费", "开展献血工作的宣传教育", "监督检查下级政府完成献血计划情况", "奖励在献血工作中做出显著成绩的单位和个人"]⟩
theorem rule_7bc53df7de51_4 (e : Evidence) :
    confirmed check_7bc53df7de51_4 e = true ↔ e.sameCase = true ∧ e.common check_7bc53df7de51_4.head = .yes ∧
      (∃ s ∈ check_7bc53df7de51_4.items, matched check_7bc53df7de51_4 e s = true) ∧
      (requiresAll check_7bc53df7de51_4.mode = true → ∀ s ∈ check_7bc53df7de51_4.items, accounted check_7bc53df7de51_4 e s = true) :=
  confirmed_iff check_7bc53df7de51_4 e
set_option maxRecDepth 4096 in
example : tests check_7bc53df7de51_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十七条（节选）　在采矿许可证有效期内，有下列情形之一的，采矿权人应当在变更前向地质矿产主管部门申请办理变更登记：（一）变更矿区范围的；（二）变更主要开采矿种的；（三）变更开采方式的；（四）变更矿山企业名称的；（五）经依法批准转让采矿权的；（六）变更生产规模的。
择一事由的触发
-/
def check_965f39e06827_27 : Rule :=
  ⟨"在采矿许可证有效期内，有下列情形之一的，采矿权人应当在变更前向地质矿产主管部门申请办理变更登记：", .reason, ["变更矿区范围的", "变更主要开采矿种的", "变更开采方式的", "变更矿山企业名称的", "经依法批准转让采矿权的", "变更生产规模的"]⟩
theorem rule_965f39e06827_27 (e : Evidence) :
    confirmed check_965f39e06827_27 e = true ↔ e.sameCase = true ∧ e.common check_965f39e06827_27.head = .yes ∧
      (∃ s ∈ check_965f39e06827_27.items, matched check_965f39e06827_27 e s = true) ∧
      (requiresAll check_965f39e06827_27.mode = true → ∀ s ∈ check_965f39e06827_27.items, accounted check_965f39e06827_27 e s = true) :=
  confirmed_iff check_965f39e06827_27 e
set_option maxRecDepth 4096 in
example : tests check_965f39e06827_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十九条（节选）　采矿权人自采矿许可证颁发之日起，有下列情形之一的，采矿许可证颁发机关有权注销其采矿许可证：（一）开采大中型规模矿产资源，在2年内逾期未进行建设或者生产的，无正当理由停工或者停产连续满2年的；（二）开采小型规模、小矿、零星分散矿产资源和只能用作普通建筑材料的砂、石、粘土，在1年内逾期未进行建设或者生产的，无正当理由停工或者停产连续满1年的。
择一事由的触发
-/
def check_965f39e06827_29 : Rule :=
  ⟨"采矿权人自采矿许可证颁发之日起，有下列情形之一的，采矿许可证颁发机关有权注销其采矿许可证：", .reason, ["开采大中型规模矿产资源，在2年内逾期未进行建设或者生产的，无正当理由停工或者停产连续满2年的", "开采小型规模、小矿、零星分散矿产资源和只能用作普通建筑材料的砂、石、粘土，在1年内逾期未进行建设或者生产的，无正当理由停工或者停产连续满1年的"]⟩
theorem rule_965f39e06827_29 (e : Evidence) :
    confirmed check_965f39e06827_29 e = true ↔ e.sameCase = true ∧ e.common check_965f39e06827_29.head = .yes ∧
      (∃ s ∈ check_965f39e06827_29.items, matched check_965f39e06827_29 e s = true) ∧
      (requiresAll check_965f39e06827_29.mode = true → ∀ s ∈ check_965f39e06827_29.items, accounted check_965f39e06827_29 e s = true) :=
  confirmed_iff check_965f39e06827_29 e
set_option maxRecDepth 4096 in
example : tests check_965f39e06827_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十八条（节选）　失信惩戒决定书应当载明下列事项：（一）当事人的姓名或者名称、地址；（二）失信行为的事实和证据；（三）失信惩戒措施的种类和依据；（四）失信惩戒的实施方式和期限；（五）救济途径和期限；（六）作出失信惩戒决定的机关名称和作出决定的日期。
逐项要求的履行记录
-/
def check_c7b050c547da_48 : Rule :=
  ⟨"失信惩戒决定书应当载明下列事项：", .duty, ["当事人的姓名或者名称、地址", "失信行为的事实和证据", "失信惩戒措施的种类和依据", "失信惩戒的实施方式和期限", "救济途径和期限", "作出失信惩戒决定的机关名称和作出决定的日期"]⟩
theorem rule_c7b050c547da_48 (e : Evidence) :
    confirmed check_c7b050c547da_48 e = true ↔ e.sameCase = true ∧ e.common check_c7b050c547da_48.head = .yes ∧
      (∃ s ∈ check_c7b050c547da_48.items, matched check_c7b050c547da_48 e s = true) ∧
      (requiresAll check_c7b050c547da_48.mode = true → ∀ s ∈ check_c7b050c547da_48.items, accounted check_c7b050c547da_48 e s = true) :=
  confirmed_iff check_c7b050c547da_48 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_48 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十一条（节选）　失信惩戒的退出方式包括：(一)惩戒期限届满自动退出；(二)认定标准发生改变，不符合新认定标准；(三)异议成立，失信惩戒对象认定有误；(四)被列为失信惩戒的主要事实、依据被撤销；(五)失信惩戒对象按照有关规定和标准完成信用修复。
列举事项的分项归属
-/
def check_c7b050c547da_51 : Rule :=
  ⟨"失信惩戒的退出方式包括：", .candidate, ["惩戒期限届满自动退出", "认定标准发生改变，不符合新认定标准", "异议成立，失信惩戒对象认定有误", "被列为失信惩戒的主要事实、依据被撤销", "失信惩戒对象按照有关规定和标准完成信用修复"]⟩
theorem rule_c7b050c547da_51 (e : Evidence) :
    confirmed check_c7b050c547da_51 e = true ↔ e.sameCase = true ∧ e.common check_c7b050c547da_51.head = .yes ∧
      (∃ s ∈ check_c7b050c547da_51.items, matched check_c7b050c547da_51 e s = true) ∧
      (requiresAll check_c7b050c547da_51.mode = true → ∀ s ∈ check_c7b050c547da_51.items, accounted check_c7b050c547da_51 e s = true) :=
  confirmed_iff check_c7b050c547da_51 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第七条（节选）　社会科学普及的主要内容包括：（一）马克思列宁主义、毛泽东思想，中国特色社会主义理论；（二）社会主义核心价值观；（三）宪法、法律基本知识；（四）社会科学基础理论以及应用知识；（五）中华民族优秀传统文化；（六）广西各民族和地方特色文化；（七）健康文明的生活理念和生活方式；（八）社会科学其他知识。
列举事项的分项归属
-/
def check_9bac753f9712_7 : Rule :=
  ⟨"社会科学普及的主要内容包括：", .candidate, ["马克思列宁主义、毛泽东思想，中国特色社会主义理论", "社会主义核心价值观", "宪法、法律基本知识", "社会科学基础理论以及应用知识", "中华民族优秀传统文化", "广西各民族和地方特色文化", "健康文明的生活理念和生活方式", "社会科学其他知识"]⟩
theorem rule_9bac753f9712_7 (e : Evidence) :
    confirmed check_9bac753f9712_7 e = true ↔ e.sameCase = true ∧ e.common check_9bac753f9712_7.head = .yes ∧
      (∃ s ∈ check_9bac753f9712_7.items, matched check_9bac753f9712_7 e s = true) ∧
      (requiresAll check_9bac753f9712_7.mode = true → ∀ s ∈ check_9bac753f9712_7.items, accounted check_9bac753f9712_7 e s = true) :=
  confirmed_iff check_9bac753f9712_7 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第八条（节选）　社会科学普及的主要形式包括：（一）举办社会科学论坛、讲座、咨询、培训、知识竞赛、展览、座谈会、演出等；（二）利用场馆、常设展厅等公共场所和历史人文资源，建立社会科学普及基地；（三）编写、制作、出版社会科学普及图书、音像制品、电子出版物和网络出版物，制作和发布社会科学普及公益广告；（四）利用报刊、广播影视、互联网等媒介普及社会科学知识；（五）社会科学普及的其他形式。
列举事项的分项归属
-/
def check_9bac753f9712_8 : Rule :=
  ⟨"社会科学普及的主要形式包括：", .candidate, ["举办社会科学论坛、讲座、咨询、培训、知识竞赛、展览、座谈会、演出等", "利用场馆、常设展厅等公共场所和历史人文资源，建立社会科学普及基地", "编写、制作、出版社会科学普及图书、音像制品、电子出版物和网络出版物，制作和发布社会科学普及公益广告", "利用报刊、广播影视、互联网等媒介普及社会科学知识", "社会科学普及的其他形式"]⟩
theorem rule_9bac753f9712_8 (e : Evidence) :
    confirmed check_9bac753f9712_8 e = true ↔ e.sameCase = true ∧ e.common check_9bac753f9712_8.head = .yes ∧
      (∃ s ∈ check_9bac753f9712_8.items, matched check_9bac753f9712_8 e s = true) ∧
      (requiresAll check_9bac753f9712_8.mode = true → ∀ s ∈ check_9bac753f9712_8.items, accounted check_9bac753f9712_8 e s = true) :=
  confirmed_iff check_9bac753f9712_8 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十二条（节选）　社会科学普及工作联席会议定期召开，履行下列职责：（一）研究拟订社会科学普及工作的规划、计划；（二）提出社会科学普及事业发展的措施、意见和建议，协调解决社会科学普及工作的重大问题；（三）组织、协调和督促各部门、各单位开展社会科学普及工作；（四）研究部署社会科学普及的其他工作。
职责清单中适用项目的记录
-/
def check_9bac753f9712_12 : Rule :=
  ⟨"社会科学普及工作联席会议定期召开，履行下列职责：", .role, ["研究拟订社会科学普及工作的规划、计划", "提出社会科学普及事业发展的措施、意见和建议，协调解决社会科学普及工作的重大问题", "组织、协调和督促各部门、各单位开展社会科学普及工作", "研究部署社会科学普及的其他工作"]⟩
theorem rule_9bac753f9712_12 (e : Evidence) :
    confirmed check_9bac753f9712_12 e = true ↔ e.sameCase = true ∧ e.common check_9bac753f9712_12.head = .yes ∧
      (∃ s ∈ check_9bac753f9712_12.items, matched check_9bac753f9712_12 e s = true) ∧
      (requiresAll check_9bac753f9712_12.mode = true → ∀ s ∈ check_9bac753f9712_12.items, accounted check_9bac753f9712_12 e s = true) :=
  confirmed_iff check_9bac753f9712_12 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十四条（节选）　社会科学界联合会在社会科学普及工作中履行下列职责：（一）协助本级人民政府制定、落实社会科学普及规划和计划；（二）为本级人民政府的社会科学普及工作决策提供建议；（三）组织和推动本地区社会科学普及活动、相关学术研究、对外交流和人才培训；（四）指导社会科学类学会、协会、研究会等社会组织和社会科学普及基地、志愿者开展普及工作；（五）承担社会科学普及的其他工作。
职责清单中适用项目的记录
-/
def check_9bac753f9712_14 : Rule :=
  ⟨"社会科学界联合会在社会科学普及工作中履行下列职责：", .role, ["协助本级人民政府制定、落实社会科学普及规划和计划", "为本级人民政府的社会科学普及工作决策提供建议", "组织和推动本地区社会科学普及活动、相关学术研究、对外交流和人才培训", "指导社会科学类学会、协会、研究会等社会组织和社会科学普及基地、志愿者开展普及工作", "承担社会科学普及的其他工作"]⟩
theorem rule_9bac753f9712_14 (e : Evidence) :
    confirmed check_9bac753f9712_14 e = true ↔ e.sameCase = true ∧ e.common check_9bac753f9712_14.head = .yes ∧
      (∃ s ∈ check_9bac753f9712_14.items, matched check_9bac753f9712_14 e s = true) ∧
      (requiresAll check_9bac753f9712_14.mode = true → ∀ s ∈ check_9bac753f9712_14.items, accounted check_9bac753f9712_14 e s = true) :=
  confirmed_iff check_9bac753f9712_14 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十二条（节选）　有下列情形之一的，由各级人民政府、科学技术协会或者有关单位给予表彰和奖励：（一）认真执行、宣传科普法律法规成绩显著的；（二）积极传播科学思想、弘扬科学精神的；（三）为发展科普事业引进资金做出突出贡献的；（四）发表的科普著作、论文产生重大社会效益的；（五）其他在科普工作中做出显著成绩的。
择一事由的触发
-/
def check_a2780e125de7_22 : Rule :=
  ⟨"有下列情形之一的，由各级人民政府、科学技术协会或者有关单位给予表彰和奖励：", .reason, ["认真执行、宣传科普法律法规成绩显著的", "积极传播科学思想、弘扬科学精神的", "为发展科普事业引进资金做出突出贡献的", "发表的科普著作、论文产生重大社会效益的", "其他在科普工作中做出显著成绩的"]⟩
theorem rule_a2780e125de7_22 (e : Evidence) :
    confirmed check_a2780e125de7_22 e = true ↔ e.sameCase = true ∧ e.common check_a2780e125de7_22.head = .yes ∧
      (∃ s ∈ check_a2780e125de7_22.items, matched check_a2780e125de7_22 e s = true) ∧
      (requiresAll check_a2780e125de7_22.mode = true → ∀ s ∈ check_a2780e125de7_22.items, accounted check_a2780e125de7_22 e s = true) :=
  confirmed_iff check_a2780e125de7_22 e
set_option maxRecDepth 4096 in
example : tests check_a2780e125de7_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三条（节选）　主要包括：（一）重要旧址、遗址、纪念设施或者场所；（二）重要档案、文献、手稿、视听资料和实物；（三）具有代表性的文学艺术作品；（四）具有代表性的其他资源。
列举事项的分项归属
-/
def check_0e52eec342f2_3 : Rule :=
  ⟨"主要包括：", .candidate, ["重要旧址、遗址、纪念设施或者场所", "重要档案、文献、手稿、视听资料和实物", "具有代表性的文学艺术作品", "具有代表性的其他资源"]⟩
theorem rule_0e52eec342f2_3 (e : Evidence) :
    confirmed check_0e52eec342f2_3 e = true ↔ e.sameCase = true ∧ e.common check_0e52eec342f2_3.head = .yes ∧
      (∃ s ∈ check_0e52eec342f2_3.items, matched check_0e52eec342f2_3 e s = true) ∧
      (requiresAll check_0e52eec342f2_3.mode = true → ∀ s ∈ check_0e52eec342f2_3.items, accounted check_0e52eec342f2_3 e s = true) :=
  confirmed_iff check_0e52eec342f2_3 e
set_option maxRecDepth 4096 in
example : tests check_0e52eec342f2_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第九条（节选）　统计监督检查的主要内容是：（一）统计资料的提供是否准确、及时；（二）统计报表的制发是否合法；（三）统计资料的管理、公布是否符合法定要求；（四）统计机构和统计人员依法行使职权是否受到妨碍；（五）其他执行统计法律、法规的情况。
列举事项的分项归属
-/
def check_a95482820f0a_9 : Rule :=
  ⟨"统计监督检查的主要内容是：", .candidate, ["统计资料的提供是否准确、及时", "统计报表的制发是否合法", "统计资料的管理、公布是否符合法定要求", "统计机构和统计人员依法行使职权是否受到妨碍", "其他执行统计法律、法规的情况"]⟩
theorem rule_a95482820f0a_9 (e : Evidence) :
    confirmed check_a95482820f0a_9 e = true ↔ e.sameCase = true ∧ e.common check_a95482820f0a_9.head = .yes ∧
      (∃ s ∈ check_a95482820f0a_9.items, matched check_a95482820f0a_9 e s = true) ∧
      (requiresAll check_a95482820f0a_9.mode = true → ∀ s ∈ check_a95482820f0a_9.items, accounted check_a95482820f0a_9 e s = true) :=
  confirmed_iff check_a95482820f0a_9 e
set_option maxRecDepth 4096 in
example : tests check_a95482820f0a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十九条（节选）　职业学校和职业培训机构不得有下列行为：（一）发布虚假招生广告、招生简章；（二）超出许可范围办学、培训；（三）伪造、变造、买卖、出租、出借办学许可证；（四）在招生中收取生源费以及违反国家规定向学生、学员收取费用；（五）未按规定开展教育教学培训活动；（六）违法颁发学历证书、培训证书等证书；（七）骗取国家资助资金；（八）其他违法行为。
列举禁令的行为命中
-/
def check_389391b7d573_19 : Rule :=
  ⟨"职业学校和职业培训机构不得有下列行为：", .prohibited, ["发布虚假招生广告、招生简章", "超出许可范围办学、培训", "伪造、变造、买卖、出租、出借办学许可证", "在招生中收取生源费以及违反国家规定向学生、学员收取费用", "未按规定开展教育教学培训活动", "违法颁发学历证书、培训证书等证书", "骗取国家资助资金", "其他违法行为"]⟩
theorem rule_389391b7d573_19 (e : Evidence) :
    confirmed check_389391b7d573_19 e = true ↔ e.sameCase = true ∧ e.common check_389391b7d573_19.head = .yes ∧
      (∃ s ∈ check_389391b7d573_19.items, matched check_389391b7d573_19 e s = true) ∧
      (requiresAll check_389391b7d573_19.mode = true → ∀ s ∈ check_389391b7d573_19.items, accounted check_389391b7d573_19 e s = true) :=
  confirmed_iff check_389391b7d573_19 e
set_option maxRecDepth 4096 in
example : tests check_389391b7d573_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十二条（节选）　申请取得蚕种生产许可证，应当具备下列条件：（一）有与蚕种生产能力相适应的生产基地、生产设施设备；（二）有与蚕种生产相适应的专业技术人员；（三）有能够控制蚕微粒子病的质量保证措施；（四）法律法规规定的其他条件。
逐项要求的履行记录
-/
def check_8917d8171631_12 : Rule :=
  ⟨"申请取得蚕种生产许可证，应当具备下列条件：", .duty, ["有与蚕种生产能力相适应的生产基地、生产设施设备", "有与蚕种生产相适应的专业技术人员", "有能够控制蚕微粒子病的质量保证措施", "法律法规规定的其他条件"]⟩
theorem rule_8917d8171631_12 (e : Evidence) :
    confirmed check_8917d8171631_12 e = true ↔ e.sameCase = true ∧ e.common check_8917d8171631_12.head = .yes ∧
      (∃ s ∈ check_8917d8171631_12.items, matched check_8917d8171631_12 e s = true) ∧
      (requiresAll check_8917d8171631_12.mode = true → ∀ s ∈ check_8917d8171631_12.items, accounted check_8917d8171631_12 e s = true) :=
  confirmed_iff check_8917d8171631_12 e
set_option maxRecDepth 4096 in
example : tests check_8917d8171631_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十三条（节选）　申请取得蚕种经营许可证，应当具备下列条件：（一）有固定的场所以及蚕种保藏和催青设施设备；（二）有相适应的专业技术和售后服务能力；（三）法律法规规定的其他条件。
逐项要求的履行记录
-/
def check_8917d8171631_13 : Rule :=
  ⟨"申请取得蚕种经营许可证，应当具备下列条件：", .duty, ["有固定的场所以及蚕种保藏和催青设施设备", "有相适应的专业技术和售后服务能力", "法律法规规定的其他条件"]⟩
theorem rule_8917d8171631_13 (e : Evidence) :
    confirmed check_8917d8171631_13 e = true ↔ e.sameCase = true ∧ e.common check_8917d8171631_13.head = .yes ∧
      (∃ s ∈ check_8917d8171631_13.items, matched check_8917d8171631_13 e s = true) ∧
      (requiresAll check_8917d8171631_13.mode = true → ∀ s ∈ check_8917d8171631_13.items, accounted check_8917d8171631_13 e s = true) :=
  confirmed_iff check_8917d8171631_13 e
set_option maxRecDepth 4096 in
example : tests check_8917d8171631_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十一条（节选）　有下列情形之一的，属违法行为：（一）超越权限擅自设立收费项目、扩大收费范围或者提高收费标准的；（二）收费项目已取消、变更或者收费标准已调低，仍继续按原项目、标准收费的；（三）不按规定要求实行收费公示的；（四）不使用财政、税务主管部门统一印制的收费票据收费的；（五）收费收入不按规定纳入预算管理或者财政专户管理的；（六）收费收入不纳入单位财务管理或者超出规定范围使用的；（七）瞒报、虚报、拒报收费收支情况的；（八）拒绝接受监督管理机构检查的；（九）违反本条例其他规定的。
择一事由的触发
-/
def check_78251c3ff5b0_21 : Rule :=
  ⟨"有下列情形之一的，属违法行为：", .reason, ["超越权限擅自设立收费项目、扩大收费范围或者提高收费标准的", "收费项目已取消、变更或者收费标准已调低，仍继续按原项目、标准收费的", "不按规定要求实行收费公示的", "不使用财政、税务主管部门统一印制的收费票据收费的", "收费收入不按规定纳入预算管理或者财政专户管理的", "收费收入不纳入单位财务管理或者超出规定范围使用的", "瞒报、虚报、拒报收费收支情况的", "拒绝接受监督管理机构检查的", "违反本条例其他规定的"]⟩
theorem rule_78251c3ff5b0_21 (e : Evidence) :
    confirmed check_78251c3ff5b0_21 e = true ↔ e.sameCase = true ∧ e.common check_78251c3ff5b0_21.head = .yes ∧
      (∃ s ∈ check_78251c3ff5b0_21.items, matched check_78251c3ff5b0_21 e s = true) ∧
      (requiresAll check_78251c3ff5b0_21.mode = true → ∀ s ∈ check_78251c3ff5b0_21.items, accounted check_78251c3ff5b0_21 e s = true) :=
  confirmed_iff check_78251c3ff5b0_21 e
set_option maxRecDepth 4096 in
example : tests check_78251c3ff5b0_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十一条（节选）　使用计量器具不得有下列行为：（一）破坏计量器具准确度、防作弊装置或者检定封缄；（二）伪造或者破坏计量检定印、证；（三）使用未经检定、超过检定周期或者检定、测试不合格的计量器具；（四）使用国家明令淘汰或者准确度不符合国家、自治区规定的计量器具；（五）使用以欺骗为目的的计量器具。
列举禁令的行为命中
-/
def check_0e9ac936dafa_11 : Rule :=
  ⟨"使用计量器具不得有下列行为：", .prohibited, ["破坏计量器具准确度、防作弊装置或者检定封缄", "伪造或者破坏计量检定印、证", "使用未经检定、超过检定周期或者检定、测试不合格的计量器具", "使用国家明令淘汰或者准确度不符合国家、自治区规定的计量器具", "使用以欺骗为目的的计量器具"]⟩
theorem rule_0e9ac936dafa_11 (e : Evidence) :
    confirmed check_0e9ac936dafa_11 e = true ↔ e.sameCase = true ∧ e.common check_0e9ac936dafa_11.head = .yes ∧
      (∃ s ∈ check_0e9ac936dafa_11.items, matched check_0e9ac936dafa_11 e s = true) ∧
      (requiresAll check_0e9ac936dafa_11.mode = true → ∀ s ∈ check_0e9ac936dafa_11.items, accounted check_0e9ac936dafa_11 e s = true) :=
  confirmed_iff check_0e9ac936dafa_11 e
set_option maxRecDepth 4096 in
example : tests check_0e9ac936dafa_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十条（节选）　估价人员对赃物进行估价时，有下列情形之一的，应当回避：(一)是本案当事人或者当事人的近亲属；(二)本人或者其近亲属与本案有利害关系；(三)与本案当事人有其他关系，可能影响对赃物公正估价的。
择一事由的触发
-/
def check_fb53560c8771_10 : Rule :=
  ⟨"估价人员对赃物进行估价时，有下列情形之一的，应当回避：", .reason, ["是本案当事人或者当事人的近亲属", "本人或者其近亲属与本案有利害关系", "与本案当事人有其他关系，可能影响对赃物公正估价的"]⟩
theorem rule_fb53560c8771_10 (e : Evidence) :
    confirmed check_fb53560c8771_10 e = true ↔ e.sameCase = true ∧ e.common check_fb53560c8771_10.head = .yes ∧
      (∃ s ∈ check_fb53560c8771_10.items, matched check_fb53560c8771_10 e s = true) ∧
      (requiresAll check_fb53560c8771_10.mode = true → ∀ s ∈ check_fb53560c8771_10.items, accounted check_fb53560c8771_10 e s = true) :=
  confirmed_iff check_fb53560c8771_10 e
set_option maxRecDepth 4096 in
example : tests check_fb53560c8771_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十三条（节选）　邮政企业以及代办邮政业务的单位和个人不得有下列行为：（一）拒绝、拖延、中断、限制依法应当办理的邮政业务；（二）故意延误邮件投递；（三）刁难、误导、强迫或者变相强迫用户选择高资费邮政业务；（四）强制搭售或者变相强制搭售邮品、商品以及订阅报纸刊物；（五）擅自改变实行政府定价的邮政业务资费收费项目、标准或者增加收费项目；（六）冒领、扣压用户汇款或者强迫用户将汇款转为储蓄；（七）私自开拆、非法检查、冒领、隐匿、毁弃他人邮件；（八）转让、出借、出租邮政专用标志、邮政日戳、邮袋以及带有邮政专用标志的运输车辆；（九）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_395b168e7eb3_23 : Rule :=
  ⟨"邮政企业以及代办邮政业务的单位和个人不得有下列行为：", .prohibited, ["拒绝、拖延、中断、限制依法应当办理的邮政业务", "故意延误邮件投递", "刁难、误导、强迫或者变相强迫用户选择高资费邮政业务", "强制搭售或者变相强制搭售邮品、商品以及订阅报纸刊物", "擅自改变实行政府定价的邮政业务资费收费项目、标准或者增加收费项目", "冒领、扣压用户汇款或者强迫用户将汇款转为储蓄", "私自开拆、非法检查、冒领、隐匿、毁弃他人邮件", "转让、出借、出租邮政专用标志、邮政日戳、邮袋以及带有邮政专用标志的运输车辆", "法律、法规禁止的其他行为"]⟩
theorem rule_395b168e7eb3_23 (e : Evidence) :
    confirmed check_395b168e7eb3_23 e = true ↔ e.sameCase = true ∧ e.common check_395b168e7eb3_23.head = .yes ∧
      (∃ s ∈ check_395b168e7eb3_23.items, matched check_395b168e7eb3_23 e s = true) ∧
      (requiresAll check_395b168e7eb3_23.mode = true → ∀ s ∈ check_395b168e7eb3_23.items, accounted check_395b168e7eb3_23 e s = true) :=
  confirmed_iff check_395b168e7eb3_23 e
set_option maxRecDepth 4096 in
example : tests check_395b168e7eb3_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十三条（节选）　快递服务组织及其从业人员不得有下列行为：（一）故意延误投递快件；（二）串通操纵市场价格，损害其他快递企业或者用户的合法权益；（三）刁难、误导、强迫或者变相强迫用户选择高资费快递业务；（四）搭售或者变相搭售商品、用品；（五）扣压用户交寄的快件；（六）私自开拆、非法检查、冒领、隐匿、毁弃用户交寄的快件；（七）违反快递服务国家标准，损害用户利益；（八）违反国家规定经营由邮政企业专营的信件寄递业务、寄递国家机关公文；（九）出租、出借带有快递专用标志的车辆从事快件运递以外的活动；（十）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_395b168e7eb3_33 : Rule :=
  ⟨"快递服务组织及其从业人员不得有下列行为：", .prohibited, ["故意延误投递快件", "串通操纵市场价格，损害其他快递企业或者用户的合法权益", "刁难、误导、强迫或者变相强迫用户选择高资费快递业务", "搭售或者变相搭售商品、用品", "扣压用户交寄的快件", "私自开拆、非法检查、冒领、隐匿、毁弃用户交寄的快件", "违反快递服务国家标准，损害用户利益", "违反国家规定经营由邮政企业专营的信件寄递业务、寄递国家机关公文", "出租、出借带有快递专用标志的车辆从事快件运递以外的活动", "法律、法规禁止的其他行为"]⟩
theorem rule_395b168e7eb3_33 (e : Evidence) :
    confirmed check_395b168e7eb3_33 e = true ↔ e.sameCase = true ∧ e.common check_395b168e7eb3_33.head = .yes ∧
      (∃ s ∈ check_395b168e7eb3_33.items, matched check_395b168e7eb3_33 e s = true) ∧
      (requiresAll check_395b168e7eb3_33.mode = true → ∀ s ∈ check_395b168e7eb3_33.items, accounted check_395b168e7eb3_33 e s = true) :=
  confirmed_iff check_395b168e7eb3_33 e
set_option maxRecDepth 4096 in
example : tests check_395b168e7eb3_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第九条（节选）　钟乳石采集人申请办理采矿许可证时，应当向自治区自然资源主管部门提交下列资料:（一）申请登记书以及采集地点的地理位置图、洞口直角座标和钟乳石洞穴的平、剖面图；（二）钟乳石采集利用方案；（三）自治区自然资源主管部门规定提交的其他资料。
逐项要求的履行记录
-/
def check_411729dea105_9 : Rule :=
  ⟨"钟乳石采集人申请办理采矿许可证时，应当向自治区自然资源主管部门提交下列资料:", .duty, ["申请登记书以及采集地点的地理位置图、洞口直角座标和钟乳石洞穴的平、剖面图", "钟乳石采集利用方案", "自治区自然资源主管部门规定提交的其他资料"]⟩
theorem rule_411729dea105_9 (e : Evidence) :
    confirmed check_411729dea105_9 e = true ↔ e.sameCase = true ∧ e.common check_411729dea105_9.head = .yes ∧
      (∃ s ∈ check_411729dea105_9.items, matched check_411729dea105_9 e s = true) ∧
      (requiresAll check_411729dea105_9.mode = true → ∀ s ∈ check_411729dea105_9.items, accounted check_411729dea105_9 e s = true) :=
  confirmed_iff check_411729dea105_9 e
set_option maxRecDepth 4096 in
example : tests check_411729dea105_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十六条（节选）　列入非物质文化遗产代表性项目名录的项目，应当符合下列条件：（一）具有历史、文学、艺术、科学价值；（二）具有优秀传统文化的典型性、代表性；（三）具有在一定群体或者地域范围内世代传承、传播的特点；（四）具有地域或者民族特色，在本行政区域内有较大影响力。
逐项要求的履行记录
-/
def check_f7666d3403b1_16 : Rule :=
  ⟨"列入非物质文化遗产代表性项目名录的项目，应当符合下列条件：", .duty, ["具有历史、文学、艺术、科学价值", "具有优秀传统文化的典型性、代表性", "具有在一定群体或者地域范围内世代传承、传播的特点", "具有地域或者民族特色，在本行政区域内有较大影响力"]⟩
theorem rule_f7666d3403b1_16 (e : Evidence) :
    confirmed check_f7666d3403b1_16 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_16.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_16.items, matched check_f7666d3403b1_16 e s = true) ∧
      (requiresAll check_f7666d3403b1_16.mode = true → ∀ s ∈ check_f7666d3403b1_16.items, accounted check_f7666d3403b1_16 e s = true) :=
  confirmed_iff check_f7666d3403b1_16 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十八条（节选）　公民、法人和其他组织申请将非物质文化遗产列入非物质文化遗产代表性项目名录的，应当向项目所在地县级以上人民政府文化主管部门提交下列材料：（一）项目介绍，包括项目的名称、历史、现状和价值；（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；（三）保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；（四）有助于说明项目的其他材料。
逐项要求的履行记录
-/
def check_f7666d3403b1_18 : Rule :=
  ⟨"公民、法人和其他组织申请将非物质文化遗产列入非物质文化遗产代表性项目名录的，应当向项目所在地县级以上人民政府文化主管部门提交下列材料：", .duty, ["项目介绍，包括项目的名称、历史、现状和价值", "传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响", "保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度", "有助于说明项目的其他材料"]⟩
theorem rule_f7666d3403b1_18 (e : Evidence) :
    confirmed check_f7666d3403b1_18 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_18.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_18.items, matched check_f7666d3403b1_18 e s = true) ∧
      (requiresAll check_f7666d3403b1_18.mode = true → ∀ s ∈ check_f7666d3403b1_18.items, accounted check_f7666d3403b1_18 e s = true) :=
  confirmed_iff check_f7666d3403b1_18 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十一条（节选）　非物质文化遗产代表性项目的代表性传承人应当符合下列条件：（一）熟练掌握其传承的非物质文化遗产；（二）在特定领域内具有代表性，并在一定区域内具有较大影响；（三）积极开展传承活动。
逐项要求的履行记录
-/
def check_f7666d3403b1_21 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当符合下列条件：", .duty, ["熟练掌握其传承的非物质文化遗产", "在特定领域内具有代表性，并在一定区域内具有较大影响", "积极开展传承活动"]⟩
theorem rule_f7666d3403b1_21 (e : Evidence) :
    confirmed check_f7666d3403b1_21 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_21.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_21.items, matched check_f7666d3403b1_21 e s = true) ∧
      (requiresAll check_f7666d3403b1_21.mode = true → ∀ s ∈ check_f7666d3403b1_21.items, accounted check_f7666d3403b1_21 e s = true) :=
  confirmed_iff check_f7666d3403b1_21 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十七条（节选）　非物质文化遗产代表性项目的保护单位享有下列权利：（一）合理利用非物质文化遗产代表性项目；（二）向县级以上人民政府文化主管部门推荐非物质文化遗产代表性项目的代表性传承人；（三）依法获取补助经费；（四）与非物质文化遗产保护相关的其他权利。
列举事项的分项归属
-/
def check_f7666d3403b1_27 : Rule :=
  ⟨"非物质文化遗产代表性项目的保护单位享有下列权利：", .candidate, ["合理利用非物质文化遗产代表性项目", "向县级以上人民政府文化主管部门推荐非物质文化遗产代表性项目的代表性传承人", "依法获取补助经费", "与非物质文化遗产保护相关的其他权利"]⟩
theorem rule_f7666d3403b1_27 (e : Evidence) :
    confirmed check_f7666d3403b1_27 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_27.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_27.items, matched check_f7666d3403b1_27 e s = true) ∧
      (requiresAll check_f7666d3403b1_27.mode = true → ∀ s ∈ check_f7666d3403b1_27.items, accounted check_f7666d3403b1_27 e s = true) :=
  confirmed_iff check_f7666d3403b1_27 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十八条（节选）　非物质文化遗产代表性项目的保护单位应当履行下列义务：（一）制定并实施非物质文化遗产代表性项目保护与传承计划，为代表性传承人开展授徒、传艺、交流、展示、表演等活动提供必要条件；（二）收集、整理非物质文化遗产代表性项目的资料、实物，对有关资料、实物、建（构）筑物和场所等予以保护；（三）开展非物质文化遗产代表性项目的研究、宣传、展示活动；（四）与非物质文化遗产保护相关的其他义务。
逐项要求的履行记录
-/
def check_f7666d3403b1_28 : Rule :=
  ⟨"非物质文化遗产代表性项目的保护单位应当履行下列义务：", .duty, ["制定并实施非物质文化遗产代表性项目保护与传承计划，为代表性传承人开展授徒、传艺、交流、展示、表演等活动提供必要条件", "收集、整理非物质文化遗产代表性项目的资料、实物，对有关资料、实物、建（构）筑物和场所等予以保护", "开展非物质文化遗产代表性项目的研究、宣传、展示活动", "与非物质文化遗产保护相关的其他义务"]⟩
theorem rule_f7666d3403b1_28 (e : Evidence) :
    confirmed check_f7666d3403b1_28 e = true ↔ e.sameCase = true ∧ e.common check_f7666d3403b1_28.head = .yes ∧
      (∃ s ∈ check_f7666d3403b1_28.items, matched check_f7666d3403b1_28 e s = true) ∧
      (requiresAll check_f7666d3403b1_28.mode = true → ∀ s ∈ check_f7666d3403b1_28.items, accounted check_f7666d3403b1_28 e s = true) :=
  confirmed_iff check_f7666d3403b1_28 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十条（节选）　县级以上人民代表大会对预算草案及其报告、预算执行情况的报告，重点审查下列内容：（一）《中华人民共和国预算法》规定的重点审查内容；（二）预算安排是否符合有关法律、法规的规定；（三）预算安排是否体现党中央方针政策和地方党委重大决策部署要求，是否符合国家宏观调控总体要求、年度经济社会发展目标、国民经济和社会发展相关规划、中期财政规划要求；（四）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的统筹、衔接情况；（五）上级转移支付的使用情况，对下级转移支付，特别是对革命老区、民族地区、边境地区、重点生态功能区等的转移支付是否规范、合理；（六）政府债务限额和新增债务规模的合理性、一般债务项目合规性、专项债务项目科学性；（七）预算编制是否合法、规范、真实、完整、细化；（八）上一年度资金结余结转情况；（九）预备费、预算周转金和预算稳定调节基金的安排情况；（十）部门预算草案；（十一）政府采购预算情况；（十二）本级安排的预算资金未分配到部门或者已经分配到部门但是需要二次分配资金的情况；（十三）财政管理与改革的主要措施；（十四）其他需要重点审查的事项。
列举事项的分项归属
-/
def check_716111822760_20 : Rule :=
  ⟨"县级以上人民代表大会对预算草案及其报告、预算执行情况的报告，重点审查下列内容：", .candidate, ["《中华人民共和国预算法》规定的重点审查内容", "预算安排是否符合有关法律、法规的规定", "预算安排是否体现党中央方针政策和地方党委重大决策部署要求，是否符合国家宏观调控总体要求、年度经济社会发展目标、国民经济和社会发展相关规划、中期财政规划要求", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的统筹、衔接情况", "上级转移支付的使用情况，对下级转移支付，特别是对革命老区、民族地区、边境地区、重点生态功能区等的转移支付是否规范、合理", "政府债务限额和新增债务规模的合理性、一般债务项目合规性、专项债务项目科学性", "预算编制是否合法、规范、真实、完整、细化", "上一年度资金结余结转情况", "预备费、预算周转金和预算稳定调节基金的安排情况", "部门预算草案", "政府采购预算情况", "本级安排的预算资金未分配到部门或者已经分配到部门但是需要二次分配资金的情况", "财政管理与改革的主要措施", "其他需要重点审查的事项"]⟩
theorem rule_716111822760_20 (e : Evidence) :
    confirmed check_716111822760_20 e = true ↔ e.sameCase = true ∧ e.common check_716111822760_20.head = .yes ∧
      (∃ s ∈ check_716111822760_20.items, matched check_716111822760_20 e s = true) ∧
      (requiresAll check_716111822760_20.mode = true → ∀ s ∈ check_716111822760_20.items, accounted check_716111822760_20 e s = true) :=
  confirmed_iff check_716111822760_20 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十七条（节选）　预算执行重点监督下列内容：（一）预算收支完成情况；（二）执行有关法律、法规和本级人民代表大会及其常务委员会决议、决定情况；（三）财政政策执行情况；（四）部门预算执行情况，预算资金的拨付和使用情况，结余结转资金的管理与使用情况；（五）转移支付资金的安排和使用以及对下级转移支付情况；（六）财政专项资金、重点支出、重大投资项目资金拨付和使用情况；（七）预备费、预算周转金、预算稳定调节基金安排、管理和动用情况；（八）政府债务使用和管理情况；（九）预算批复和预算公开情况；（十）进一步加强预算执行管理的工作措施；（十一）其他需要重点监督的事项。
列举事项的分项归属
-/
def check_716111822760_27 : Rule :=
  ⟨"预算执行重点监督下列内容：", .candidate, ["预算收支完成情况", "执行有关法律、法规和本级人民代表大会及其常务委员会决议、决定情况", "财政政策执行情况", "部门预算执行情况，预算资金的拨付和使用情况，结余结转资金的管理与使用情况", "转移支付资金的安排和使用以及对下级转移支付情况", "财政专项资金、重点支出、重大投资项目资金拨付和使用情况", "预备费、预算周转金、预算稳定调节基金安排、管理和动用情况", "政府债务使用和管理情况", "预算批复和预算公开情况", "进一步加强预算执行管理的工作措施", "其他需要重点监督的事项"]⟩
theorem rule_716111822760_27 (e : Evidence) :
    confirmed check_716111822760_27 e = true ↔ e.sameCase = true ∧ e.common check_716111822760_27.head = .yes ∧
      (∃ s ∈ check_716111822760_27.items, matched check_716111822760_27 e s = true) ∧
      (requiresAll check_716111822760_27.mode = true → ∀ s ∈ check_716111822760_27.items, accounted check_716111822760_27 e s = true) :=
  confirmed_iff check_716111822760_27 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十二条（节选）　预算调整方案重点审查下列内容：（一）是否符合有关法律、法规的规定；（二）预算调整的理由和依据是否充分，是否符合本地区经济社会发展的实际需要；（三）预算调整涉及增加举借政府债务的，是否符合政府债务管理的有关规定；（四）实施预算调整方案的措施是否具体、可行，预算绩效目标是否作相应的调整；（五）与预算调整有关事项的说明是否清晰；（六）其他需要重点审查的事项。
列举事项的分项归属
-/
def check_716111822760_32 : Rule :=
  ⟨"预算调整方案重点审查下列内容：", .candidate, ["是否符合有关法律、法规的规定", "预算调整的理由和依据是否充分，是否符合本地区经济社会发展的实际需要", "预算调整涉及增加举借政府债务的，是否符合政府债务管理的有关规定", "实施预算调整方案的措施是否具体、可行，预算绩效目标是否作相应的调整", "与预算调整有关事项的说明是否清晰", "其他需要重点审查的事项"]⟩
theorem rule_716111822760_32 (e : Evidence) :
    confirmed check_716111822760_32 e = true ↔ e.sameCase = true ∧ e.common check_716111822760_32.head = .yes ∧
      (∃ s ∈ check_716111822760_32.items, matched check_716111822760_32 e s = true) ∧
      (requiresAll check_716111822760_32.mode = true → ∀ s ∈ check_716111822760_32.items, accounted check_716111822760_32 e s = true) :=
  confirmed_iff check_716111822760_32 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十条（节选）　决算草案重点审查下列内容：（一）《中华人民共和国预算法》规定的重点审查内容；（二）贯彻落实国家以及本地区国民经济和社会发展重大方针政策和决策部署的主要情况；（三）重大财税政策落实情况；（四）预算安排与执行结果变动情况以及原因；（五）调入一般公共预算资金情况；（六）跨年度预算平衡情况；（七）预算绩效目标完成情况以及财政政策实施效果；（八）部门预算管理、政府采购、国库集中支付制度执行情况；（九）审计查出问题及其整改情况；（十）财政管理与改革的推进情况；（十一）其他需要重点审查的事项。
列举事项的分项归属
-/
def check_716111822760_40 : Rule :=
  ⟨"决算草案重点审查下列内容：", .candidate, ["《中华人民共和国预算法》规定的重点审查内容", "贯彻落实国家以及本地区国民经济和社会发展重大方针政策和决策部署的主要情况", "重大财税政策落实情况", "预算安排与执行结果变动情况以及原因", "调入一般公共预算资金情况", "跨年度预算平衡情况", "预算绩效目标完成情况以及财政政策实施效果", "部门预算管理、政府采购、国库集中支付制度执行情况", "审计查出问题及其整改情况", "财政管理与改革的推进情况", "其他需要重点审查的事项"]⟩
theorem rule_716111822760_40 (e : Evidence) :
    confirmed check_716111822760_40 e = true ↔ e.sameCase = true ∧ e.common check_716111822760_40.head = .yes ∧
      (∃ s ∈ check_716111822760_40.items, matched check_716111822760_40 e s = true) ∧
      (requiresAll check_716111822760_40.mode = true → ∀ s ∈ check_716111822760_40.items, accounted check_716111822760_40 e s = true) :=
  confirmed_iff check_716111822760_40 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十四条（节选）　审计工作报告应当包括下列内容：（一）本级上一年度预算执行及其绩效、决算草案以及其他财政收支的审计情况；（二）重要政策实施、重大投资项目完成以及绩效审计情况；（三）按照有关规定和要求纳入年度审计计划的政府债务管理的审计情况；（四）审计查出主要问题、清单及其整改情况；（五）审计查出主要问题原因分析以及审计意见建议；（六）其他需要报告的事项。
逐项要求的履行记录
-/
def check_716111822760_44 : Rule :=
  ⟨"审计工作报告应当包括下列内容：", .duty, ["本级上一年度预算执行及其绩效、决算草案以及其他财政收支的审计情况", "重要政策实施、重大投资项目完成以及绩效审计情况", "按照有关规定和要求纳入年度审计计划的政府债务管理的审计情况", "审计查出主要问题、清单及其整改情况", "审计查出主要问题原因分析以及审计意见建议", "其他需要报告的事项"]⟩
theorem rule_716111822760_44 (e : Evidence) :
    confirmed check_716111822760_44 e = true ↔ e.sameCase = true ∧ e.common check_716111822760_44.head = .yes ∧
      (∃ s ∈ check_716111822760_44.items, matched check_716111822760_44 e s = true) ∧
      (requiresAll check_716111822760_44.mode = true → ∀ s ∈ check_716111822760_44.items, accounted check_716111822760_44 e s = true) :=
  confirmed_iff check_716111822760_44 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_44 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第六条（节选）　禁止任何单位和个人实施下列行为：（一）窃电；（二）胁迫、指使、教唆、协助他人窃电或者向他人传授窃电方法；（三）生产、销售或者提供窃电装置；（四）故意损坏供电企业用电计量装置；（五）拒绝、阻挠、殴打或者以其他手段妨碍电力管理部门执法人员和用电检查人员依法履行职务。
列举禁令的行为命中
-/
def check_e38e2c5daf31_6 : Rule :=
  ⟨"禁止任何单位和个人实施下列行为：", .prohibited, ["窃电", "胁迫、指使、教唆、协助他人窃电或者向他人传授窃电方法", "生产、销售或者提供窃电装置", "故意损坏供电企业用电计量装置", "拒绝、阻挠、殴打或者以其他手段妨碍电力管理部门执法人员和用电检查人员依法履行职务"]⟩
theorem rule_e38e2c5daf31_6 (e : Evidence) :
    confirmed check_e38e2c5daf31_6 e = true ↔ e.sameCase = true ∧ e.common check_e38e2c5daf31_6.head = .yes ∧
      (∃ s ∈ check_e38e2c5daf31_6.items, matched check_e38e2c5daf31_6 e s = true) ∧
      (requiresAll check_e38e2c5daf31_6.mode = true → ∀ s ∈ check_e38e2c5daf31_6.items, accounted check_e38e2c5daf31_6 e s = true) :=
  confirmed_iff check_e38e2c5daf31_6 e
set_option maxRecDepth 4096 in
example : tests check_e38e2c5daf31_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十一条（节选）　电力管理部门依法对用电情况和窃电行为进行监督检查和查处时，可以行使下列职权：（一）向有关当事人和证人调查，制作调查笔录；（二）查阅、复制有关资料；（三）采用拍照、录像、录音等手段收集窃电证据；（四）对窃电装置进行证据保存；（五）依法可以行使的其他职权。
列举事项的分项归属
-/
def check_e38e2c5daf31_11 : Rule :=
  ⟨"电力管理部门依法对用电情况和窃电行为进行监督检查和查处时，可以行使下列职权：", .candidate, ["向有关当事人和证人调查，制作调查笔录", "查阅、复制有关资料", "采用拍照、录像、录音等手段收集窃电证据", "对窃电装置进行证据保存", "依法可以行使的其他职权"]⟩
theorem rule_e38e2c5daf31_11 (e : Evidence) :
    confirmed check_e38e2c5daf31_11 e = true ↔ e.sameCase = true ∧ e.common check_e38e2c5daf31_11.head = .yes ∧
      (∃ s ∈ check_e38e2c5daf31_11.items, matched check_e38e2c5daf31_11 e s = true) ∧
      (requiresAll check_e38e2c5daf31_11.mode = true → ∀ s ∈ check_e38e2c5daf31_11.items, accounted check_e38e2c5daf31_11 e s = true) :=
  confirmed_iff check_e38e2c5daf31_11 e
set_option maxRecDepth 4096 in
example : tests check_e38e2c5daf31_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十五条（节选）　编制风景名胜区规划应当遵循下列原则：（一）贯彻执行国家有关保护管理和开发利用风景名胜资源的法律、法规，正确处理保护与开发、近期与远期、局部与整体的关系；（二）风景名胜区规划应当与当地国民经济与社会发展规划、城市总体规划、土地利用总体规划、村镇规划等相衔接；（三）科学评价风景名胜资源的特点和价值，合理确定风景名胜区的建设规模、开发程度和各项定额指标；（四）注重保持自然景观和人文景观的原始风貌，突出风景名胜区的特色，维护生态平衡。
逐项要求的履行记录
-/
def check_ad85c9b891b0_15 : Rule :=
  ⟨"编制风景名胜区规划应当遵循下列原则：", .duty, ["贯彻执行国家有关保护管理和开发利用风景名胜资源的法律、法规，正确处理保护与开发、近期与远期、局部与整体的关系", "风景名胜区规划应当与当地国民经济与社会发展规划、城市总体规划、土地利用总体规划、村镇规划等相衔接", "科学评价风景名胜资源的特点和价值，合理确定风景名胜区的建设规模、开发程度和各项定额指标", "注重保持自然景观和人文景观的原始风貌，突出风景名胜区的特色，维护生态平衡"]⟩
theorem rule_ad85c9b891b0_15 (e : Evidence) :
    confirmed check_ad85c9b891b0_15 e = true ↔ e.sameCase = true ∧ e.common check_ad85c9b891b0_15.head = .yes ∧
      (∃ s ∈ check_ad85c9b891b0_15.items, matched check_ad85c9b891b0_15 e s = true) ∧
      (requiresAll check_ad85c9b891b0_15.mode = true → ∀ s ∈ check_ad85c9b891b0_15.items, accounted check_ad85c9b891b0_15 e s = true) :=
  confirmed_iff check_ad85c9b891b0_15 e
set_option maxRecDepth 4096 in
example : tests check_ad85c9b891b0_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十条（节选）　申请领取食品小作坊登记证，应当向生产加工所在地县级人民政府市场监督管理部门提出申请，并提交下列材料：（一）申请登记表；（二）申请人的身份证复印件；（三）从业人员有效健康证明。
逐项要求的履行记录
-/
def check_a5651f64cedf_10 : Rule :=
  ⟨"申请领取食品小作坊登记证，应当向生产加工所在地县级人民政府市场监督管理部门提出申请，并提交下列材料：", .duty, ["申请登记表", "申请人的身份证复印件", "从业人员有效健康证明"]⟩
theorem rule_a5651f64cedf_10 (e : Evidence) :
    confirmed check_a5651f64cedf_10 e = true ↔ e.sameCase = true ∧ e.common check_a5651f64cedf_10.head = .yes ∧
      (∃ s ∈ check_a5651f64cedf_10.items, matched check_a5651f64cedf_10 e s = true) ∧
      (requiresAll check_a5651f64cedf_10.mode = true → ∀ s ∈ check_a5651f64cedf_10.items, accounted check_a5651f64cedf_10 e s = true) :=
  confirmed_iff check_a5651f64cedf_10 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十八条（节选）　申请领取小餐饮登记证，应当向经营所在地县级人民政府市场监督管理部门提出申请，并提交下列材料：（一）申请登记表；（二）申请人的身份证复印件；（三）从业人员有效健康证明。
逐项要求的履行记录
-/
def check_a5651f64cedf_18 : Rule :=
  ⟨"申请领取小餐饮登记证，应当向经营所在地县级人民政府市场监督管理部门提出申请，并提交下列材料：", .duty, ["申请登记表", "申请人的身份证复印件", "从业人员有效健康证明"]⟩
theorem rule_a5651f64cedf_18 (e : Evidence) :
    confirmed check_a5651f64cedf_18 e = true ↔ e.sameCase = true ∧ e.common check_a5651f64cedf_18.head = .yes ∧
      (∃ s ∈ check_a5651f64cedf_18.items, matched check_a5651f64cedf_18 e s = true) ∧
      (requiresAll check_a5651f64cedf_18.mode = true → ∀ s ∈ check_a5651f64cedf_18.items, accounted check_a5651f64cedf_18 e s = true) :=
  confirmed_iff check_a5651f64cedf_18 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十条（节选）　自治区科学技术行政部门是高新区的业务主管部门，其管理职责是：（一）指导和监督高新区的建设和发展；（二）指导和扶持高新区的高新技术产业、战略性新兴产业发展；（三）建立和完善自治区高新区的考核指标体系，定期对高新区工作进行考核，配合国务院科学技术行政部门对国家高新区进行考核；（四）法律、法规、规章规定的其他职责。
职责清单中适用项目的记录
-/
def check_11b5f0992d8d_10 : Rule :=
  ⟨"自治区科学技术行政部门是高新区的业务主管部门，其管理职责是：", .role, ["指导和监督高新区的建设和发展", "指导和扶持高新区的高新技术产业、战略性新兴产业发展", "建立和完善自治区高新区的考核指标体系，定期对高新区工作进行考核，配合国务院科学技术行政部门对国家高新区进行考核", "法律、法规、规章规定的其他职责"]⟩
theorem rule_11b5f0992d8d_10 (e : Evidence) :
    confirmed check_11b5f0992d8d_10 e = true ↔ e.sameCase = true ∧ e.common check_11b5f0992d8d_10.head = .yes ∧
      (∃ s ∈ check_11b5f0992d8d_10.items, matched check_11b5f0992d8d_10 e s = true) ∧
      (requiresAll check_11b5f0992d8d_10.mode = true → ∀ s ∈ check_11b5f0992d8d_10.items, accounted check_11b5f0992d8d_10 e s = true) :=
  confirmed_iff check_11b5f0992d8d_10 e
set_option maxRecDepth 4096 in
example : tests check_11b5f0992d8d_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十二条（节选）　高新区所在地的市人民政府对高新区的管理职责是：（一）制定并组织实施高新区建设与发展规划；（二）贯彻执行法律、法规、规章和国家、自治区有关高新区的政策，制定本市扶持高新区发展的政策；（三）协调解决高新区开发、建设和管理中的重大问题；（四）组织本市各职能部门支持高新区管理委员会的工作，保证其履行管理职能；依法为高新区内的企业和其他创新主体提供规范、便捷的服务，营造有利于高新区建设和发展的良好环境。
职责清单中适用项目的记录
-/
def check_11b5f0992d8d_12 : Rule :=
  ⟨"高新区所在地的市人民政府对高新区的管理职责是：", .role, ["制定并组织实施高新区建设与发展规划", "贯彻执行法律、法规、规章和国家、自治区有关高新区的政策，制定本市扶持高新区发展的政策", "协调解决高新区开发、建设和管理中的重大问题", "组织本市各职能部门支持高新区管理委员会的工作，保证其履行管理职能；依法为高新区内的企业和其他创新主体提供规范、便捷的服务，营造有利于高新区建设和发展的良好环境"]⟩
theorem rule_11b5f0992d8d_12 (e : Evidence) :
    confirmed check_11b5f0992d8d_12 e = true ↔ e.sameCase = true ∧ e.common check_11b5f0992d8d_12.head = .yes ∧
      (∃ s ∈ check_11b5f0992d8d_12.items, matched check_11b5f0992d8d_12 e s = true) ∧
      (requiresAll check_11b5f0992d8d_12.mode = true → ∀ s ∈ check_11b5f0992d8d_12.items, accounted check_11b5f0992d8d_12 e s = true) :=
  confirmed_iff check_11b5f0992d8d_12 e
set_option maxRecDepth 4096 in
example : tests check_11b5f0992d8d_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十四条（节选）　高新区管理委员会对高新区的管理职责是：（一）根据高新区建设和发展总体规划，制定并组织实施年度工作计划；（二）完善高新区内的基础设施建设，创造良好的工作、生活环境，吸引各类优秀人才到高新区从事高新技术的研究开发、创办高科技企业，发展高新技术、战略性新兴产业；（三）建立健全高新区的各项管理制度，对高新区各项工作进行具体管理；（四）支持发展中介服务机构，完善创业服务体系，负责或者指导创业服务机构的建设和管理；（五）按照权限制定高新区内的企业优惠政策，建立健全各种激励机制，设立各类奖励制度；（六）维护高新区内的企业和其他市场主体的合法权益；（七）履行所在地的市人民政府授予的其他职权。
职责清单中适用项目的记录
-/
def check_11b5f0992d8d_14 : Rule :=
  ⟨"高新区管理委员会对高新区的管理职责是：", .role, ["根据高新区建设和发展总体规划，制定并组织实施年度工作计划", "完善高新区内的基础设施建设，创造良好的工作、生活环境，吸引各类优秀人才到高新区从事高新技术的研究开发、创办高科技企业，发展高新技术、战略性新兴产业", "建立健全高新区的各项管理制度，对高新区各项工作进行具体管理", "支持发展中介服务机构，完善创业服务体系，负责或者指导创业服务机构的建设和管理", "按照权限制定高新区内的企业优惠政策，建立健全各种激励机制，设立各类奖励制度", "维护高新区内的企业和其他市场主体的合法权益", "履行所在地的市人民政府授予的其他职权"]⟩
theorem rule_11b5f0992d8d_14 (e : Evidence) :
    confirmed check_11b5f0992d8d_14 e = true ↔ e.sameCase = true ∧ e.common check_11b5f0992d8d_14.head = .yes ∧
      (∃ s ∈ check_11b5f0992d8d_14.items, matched check_11b5f0992d8d_14 e s = true) ∧
      (requiresAll check_11b5f0992d8d_14.mode = true → ∀ s ∈ check_11b5f0992d8d_14.items, accounted check_11b5f0992d8d_14 e s = true) :=
  confirmed_iff check_11b5f0992d8d_14 e
set_option maxRecDepth 4096 in
example : tests check_11b5f0992d8d_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十三条（节选）　高速公路经营者及其工作人员在收费活动中不得有下列行为：（一）擅自设立收费项目、提高收费标准和扩大收费范围；（二）在车辆通行费之外加收或者代收任何其他费用；（三）不开具收费票据或者不开具合法、有效、足额票据；（四）违规操作收费系统或者擅自减免车辆通行费；（五）刁难、勒索驾乘人员；（六）擅离职守，影响车辆正常通行；（七）其他违反收费规范的行为。
列举禁令的行为命中
-/
def check_a940fc36abe8_23 : Rule :=
  ⟨"高速公路经营者及其工作人员在收费活动中不得有下列行为：", .prohibited, ["擅自设立收费项目、提高收费标准和扩大收费范围", "在车辆通行费之外加收或者代收任何其他费用", "不开具收费票据或者不开具合法、有效、足额票据", "违规操作收费系统或者擅自减免车辆通行费", "刁难、勒索驾乘人员", "擅离职守，影响车辆正常通行", "其他违反收费规范的行为"]⟩
theorem rule_a940fc36abe8_23 (e : Evidence) :
    confirmed check_a940fc36abe8_23 e = true ↔ e.sameCase = true ∧ e.common check_a940fc36abe8_23.head = .yes ∧
      (∃ s ∈ check_a940fc36abe8_23.items, matched check_a940fc36abe8_23 e s = true) ∧
      (requiresAll check_a940fc36abe8_23.mode = true → ∀ s ∈ check_a940fc36abe8_23.items, accounted check_a940fc36abe8_23 e s = true) :=
  confirmed_iff check_a940fc36abe8_23 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第五十条（节选）　高速公路用地范围包括：（一）高速公路及其两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米范围的区域；（二）高速公路及其两侧无边沟的，为高速公路缘石外缘起不少于五米范围的区域；无截水沟的，为上边坡坡顶外缘起不少于五米范围的区域；（三）高速公路桥梁垂直投影面外缘起不少于一米范围的区域。
列举事项的分项归属
-/
def check_a940fc36abe8_50 : Rule :=
  ⟨"高速公路用地范围包括：", .candidate, ["高速公路及其两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米范围的区域", "高速公路及其两侧无边沟的，为高速公路缘石外缘起不少于五米范围的区域；无截水沟的，为上边坡坡顶外缘起不少于五米范围的区域", "高速公路桥梁垂直投影面外缘起不少于一米范围的区域"]⟩
theorem rule_a940fc36abe8_50 (e : Evidence) :
    confirmed check_a940fc36abe8_50 e = true ↔ e.sameCase = true ∧ e.common check_a940fc36abe8_50.head = .yes ∧
      (∃ s ∈ check_a940fc36abe8_50.items, matched check_a940fc36abe8_50 e s = true) ∧
      (requiresAll check_a940fc36abe8_50.mode = true → ∀ s ∈ check_a940fc36abe8_50.items, accounted check_a940fc36abe8_50 e s = true) :=
  confirmed_iff check_a940fc36abe8_50 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
