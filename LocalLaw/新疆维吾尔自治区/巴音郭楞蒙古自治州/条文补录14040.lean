import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第五条（节选）　自治州人民政府和库尔勒香梨产区县（市）人民政府支持培育发展库尔勒香梨行业社会组织，库尔勒香梨行业社会组织应当加强行业自律，依法为库尔勒香梨生产经营主体提供服务。
适用语境与履行义务
-/
def check_4649d597b744_5 : Rule :=
  ⟨"自治州人民政府和库尔勒香梨产区县（市）人民政府支持培育发展库尔勒香梨行业社会组织", "库尔勒香梨行业社会组织", "", "加强行业自律，依法为库尔勒香梨生产经营主体提供服务", .duty⟩
theorem rule_4649d597b744_5 (e : Evidence) :
    review check_4649d597b744_5 e = outcome check_4649d597b744_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_5.context = .yes ∧ e.party check_4649d597b744_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_5.action = .yes ∧ qualification check_4649d597b744_5 e = .yes :=
  review_iff check_4649d597b744_5 e
example : tests check_4649d597b744_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第八条（节选）　自治州人民政府和库尔勒香梨产区县（市）人民政府应当建立库尔勒香梨全产业链、全流程数字化大数据中心。
适用语境与履行义务
-/
def check_4649d597b744_8 : Rule :=
  ⟨"自治州人民政府和库尔勒香梨产区县（市）人民政府", "自治州人民政府和库尔勒香梨产区县（市）人民政府", "", "建立库尔勒香梨全产业链、全流程数字化大数据中心", .duty⟩
theorem rule_4649d597b744_8 (e : Evidence) :
    review check_4649d597b744_8 e = outcome check_4649d597b744_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_8.context = .yes ∧ e.party check_4649d597b744_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_8.action = .yes ∧ qualification check_4649d597b744_8 e = .yes :=
  review_iff check_4649d597b744_8 e
example : tests check_4649d597b744_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第九条（节选）　自治州人民政府和库尔勒香梨产区县（市）人民政府应当优化营商环境，鼓励和支持企业、其他组织和个人通过各种投资方式，参与库尔勒香梨生产、贮藏、加工、营销、服务等活动。
适用语境与履行义务
-/
def check_4649d597b744_9 : Rule :=
  ⟨"自治州人民政府和库尔勒香梨产区县（市）人民政府", "自治州人民政府和库尔勒香梨产区县（市）人民政府", "", "优化营商环境，鼓励和支持企业、其他组织和个人通过各种投资方式，参与库尔勒香梨生产、贮藏、加工、营销、服务等活动", .duty⟩
theorem rule_4649d597b744_9 (e : Evidence) :
    review check_4649d597b744_9 e = outcome check_4649d597b744_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_9.context = .yes ∧ e.party check_4649d597b744_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_9.action = .yes ∧ qualification check_4649d597b744_9 e = .yes :=
  review_iff check_4649d597b744_9 e
example : tests check_4649d597b744_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十条（节选）　自治州和库尔勒香梨产区县（市）人民政府有关部门应当利用广播、电视、报刊、互联网等媒体，加强库尔勒香梨产业的宣传、推介，扩大库尔勒香梨品牌的影响力。
适用语境与履行义务
-/
def check_4649d597b744_10 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府有关部门", "自治州和库尔勒香梨产区县（市）人民政府有关部门", "", "利用广播、电视、报刊、互联网等媒体，加强库尔勒香梨产业的宣传、推介，扩大库尔勒香梨品牌的影响力", .duty⟩
theorem rule_4649d597b744_10 (e : Evidence) :
    review check_4649d597b744_10 e = outcome check_4649d597b744_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_10.context = .yes ∧ e.party check_4649d597b744_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_10.action = .yes ∧ qualification check_4649d597b744_10 e = .yes :=
  review_iff check_4649d597b744_10 e
example : tests check_4649d597b744_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十五条（节选）　自治州和库尔勒香梨产区县（市）人民政府农业农村、市场监督管理部门应当制定并组织实施库尔勒香梨质量安全监测计划，对生产中或者市场上销售的库尔勒香梨进行监测和监督抽查，并根据有关规定公布监测和监督结果。
适用语境与履行义务
-/
def check_4649d597b744_25 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府农业农村、市场监督管理部门", "自治州和库尔勒香梨产区县（市）人民政府农业农村、市场监督管理部门", "", "制定并组织实施库尔勒香梨质量安全监测计划，对生产中或者市场上销售的库尔勒香梨进行监测和监督抽查，并根据有关规定公布监测和监督结果", .duty⟩
theorem rule_4649d597b744_25 (e : Evidence) :
    review check_4649d597b744_25 e = outcome check_4649d597b744_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_25.context = .yes ∧ e.party check_4649d597b744_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_25.action = .yes ∧ qualification check_4649d597b744_25 e = .yes :=
  review_iff check_4649d597b744_25 e
