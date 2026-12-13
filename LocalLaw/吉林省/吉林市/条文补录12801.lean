import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第九条（节选）　审查国民经济和社会发展计划草案的主要内容：(一)计划编制的指导思想、原则和依据；(二)经济结构调整及主要经济指标，包括国内生产总值、工业增加值、粮食总产量、固定资产投资额、本级财政收支额、自营出口创汇额、城镇居民人均生活费收入、农民人均纯收入、物价指数、社会消费品零售总额等；(三)科技、教育、文化、卫生、人口、劳动就业、环境保护、社会保障等社会事业发展主要目标；(四)重点建设项目、城市建设及人民群众关心的重大事项；(五)实现计划的主要措施。
列举事项的分项归属
-/
def check_23b58d4111ba_9 : Rule :=
  ⟨"审查国民经济和社会发展计划草案的主要内容：", .candidate, ["计划编制的指导思想、原则和依据", "经济结构调整及主要经济指标，包括国内生产总值、工业增加值、粮食总产量、固定资产投资额、本级财政收支额、自营出口创汇额、城镇居民人均生活费收入、农民人均纯收入、物价指数、社会消费品零售总额等", "科技、教育、文化、卫生、人口、劳动就业、环境保护、社会保障等社会事业发展主要目标", "重点建设项目、城市建设及人民群众关心的重大事项", "实现计划的主要措施"]⟩
theorem rule_23b58d4111ba_9 (e : Evidence) :
    confirmed check_23b58d4111ba_9 e = true ↔ e.sameCase = true ∧ e.common check_23b58d4111ba_9.head = .yes ∧
      (∃ s ∈ check_23b58d4111ba_9.items, matched check_23b58d4111ba_9 e s = true) ∧
      (requiresAll check_23b58d4111ba_9.mode = true → ∀ s ∈ check_23b58d4111ba_9.items, accounted check_23b58d4111ba_9 e s = true) :=
  confirmed_iff check_23b58d4111ba_9 e
set_option maxRecDepth 4096 in
example : tests check_23b58d4111ba_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十三条（节选）　监督国民经济和社会发展计划执行的重点是：(一)经济结构调整及主要经济指标的实现情况；(二)重点建设项目及人民群众关心的重大事项完成情况；(三)科技、教育等社会事业的发展情况；(四)市人民代表大会批准国民经济和社会发展计划决议的落实情况。
列举事项的分项归属
-/
def check_23b58d4111ba_13 : Rule :=
  ⟨"监督国民经济和社会发展计划执行的重点是：", .candidate, ["经济结构调整及主要经济指标的实现情况", "重点建设项目及人民群众关心的重大事项完成情况", "科技、教育等社会事业的发展情况", "市人民代表大会批准国民经济和社会发展计划决议的落实情况"]⟩
theorem rule_23b58d4111ba_13 (e : Evidence) :
    confirmed check_23b58d4111ba_13 e = true ↔ e.sameCase = true ∧ e.common check_23b58d4111ba_13.head = .yes ∧
      (∃ s ∈ check_23b58d4111ba_13.items, matched check_23b58d4111ba_13 e s = true) ∧
      (requiresAll check_23b58d4111ba_13.mode = true → ∀ s ∈ check_23b58d4111ba_13.items, accounted check_23b58d4111ba_13 e s = true) :=
  confirmed_iff check_23b58d4111ba_13 e
set_option maxRecDepth 4096 in
example : tests check_23b58d4111ba_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二十三条（节选）　在编制、调整、执行国民经济和社会发展计划中，下列行为属于违法：(一)违反本条例规定的权限和法定程序的；(二)违反本条例规定，隐瞒真实情况、弄虚作假的；(三)拒绝接受依法监督检查的。
列举事项的分项归属
-/
def check_23b58d4111ba_23 : Rule :=
  ⟨"在编制、调整、执行国民经济和社会发展计划中，下列行为属于违法：", .candidate, ["违反本条例规定的权限和法定程序的", "违反本条例规定，隐瞒真实情况、弄虚作假的", "拒绝接受依法监督检查的"]⟩
theorem rule_23b58d4111ba_23 (e : Evidence) :
    confirmed check_23b58d4111ba_23 e = true ↔ e.sameCase = true ∧ e.common check_23b58d4111ba_23.head = .yes ∧
      (∃ s ∈ check_23b58d4111ba_23.items, matched check_23b58d4111ba_23 e s = true) ∧
      (requiresAll check_23b58d4111ba_23.mode = true → ∀ s ∈ check_23b58d4111ba_23.items, accounted check_23b58d4111ba_23 e s = true) :=
  confirmed_iff check_23b58d4111ba_23 e
