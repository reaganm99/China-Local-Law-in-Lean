import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第四条（节选）　市人大常委会和区县（市）人大常委会应当为代表建议、批评和意见工作提供必要的条件；市人大常委会代表工作机构和区县（市）人大常委会代表工作机构应当为代表建议、批评和意见工作提供服务。
两项义务分句核对
-/
def check_254a9fbecb2d_4 : Rule :=
  ⟨⟨"市人大常委会和区县（市）人大常委会", .must, "为代表建议、批评和意见工作提供必要的条件"⟩, ⟨"市人大常委会代表工作机构和区县（市）人大常委会代表工作机构", .must, "为代表建议、批评和意见工作提供服务"⟩⟩
theorem rule_254a9fbecb2d_4 (e : Evidence) :
    review check_254a9fbecb2d_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_254a9fbecb2d_4.first = .yes ∧ e.happened true check_254a9fbecb2d_4.first = desired .must) ∧
      (e.applies false check_254a9fbecb2d_4.second = .yes ∧ e.happened false check_254a9fbecb2d_4.second = desired .must) :=
  both_iff check_254a9fbecb2d_4 e
example : tests check_254a9fbecb2d_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十一条（节选）　养犬人应当依法养犬、文明养犬，训练犬只养成良好的行为习惯，不得损害社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_7b35da58f37a_11 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬，训练犬只养成良好的行为习惯"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_7b35da58f37a_11 (e : Evidence) :
    review check_7b35da58f37a_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7b35da58f37a_11.first = .yes ∧ e.happened true check_7b35da58f37a_11.first = desired .must) ∧
      (e.applies false check_7b35da58f37a_11.second = .yes ∧ e.happened false check_7b35da58f37a_11.second = desired .mustNot) :=
  both_iff check_7b35da58f37a_11 e
example : tests check_7b35da58f37a_11 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十二条（节选）　旅游景区的经营管理者应当对特种设备和其他设施进行经常性日常保养，并定期进行检查，保证安全运转。特种设备安全监督管理部门应当依法进行监督检查。
两项义务分句核对
-/
def check_3973bc4a6843_22 : Rule :=
  ⟨⟨"旅游景区的经营管理者", .must, "对特种设备和其他设施进行经常性日常保养，并定期进行检查，保证安全运转"⟩, ⟨"特种设备安全监督管理部门", .must, "依法进行监督检查"⟩⟩
theorem rule_3973bc4a6843_22 (e : Evidence) :
    review check_3973bc4a6843_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3973bc4a6843_22.first = .yes ∧ e.happened true check_3973bc4a6843_22.first = desired .must) ∧
      (e.applies false check_3973bc4a6843_22.second = .yes ∧ e.happened false check_3973bc4a6843_22.second = desired .must) :=
  both_iff check_3973bc4a6843_22 e
example : tests check_3973bc4a6843_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十条（节选）　涉海涉渔的镇（乡）人民政府、街道办事处应当利用网格化服务管理、作业编组等模式，建立海上流动调解、海陆联动处置等工作制度，化解海上矛盾纠纷。司法行政部门应当会同有关部门，加强对海上调解工作的指导，培育海洋渔业特色调解组织，推动将具有丰富经验的船长、渔嫂等纳入调解员队伍，并开展有针对性的法律知识普及。
两项义务分句核对
-/
def check_0e4e72e7324c_30 : Rule :=
  ⟨⟨"涉海涉渔的镇（乡）人民政府、街道办事处", .must, "利用网格化服务管理、作业编组等模式，建立海上流动调解、海陆联动处置等工作制度，化解海上矛盾纠纷"⟩, ⟨"司法行政部门", .must, "会同有关部门，加强对海上调解工作的指导，培育海洋渔业特色调解组织，推动将具有丰富经验的船长、渔嫂等纳入调解员队伍，并开展有针对性的法律知识普及"⟩⟩
theorem rule_0e4e72e7324c_30 (e : Evidence) :
    review check_0e4e72e7324c_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0e4e72e7324c_30.first = .yes ∧ e.happened true check_0e4e72e7324c_30.first = desired .must) ∧
      (e.applies false check_0e4e72e7324c_30.second = .yes ∧ e.happened false check_0e4e72e7324c_30.second = desired .must) :=
  both_iff check_0e4e72e7324c_30 e
example : tests check_0e4e72e7324c_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第二十六条（节选）　交通运输（港口管理）等有关部门、宁波舟山港及相关企业应当结合港口技术、航海航运、智慧港口、绿色港口、海洋地理、海上安全、运输安全等主题，开展科普教育和宣传活动，组织市民参观港口和相关交通运输设施，普及港口和现代交通运输知识。港口博物馆、港口文物保护单位应当传承港口文化，传播海洋文明，宣传普及海上丝绸之路、大运河等地方文化知识。
两项义务分句核对
-/
def check_60c958db5407_26 : Rule :=
  ⟨⟨"交通运输（港口管理）等有关部门、宁波舟山港及相关企业", .must, "结合港口技术、航海航运、智慧港口、绿色港口、海洋地理、海上安全、运输安全等主题，开展科普教育和宣传活动，组织市民参观港口和相关交通运输设施，普及港口和现代交通运输知识"⟩, ⟨"港口博物馆、港口文物保护单位", .must, "传承港口文化，传播海洋文明，宣传普及海上丝绸之路、大运河等地方文化知识"⟩⟩
theorem rule_60c958db5407_26 (e : Evidence) :
    review check_60c958db5407_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_60c958db5407_26.first = .yes ∧ e.happened true check_60c958db5407_26.first = desired .must) ∧
      (e.applies false check_60c958db5407_26.second = .yes ∧ e.happened false check_60c958db5407_26.second = desired .must) :=
  both_iff check_60c958db5407_26 e
example : tests check_60c958db5407_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十九条（节选）　市和区（县、市）科技主管部门应当会同市场监督管理等相关部门培育、引进和发展技术咨询、技术评估、技术经纪、创业孵化等科技成果转化服务机构，完善科技创新服务市场管理体制和运行机制，推动建立与科技创新、产业创新目标和要求相适应的科技成果转化服务体系。市市场监督管理部门应当会同科技、发展和改革、经济和信息化等部门，推进新技术、新产品、新服务检验检测认证机构的培育、引进和建设，支持检验检测认证机构成立技术联盟，建立检验检测认证服务体系，满足重点科技创新领域检验检测认证需求。
两项义务分句核对
-/
def check_934c12544aa9_29 : Rule :=
  ⟨⟨"市和区（县、市）科技主管部门", .must, "会同市场监督管理等相关部门培育、引进和发展技术咨询、技术评估、技术经纪、创业孵化等科技成果转化服务机构，完善科技创新服务市场管理体制和运行机制，推动建立与科技创新、产业创新目标和要求相适应的科技成果转化服务体系"⟩, ⟨"市市场监督管理部门", .must, "会同科技、发展和改革、经济和信息化等部门，推进新技术、新产品、新服务检验检测认证机构的培育、引进和建设，支持检验检测认证机构成立技术联盟，建立检验检测认证服务体系，满足重点科技创新领域检验检测认证需求"⟩⟩
theorem rule_934c12544aa9_29 (e : Evidence) :
    review check_934c12544aa9_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_934c12544aa9_29.first = .yes ∧ e.happened true check_934c12544aa9_29.first = desired .must) ∧
      (e.applies false check_934c12544aa9_29.second = .yes ∧ e.happened false check_934c12544aa9_29.second = desired .must) :=
  both_iff check_934c12544aa9_29 e
example : tests check_934c12544aa9_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
