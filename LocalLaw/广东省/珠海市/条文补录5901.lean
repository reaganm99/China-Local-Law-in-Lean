import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第三条（节选）　本市与中山市、江门市固体废物污染协同防治坚持减量化、资源化、无害化和污染担责原则，
多项原则分项复核
-/
def check_03ce6f31901d_3 : Rule :=
  ⟨"本市与中山市、江门市固体废物污染协同防治", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_03ce6f31901d_3 (e : Evidence) :
    review check_03ce6f31901d_3 e = .met ↔ confirmed check_03ce6f31901d_3 e :=
  met_iff check_03ce6f31901d_3 e
example : tests check_03ce6f31901d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第四条（节选）　本市地下管线管理实行统一规划、协调管理、节约资源、信息共享、保障安全的原则。
多项原则分项复核
-/
def check_e5f1db6603dc_4 : Rule :=
  ⟨"本市地下管线管理", "实行", "统一规划", "协调管理", ["节约资源", "信息共享", "保障安全"]⟩
theorem rule_e5f1db6603dc_4 (e : Evidence) :
    review check_e5f1db6603dc_4 e = .met ↔ confirmed check_e5f1db6603dc_4 e :=
  met_iff check_e5f1db6603dc_4 e
example : tests check_e5f1db6603dc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第三条（节选）　大型活动的安全工作，坚持安全第一、预防为主的方针，坚持承办者负责、政府监管的原则。
并列原则分项复核
-/
def check_c0a529df17ad_3 : Rule :=
  ⟨"大型活动的安全工作，坚持安全第一、预防为主的方针，", "坚持", "承办者负责", "政府监管", []⟩
theorem rule_c0a529df17ad_3 (e : Evidence) :
    review check_c0a529df17ad_3 e = .met ↔ confirmed check_c0a529df17ad_3 e :=
  met_iff check_c0a529df17ad_3 e
example : tests check_c0a529df17ad_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