example : tests check_4649d597b744_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十六条（节选）　自治州和库尔勒香梨产区县（市）人民政府农业农村主管部门应当做好承诺达标合格证有关工作的指导服务，加强日常监督检查。
适用语境与履行义务
-/
def check_4649d597b744_26 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府农业农村主管部门", "自治州和库尔勒香梨产区县（市）人民政府农业农村主管部门", "", "做好承诺达标合格证有关工作的指导服务，加强日常监督检查", .duty⟩
theorem rule_4649d597b744_26 (e : Evidence) :
    review check_4649d597b744_26 e = outcome check_4649d597b744_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_26.context = .yes ∧ e.party check_4649d597b744_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_26.action = .yes ∧ qualification check_4649d597b744_26 e = .yes :=
  review_iff check_4649d597b744_26 e
example : tests check_4649d597b744_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十七条（节选）　自治州和库尔勒香梨产区县（市）人民政府应当推行绿色食品认证。
适用语境与履行义务
-/
def check_4649d597b744_27 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府", "自治州和库尔勒香梨产区县（市）人民政府", "", "推行绿色食品认证", .duty⟩
theorem rule_4649d597b744_27 (e : Evidence) :
    review check_4649d597b744_27 e = outcome check_4649d597b744_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_27.context = .yes ∧ e.party check_4649d597b744_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_27.action = .yes ∧ qualification check_4649d597b744_27 e = .yes :=
  review_iff check_4649d597b744_27 e
example : tests check_4649d597b744_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十八条（节选）　自治州人民政府和库尔勒香梨产区县（市）人民政府应当完善库尔勒香梨区域公用品牌的产品质量标准。
适用语境与履行义务
-/
def check_4649d597b744_28 : Rule :=
  ⟨"自治州人民政府和库尔勒香梨产区县（市）人民政府", "自治州人民政府和库尔勒香梨产区县（市）人民政府", "", "完善库尔勒香梨区域公用品牌的产品质量标准", .duty⟩
theorem rule_4649d597b744_28 (e : Evidence) :
    review check_4649d597b744_28 e = outcome check_4649d597b744_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_28.context = .yes ∧ e.party check_4649d597b744_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_28.action = .yes ∧ qualification check_4649d597b744_28 e = .yes :=
  review_iff check_4649d597b744_28 e
example : tests check_4649d597b744_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十条（节选）　自治州和库尔勒香梨产区县（市）人民政府市场监督管理、农业农村部门应当对库尔勒香梨产区内的库尔勒香梨生产经营主体使用库尔勒香梨地理标志证明商标、地理标志保护产品专用标志、农产品地理标志保护等情况进行监督管理。
适用语境与履行义务
-/
def check_4649d597b744_30 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府市场监督管理、农业农村部门", "自治州和库尔勒香梨产区县（市）人民政府市场监督管理、农业农村部门", "", "对库尔勒香梨产区内的库尔勒香梨生产经营主体使用库尔勒香梨地理标志证明商标、地理标志保护产品专用标志、农产品地理标志保护等情况进行监督管理", .duty⟩
theorem rule_4649d597b744_30 (e : Evidence) :
    review check_4649d597b744_30 e = outcome check_4649d597b744_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_30.context = .yes ∧ e.party check_4649d597b744_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_30.action = .yes ∧ qualification check_4649d597b744_30 e = .yes :=
  review_iff check_4649d597b744_30 e
example : tests check_4649d597b744_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四十一条（节选）　自治州和库尔勒香梨产区县（市）人民政府有关部门应当组织库尔勒香梨生产经营主体参加国内外林果产品展销会、交易会、博览会等展销活动。
适用语境与履行义务
-/
def check_4649d597b744_41 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府有关部门", "自治州和库尔勒香梨产区县（市）人民政府有关部门", "", "组织库尔勒香梨生产经营主体参加国内外林果产品展销会、交易会、博览会等展销活动", .duty⟩
theorem rule_4649d597b744_41 (e : Evidence) :
    review check_4649d597b744_41 e = outcome check_4649d597b744_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_41.context = .yes ∧ e.party check_4649d597b744_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_41.action = .yes ∧ qualification check_4649d597b744_41 e = .yes :=
  review_iff check_4649d597b744_41 e
example : tests check_4649d597b744_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第三条（节选）　文化旅游发展应当彰显自治州地域历史文化特色，依托山水、草原、胡杨、红色、民俗等文化旅游资源优势，打造“丝路山水·壮美巴州”品牌，坚持以文塑旅、以旅彰文、全域促进、因地制宜、创新驱动、共建共享的原则，形成政府主导、市场运作、社会参与、行业自律的发展格局。
适用语境与履行义务
-/
def check_8d5572ddccb9_3 : Rule :=
  ⟨"文化旅游发展", "文化旅游发展", "", "彰显自治州地域历史文化特色，依托山水、草原、胡杨、红色、民俗等文化旅游资源优势，打造“丝路山水·壮美巴州”品牌，坚持以文塑旅、以旅彰文、全域促进、因地制宜、创新驱动、共建共享的原则，形成政府主导、市场运作、社会参与、行业自律的发展格局", .duty⟩
