import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第六条（节选）　管委会的主要职责是：(一)制定保税区的建设规划和经济发展规划，经批准后组织实施；(二)制定保税区各项管理实施细则并组织实施；(三)审批、审核保税区内的投资项目；(四)负责保税区内的规划、土地、建设、房产、环保、工商行政、税务等方面的管理；(五)负责保税区内公共基础设施的建设和管理；(六)协助海关等有关部门在保税区办理有关业务；(七)审批保税区内中方人员因公临时出国、出境、派出培训的申请；(八)为企业提供咨询和服务；(九)行使省、市人民政府授予的其它职权。
职责清单中适用项目的记录
-/
def check_de36b2fe3259_6 : Rule :=
  ⟨"管委会的主要职责是：", .role, ["制定保税区的建设规划和经济发展规划，经批准后组织实施", "制定保税区各项管理实施细则并组织实施", "审批、审核保税区内的投资项目", "负责保税区内的规划、土地、建设、房产、环保、工商行政、税务等方面的管理", "负责保税区内公共基础设施的建设和管理", "协助海关等有关部门在保税区办理有关业务", "审批保税区内中方人员因公临时出国、出境、派出培训的申请", "为企业提供咨询和服务", "行使省、市人民政府授予的其它职权"]⟩
theorem rule_de36b2fe3259_6 (e : Evidence) :
    confirmed check_de36b2fe3259_6 e = true ↔ e.sameCase = true ∧ e.common check_de36b2fe3259_6.head = .yes ∧
      (∃ s ∈ check_de36b2fe3259_6.items, matched check_de36b2fe3259_6 e s = true) ∧
      (requiresAll check_de36b2fe3259_6.mode = true → ∀ s ∈ check_de36b2fe3259_6.items, accounted check_de36b2fe3259_6 e s = true) :=
  confirmed_iff check_de36b2fe3259_6 e
set_option maxRecDepth 4096 in
example : tests check_de36b2fe3259_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十四条（节选）　下列费用不得从住宅专项维修资金中列支：（一）依法应当由建设单位或者施工单位承担的费用；（二）依法应当由相关单位承担的供水、供电、供气、通讯、有线电视等管线和设施设备的维修、养护费用；（三）因人为损坏或者其他原因应当由当事人承担的修复费用；（四）根据物业服务合同约定，应当由物业服务企业承担的费用。
列举禁令的行为命中
-/
def check_a7b399073dfb_24 : Rule :=
  ⟨"下列费用不得从住宅专项维修资金中列支：", .prohibited, ["依法应当由建设单位或者施工单位承担的费用", "依法应当由相关单位承担的供水、供电、供气、通讯、有线电视等管线和设施设备的维修、养护费用", "因人为损坏或者其他原因应当由当事人承担的修复费用", "根据物业服务合同约定，应当由物业服务企业承担的费用"]⟩
theorem rule_a7b399073dfb_24 (e : Evidence) :
    confirmed check_a7b399073dfb_24 e = true ↔ e.sameCase = true ∧ e.common check_a7b399073dfb_24.head = .yes ∧
      (∃ s ∈ check_a7b399073dfb_24.items, matched check_a7b399073dfb_24 e s = true) ∧
      (requiresAll check_a7b399073dfb_24.mode = true → ∀ s ∈ check_a7b399073dfb_24.items, accounted check_a7b399073dfb_24 e s = true) :=
  confirmed_iff check_a7b399073dfb_24 e
set_option maxRecDepth 4096 in
example : tests check_a7b399073dfb_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三十二条（节选）　在下列供水设施的安全保护范围内禁止挖坑、取土、修建建（构）筑物、堆放物品及进行其他危害供水设施安全的活动：（一）水源输水管及其附属设施两侧各十米，规划部门认定的不具备条件的地区两侧各六米；（二）市区配水主干管及其附属设施两侧各五米，规划部门认定的不具备条件的地区两侧各三米。
列举禁令的行为命中
-/
def check_d57f67a8d2c5_32 : Rule :=
  ⟨"在下列供水设施的安全保护范围内禁止挖坑、取土、修建建（构）筑物、堆放物品及进行其他危害供水设施安全的活动：", .prohibited, ["水源输水管及其附属设施两侧各十米，规划部门认定的不具备条件的地区两侧各六米", "市区配水主干管及其附属设施两侧各五米，规划部门认定的不具备条件的地区两侧各三米"]⟩
