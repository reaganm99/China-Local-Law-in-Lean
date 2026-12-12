import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第六条（节选）　净月潭风景区遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_af72032b615f_6 : Rule :=
  ⟨"净月潭风景区", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_af72032b615f_6 (e : Evidence) :
    review check_af72032b615f_6 e = .met ↔ confirmed check_af72032b615f_6 e :=
  met_iff check_af72032b615f_6 e
example : tests check_af72032b615f_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十四条（节选）　人才使用坚持人尽其才、才尽其用、用当其时的原则，
多项原则分项复核
-/
def check_fd0676113048_44 : Rule :=
  ⟨"人才使用", "坚持", "人尽其才", "才尽其用", ["用当其时"]⟩
theorem rule_fd0676113048_44 (e : Evidence) :
    review check_fd0676113048_44 e = .met ↔ confirmed check_fd0676113048_44 e :=
  met_iff check_fd0676113048_44 e
example : tests check_fd0676113048_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_45549668c7df_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_45549668c7df_3 (e : Evidence) :
    review check_45549668c7df_3 e = .met ↔ confirmed check_45549668c7df_3 e :=
  met_iff check_45549668c7df_3 e
example : tests check_45549668c7df_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第六条（节选）　出租汽车行业实行统一管理、合法经营、公平竞争的原则。
多项原则分项复核
-/
def check_8fad988accee_6 : Rule :=
  ⟨"出租汽车行业", "实行", "统一管理", "合法经营", ["公平竞争"]⟩
theorem rule_8fad988accee_6 (e : Evidence) :
    review check_8fad988accee_6 e = .met ↔ confirmed check_8fad988accee_6 e :=
  met_iff check_8fad988accee_6 e
example : tests check_8fad988accee_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三条（节选）　城市管理遵循以人为本、科学高效、依法治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_0b4d06f02c98_3 : Rule :=
  ⟨"城市管理", "遵循", "以人为本", "科学高效", ["依法治理", "权责一致", "协调创新"]⟩
theorem rule_0b4d06f02c98_3 (e : Evidence) :
    review check_0b4d06f02c98_3 e = .met ↔ confirmed check_0b4d06f02c98_3 e :=
  met_iff check_0b4d06f02c98_3 e
example : tests check_0b4d06f02c98_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第三条（节选）　城市绿化的建设和管理实行统一领导、统一规划、分级负责的原则。
多项原则分项复核
-/
def check_6bf7c35e6774_3 : Rule :=
  ⟨"城市绿化的建设和管理", "实行", "统一领导", "统一规划", ["分级负责"]⟩
theorem rule_6bf7c35e6774_3 (e : Evidence) :
    review check_6bf7c35e6774_3 e = .met ↔ confirmed check_6bf7c35e6774_3 e :=
  met_iff check_6bf7c35e6774_3 e
example : tests check_6bf7c35e6774_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四条（节选）　气象灾害防御工作坚持以人为本、预防为主、防抗救结合、科学应对的原则，
多项原则分项复核
-/
def check_496f77c7568f_4 : Rule :=
  ⟨"气象灾害防御工作", "坚持", "以人为本", "预防为主", ["防抗救结合", "科学应对"]⟩
theorem rule_496f77c7568f_4 (e : Evidence) :
    review check_496f77c7568f_4 e = .met ↔ confirmed check_496f77c7568f_4 e :=
  met_iff check_496f77c7568f_4 e
example : tests check_496f77c7568f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第五条（节选）　社会科学优秀成果奖的评审、授予工作遵循公开、公平、公正的原则。
多项原则分项复核
-/
def check_bc76fff56a18_5 : Rule :=
  ⟨"社会科学优秀成果奖的评审、授予工作", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_bc76fff56a18_5 (e : Evidence) :
    review check_bc76fff56a18_5 e = .met ↔ confirmed check_bc76fff56a18_5 e :=
  met_iff check_bc76fff56a18_5 e
example : tests check_bc76fff56a18_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四条（节选）　街道办事处应当坚持党的领导，坚持以人为本、依法行政、优质服务、公开便民、精细管理、改革创新的原则，
多项原则分项复核
-/
def check_f05c7bb461dc_4 : Rule :=
  ⟨"街道办事处应当坚持党的领导，", "坚持", "以人为本", "依法行政", ["优质服务", "公开便民", "精细管理", "改革创新"]⟩
theorem rule_f05c7bb461dc_4 (e : Evidence) :
    review check_f05c7bb461dc_4 e = .met ↔ confirmed check_f05c7bb461dc_4 e :=
  met_iff check_f05c7bb461dc_4 e
example : tests check_f05c7bb461dc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十条（节选）　街道办事处应当按照精简、效能、便民原则，
多项原则分项复核
-/
def check_f05c7bb461dc_10 : Rule :=
  ⟨"街道办事处应当", "按照", "精简", "效能", ["便民"]⟩
theorem rule_f05c7bb461dc_10 (e : Evidence) :
    review check_f05c7bb461dc_10 e = .met ↔ confirmed check_f05c7bb461dc_10 e :=
  met_iff check_f05c7bb461dc_10 e
example : tests check_f05c7bb461dc_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三条（节选）　野生动物保护实行保护优先、规范利用、严格监管的原则，
多项原则分项复核
-/
def check_0c94c44f86b9_3 : Rule :=
  ⟨"野生动物保护", "实行", "保护优先", "规范利用", ["严格监管"]⟩
theorem rule_0c94c44f86b9_3 (e : Evidence) :
    review check_0c94c44f86b9_3 e = .met ↔ confirmed check_0c94c44f86b9_3 e :=
  met_iff check_0c94c44f86b9_3 e
example : tests check_0c94c44f86b9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第三条（节选）　度假区的建设与发展应当坚持科学规划、注重特色、保护优先、合理开发的原则，
多项原则分项复核
-/
def check_1be11c7ab170_3 : Rule :=
  ⟨"度假区的建设与发展应当", "坚持", "科学规划", "注重特色", ["保护优先", "合理开发"]⟩
theorem rule_1be11c7ab170_3 (e : Evidence) :
    review check_1be11c7ab170_3 e = .met ↔ confirmed check_1be11c7ab170_3 e :=
  met_iff check_1be11c7ab170_3 e
example : tests check_1be11c7ab170_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