theorem rule_8d5572ddccb9_3 (e : Evidence) :
    review check_8d5572ddccb9_3 e = outcome check_8d5572ddccb9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_3.context = .yes ∧ e.party check_8d5572ddccb9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_3.action = .yes ∧ qualification check_8d5572ddccb9_3 e = .yes :=
  review_iff check_8d5572ddccb9_3 e
example : tests check_8d5572ddccb9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第九条（节选）　自治州人民政府应当以库尔勒市为旅游集散中心，提升其对全州旅游的辐射带动作用，推进“过境游”向“过夜游”转变。
适用语境与履行义务
-/
def check_8d5572ddccb9_9 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "以库尔勒市为旅游集散中心，提升其对全州旅游的辐射带动作用，推进“过境游”向“过夜游”转变", .duty⟩
theorem rule_8d5572ddccb9_9 (e : Evidence) :
    review check_8d5572ddccb9_9 e = outcome check_8d5572ddccb9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_9.context = .yes ∧ e.party check_8d5572ddccb9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_9.action = .yes ∧ qualification check_8d5572ddccb9_9 e = .yes :=
  review_iff check_8d5572ddccb9_9 e
example : tests check_8d5572ddccb9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十三条（节选）　自治州、县（市）人民政府应当建设智慧文化旅游平台，推动人工智能、大数据等技术在景区导览、文化展示中的应用，提高文化旅游公共服务、监管监测的信息化、智慧化水平。
适用语境与履行义务
-/
def check_8d5572ddccb9_13 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建设智慧文化旅游平台，推动人工智能、大数据等技术在景区导览、文化展示中的应用，提高文化旅游公共服务、监管监测的信息化、智慧化水平", .duty⟩
theorem rule_8d5572ddccb9_13 (e : Evidence) :
    review check_8d5572ddccb9_13 e = outcome check_8d5572ddccb9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_13.context = .yes ∧ e.party check_8d5572ddccb9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_13.action = .yes ∧ qualification check_8d5572ddccb9_13 e = .yes :=
  review_iff check_8d5572ddccb9_13 e
example : tests check_8d5572ddccb9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十八条（节选）　自治州、县（市）人民政府应当加强与新疆生产建设兵团第二师铁门关市、团（镇）文化旅游融合发展，共享文化旅游资源、共同开发旅游景区、共办文化旅游活动，推动构建兵地一体化文化旅游服务格局。
适用语境与履行义务
-/
def check_8d5572ddccb9_18 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强与新疆生产建设兵团第二师铁门关市、团（镇）文化旅游融合发展，共享文化旅游资源、共同开发旅游景区、共办文化旅游活动，推动构建兵地一体化文化旅游服务格局", .duty⟩
theorem rule_8d5572ddccb9_18 (e : Evidence) :
    review check_8d5572ddccb9_18 e = outcome check_8d5572ddccb9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_18.context = .yes ∧ e.party check_8d5572ddccb9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_18.action = .yes ∧ qualification check_8d5572ddccb9_18 e = .yes :=
  review_iff check_8d5572ddccb9_18 e
example : tests check_8d5572ddccb9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十条（节选）　自治州、县（市）文化和旅游主管部门应当设立文化旅游专家智库，为文化旅游发展的顶层设计、规划编制、招商引资和法治保障等提供决策咨询和技术指导。
适用语境与履行义务
-/
def check_8d5572ddccb9_20 : Rule :=
  ⟨"自治州、县（市）文化和旅游主管部门", "自治州、县（市）文化和旅游主管部门", "", "设立文化旅游专家智库，为文化旅游发展的顶层设计、规划编制、招商引资和法治保障等提供决策咨询和技术指导", .duty⟩
theorem rule_8d5572ddccb9_20 (e : Evidence) :
    review check_8d5572ddccb9_20 e = outcome check_8d5572ddccb9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_20.context = .yes ∧ e.party check_8d5572ddccb9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_20.action = .yes ∧ qualification check_8d5572ddccb9_20 e = .yes :=
  review_iff check_8d5572ddccb9_20 e
example : tests check_8d5572ddccb9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当建立健全文化旅游监督管理机制，构建多部门协同监管体系，定期召开会议研究、协调解决重要事项。
适用语境与履行义务
-/
def check_8d5572ddccb9_27 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立健全文化旅游监督管理机制，构建多部门协同监管体系，定期召开会议研究、协调解决重要事项", .duty⟩
theorem rule_8d5572ddccb9_27 (e : Evidence) :
    review check_8d5572ddccb9_27 e = outcome check_8d5572ddccb9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_27.context = .yes ∧ e.party check_8d5572ddccb9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_27.action = .yes ∧ qualification check_8d5572ddccb9_27 e = .yes :=
  review_iff check_8d5572ddccb9_27 e
