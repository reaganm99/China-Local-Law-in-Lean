import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第三条（节选）　骑楼建筑的保护应当遵循政府主导、抢救优先、保护从严、合理利用的原则，
并列原则核对
-/
def check_b690f3e35f83_3 : Rule := ⟨.principles, "骑楼建筑的保护", "遵循", "政府主导", ["抢救优先", "保护从严", "合理利用"]⟩
theorem rule_b690f3e35f83_3 (e : Evidence) :
    review check_b690f3e35f83_3 e = .unmet ↔ gap check_b690f3e35f83_3 e :=
  gap_iff check_b690f3e35f83_3 e
example : tests check_b690f3e35f83_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第四条（节选）　华侨历史遗存的保护应当遵循保护第一、分类管理、有效利用、传承发展的原则。
并列原则核对
-/
def check_498a603c3610_4 : Rule := ⟨.principles, "华侨历史遗存的保护", "遵循", "保护第一", ["分类管理", "有效利用", "传承发展"]⟩
theorem rule_498a603c3610_4 (e : Evidence) :
    review check_498a603c3610_4 e = .unmet ↔ gap check_498a603c3610_4 e :=
  gap_iff check_498a603c3610_4 e
example : tests check_498a603c3610_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_498a603c3610_20 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_498a603c3610_20 (e : Evidence) :
    review check_498a603c3610_20 e = .unmet ↔ gap check_498a603c3610_20 e :=
  gap_iff check_498a603c3610_20 e
example : tests check_498a603c3610_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三条（节选）　历史文化名城保护应当坚持科学规划、严格保护、活态传承、合理利用、共治共享的原则，
并列原则核对
-/
def check_5233eeaf1b03_3 : Rule := ⟨.principles, "历史文化名城保护", "坚持", "科学规划", ["严格保护", "活态传承", "合理利用", "共治共享"]⟩
theorem rule_5233eeaf1b03_3 (e : Evidence) :
    review check_5233eeaf1b03_3 e = .unmet ↔ gap check_5233eeaf1b03_3 e :=
  gap_iff check_5233eeaf1b03_3 e
example : tests check_5233eeaf1b03_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十八条（节选）　危房改造应当符合保护规划和危房改造相关规定。
规定要求核对
-/
def check_5233eeaf1b03_28 : Rule := ⟨.provisions, "危房改造", "符合", "保护规划和危房改造相关规定", []⟩
theorem rule_5233eeaf1b03_28 (e : Evidence) :
    review check_5233eeaf1b03_28 e = .unmet ↔ gap check_5233eeaf1b03_28 e :=
  gap_iff check_5233eeaf1b03_28 e
example : tests check_5233eeaf1b03_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十四条（节选）　历史建筑的利用应当符合保护图则以及消防安全等专业管理的要求，
规定要求核对
-/
def check_5233eeaf1b03_34 : Rule := ⟨.provisions, "历史建筑的利用", "符合", "保护图则以及消防安全等专业管理的要求", []⟩
theorem rule_5233eeaf1b03_34 (e : Evidence) :
    review check_5233eeaf1b03_34 e = .unmet ↔ gap check_5233eeaf1b03_34 e :=
  gap_iff check_5233eeaf1b03_34 e
example : tests check_5233eeaf1b03_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第三条（节选）　内沟河保护管理应当遵循全面规划、生态优先、统筹兼顾、系统治理、合理利用的原则。
并列原则核对
-/
def check_e0bd56d29013_3 : Rule := ⟨.principles, "内沟河保护管理", "遵循", "全面规划", ["生态优先", "统筹兼顾", "系统治理", "合理利用"]⟩
theorem rule_e0bd56d29013_3 (e : Evidence) :
    review check_e0bd56d29013_3 e = .unmet ↔ gap check_e0bd56d29013_3 e :=
  gap_iff check_e0bd56d29013_3 e
