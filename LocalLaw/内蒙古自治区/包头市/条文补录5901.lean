import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三条（节选）　专利促进与保护工作遵循鼓励创新、有效运用、依法保护、完善服务的原则。
多项原则分项复核
-/
def check_511dfeb2afa4_3 : Rule :=
  ⟨"专利促进与保护工作", "遵循", "鼓励创新", "有效运用", ["依法保护", "完善服务"]⟩
theorem rule_511dfeb2afa4_3 (e : Evidence) :
    review check_511dfeb2afa4_3 e = .met ↔ confirmed check_511dfeb2afa4_3 e :=
  met_iff check_511dfeb2afa4_3 e
example : tests check_511dfeb2afa4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第五条（节选）　义务植树工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统一规划、属地管理、因地制宜、科学绿化、讲求实效的原则。
多项原则分项复核
-/
def check_f22c9cd98c73_5 : Rule :=
  ⟨"义务植树工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "统一规划", "属地管理", ["因地制宜", "科学绿化", "讲求实效"]⟩
theorem rule_f22c9cd98c73_5 (e : Evidence) :
    review check_f22c9cd98c73_5 e = .met ↔ confirmed check_f22c9cd98c73_5 e :=
  met_iff check_f22c9cd98c73_5 e
example : tests check_f22c9cd98c73_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第三条（节选）　五当召保护管理工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循严格保护、科学规划、统一管理、合理利用的原则。
多项原则分项复核
-/
def check_4028106d266e_3 : Rule :=
  ⟨"五当召保护管理工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "严格保护", "科学规划", ["统一管理", "合理利用"]⟩
theorem rule_4028106d266e_3 (e : Evidence) :
    review check_4028106d266e_3 e = .met ↔ confirmed check_4028106d266e_3 e :=
  met_iff check_4028106d266e_3 e
example : tests check_4028106d266e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三条（节选）　优化营商环境工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_bdab6769688f_3 : Rule :=
  ⟨"优化营商环境工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_bdab6769688f_3 (e : Evidence) :
    review check_bdab6769688f_3 e = .met ↔ confirmed check_bdab6769688f_3 e :=
  met_iff check_bdab6769688f_3 e
example : tests check_bdab6769688f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第三条（节选）　城镇供热管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统一规划、保障安全、规范服务、节能环保的原则。
多项原则分项复核
-/
def check_62d4cfe243e5_3 : Rule :=
  ⟨"城镇供热管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "统一规划", "保障安全", ["规范服务", "节能环保"]⟩
theorem rule_62d4cfe243e5_3 (e : Evidence) :
    review check_62d4cfe243e5_3 e = .met ↔ confirmed check_62d4cfe243e5_3 e :=
  met_iff check_62d4cfe243e5_3 e
example : tests check_62d4cfe243e5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第四条（节选）　本市城市公共汽车客运的发展，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持公益属性，遵循政府主导、统筹规划、服务公众、安全便捷、绿色智慧的原则。
多项原则分项复核
-/
def check_843d252c2bb0_4 : Rule :=
  ⟨"本市城市公共汽车客运的发展，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持公益属性，", "遵循", "政府主导", "统筹规划", ["服务公众", "安全便捷", "绿色智慧"]⟩
theorem rule_843d252c2bb0_4 (e : Evidence) :
    review check_843d252c2bb0_4 e = .met ↔ confirmed check_843d252c2bb0_4 e :=
  met_iff check_843d252c2bb0_4 e
example : tests check_843d252c2bb0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十六条（节选）　本市与呼和浩特市、鄂尔多斯市、乌兰察布市实施大气污染联防联控联治，按照统一规划、统一标准、统一监测、统一防治措施的原则，
多项原则分项复核
-/
def check_c5a1cc5473a8_36 : Rule :=
  ⟨"本市与呼和浩特市、鄂尔多斯市、乌兰察布市实施大气污染联防联控联治，", "按照", "统一规划", "统一标准", ["统一监测", "统一防治措施"]⟩
theorem rule_c5a1cc5473a8_36 (e : Evidence) :
    review check_c5a1cc5473a8_36 e = .met ↔ confirmed check_c5a1cc5473a8_36 e :=
  met_iff check_c5a1cc5473a8_36 e
