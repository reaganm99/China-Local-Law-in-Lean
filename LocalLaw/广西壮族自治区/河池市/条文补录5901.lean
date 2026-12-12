import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第六条（节选）　建筑垃圾处置实行减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
多项原则分项复核
-/
def check_409349986b61_6 : Rule :=
  ⟨"建筑垃圾处置", "实行", "减量化", "资源化", ["无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_409349986b61_6 (e : Evidence) :
    review check_409349986b61_6 e = .met ↔ confirmed check_409349986b61_6 e :=
  met_iff check_409349986b61_6 e
example : tests check_409349986b61_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第四条（节选）　天然优质饮用水资源保护实行统一规划、保护优先、科学管理、合理开发的原则。
多项原则分项复核
-/
def check_74554da5cc20_4 : Rule :=
  ⟨"天然优质饮用水资源保护", "实行", "统一规划", "保护优先", ["科学管理", "合理开发"]⟩
theorem rule_74554da5cc20_4 (e : Evidence) :
    review check_74554da5cc20_4 e = .met ↔ confirmed check_74554da5cc20_4 e :=
  met_iff check_74554da5cc20_4 e
example : tests check_74554da5cc20_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第十一条（节选）　因保护与利用天然优质饮用水资源损害公民、法人或者其他组织的合法权益的，按照谁开发谁保护、谁受益谁补偿的原则，
并列原则分项复核
-/
def check_74554da5cc20_11 : Rule :=
  ⟨"因保护与利用天然优质饮用水资源损害公民、法人或者其他组织的合法权益的，", "按照", "谁开发谁保护", "谁受益谁补偿", []⟩
theorem rule_74554da5cc20_11 (e : Evidence) :
    review check_74554da5cc20_11 e = .met ↔ confirmed check_74554da5cc20_11 e :=
  met_iff check_74554da5cc20_11 e
example : tests check_74554da5cc20_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第七十条（节选）　常务委员会根据立法工作需要，按照专业门类健全、知识结构合理、人员规模适度的原则，
多项原则分项复核
-/
def check_905f717b5231_70 : Rule :=
  ⟨"常务委员会根据立法工作需要，", "按照", "专业门类健全", "知识结构合理", ["人员规模适度"]⟩
theorem rule_905f717b5231_70 (e : Evidence) :
    review check_905f717b5231_70 e = .met ↔ confirmed check_905f717b5231_70 e :=
  met_iff check_905f717b5231_70 e
example : tests check_905f717b5231_70 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第三条（节选）　红色文化遗址的保护坚持保护为主、合理利用、属地管理的原则，
多项原则分项复核
-/
def check_53e49207fe77_3 : Rule :=
  ⟨"红色文化遗址的保护", "坚持", "保护为主", "合理利用", ["属地管理"]⟩
theorem rule_53e49207fe77_3 (e : Evidence) :
    review check_53e49207fe77_3 e = .met ↔ confirmed check_53e49207fe77_3 e :=
  met_iff check_53e49207fe77_3 e
example : tests check_53e49207fe77_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第五条（节选）　违法建设防控和查处坚持统一领导、分级负责、防控为主、依法处置、严格追责、综合治理的原则。
多项原则分项复核
-/
def check_1160d2022599_5 : Rule :=
  ⟨"违法建设防控和查处", "坚持", "统一领导", "分级负责", ["防控为主", "依法处置", "严格追责", "综合治理"]⟩
theorem rule_1160d2022599_5 (e : Evidence) :
    review check_1160d2022599_5 e = .met ↔ confirmed check_1160d2022599_5 e :=
  met_iff check_1160d2022599_5 e
example : tests check_1160d2022599_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
