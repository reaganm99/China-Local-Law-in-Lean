import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三条（节选）　物业管理应当坚持业主自治与专业服务相结合、属地管理与行业管理相结合，遵循公开公平、诚实信用、市场竞争、依法管理的原则。
多项原则分项复核
-/
def check_fce4f4cb8ec2_3 : Rule :=
  ⟨"物业管理应当坚持业主自治与专业服务相结合、属地管理与行业管理相结合，", "遵循", "公开公平", "诚实信用", ["市场竞争", "依法管理"]⟩
theorem rule_fce4f4cb8ec2_3 (e : Evidence) :
    review check_fce4f4cb8ec2_3 e = .met ↔ confirmed check_fce4f4cb8ec2_3 e :=
  met_iff check_fce4f4cb8ec2_3 e
example : tests check_fce4f4cb8ec2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第四条（节选）　政府鼓励、支持单位和个人投资、捐资建设和经营农村居民饮水安全工程，按照谁投资、谁所有、谁受益、谁负担的原则，
多项原则分项复核
-/
def check_fa45f9e20bd7_4 : Rule :=
  ⟨"政府鼓励、支持单位和个人投资、捐资建设和经营农村居民饮水安全工程，", "按照", "谁投资", "谁所有", ["谁受益", "谁负担"]⟩
theorem rule_fa45f9e20bd7_4 (e : Evidence) :
    review check_fa45f9e20bd7_4 e = .met ↔ confirmed check_fa45f9e20bd7_4 e :=
  met_iff check_fa45f9e20bd7_4 e
example : tests check_fa45f9e20bd7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