set_option maxRecDepth 4096 in
example : tests check_23b58d4111ba_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五十八条（节选）　禁止任何单位和个人在城市功能照明设施及安全距离范围内，从事下列活动：（一）在城市功能照明设施上刻划、涂污；（二）擅自植树、挖坑取土或者设置其他物体；（三）倾倒含酸、碱、盐等的腐蚀物或者具有腐蚀性的废渣、废液；（四）其他可能影响城市功能照明设施正常运行的行为。
列举禁令的行为命中
-/
def check_0ecadfda04d0_58 : Rule :=
  ⟨"禁止任何单位和个人在城市功能照明设施及安全距离范围内，从事下列活动：", .prohibited, ["在城市功能照明设施上刻划、涂污", "擅自植树、挖坑取土或者设置其他物体", "倾倒含酸、碱、盐等的腐蚀物或者具有腐蚀性的废渣、废液", "其他可能影响城市功能照明设施正常运行的行为"]⟩
theorem rule_0ecadfda04d0_58 (e : Evidence) :
    confirmed check_0ecadfda04d0_58 e = true ↔ e.sameCase = true ∧ e.common check_0ecadfda04d0_58.head = .yes ∧
      (∃ s ∈ check_0ecadfda04d0_58.items, matched check_0ecadfda04d0_58 e s = true) ∧
      (requiresAll check_0ecadfda04d0_58.mode = true → ∀ s ∈ check_0ecadfda04d0_58.items, accounted check_0ecadfda04d0_58 e s = true) :=
  confirmed_iff check_0ecadfda04d0_58 e
set_option maxRecDepth 4096 in
example : tests check_0ecadfda04d0_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第九条（节选）　主要工作是：（一）制定物业服务行业行为准则；（二）反映物业服务行业的意见、建议和要求，维护其合法权益；（三）调解物业服务行业内部的纠纷；（四）开展物业服务行业质量评比活动；（五）培育物业服务企业文化。
列举事项的分项归属
-/
def check_eb7a7c354e0f_9 : Rule :=
  ⟨"主要工作是：", .candidate, ["制定物业服务行业行为准则", "反映物业服务行业的意见、建议和要求，维护其合法权益", "调解物业服务行业内部的纠纷", "开展物业服务行业质量评比活动", "培育物业服务企业文化"]⟩
theorem rule_eb7a7c354e0f_9 (e : Evidence) :
    confirmed check_eb7a7c354e0f_9 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_9.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_9.items, matched check_eb7a7c354e0f_9 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_9.mode = true → ∀ s ∈ check_eb7a7c354e0f_9.items, accounted check_eb7a7c354e0f_9 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_9 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十条（节选）　下列物业项目，经所在地的县（市）区物业行政主管部门批准，可以采取协议方式选聘物业服务企业：（一）投标截止之日，投标人少于3个的；（二）建筑面积小于4万平方米（含本数）多层住宅物业；（三）建筑面积小于2万平方米（含本数）的高层住宅物业。
列举事项的分项归属
-/
def check_eb7a7c354e0f_40 : Rule :=
  ⟨"下列物业项目，经所在地的县（市）区物业行政主管部门批准，可以采取协议方式选聘物业服务企业：", .candidate, ["投标截止之日，投标人少于3个的", "建筑面积小于4万平方米（含本数）多层住宅物业", "建筑面积小于2万平方米（含本数）的高层住宅物业"]⟩
theorem rule_eb7a7c354e0f_40 (e : Evidence) :
    confirmed check_eb7a7c354e0f_40 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_40.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_40.items, matched check_eb7a7c354e0f_40 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_40.mode = true → ∀ s ∈ check_eb7a7c354e0f_40.items, accounted check_eb7a7c354e0f_40 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_40 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十一条（节选）　物业管理区域内的下列共用场所、共用设施设备属于全体业主共同所有，不得擅自处分：（一）物业服务用房；（二）按规划配建的非机动车车库；（三）绿地、道路（含停车位）、场地、水景、文体设施等；（四）地面架空层、共用走廊；（五）公共场所和其他依法归全体业主所有的设施设备。
列举禁令的行为命中
-/
def check_eb7a7c354e0f_61 : Rule :=
  ⟨"物业管理区域内的下列共用场所、共用设施设备属于全体业主共同所有，不得擅自处分：", .prohibited, ["物业服务用房", "按规划配建的非机动车车库", "绿地、道路（含停车位）、场地、水景、文体设施等", "地面架空层、共用走廊", "公共场所和其他依法归全体业主所有的设施设备"]⟩
theorem rule_eb7a7c354e0f_61 (e : Evidence) :
    confirmed check_eb7a7c354e0f_61 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_61.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_61.items, matched check_eb7a7c354e0f_61 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_61.mode = true → ∀ s ∈ check_eb7a7c354e0f_61.items, accounted check_eb7a7c354e0f_61 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_61 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