example : tests check_e0bd56d29013_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十九条（节选）　开发利用的各类旅游景观、水上活动、休闲娱乐等项目，应当符合内沟河专项规划，
规划方案核对
-/
def check_e0bd56d29013_29 : Rule := ⟨.planning, "开发利用的各类旅游景观、水上活动、休闲娱乐等项目，", "符合", "内沟河专项规划", []⟩
theorem rule_e0bd56d29013_29 (e : Evidence) :
    review check_e0bd56d29013_29 e = .unmet ↔ gap check_e0bd56d29013_29 e :=
  gap_iff check_e0bd56d29013_29 e
example : tests check_e0bd56d29013_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十八条（节选）　架空管线设施应当符合城市容貌标准。
标准规范核对
-/
def check_b6387b71898a_18 : Rule := ⟨.technical, "架空管线设施", "符合", "城市容貌标准", []⟩
theorem rule_b6387b71898a_18 (e : Evidence) :
    review check_b6387b71898a_18 e = .unmet ↔ gap check_b6387b71898a_18 e :=
  gap_iff check_b6387b71898a_18 e
example : tests check_b6387b71898a_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第九条（节选）　县（市、区）人民政府组织编制的文化和旅游发展规划，应当符合市文化和旅游发展规划。
规划方案核对
-/
def check_046eb2027b2f_9 : Rule := ⟨.planning, "县（市、区）人民政府组织编制的文化和旅游发展规划，", "符合", "市文化和旅游发展规划", []⟩
theorem rule_046eb2027b2f_9 (e : Evidence) :
    review check_046eb2027b2f_9 e = .unmet ↔ gap check_046eb2027b2f_9 e :=
  gap_iff check_046eb2027b2f_9 e
example : tests check_046eb2027b2f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十八条（节选）　晋江、洛阳江流域内的新建工业项目应当符合产业发展规划和产业政策要求。
规定要求核对
-/
def check_4a1070bdf27d_18 : Rule := ⟨.provisions, "晋江、洛阳江流域内的新建工业项目", "符合", "产业发展规划和产业政策要求", []⟩
theorem rule_4a1070bdf27d_18 (e : Evidence) :
    review check_4a1070bdf27d_18 e = .unmet ↔ gap check_4a1070bdf27d_18 e :=
  gap_iff check_4a1070bdf27d_18 e
example : tests check_4a1070bdf27d_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第二十二条（节选）　停车场建设应当符合国家、省、市停车场设置标准和设计规范，
标准规范核对
-/
def check_e27151783690_22 : Rule := ⟨.technical, "停车场建设", "符合", "国家、省、市停车场设置标准和设计规范", []⟩
theorem rule_e27151783690_22 (e : Evidence) :
    review check_e27151783690_22 e = .unmet ↔ gap check_e27151783690_22 e :=
  gap_iff check_e27151783690_22 e
example : tests check_e27151783690_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第三条（节选）　砂石资源的开发利用、保护管理等工作应当遵循科学规划、规范开采、绿色发展、保障安全的原则。
并列原则核对
-/
def check_e959b7525f4b_3 : Rule := ⟨.principles, "砂石资源的开发利用、保护管理等工作", "遵循", "科学规划", ["规范开采", "绿色发展", "保障安全"]⟩
theorem rule_e959b7525f4b_3 (e : Evidence) :
    review check_e959b7525f4b_3 e = .unmet ↔ gap check_e959b7525f4b_3 e :=
  gap_iff check_e959b7525f4b_3 e
example : tests check_e959b7525f4b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三条（节选）　社会信用体系建设应当遵循党委领导、政府引导、市场驱动、社会共建、权益保护的原则。
并列原则核对
-/
def check_c3f7e276aea0_3 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "党委领导", ["政府引导", "市场驱动", "社会共建", "权益保护"]⟩
theorem rule_c3f7e276aea0_3 (e : Evidence) :
    review check_c3f7e276aea0_3 e = .unmet ↔ gap check_c3f7e276aea0_3 e :=
  gap_iff check_c3f7e276aea0_3 e
example : tests check_c3f7e276aea0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
