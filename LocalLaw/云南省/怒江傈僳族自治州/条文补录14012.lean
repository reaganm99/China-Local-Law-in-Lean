import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十二条（节选）　怒江美丽公路路域环境范围内禁止下列行为：（一）开山采石、挖砂、取土等破坏景观、植被和地形地貌的行为；（二）焚烧秸秆；（三）破坏、涂改、擅自移动标志、标桩、护栏、路碑等；（四）未经批准修建永久性或者临时性建（构）筑物及设施。
列举禁令的行为命中
-/
def check_c75d590da3b6_12 : Rule :=
  ⟨"怒江美丽公路路域环境范围内禁止下列行为：", .prohibited, ["开山采石、挖砂、取土等破坏景观、植被和地形地貌的行为", "焚烧秸秆", "破坏、涂改、擅自移动标志、标桩、护栏、路碑等", "未经批准修建永久性或者临时性建（构）筑物及设施"]⟩
theorem rule_c75d590da3b6_12 (e : Evidence) :
    confirmed check_c75d590da3b6_12 e = true ↔ e.sameCase = true ∧ e.common check_c75d590da3b6_12.head = .yes ∧
      (∃ s ∈ check_c75d590da3b6_12.items, matched check_c75d590da3b6_12 e s = true) ∧
      (requiresAll check_c75d590da3b6_12.mode = true → ∀ s ∈ check_c75d590da3b6_12.items, accounted check_c75d590da3b6_12 e s = true) :=
  confirmed_iff check_c75d590da3b6_12 e
set_option maxRecDepth 4096 in
example : tests check_c75d590da3b6_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十二条（节选）　倡导、规范下列家庭文明行为：（一）公民应当积极践行男女平等、互相尊重，依法婚育、优生优育，以诚相待、勤俭持家，相互支持、夫妻和睦等家庭美德，培育、传承和弘扬良好家风家训，重视家庭文明建设；（二）家庭成员应当尊敬长辈，赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的赡养义务；（三）父母或者其他监护人应当履行未成年人的监护职责和抚养义务，关心爱护未成年人，重视关注未成年人的生理、心理健康状况，教育引导未成年人遵纪守法、勤俭节约，养成良好的品德和行为习惯；（四）父母或者其他监护人应当履行让未成年人受教育的监护责任，保障适龄未成年人依法接受并完成义务教育，不得放任或者迫使应当接受义务教育的未成年人失学、辍学；（五）家庭成员应当认真履行对家庭成员中残疾人的扶养义务，鼓励和帮助残疾人增强自立能力；（六）夫妻之间应当互相忠诚、互相尊重、互相关爱，和睦相处、平等相待，共同勤俭持家；（七）家庭成员要和睦相处，不得歧视、侮辱、虐待、遗弃家庭成员。
列举事项的分项归属
-/
def check_52b1ad72c27d_12 : Rule :=
  ⟨"倡导、规范下列家庭文明行为：", .candidate, ["公民应当积极践行男女平等、互相尊重，依法婚育、优生优育，以诚相待、勤俭持家，相互支持、夫妻和睦等家庭美德，培育、传承和弘扬良好家风家训，重视家庭文明建设", "家庭成员应当尊敬长辈，赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的赡养义务", "父母或者其他监护人应当履行未成年人的监护职责和抚养义务，关心爱护未成年人，重视关注未成年人的生理、心理健康状况，教育引导未成年人遵纪守法、勤俭节约，养成良好的品德和行为习惯", "父母或者其他监护人应当履行让未成年人受教育的监护责任，保障适龄未成年人依法接受并完成义务教育，不得放任或者迫使应当接受义务教育的未成年人失学、辍学", "家庭成员应当认真履行对家庭成员中残疾人的扶养义务，鼓励和帮助残疾人增强自立能力", "夫妻之间应当互相忠诚、互相尊重、互相关爱，和睦相处、平等相待，共同勤俭持家", "家庭成员要和睦相处，不得歧视、侮辱、虐待、遗弃家庭成员"]⟩