example : tests check_8d5572ddccb9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十八条（节选）　自治州、县（市）文化和旅游主管部门应当依法对在线旅游经营服务实施监督检查。
限定方式与履行义务
-/
def check_8d5572ddccb9_28 : Rule :=
  ⟨"自治州、县（市）文化和旅游主管部门", "自治州、县（市）文化和旅游主管部门", "依法", "对在线旅游经营服务实施监督检查", .duty⟩
theorem rule_8d5572ddccb9_28 (e : Evidence) :
    review check_8d5572ddccb9_28 e = outcome check_8d5572ddccb9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_28.context = .yes ∧ e.party check_8d5572ddccb9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_28.action = .yes ∧ qualification check_8d5572ddccb9_28 e = .yes :=
  review_iff check_8d5572ddccb9_28 e
example : tests check_8d5572ddccb9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第三十条（节选）　自治州、县（市）人民政府应当完善旅游投诉统一受理与分类分级处理机制。
适用语境与履行义务
-/
def check_8d5572ddccb9_30 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "完善旅游投诉统一受理与分类分级处理机制", .duty⟩
theorem rule_8d5572ddccb9_30 (e : Evidence) :
    review check_8d5572ddccb9_30 e = outcome check_8d5572ddccb9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5572ddccb9_30.context = .yes ∧ e.party check_8d5572ddccb9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5572ddccb9_30.action = .yes ∧ qualification check_8d5572ddccb9_30 e = .yes :=
  review_iff check_8d5572ddccb9_30 e
example : tests check_8d5572ddccb9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三条（节选）　燃气管理工作应当遵循统筹规划、安全第一、保障供应、规范服务、节能高效的原则。
适用语境与履行义务
-/
def check_c0fb7ef6d5ce_3 : Rule :=
  ⟨"燃气管理工作", "燃气管理工作", "", "遵循统筹规划、安全第一、保障供应、规范服务、节能高效的原则", .duty⟩
theorem rule_c0fb7ef6d5ce_3 (e : Evidence) :
    review check_c0fb7ef6d5ce_3 e = outcome check_c0fb7ef6d5ce_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_3.context = .yes ∧ e.party check_c0fb7ef6d5ce_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_3.action = .yes ∧ qualification check_c0fb7ef6d5ce_3 e = .yes :=
  review_iff check_c0fb7ef6d5ce_3 e
example : tests check_c0fb7ef6d5ce_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好燃气管理相关工作，村（居）民委员会协助做好相关工作。
适用语境与履行义务
-/
def check_c0fb7ef6d5ce_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "做好燃气管理相关工作，村（居）民委员会协助做好相关工作", .duty⟩
theorem rule_c0fb7ef6d5ce_5 (e : Evidence) :
    review check_c0fb7ef6d5ce_5 e = outcome check_c0fb7ef6d5ce_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_5.context = .yes ∧ e.party check_c0fb7ef6d5ce_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_5.action = .yes ∧ qualification check_c0fb7ef6d5ce_5 e = .yes :=
  review_iff check_c0fb7ef6d5ce_5 e
example : tests check_c0fb7ef6d5ce_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第六条（节选）　广播、电视、报刊、互联网等媒体应当开展燃气使用安全公益性宣传。
适用语境与履行义务
-/
def check_c0fb7ef6d5ce_6 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", "广播、电视、报刊、互联网等媒体", "", "开展燃气使用安全公益性宣传", .duty⟩
theorem rule_c0fb7ef6d5ce_6 (e : Evidence) :
    review check_c0fb7ef6d5ce_6 e = outcome check_c0fb7ef6d5ce_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_6.context = .yes ∧ e.party check_c0fb7ef6d5ce_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_6.action = .yes ∧ qualification check_c0fb7ef6d5ce_6 e = .yes :=
  review_iff check_c0fb7ef6d5ce_6 e
example : tests check_c0fb7ef6d5ce_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第七条（节选）　燃气经营者应当遵守安全生产法律、法规，落实安全生产主体责任，严格执行相关标准、规范，主动宣传普及燃气使用知识，指导燃气用户安全使用燃气。
适用语境与履行义务
-/
def check_c0fb7ef6d5ce_7 : Rule :=
  ⟨"燃气经营者", "燃气经营者", "", "遵守安全生产法律、法规，落实安全生产主体责任，严格执行相关标准、规范，主动宣传普及燃气使用知识，指导燃气用户安全使用燃气", .duty⟩
theorem rule_c0fb7ef6d5ce_7 (e : Evidence) :
    review check_c0fb7ef6d5ce_7 e = outcome check_c0fb7ef6d5ce_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_7.context = .yes ∧ e.party check_c0fb7ef6d5ce_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_7.action = .yes ∧ qualification check_c0fb7ef6d5ce_7 e = .yes :=
  review_iff check_c0fb7ef6d5ce_7 e
example : tests check_c0fb7ef6d5ce_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十一条（节选）　新区建设和旧区改造时，应当按照国土空间规划和燃气发展规划，配套建设燃气设施或者预留燃气设施建设用地。
适用语境与履行义务
-/
def check_c0fb7ef6d5ce_11 : Rule :=
  ⟨"新区建设和旧区改造时", "新区建设和旧区改造时", "", "按照国土空间规划和燃气发展规划，配套建设燃气设施或者预留燃气设施建设用地", .duty⟩
