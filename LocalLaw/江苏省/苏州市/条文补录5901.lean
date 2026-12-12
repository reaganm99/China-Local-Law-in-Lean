import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三条（节选）　学生心理健康促进工作以及相关活动坚持以人为本、健康第一、系统推进、科学规范的原则，
多项原则分项复核
-/
def check_fc0418839e1d_3 : Rule :=
  ⟨"学生心理健康促进工作以及相关活动", "坚持", "以人为本", "健康第一", ["系统推进", "科学规范"]⟩
theorem rule_fc0418839e1d_3 (e : Evidence) :
    review check_fc0418839e1d_3 e = .met ↔ confirmed check_fc0418839e1d_3 e :=
  met_iff check_fc0418839e1d_3 e
example : tests check_fc0418839e1d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第三条（节选）　乡村建设应当坚持以人民为中心的思想，以村民为主体，遵循规划先行、因地制宜、生态宜居、节约资源、注重特色的原则。
多项原则分项复核
-/
def check_c2dd2bc45fb5_3 : Rule :=
  ⟨"乡村建设应当坚持以人民为中心的思想，以村民为主体，", "遵循", "规划先行", "因地制宜", ["生态宜居", "节约资源", "注重特色"]⟩
theorem rule_c2dd2bc45fb5_3 (e : Evidence) :
    review check_c2dd2bc45fb5_3 e = .met ↔ confirmed check_c2dd2bc45fb5_3 e :=
  met_iff check_c2dd2bc45fb5_3 e
example : tests check_c2dd2bc45fb5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三条（节选）　本市人工智能产业发展和应用促进坚持以人为本、智能向善、创新引领、场景牵引、生态协同、安全可控的原则。
多项原则分项复核
-/
def check_0bcad175eeac_3 : Rule :=
  ⟨"本市人工智能产业发展和应用促进", "坚持", "以人为本", "智能向善", ["创新引领", "场景牵引", "生态协同", "安全可控"]⟩
theorem rule_0bcad175eeac_3 (e : Evidence) :
    review check_0bcad175eeac_3 e = .met ↔ confirmed check_0bcad175eeac_3 e :=
  met_iff check_0bcad175eeac_3 e
example : tests check_0bcad175eeac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_2395f509a9ed_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_2395f509a9ed_3 (e : Evidence) :
    review check_2395f509a9ed_3 e = .met ↔ confirmed check_2395f509a9ed_3 e :=
  met_iff check_2395f509a9ed_3 e
example : tests check_2395f509a9ed_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第十五条（节选）　机关、企业、事业单位、社会团体和其他组织应当遵循因地制宜、小型多样、注重实效的原则，
多项原则分项复核
-/
def check_36d476ebea05_15 : Rule :=
  ⟨"机关、企业、事业单位、社会团体和其他组织应当", "遵循", "因地制宜", "小型多样", ["注重实效"]⟩
theorem rule_36d476ebea05_15 (e : Evidence) :
    review check_36d476ebea05_15 e = .met ↔ confirmed check_36d476ebea05_15 e :=
  met_iff check_36d476ebea05_15 e
example : tests check_36d476ebea05_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三条（节选）　房屋使用安全管理遵循属地管理、综合治理、预防为主、防治结合、确保安全的原则。
多项原则分项复核
-/
def check_5d58f81c4c83_3 : Rule :=
  ⟨"房屋使用安全管理", "遵循", "属地管理", "综合治理", ["预防为主", "防治结合", "确保安全"]⟩
theorem rule_5d58f81c4c83_3 (e : Evidence) :
    review check_5d58f81c4c83_3 e = .met ↔ confirmed check_5d58f81c4c83_3 e :=
  met_iff check_5d58f81c4c83_3 e
example : tests check_5d58f81c4c83_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三条（节选）　河道管理遵循统筹规划、保护优先、区域协同、综合治理、合理利用、绿色发展的原则。
多项原则分项复核
-/
def check_11feb2690c8f_3 : Rule :=
  ⟨"河道管理", "遵循", "统筹规划", "保护优先", ["区域协同", "综合治理", "合理利用", "绿色发展"]⟩
theorem rule_11feb2690c8f_3 (e : Evidence) :
    review check_11feb2690c8f_3 e = .met ↔ confirmed check_11feb2690c8f_3 e :=
  met_iff check_11feb2690c8f_3 e
example : tests check_11feb2690c8f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第八条（节选）　本市知识产权保护工作遵循严格保护、协同保护、精准保护、高效保护、智慧保护的原则，
多项原则分项复核
-/
def check_8b84fdd07b63_8 : Rule :=
  ⟨"本市知识产权保护工作", "遵循", "严格保护", "协同保护", ["精准保护", "高效保护", "智慧保护"]⟩
theorem rule_8b84fdd07b63_8 (e : Evidence) :
    review check_8b84fdd07b63_8 e = .met ↔ confirmed check_8b84fdd07b63_8 e :=
  met_iff check_8b84fdd07b63_8 e
example : tests check_8b84fdd07b63_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第三条（节选）　节约用水遵循统一规划、总量控制、综合利用、讲求效益的原则，
多项原则分项复核
-/
def check_768ada05973f_3 : Rule :=
  ⟨"节约用水", "遵循", "统一规划", "总量控制", ["综合利用", "讲求效益"]⟩
theorem rule_768ada05973f_3 (e : Evidence) :
    review check_768ada05973f_3 e = .met ↔ confirmed check_768ada05973f_3 e :=
  met_iff check_768ada05973f_3 e
example : tests check_768ada05973f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三条（节选）　轨道交通遵循优先发展、科学规划、配套建设、综合开发、规范运营、安全便捷的原则。
多项原则分项复核
-/
def check_b805f67a0e0e_3 : Rule :=
  ⟨"轨道交通", "遵循", "优先发展", "科学规划", ["配套建设", "综合开发", "规范运营", "安全便捷"]⟩
theorem rule_b805f67a0e0e_3 (e : Evidence) :
    review check_b805f67a0e0e_3 e = .met ↔ confirmed check_b805f67a0e0e_3 e :=
  met_iff check_b805f67a0e0e_3 e
example : tests check_b805f67a0e0e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第三条（节选）　阳澄湖水源水质保护坚持预防为主、系统治理、生态优先、科学规划、绿色发展的原则。
多项原则分项复核
-/
def check_82c769c05924_3 : Rule :=
  ⟨"阳澄湖水源水质保护", "坚持", "预防为主", "系统治理", ["生态优先", "科学规划", "绿色发展"]⟩
theorem rule_82c769c05924_3 (e : Evidence) :
    review check_82c769c05924_3 e = .met ↔ confirmed check_82c769c05924_3 e :=
  met_iff check_82c769c05924_3 e
example : tests check_82c769c05924_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