theorem rule_d57f67a8d2c5_32 (e : Evidence) :
    confirmed check_d57f67a8d2c5_32 e = true ↔ e.sameCase = true ∧ e.common check_d57f67a8d2c5_32.head = .yes ∧
      (∃ s ∈ check_d57f67a8d2c5_32.items, matched check_d57f67a8d2c5_32 e s = true) ∧
      (requiresAll check_d57f67a8d2c5_32.mode = true → ∀ s ∈ check_d57f67a8d2c5_32.items, accounted check_d57f67a8d2c5_32 e s = true) :=
  confirmed_iff check_d57f67a8d2c5_32 e
set_option maxRecDepth 4096 in
example : tests check_d57f67a8d2c5_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十五条（节选）　下列影响公共环境卫生的不文明行为列入重点治理清单：（一）乱扔乱倒废弃物，不分类投放生活垃圾；（二）在禁止吸烟区域吸烟；（三）违规排放油烟；（四）践踏花草，破坏绿化。
列举事项的分项归属
-/
def check_f90cb62a7e56_35 : Rule :=
  ⟨"下列影响公共环境卫生的不文明行为列入重点治理清单：", .candidate, ["乱扔乱倒废弃物，不分类投放生活垃圾", "在禁止吸烟区域吸烟", "违规排放油烟", "践踏花草，破坏绿化"]⟩
theorem rule_f90cb62a7e56_35 (e : Evidence) :
    confirmed check_f90cb62a7e56_35 e = true ↔ e.sameCase = true ∧ e.common check_f90cb62a7e56_35.head = .yes ∧
      (∃ s ∈ check_f90cb62a7e56_35.items, matched check_f90cb62a7e56_35 e s = true) ∧
      (requiresAll check_f90cb62a7e56_35.mode = true → ∀ s ∈ check_f90cb62a7e56_35.items, accounted check_f90cb62a7e56_35 e s = true) :=
  confirmed_iff check_f90cb62a7e56_35 e
set_option maxRecDepth 4096 in
example : tests check_f90cb62a7e56_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十八条（节选）　下列养犬的不文明行为列入重点治理清单：（一）携带犬只外出时，未由成年人束犬链牵领，未主动避让他人；（二）携带除导盲犬、助残犬以外的犬只搭乘公共交通工具或者进入办公、生产、经营等公共场所；（三）未及时清理犬只在公共区域排泄的粪便。
列举事项的分项归属
-/
def check_f90cb62a7e56_38 : Rule :=
  ⟨"下列养犬的不文明行为列入重点治理清单：", .candidate, ["携带犬只外出时，未由成年人束犬链牵领，未主动避让他人", "携带除导盲犬、助残犬以外的犬只搭乘公共交通工具或者进入办公、生产、经营等公共场所", "未及时清理犬只在公共区域排泄的粪便"]⟩
theorem rule_f90cb62a7e56_38 (e : Evidence) :
    confirmed check_f90cb62a7e56_38 e = true ↔ e.sameCase = true ∧ e.common check_f90cb62a7e56_38.head = .yes ∧
      (∃ s ∈ check_f90cb62a7e56_38.items, matched check_f90cb62a7e56_38 e s = true) ∧
      (requiresAll check_f90cb62a7e56_38.mode = true → ∀ s ∈ check_f90cb62a7e56_38.items, accounted check_f90cb62a7e56_38 e s = true) :=
  confirmed_iff check_f90cb62a7e56_38 e
set_option maxRecDepth 4096 in
example : tests check_f90cb62a7e56_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十九条（节选）　下列互联网租赁自行车停放的不文明行为列入重点治理清单：（一）使用者不规范停放，影响市容市貌；（二）经营企业未科学有序投放车辆，未及时整理随意停放的车辆。
列举事项的分项归属
-/
def check_f90cb62a7e56_39 : Rule :=
  ⟨"下列互联网租赁自行车停放的不文明行为列入重点治理清单：", .candidate, ["使用者不规范停放，影响市容市貌", "经营企业未科学有序投放车辆，未及时整理随意停放的车辆"]⟩
