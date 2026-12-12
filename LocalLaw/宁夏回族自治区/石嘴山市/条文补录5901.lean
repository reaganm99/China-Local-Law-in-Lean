import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第四条（节选）　停车管理坚持政府统筹、科学规划、便民利民、安全高效的原则。
多项原则分项复核
-/
def check_7678dc79ca7b_4 : Rule :=
  ⟨"停车管理", "坚持", "政府统筹", "科学规划", ["便民利民", "安全高效"]⟩
theorem rule_7678dc79ca7b_4 (e : Evidence) :
    review check_7678dc79ca7b_4 e = .met ↔ confirmed check_7678dc79ca7b_4 e :=
  met_iff check_7678dc79ca7b_4 e
example : tests check_7678dc79ca7b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第四条（节选）　工业固体废物污染环境防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责，遵循减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_5a84f254ab96_4 : Rule :=
  ⟨"工业固体废物污染环境防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责，", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_5a84f254ab96_4 (e : Evidence) :
    review check_5a84f254ab96_4 e = .met ↔ confirmed check_5a84f254ab96_4 e :=
  met_iff check_5a84f254ab96_4 e
example : tests check_5a84f254ab96_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三条（节选）　市容和环境卫生工作，坚持人民城市人民建，人民城市为人民，实行统一领导、分级负责、属地管理、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_049b5ff1637b_3 : Rule :=
  ⟨"市容和环境卫生工作，坚持人民城市人民建，人民城市为人民，", "实行", "统一领导", "分级负责", ["属地管理", "公众参与和社会监督"]⟩
theorem rule_049b5ff1637b_3 (e : Evidence) :
    review check_049b5ff1637b_3 e = .met ↔ confirmed check_049b5ff1637b_3 e :=
  met_iff check_049b5ff1637b_3 e
example : tests check_049b5ff1637b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三十八条（节选）　垃圾等废弃物应当分类处置，坚持减量化、无害化、循环利用的原则。
多项原则分项复核
-/
def check_049b5ff1637b_38 : Rule :=
  ⟨"垃圾等废弃物应当分类处置，", "坚持", "减量化", "无害化", ["循环利用"]⟩
theorem rule_049b5ff1637b_38 (e : Evidence) :
    review check_049b5ff1637b_38 e = .met ↔ confirmed check_049b5ff1637b_38 e :=
  met_iff check_049b5ff1637b_38 e
example : tests check_049b5ff1637b_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