theorem rule_c0fb7ef6d5ce_11 (e : Evidence) :
    review check_c0fb7ef6d5ce_11 e = outcome check_c0fb7ef6d5ce_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_11.context = .yes ∧ e.party check_c0fb7ef6d5ce_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_11.action = .yes ∧ qualification check_c0fb7ef6d5ce_11 e = .yes :=
  review_iff check_c0fb7ef6d5ce_11 e
example : tests check_c0fb7ef6d5ce_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十一条（节选）　自治州、县（市）人民政府应当建立燃气安全管理协调机制，研究解决燃气安全和燃气监督管理等重大问题。
适用语境与履行义务
-/
def check_c0fb7ef6d5ce_41 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立燃气安全管理协调机制，研究解决燃气安全和燃气监督管理等重大问题", .duty⟩
theorem rule_c0fb7ef6d5ce_41 (e : Evidence) :
    review check_c0fb7ef6d5ce_41 e = outcome check_c0fb7ef6d5ce_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_41.context = .yes ∧ e.party check_c0fb7ef6d5ce_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_41.action = .yes ∧ qualification check_c0fb7ef6d5ce_41 e = .yes :=
  review_iff check_c0fb7ef6d5ce_41 e
example : tests check_c0fb7ef6d5ce_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第四条（节选）　县级以上人民政府房地产行政主管部门应当提供临时管理规约或者管理规约、物业服务合同示范性文本。
适用语境与履行义务
-/
def check_7544b42e8e33_4 : Rule :=
  ⟨"县级以上人民政府房地产行政主管部门", "县级以上人民政府房地产行政主管部门", "", "提供临时管理规约或者管理规约、物业服务合同示范性文本", .duty⟩
theorem rule_7544b42e8e33_4 (e : Evidence) :
    review check_7544b42e8e33_4 e = outcome check_7544b42e8e33_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_4.context = .yes ∧ e.party check_7544b42e8e33_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_4.action = .yes ∧ qualification check_7544b42e8e33_4 e = .yes :=
  review_iff check_7544b42e8e33_4 e
example : tests check_7544b42e8e33_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十三条（节选）　从事物业服务的企业应当具有独立的法人资格。
适用语境与履行义务
-/
def check_7544b42e8e33_13 : Rule :=
  ⟨"从事物业服务的企业", "从事物业服务的企业", "", "具有独立的法人资格", .duty⟩
theorem rule_7544b42e8e33_13 (e : Evidence) :
    review check_7544b42e8e33_13 e = outcome check_7544b42e8e33_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_13.context = .yes ∧ e.party check_7544b42e8e33_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_13.action = .yes ∧ qualification check_7544b42e8e33_13 e = .yes :=
  review_iff check_7544b42e8e33_13 e
example : tests check_7544b42e8e33_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十五条（节选）　业主对公示内容有异议的，物业服务企业应当及时答复。
限定方式与履行义务
-/
def check_7544b42e8e33_15 : Rule :=
  ⟨"业主对公示内容有异议的", "物业服务企业", "及时", "答复", .duty⟩
theorem rule_7544b42e8e33_15 (e : Evidence) :
    review check_7544b42e8e33_15 e = outcome check_7544b42e8e33_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_15.context = .yes ∧ e.party check_7544b42e8e33_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_15.action = .yes ∧ qualification check_7544b42e8e33_15 e = .yes :=
  review_iff check_7544b42e8e33_15 e
example : tests check_7544b42e8e33_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十七条（节选）　物业服务企业不得擅自撤离物业管理区域、停止物业服务或者拒不交接相关资料。
适用语境与禁止行为
-/
def check_7544b42e8e33_17 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "擅自撤离物业管理区域、停止物业服务或者拒不交接相关资料", .ban⟩
theorem rule_7544b42e8e33_17 (e : Evidence) :
    review check_7544b42e8e33_17 e = outcome check_7544b42e8e33_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_17.context = .yes ∧ e.party check_7544b42e8e33_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_17.action = .yes ∧ qualification check_7544b42e8e33_17 e = .yes :=
  review_iff check_7544b42e8e33_17 e
example : tests check_7544b42e8e33_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十七条（节选）　充电桩电气设备和线路铺设应当符合国家、自治区相关技术标准。
适用语境与履行义务
-/
def check_7544b42e8e33_27 : Rule :=
  ⟨"充电桩电气设备和线路铺设", "充电桩电气设备和线路铺设", "", "符合国家、自治区相关技术标准", .duty⟩
theorem rule_7544b42e8e33_27 (e : Evidence) :
    review check_7544b42e8e33_27 e = outcome check_7544b42e8e33_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_27.context = .yes ∧ e.party check_7544b42e8e33_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_27.action = .yes ∧ qualification check_7544b42e8e33_27 e = .yes :=
  review_iff check_7544b42e8e33_27 e
