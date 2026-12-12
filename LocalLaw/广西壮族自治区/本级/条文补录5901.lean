import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第三条（节选）　生态文明建设应当坚持和加强中国共产党的全面领导，完整准确全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，坚持节约优先、保护优先、自然恢复为主的方针，坚持人与自然和谐共生、绿水青山就是金山银山、良好生态环境是最普惠的民生福祉、山水林田湖草海湿地一体化保护和系统治理、用最严格制度最严密法治保护生态环境的原则，
多项原则分项复核
-/
def check_d8d4949f1a9a_3 : Rule :=
  ⟨"生态文明建设应当坚持和加强中国共产党的全面领导，完整准确全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，坚持节约优先、保护优先、自然恢复为主的方针，", "坚持", "人与自然和谐共生", "绿水青山就是金山银山", ["良好生态环境是最普惠的民生福祉", "山水林田湖草海湿地一体化保护和系统治理", "用最严格制度最严密法治保护生态环境"]⟩
theorem rule_d8d4949f1a9a_3 (e : Evidence) :
    review check_d8d4949f1a9a_3 e = .met ↔ confirmed check_d8d4949f1a9a_3 e :=
  met_iff check_d8d4949f1a9a_3 e
example : tests check_d8d4949f1a9a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第三条（节选）　食品安全工作实行预防为主、风险管理、全程控制、属地监管、部门协作、社会共治的原则，
多项原则分项复核
-/
def check_17b6ffb4d880_3 : Rule :=
  ⟨"食品安全工作", "实行", "预防为主", "风险管理", ["全程控制", "属地监管", "部门协作", "社会共治"]⟩
theorem rule_17b6ffb4d880_3 (e : Evidence) :
    review check_17b6ffb4d880_3 e = .met ↔ confirmed check_17b6ffb4d880_3 e :=
  met_iff check_17b6ffb4d880_3 e
example : tests check_17b6ffb4d880_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