example : tests check_c5a1cc5473a8_36 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第三条（节选）　保护、开发、利用、节约和管理水资源坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以水定城、以水定地、以水定人、以水定产，坚持全面规划、统筹兼顾、标本兼治、综合利用、讲求效益的原则，
多项原则分项复核
-/
def check_58721e56d333_3 : Rule :=
  ⟨"保护、开发、利用、节约和管理水资源坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以水定城、以水定地、以水定人、以水定产，", "坚持", "全面规划", "统筹兼顾", ["标本兼治", "综合利用", "讲求效益"]⟩
theorem rule_58721e56d333_3 (e : Evidence) :
    review check_58721e56d333_3 e = .met ↔ confirmed check_58721e56d333_3 e :=
  met_iff check_58721e56d333_3 e
example : tests check_58721e56d333_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第三条（节选）　治理货物运输超限超载工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府主导、部门联动、科技支撑、标本兼治、长效治理的原则。
多项原则分项复核
-/
def check_9192bddd54e8_3 : Rule :=
  ⟨"治理货物运输超限超载工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "政府主导", "部门联动", ["科技支撑", "标本兼治", "长效治理"]⟩
theorem rule_9192bddd54e8_3 (e : Evidence) :
    review check_9192bddd54e8_3 e = .met ↔ confirmed check_9192bddd54e8_3 e :=
  met_iff check_9192bddd54e8_3 e
example : tests check_9192bddd54e8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第四条（节选）　湿地保护工作遵循保护优先、科学规划、合理利用和可持续发展的原则。
多项原则分项复核
-/
def check_3a11f916d54c_4 : Rule :=
  ⟨"湿地保护工作", "遵循", "保护优先", "科学规划", ["合理利用和可持续发展"]⟩
theorem rule_3a11f916d54c_4 (e : Evidence) :
    review check_3a11f916d54c_4 e = .met ↔ confirmed check_3a11f916d54c_4 e :=
  met_iff check_3a11f916d54c_4 e
example : tests check_3a11f916d54c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第三条（节选）　本市禁牧、休牧工作，应当完整、准确、全面贯彻新发展理念，坚持以生态优先、绿色发展为导向，坚持统筹规划、保护优先、恢复生态与兼顾农牧民利益的原则。
多项原则分项复核
-/
def check_c10702ffd8f8_3 : Rule :=
  ⟨"本市禁牧、休牧工作，应当完整、准确、全面贯彻新发展理念，坚持以生态优先、绿色发展为导向，", "坚持", "统筹规划", "保护优先", ["恢复生态与兼顾农牧民利益"]⟩
theorem rule_c10702ffd8f8_3 (e : Evidence) :
    review check_c10702ffd8f8_3 e = .met ↔ confirmed check_c10702ffd8f8_3 e :=
  met_iff check_c10702ffd8f8_3 e
example : tests check_c10702ffd8f8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第四条（节选）　科普工作应当适应经济建设和社会发展的需要，坚持群众性、经常性和因地制宜的原则，
并列原则分项复核
-/
def check_db1eac3e8e24_4 : Rule :=
  ⟨"科普工作应当适应经济建设和社会发展的需要，", "坚持", "群众性", "经常性和因地制宜", []⟩
theorem rule_db1eac3e8e24_4 (e : Evidence) :
    review check_db1eac3e8e24_4 e = .met ↔ confirmed check_db1eac3e8e24_4 e :=
  met_iff check_db1eac3e8e24_4 e
example : tests check_db1eac3e8e24_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第三条（节选）　城中草原保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，坚持统一规划、严格保护、合理利用的原则。
多项原则分项复核
-/
def check_36e36358ffd1_3 : Rule :=
  ⟨"城中草原保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，", "坚持", "统一规划", "严格保护", ["合理利用"]⟩
theorem rule_36e36358ffd1_3 (e : Evidence) :
    review check_36e36358ffd1_3 e = .met ↔ confirmed check_36e36358ffd1_3 e :=
  met_iff check_36e36358ffd1_3 e
example : tests check_36e36358ffd1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