theorem rule_f90cb62a7e56_39 (e : Evidence) :
    confirmed check_f90cb62a7e56_39 e = true ↔ e.sameCase = true ∧ e.common check_f90cb62a7e56_39.head = .yes ∧
      (∃ s ∈ check_f90cb62a7e56_39.items, matched check_f90cb62a7e56_39 e s = true) ∧
      (requiresAll check_f90cb62a7e56_39.mode = true → ∀ s ∈ check_f90cb62a7e56_39.items, accounted check_f90cb62a7e56_39 e s = true) :=
  confirmed_iff check_f90cb62a7e56_39 e
set_option maxRecDepth 4096 in
example : tests check_f90cb62a7e56_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十条（节选）　物业服务企业的基本权利：（一）按物业服务合同的约定收取费用；（二）劝阻和制止违反社会公德、管理规约和物业管理制度行为；（三）委托专业性服务机构或者第三人承担专项物业服务业务；（四）要求业主委员会协调其与业主或者物业使用人的纠纷；（五）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_e2cc5eec283e_20 : Rule :=
  ⟨"物业服务企业的基本权利：", .candidate, ["按物业服务合同的约定收取费用", "劝阻和制止违反社会公德、管理规约和物业管理制度行为", "委托专业性服务机构或者第三人承担专项物业服务业务", "要求业主委员会协调其与业主或者物业使用人的纠纷", "法律、法规规定的其他权利"]⟩
theorem rule_e2cc5eec283e_20 (e : Evidence) :
    confirmed check_e2cc5eec283e_20 e = true ↔ e.sameCase = true ∧ e.common check_e2cc5eec283e_20.head = .yes ∧
      (∃ s ∈ check_e2cc5eec283e_20.items, matched check_e2cc5eec283e_20 e s = true) ∧
      (requiresAll check_e2cc5eec283e_20.mode = true → ∀ s ∈ check_e2cc5eec283e_20.items, accounted check_e2cc5eec283e_20 e s = true) :=
  confirmed_iff check_e2cc5eec283e_20 e
set_option maxRecDepth 4096 in
example : tests check_e2cc5eec283e_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第五条（节选）　国内外投资者可在开发区投资兴办和经营以下实业和业务：(一)先进技术企业和高新技术产业；(二)生产性外向型和出口创汇型企业；(三)科技、咨询、信息、环保企事业；(四)交通、能源以及其他公用基础设施；(五)商业、旅游、服务业；(六)房地产开发业；(七)银行、保险和其他金融机构；(八)法律、法规允许的其他投资项目。
列举事项的分项归属
-/
def check_de5e858c9b1f_5 : Rule :=
  ⟨"国内外投资者可在开发区投资兴办和经营以下实业和业务：", .candidate, ["先进技术企业和高新技术产业", "生产性外向型和出口创汇型企业", "科技、咨询、信息、环保企事业", "交通、能源以及其他公用基础设施", "商业、旅游、服务业", "房地产开发业", "银行、保险和其他金融机构", "法律、法规允许的其他投资项目"]⟩
theorem rule_de5e858c9b1f_5 (e : Evidence) :
    confirmed check_de5e858c9b1f_5 e = true ↔ e.sameCase = true ∧ e.common check_de5e858c9b1f_5.head = .yes ∧
      (∃ s ∈ check_de5e858c9b1f_5.items, matched check_de5e858c9b1f_5 e s = true) ∧
      (requiresAll check_de5e858c9b1f_5.mode = true → ∀ s ∈ check_de5e858c9b1f_5.items, accounted check_de5e858c9b1f_5 e s = true) :=
  confirmed_iff check_de5e858c9b1f_5 e
set_option maxRecDepth 4096 in
example : tests check_de5e858c9b1f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第六条（节选）　在开发区投资，可采取以下方式：(一)中外合资经营；(二)中外合作经营；(三)外商独资经营；(四)国内独资经营或联合经营；(五)兴办股份制企业；(六)对外加工装配、补偿贸易；(七)租赁或受让开发区企业；(八)购买开发区企业的债券或股票；(九)购置房产；(十)受让土地使用权，开发经营；(十一)外国政府贷款、商业贷款；(十二)法律、法规允许的其他投资方式。
列举事项的分项归属
-/
def check_de5e858c9b1f_6 : Rule :=
  ⟨"在开发区投资，可采取以下方式：", .candidate, ["中外合资经营", "中外合作经营", "外商独资经营", "国内独资经营或联合经营", "兴办股份制企业", "对外加工装配、补偿贸易", "租赁或受让开发区企业", "购买开发区企业的债券或股票", "购置房产", "受让土地使用权，开发经营", "外国政府贷款、商业贷款", "法律、法规允许的其他投资方式"]⟩
