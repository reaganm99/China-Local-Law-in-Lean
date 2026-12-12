import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化和便利化原则，
多项原则分项复核
-/
def check_06d138934ef5_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化和便利化"]⟩
theorem rule_06d138934ef5_3 (e : Evidence) :
    review check_06d138934ef5_3 e = .met ↔ confirmed check_06d138934ef5_3 e :=
  met_iff check_06d138934ef5_3 e
example : tests check_06d138934ef5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第四条（节选）　机动车停车服务管理工作坚持政府主导、市场运作、科学规划、文明执法、高效便民的原则。
多项原则分项复核
-/
def check_93cc26c20709_4 : Rule :=
  ⟨"机动车停车服务管理工作", "坚持", "政府主导", "市场运作", ["科学规划", "文明执法", "高效便民"]⟩
theorem rule_93cc26c20709_4 (e : Evidence) :
    review check_93cc26c20709_4 e = .met ↔ confirmed check_93cc26c20709_4 e :=
  met_iff check_93cc26c20709_4 e
example : tests check_93cc26c20709_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三条（节选）　城市市容和环境卫生管理工作，坚持统一领导、分级负责、属地管理、部门联动、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_f98936faa82b_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作，", "坚持", "统一领导", "分级负责", ["属地管理", "部门联动", "公众参与和社会监督"]⟩
theorem rule_f98936faa82b_3 (e : Evidence) :
    review check_f98936faa82b_3 e = .met ↔ confirmed check_f98936faa82b_3 e :=
  met_iff check_f98936faa82b_3 e
example : tests check_f98936faa82b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第四条（节选）　建设工地扬尘污染防治工作坚持政府主导、部门监管、源头治理、属地管理、企业主体和损害担责的原则。
多项原则分项复核
-/
def check_a44181cdb2bd_4 : Rule :=
  ⟨"建设工地扬尘污染防治工作", "坚持", "政府主导", "部门监管", ["源头治理", "属地管理", "企业主体和损害担责"]⟩
theorem rule_a44181cdb2bd_4 (e : Evidence) :
    review check_a44181cdb2bd_4 e = .met ↔ confirmed check_a44181cdb2bd_4 e :=
  met_iff check_a44181cdb2bd_4 e
example : tests check_a44181cdb2bd_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