theorem rule_52b1ad72c27d_12 (e : Evidence) :
    confirmed check_52b1ad72c27d_12 e = true ↔ e.sameCase = true ∧ e.common check_52b1ad72c27d_12.head = .yes ∧
      (∃ s ∈ check_52b1ad72c27d_12.items, matched check_52b1ad72c27d_12 e s = true) ∧
      (requiresAll check_52b1ad72c27d_12.mode = true → ∀ s ∈ check_52b1ad72c27d_12.items, accounted check_52b1ad72c27d_12 e s = true) :=
  confirmed_iff check_52b1ad72c27d_12 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十四条（节选）　倡导、规范下列校园文明行为：（一）尊师重教，培育优良的校风、教风、学风；（二）维护校园及其周边安宁，不扰乱教学秩序；（三）遵守教师职业道德，不歧视、侮辱、体罚学生；（四）遵守学生守则，尊敬师长，不欺凌同学；（五）强化家校沟通，家校矛盾通过合法途径解决。
列举事项的分项归属
-/
def check_52b1ad72c27d_14 : Rule :=
  ⟨"倡导、规范下列校园文明行为：", .candidate, ["尊师重教，培育优良的校风、教风、学风", "维护校园及其周边安宁，不扰乱教学秩序", "遵守教师职业道德，不歧视、侮辱、体罚学生", "遵守学生守则，尊敬师长，不欺凌同学", "强化家校沟通，家校矛盾通过合法途径解决"]⟩
theorem rule_52b1ad72c27d_14 (e : Evidence) :
    confirmed check_52b1ad72c27d_14 e = true ↔ e.sameCase = true ∧ e.common check_52b1ad72c27d_14.head = .yes ∧
      (∃ s ∈ check_52b1ad72c27d_14.items, matched check_52b1ad72c27d_14 e s = true) ∧
      (requiresAll check_52b1ad72c27d_14.mode = true → ∀ s ∈ check_52b1ad72c27d_14.items, accounted check_52b1ad72c27d_14 e s = true) :=
  confirmed_iff check_52b1ad72c27d_14 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十五条（节选）　倡导、规范下列文明旅游行为：（一）尊重当地文化传统和风俗习惯；（二）遵守景区景点秩序，服从管理；（三）爱护文物古迹、风景名胜、古树名木、旅游设施；（四）自觉维护国家和个人形象。
列举事项的分项归属
-/
def check_52b1ad72c27d_15 : Rule :=
  ⟨"倡导、规范下列文明旅游行为：", .candidate, ["尊重当地文化传统和风俗习惯", "遵守景区景点秩序，服从管理", "爱护文物古迹、风景名胜、古树名木、旅游设施", "自觉维护国家和个人形象"]⟩
theorem rule_52b1ad72c27d_15 (e : Evidence) :
    confirmed check_52b1ad72c27d_15 e = true ↔ e.sameCase = true ∧ e.common check_52b1ad72c27d_15.head = .yes ∧
      (∃ s ∈ check_52b1ad72c27d_15.items, matched check_52b1ad72c27d_15 e s = true) ∧
      (requiresAll check_52b1ad72c27d_15.mode = true → ∀ s ∈ check_52b1ad72c27d_15.items, accounted check_52b1ad72c27d_15 e s = true) :=
  confirmed_iff check_52b1ad72c27d_15 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十五条（节选）　列入名录的项目，应当符合下列条件：（一）体现民族优秀传统文化，具有优秀传统文化典型性、代表性;（二）具有重大的历史、文学、艺术、科学价值;（三）具有传统工艺和技能；（四）在一定群体或者地域范围内世代相传、活态存在;（五）具有地域特色、民族特色和较大影响力。
逐项要求的履行记录
-/
def check_008e04bcb31b_15 : Rule :=
  ⟨"列入名录的项目，应当符合下列条件：", .duty, ["体现民族优秀传统文化，具有优秀传统文化典型性、代表性", "具有重大的历史、文学、艺术、科学价值", "具有传统工艺和技能", "在一定群体或者地域范围内世代相传、活态存在", "具有地域特色、民族特色和较大影响力"]⟩
theorem rule_008e04bcb31b_15 (e : Evidence) :
    confirmed check_008e04bcb31b_15 e = true ↔ e.sameCase = true ∧ e.common check_008e04bcb31b_15.head = .yes ∧
      (∃ s ∈ check_008e04bcb31b_15.items, matched check_008e04bcb31b_15 e s = true) ∧
      (requiresAll check_008e04bcb31b_15.mode = true → ∀ s ∈ check_008e04bcb31b_15.items, accounted check_008e04bcb31b_15 e s = true) :=
  confirmed_iff check_008e04bcb31b_15 e
set_option maxRecDepth 4096 in
example : tests check_008e04bcb31b_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