theorem rule_de5e858c9b1f_6 (e : Evidence) :
    confirmed check_de5e858c9b1f_6 e = true ↔ e.sameCase = true ∧ e.common check_de5e858c9b1f_6.head = .yes ∧
      (∃ s ∈ check_de5e858c9b1f_6.items, matched check_de5e858c9b1f_6 e s = true) ∧
      (requiresAll check_de5e858c9b1f_6.mode = true → ∀ s ∈ check_de5e858c9b1f_6.items, accounted check_de5e858c9b1f_6 e s = true) :=
  confirmed_iff check_de5e858c9b1f_6 e
set_option maxRecDepth 4096 in
example : tests check_de5e858c9b1f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第四条（节选）　国内外投资者可在开发区内投资兴办和经营以下实业和业务：(一)先进技术企业和高新技术企业；(二)生产性外向型和出口创汇型企业；(三)高附加值的农产品加工业；(四)旅游、贸易、服务业；(五)科技、咨询、信息和环保产业；(六)交通、供排水及其他公用基础设施；(七)房地产业；(八)法律、法规允许的其他投资项目。
列举事项的分项归属
-/
def check_30687452a989_4 : Rule :=
  ⟨"国内外投资者可在开发区内投资兴办和经营以下实业和业务：", .candidate, ["先进技术企业和高新技术企业", "生产性外向型和出口创汇型企业", "高附加值的农产品加工业", "旅游、贸易、服务业", "科技、咨询、信息和环保产业", "交通、供排水及其他公用基础设施", "房地产业", "法律、法规允许的其他投资项目"]⟩
theorem rule_30687452a989_4 (e : Evidence) :
    confirmed check_30687452a989_4 e = true ↔ e.sameCase = true ∧ e.common check_30687452a989_4.head = .yes ∧
      (∃ s ∈ check_30687452a989_4.items, matched check_30687452a989_4 e s = true) ∧
      (requiresAll check_30687452a989_4.mode = true → ∀ s ∈ check_30687452a989_4.items, accounted check_30687452a989_4 e s = true) :=
  confirmed_iff check_30687452a989_4 e
set_option maxRecDepth 4096 in
example : tests check_30687452a989_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第六条（节选）　在开发区投资，可采取以下方式：(一)中外合资经营；(二)中外合作经营；(三)外商独资经营；(四)国内资本独资经营或联合经营；(五)兴办股份制企业；(六)对外加工装配、补偿贸易；(七)租赁或受让开发区内企业；(八)购买开发区内企业的债券或股权；(九)购置房产；(十)受让土地使用权，开发经营；(十一)利用外国政府贷款、商业贷款；(十二)法律、法规允许的其他投资方式。
列举事项的分项归属
-/
def check_30687452a989_6 : Rule :=
  ⟨"在开发区投资，可采取以下方式：", .candidate, ["中外合资经营", "中外合作经营", "外商独资经营", "国内资本独资经营或联合经营", "兴办股份制企业", "对外加工装配、补偿贸易", "租赁或受让开发区内企业", "购买开发区内企业的债券或股权", "购置房产", "受让土地使用权，开发经营", "利用外国政府贷款、商业贷款", "法律、法规允许的其他投资方式"]⟩
theorem rule_30687452a989_6 (e : Evidence) :
    confirmed check_30687452a989_6 e = true ↔ e.sameCase = true ∧ e.common check_30687452a989_6.head = .yes ∧
      (∃ s ∈ check_30687452a989_6.items, matched check_30687452a989_6 e s = true) ∧
      (requiresAll check_30687452a989_6.mode = true → ∀ s ∈ check_30687452a989_6.items, accounted check_30687452a989_6 e s = true) :=
  confirmed_iff check_30687452a989_6 e
set_option maxRecDepth 4096 in
example : tests check_30687452a989_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
