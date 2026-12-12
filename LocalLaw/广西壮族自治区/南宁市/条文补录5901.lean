import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第四条（节选）　五象岭保护坚持生态优先、科学规划、统一管理、利用服从保护的原则。
多项原则分项复核
-/
def check_ae646ead47a4_4 : Rule :=
  ⟨"五象岭保护", "坚持", "生态优先", "科学规划", ["统一管理", "利用服从保护"]⟩
theorem rule_ae646ead47a4_4 (e : Evidence) :
    review check_ae646ead47a4_4 e = .met ↔ confirmed check_ae646ead47a4_4 e :=
  met_iff check_ae646ead47a4_4 e
example : tests check_ae646ead47a4_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第四条（节选）　城市供水节水管理工作遵循科学管理、综合利用、确保安全、厉行节约的原则。
多项原则分项复核
-/
def check_517714ca337b_4 : Rule :=
  ⟨"城市供水节水管理工作", "遵循", "科学管理", "综合利用", ["确保安全", "厉行节约"]⟩
theorem rule_517714ca337b_4 (e : Evidence) :
    review check_517714ca337b_4 e = .met ↔ confirmed check_517714ca337b_4 e :=
  met_iff check_517714ca337b_4 e
example : tests check_517714ca337b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第四条（节选）　城市轨道交通遵循优先发展、统一规划、安全便捷、规范服务的原则。
多项原则分项复核
-/
def check_809b243de5be_4 : Rule :=
  ⟨"城市轨道交通", "遵循", "优先发展", "统一规划", ["安全便捷", "规范服务"]⟩
theorem rule_809b243de5be_4 (e : Evidence) :
    review check_809b243de5be_4 e = .met ↔ confirmed check_809b243de5be_4 e :=
  met_iff check_809b243de5be_4 e
example : tests check_809b243de5be_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第四条（节选）　大明山的保护管理坚持科学规划、保护优先、严格管理、永续利用的原则。
多项原则分项复核
-/
def check_594d0714b7a3_4 : Rule :=
  ⟨"大明山的保护管理", "坚持", "科学规划", "保护优先", ["严格管理", "永续利用"]⟩
theorem rule_594d0714b7a3_4 (e : Evidence) :
    review check_594d0714b7a3_4 e = .met ↔ confirmed check_594d0714b7a3_4 e :=
  met_iff check_594d0714b7a3_4 e
example : tests check_594d0714b7a3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治坚持防控结合、分类管理、社会共治、排污担责的原则。
多项原则分项复核
-/
def check_3e0acf13b01c_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治", "坚持", "防控结合", "分类管理", ["社会共治", "排污担责"]⟩
theorem rule_3e0acf13b01c_3 (e : Evidence) :
    review check_3e0acf13b01c_3 e = .met ↔ confirmed check_3e0acf13b01c_3 e :=
  met_iff check_3e0acf13b01c_3 e
example : tests check_3e0acf13b01c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第四条（节选）　水库管理保护和开发利用遵循安全第一、保护优先、统筹兼顾、合理利用的原则。
多项原则分项复核
-/
def check_1577178cee66_4 : Rule :=
  ⟨"水库管理保护和开发利用", "遵循", "安全第一", "保护优先", ["统筹兼顾", "合理利用"]⟩
theorem rule_1577178cee66_4 (e : Evidence) :
    review check_1577178cee66_4 e = .met ↔ confirmed check_1577178cee66_4 e :=
  met_iff check_1577178cee66_4 e
example : tests check_1577178cee66_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三条（节选）　爱国卫生运动坚持以人民健康为中心，遵循政府主导、属地管理、跨部门协作、全社会动员、预防为主、群防群控、社会监督的原则。
多项原则分项复核
-/
def check_5c3f6b84805c_3 : Rule :=
  ⟨"爱国卫生运动坚持以人民健康为中心，", "遵循", "政府主导", "属地管理", ["跨部门协作", "全社会动员", "预防为主", "群防群控", "社会监督"]⟩
theorem rule_5c3f6b84805c_3 (e : Evidence) :
    review check_5c3f6b84805c_3 e = .met ↔ confirmed check_5c3f6b84805c_3 e :=
  met_iff check_5c3f6b84805c_3 e
example : tests check_5c3f6b84805c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第四条（节选）　违法建设查处工作实行属地管理、分级负责、协调联动、依法追责的原则。
多项原则分项复核
-/
def check_c3eb31063bae_4 : Rule :=
  ⟨"违法建设查处工作", "实行", "属地管理", "分级负责", ["协调联动", "依法追责"]⟩
theorem rule_c3eb31063bae_4 (e : Evidence) :
    review check_c3eb31063bae_4 e = .met ↔ confirmed check_c3eb31063bae_4 e :=
  met_iff check_c3eb31063bae_4 e
example : tests check_c3eb31063bae_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第三条（节选）　邕江滨水区域的规划、建设和管理应当遵循以人为本、绿色发展、彰显特色、共治共享的原则，
多项原则分项复核
-/
def check_720546f42490_3 : Rule :=
  ⟨"邕江滨水区域的规划、建设和管理应当", "遵循", "以人为本", "绿色发展", ["彰显特色", "共治共享"]⟩
theorem rule_720546f42490_3 (e : Evidence) :
    review check_720546f42490_3 e = .met ↔ confirmed check_720546f42490_3 e :=
  met_iff check_720546f42490_3 e
example : tests check_720546f42490_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
