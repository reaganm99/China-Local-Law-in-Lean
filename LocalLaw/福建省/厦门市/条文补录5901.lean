import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十三条（节选）　市人民政府遵循公开、公平、公正和公共利益优先的原则，
多项原则分项复核
-/
def check_d60bbb56fa37_43 : Rule :=
  ⟨"市人民政府", "遵循", "公开", "公平", ["公正和公共利益优先"]⟩
theorem rule_d60bbb56fa37_43 (e : Evidence) :
    review check_d60bbb56fa37_43 e = .met ↔ confirmed check_d60bbb56fa37_43 e :=
  met_iff check_d60bbb56fa37_43 e
example : tests check_d60bbb56fa37_43 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十一条（节选）　城市排水设施建设实行雨污分流制度，遵循排渍、减污、分流、净化、再用和集中处理的原则。
多项原则分项复核
-/
def check_18b1a9e58074_31 : Rule :=
  ⟨"城市排水设施建设实行雨污分流制度，", "遵循", "排渍", "减污", ["分流", "净化", "再用和集中处理"]⟩
theorem rule_18b1a9e58074_31 (e : Evidence) :
    review check_18b1a9e58074_31 e = .met ↔ confirmed check_18b1a9e58074_31 e :=
  met_iff check_18b1a9e58074_31 e
example : tests check_18b1a9e58074_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第四条（节选）　无居民海岛管理实行统一规划、综合管理和保护为主、严格限制利用的原则。
多项原则分项复核
-/
def check_43da844c8fe7_4 : Rule :=
  ⟨"无居民海岛管理", "实行", "统一规划", "综合管理和保护为主", ["严格限制利用"]⟩
theorem rule_43da844c8fe7_4 (e : Evidence) :
    review check_43da844c8fe7_4 e = .met ↔ confirmed check_43da844c8fe7_4 e :=
  met_iff check_43da844c8fe7_4 e
example : tests check_43da844c8fe7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