example : tests check_7544b42e8e33_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十二条（节选）　自治州人民政府和优势红枣产区县级人民政府应当支持农民专业合作社开展成员培训、农业生产基础设施建设、农产品质量认证、优势产品品牌培育、市场营销、技术推广等服务活动。
适用语境与履行义务
-/
def check_81d2a4ff27d0_12 : Rule :=
  ⟨"自治州人民政府和优势红枣产区县级人民政府", "自治州人民政府和优势红枣产区县级人民政府", "", "支持农民专业合作社开展成员培训、农业生产基础设施建设、农产品质量认证、优势产品品牌培育、市场营销、技术推广等服务活动", .duty⟩
theorem rule_81d2a4ff27d0_12 (e : Evidence) :
    review check_81d2a4ff27d0_12 e = outcome check_81d2a4ff27d0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_12.context = .yes ∧ e.party check_81d2a4ff27d0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_12.action = .yes ∧ qualification check_81d2a4ff27d0_12 e = .yes :=
  review_iff check_81d2a4ff27d0_12 e
example : tests check_81d2a4ff27d0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十五条（节选）　剪除的病虫枝（皮）应当作无害化处理。
适用语境与履行义务
-/
def check_81d2a4ff27d0_25 : Rule :=
  ⟨"剪除的病虫枝（皮）", "剪除的病虫枝（皮）", "", "作无害化处理", .duty⟩
theorem rule_81d2a4ff27d0_25 (e : Evidence) :
    review check_81d2a4ff27d0_25 e = outcome check_81d2a4ff27d0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_25.context = .yes ∧ e.party check_81d2a4ff27d0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_25.action = .yes ∧ qualification check_81d2a4ff27d0_25 e = .yes :=
  review_iff check_81d2a4ff27d0_25 e
example : tests check_81d2a4ff27d0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十八条（节选）　红枣及其产品实行质量安全可追溯制度，红枣产业有关部门应当建立健全产品追溯与查询系统。
适用语境与履行义务
-/
def check_81d2a4ff27d0_28 : Rule :=
  ⟨"红枣及其产品实行质量安全可追溯制度", "红枣产业有关部门", "", "建立健全产品追溯与查询系统", .duty⟩
theorem rule_81d2a4ff27d0_28 (e : Evidence) :
    review check_81d2a4ff27d0_28 e = outcome check_81d2a4ff27d0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_28.context = .yes ∧ e.party check_81d2a4ff27d0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_28.action = .yes ∧ qualification check_81d2a4ff27d0_28 e = .yes :=
  review_iff check_81d2a4ff27d0_28 e
example : tests check_81d2a4ff27d0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十二条（节选）　自治州人民政府应当建立红枣品牌发展、推介、保护和利用的运行机制，围绕发展红枣区域公用品牌，加强原产地保护和品牌建设，培育红枣区域各级各类子品牌，扶持企业产品品牌。
适用语境与履行义务
-/
def check_81d2a4ff27d0_32 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "建立红枣品牌发展、推介、保护和利用的运行机制，围绕发展红枣区域公用品牌，加强原产地保护和品牌建设，培育红枣区域各级各类子品牌，扶持企业产品品牌", .duty⟩
theorem rule_81d2a4ff27d0_32 (e : Evidence) :
    review check_81d2a4ff27d0_32 e = outcome check_81d2a4ff27d0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_32.context = .yes ∧ e.party check_81d2a4ff27d0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_32.action = .yes ∧ qualification check_81d2a4ff27d0_32 e = .yes :=
  review_iff check_81d2a4ff27d0_32 e
example : tests check_81d2a4ff27d0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十三条（节选）　红枣区域公用品牌所有者应当依法依规生产经营。
限定方式与履行义务
-/
def check_81d2a4ff27d0_33 : Rule :=
  ⟨"红枣区域公用品牌所有者", "红枣区域公用品牌所有者", "依法", "依规生产经营", .duty⟩
theorem rule_81d2a4ff27d0_33 (e : Evidence) :
    review check_81d2a4ff27d0_33 e = outcome check_81d2a4ff27d0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_33.context = .yes ∧ e.party check_81d2a4ff27d0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_33.action = .yes ∧ qualification check_81d2a4ff27d0_33 e = .yes :=
  review_iff check_81d2a4ff27d0_33 e
example : tests check_81d2a4ff27d0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四条（节选）　街道办事处、城区乡（镇）人民政府应当组织协调居（村）民委员会做好辖区内流浪犬的控制和处置工作，指导居（村）民委员会、住宅小区业主委员会协助有关行政管理部门共同做好养犬管理工作。
适用语境与履行义务
-/
def check_abde26052107_4 : Rule :=
  ⟨"街道办事处、城区乡（镇）人民政府", "街道办事处、城区乡（镇）人民政府", "", "组织协调居（村）民委员会做好辖区内流浪犬的控制和处置工作，指导居（村）民委员会、住宅小区业主委员会协助有关行政管理部门共同做好养犬管理工作", .duty⟩
