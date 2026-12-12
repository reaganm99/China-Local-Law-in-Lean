import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第三条（节选）　井盐历史文化保护遵循保护为主、抢救第一、合理利用、加强管理的原则。
多项原则分项复核
-/
def check_15d61d2c412f_3 : Rule :=
  ⟨"井盐历史文化保护", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_15d61d2c412f_3 (e : Evidence) :
    review check_15d61d2c412f_3 e = .met ↔ confirmed check_15d61d2c412f_3 e :=
  met_iff check_15d61d2c412f_3 e
example : tests check_15d61d2c412f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第四条（节选）　恐龙地质遗迹保护遵循分级负责、分类管理、重点保护、科研优先、合理利用的原则。
多项原则分项复核
-/
def check_270f8c71081a_4 : Rule :=
  ⟨"恐龙地质遗迹保护", "遵循", "分级负责", "分类管理", ["重点保护", "科研优先", "合理利用"]⟩
theorem rule_270f8c71081a_4 (e : Evidence) :
    review check_270f8c71081a_4 e = .met ↔ confirmed check_270f8c71081a_4 e :=
  met_iff check_270f8c71081a_4 e
example : tests check_270f8c71081a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第九条（节选）　物业服务区域的划分，应当以建设用地规划许可证确定的红线图范围为基础，按照权属明确、有利于物业管理的原则，
并列原则分项复核
-/
def check_7e556fc8ed1b_9 : Rule :=
  ⟨"物业服务区域的划分，应当以建设用地规划许可证确定的红线图范围为基础，", "按照", "权属明确", "有利于物业管理", []⟩
theorem rule_7e556fc8ed1b_9 (e : Evidence) :
    review check_7e556fc8ed1b_9 e = .met ↔ confirmed check_7e556fc8ed1b_9 e :=
  met_iff check_7e556fc8ed1b_9 e
example : tests check_7e556fc8ed1b_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第三条（节选）　集中式饮用水水源地保护管理遵循保护优先、科学规划、综合治理、属地管理的原则。
多项原则分项复核
-/
def check_82603b88909e_3 : Rule :=
  ⟨"集中式饮用水水源地保护管理", "遵循", "保护优先", "科学规划", ["综合治理", "属地管理"]⟩
theorem rule_82603b88909e_3 (e : Evidence) :
    review check_82603b88909e_3 e = .met ↔ confirmed check_82603b88909e_3 e :=
  met_iff check_82603b88909e_3 e
example : tests check_82603b88909e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