theorem rule_abde26052107_4 (e : Evidence) :
    review check_abde26052107_4 e = outcome check_abde26052107_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_abde26052107_4.context = .yes ∧ e.party check_abde26052107_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abde26052107_4.action = .yes ∧ qualification check_abde26052107_4 e = .yes :=
  review_iff check_abde26052107_4 e
example : tests check_abde26052107_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十九条（节选）　养犬人应当为犬只提供必要的饮食条件、活动空间和生活环境。
适用语境与履行义务
-/
def check_abde26052107_19 : Rule :=
  ⟨"养犬人", "养犬人", "", "为犬只提供必要的饮食条件、活动空间和生活环境", .duty⟩
theorem rule_abde26052107_19 (e : Evidence) :
    review check_abde26052107_19 e = outcome check_abde26052107_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_abde26052107_19.context = .yes ∧ e.party check_abde26052107_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abde26052107_19.action = .yes ∧ qualification check_abde26052107_19 e = .yes :=
  review_iff check_abde26052107_19 e
example : tests check_abde26052107_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十六条（节选）　对正在伤人的犬只，任何单位和个人有权立即采取措施进行控制，直至捕杀。
适用语境与行使权利
-/
def check_abde26052107_26 : Rule :=
  ⟨"对正在伤人的犬只", "任何单位和个人", "", "立即采取措施进行控制，直至捕杀", .right⟩
theorem rule_abde26052107_26 (e : Evidence) :
    review check_abde26052107_26 e = outcome check_abde26052107_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_abde26052107_26.context = .yes ∧ e.party check_abde26052107_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abde26052107_26.action = .yes ∧ qualification check_abde26052107_26 e = .yes :=
  review_iff check_abde26052107_26 e
example : tests check_abde26052107_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第七条（节选）　流域内各级人民政府和兵团第二师各团镇应当积极开展流域生态环境保护的宣传教育，普及生态环境保护知识，增强全社会的生态环境保护意识。
适用语境与履行义务
-/
def check_573fad5025a7_7 : Rule :=
  ⟨"流域内各级人民政府和兵团第二师各团镇", "流域内各级人民政府和兵团第二师各团镇", "", "积极开展流域生态环境保护的宣传教育，普及生态环境保护知识，增强全社会的生态环境保护意识", .duty⟩
theorem rule_573fad5025a7_7 (e : Evidence) :
    review check_573fad5025a7_7 e = outcome check_573fad5025a7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_7.context = .yes ∧ e.party check_573fad5025a7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_7.action = .yes ∧ qualification check_573fad5025a7_7 e = .yes :=
  review_iff check_573fad5025a7_7 e
example : tests check_573fad5025a7_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十条（节选）　自治州人民政府应当组织编制流域生态环境保护总体规划。
适用语境与履行义务
-/
def check_573fad5025a7_10 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "组织编制流域生态环境保护总体规划", .duty⟩
theorem rule_573fad5025a7_10 (e : Evidence) :
    review check_573fad5025a7_10 e = outcome check_573fad5025a7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_10.context = .yes ∧ e.party check_573fad5025a7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_10.action = .yes ∧ qualification check_573fad5025a7_10 e = .yes :=
  review_iff check_573fad5025a7_10 e
example : tests check_573fad5025a7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十一条（节选）　流域内县级人民政府和兵团第二师各团镇应当根据自治州开都河流域生态环境保护总体规划，结合本地实际，编制本行政区域内流域生态环境保护规划，报自治州人民政府备案。
适用语境与履行义务
-/
def check_573fad5025a7_11 : Rule :=
  ⟨"流域内县级人民政府和兵团第二师各团镇", "流域内县级人民政府和兵团第二师各团镇", "", "根据自治州开都河流域生态环境保护总体规划，结合本地实际，编制本行政区域内流域生态环境保护规划，报自治州人民政府备案", .duty⟩
theorem rule_573fad5025a7_11 (e : Evidence) :
    review check_573fad5025a7_11 e = outcome check_573fad5025a7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_11.context = .yes ∧ e.party check_573fad5025a7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_11.action = .yes ∧ qualification check_573fad5025a7_11 e = .yes :=
  review_iff check_573fad5025a7_11 e
example : tests check_573fad5025a7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十五条（节选）　流域内县级以上水行政主管部门应当加强水土保持监测，采取水土保持综合防治措施，做好水土流失防治工作。
适用语境与履行义务
-/
def check_573fad5025a7_15 : Rule :=
  ⟨"流域内县级以上水行政主管部门", "流域内县级以上水行政主管部门", "", "加强水土保持监测，采取水土保持综合防治措施，做好水土流失防治工作", .duty⟩
theorem rule_573fad5025a7_15 (e : Evidence) :
    review check_573fad5025a7_15 e = outcome check_573fad5025a7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_15.context = .yes ∧ e.party check_573fad5025a7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_15.action = .yes ∧ qualification check_573fad5025a7_15 e = .yes :=
  review_iff check_573fad5025a7_15 e
example : tests check_573fad5025a7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十三条（节选）　流域内农业农村主管部门应当开展农业生态环境状况调查与监测评价，建立农业生态环境监测网点，定期发布农业生态环境质量报告，预测农业生态环境变化趋势。
适用语境与履行义务
-/
def check_573fad5025a7_23 : Rule :=
  ⟨"流域内农业农村主管部门", "流域内农业农村主管部门", "", "开展农业生态环境状况调查与监测评价，建立农业生态环境监测网点，定期发布农业生态环境质量报告，预测农业生态环境变化趋势", .duty⟩
theorem rule_573fad5025a7_23 (e : Evidence) :
    review check_573fad5025a7_23 e = outcome check_573fad5025a7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_23.context = .yes ∧ e.party check_573fad5025a7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_23.action = .yes ∧ qualification check_573fad5025a7_23 e = .yes :=
  review_iff check_573fad5025a7_23 e
example : tests check_573fad5025a7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十四条（节选）　对受到严重破坏的湿地生态系统，应当采取措施予以修复。
适用语境与履行义务
-/
def check_573fad5025a7_24 : Rule :=
  ⟨"对受到严重破坏的湿地生态系统", "对受到严重破坏的湿地生态系统", "", "采取措施予以修复", .duty⟩
theorem rule_573fad5025a7_24 (e : Evidence) :
    review check_573fad5025a7_24 e = outcome check_573fad5025a7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_24.context = .yes ∧ e.party check_573fad5025a7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_24.action = .yes ∧ qualification check_573fad5025a7_24 e = .yes :=
  review_iff check_573fad5025a7_24 e
example : tests check_573fad5025a7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十六条（节选）　流域内的城镇应当建立、完善生活污水处理、生活垃圾无害化处理、供排水、集中供热等公共设施。
适用语境与履行义务
-/
def check_573fad5025a7_26 : Rule :=
  ⟨"流域内的城镇", "流域内的城镇", "", "建立、完善生活污水处理、生活垃圾无害化处理、供排水、集中供热等公共设施", .duty⟩
theorem rule_573fad5025a7_26 (e : Evidence) :
    review check_573fad5025a7_26 e = outcome check_573fad5025a7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_26.context = .yes ∧ e.party check_573fad5025a7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_26.action = .yes ∧ qualification check_573fad5025a7_26 e = .yes :=
  review_iff check_573fad5025a7_26 e
example : tests check_573fad5025a7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十七条（节选）　在流域内进行资源开发和利用，应当坚持先规划后开发、先评价后建设，采取有效措施，维护流域生态环境功能，严守生态保护红线。
适用语境与履行义务
-/
def check_573fad5025a7_27 : Rule :=
  ⟨"在流域内进行资源开发和利用", "在流域内进行资源开发和利用", "", "坚持先规划后开发、先评价后建设，采取有效措施，维护流域生态环境功能，严守生态保护红线", .duty⟩
theorem rule_573fad5025a7_27 (e : Evidence) :
    review check_573fad5025a7_27 e = outcome check_573fad5025a7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_27.context = .yes ∧ e.party check_573fad5025a7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_27.action = .yes ∧ qualification check_573fad5025a7_27 e = .yes :=
  review_iff check_573fad5025a7_27 e
example : tests check_573fad5025a7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十条（节选）　在流域内调度水资源，应当符合流域生态环境保护和水资源开发利用规划，保障开都河干支流的生态流量和入湖水量、地下水的合理水位，维护生态平衡。
适用语境与履行义务
-/
def check_573fad5025a7_30 : Rule :=
  ⟨"在流域内调度水资源", "在流域内调度水资源", "", "符合流域生态环境保护和水资源开发利用规划，保障开都河干支流的生态流量和入湖水量、地下水的合理水位，维护生态平衡", .duty⟩
theorem rule_573fad5025a7_30 (e : Evidence) :
    review check_573fad5025a7_30 e = outcome check_573fad5025a7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_30.context = .yes ∧ e.party check_573fad5025a7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_30.action = .yes ∧ qualification check_573fad5025a7_30 e = .yes :=
  review_iff check_573fad5025a7_30 e
example : tests check_573fad5025a7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十四条（节选）　在流域内进行旅游景区（点）建设，应当结合生态环境实际进行科学设计，确保旅游景区（点）与当地生态环境相协调。
适用语境与履行义务
-/
def check_573fad5025a7_34 : Rule :=
  ⟨"在流域内进行旅游景区（点）建设", "在流域内进行旅游景区（点）建设", "", "结合生态环境实际进行科学设计，确保旅游景区（点）与当地生态环境相协调", .duty⟩
theorem rule_573fad5025a7_34 (e : Evidence) :
    review check_573fad5025a7_34 e = outcome check_573fad5025a7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_34.context = .yes ∧ e.party check_573fad5025a7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_34.action = .yes ∧ qualification check_573fad5025a7_34 e = .yes :=
  review_iff check_573fad5025a7_34 e
example : tests check_573fad5025a7_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
