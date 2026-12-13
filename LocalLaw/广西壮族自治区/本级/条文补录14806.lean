import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十八条（节选）　企业因职工方协商代表履行职责而扣发、降低其工资、福利的，由县级以上人民政府人力资源和社会保障部门责令限期支付扣发、降低的工资、福利；
明示承办与办理环节
-/
def check_666f3d3ea3ae_48 : Rule :=
  ⟨"企业因职工方协商代表履行职责而扣发、降低其工资、福利的，", false, .department, "县级以上人民政府人力资源和社会保障部门", .order, "责令限期支付扣发、降低的工资、福利"⟩
theorem rule_666f3d3ea3ae_48 (e : Evidence) :
    review check_666f3d3ea3ae_48 e = .matched ↔ confirmed check_666f3d3ea3ae_48 e :=
  matched_iff check_666f3d3ea3ae_48 e
example : tests check_666f3d3ea3ae_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十二条（节选）　食品小作坊、小餐饮在一年内累计三次因违反本条例规定受到吊销登记证以外处罚的，由市场监督管理部门责令停产停业直至吊销登记证。
明示承办与办理环节
-/
def check_a5651f64cedf_42 : Rule :=
  ⟨"食品小作坊、小餐饮在一年内累计三次因违反本条例规定受到吊销登记证以外处罚的，", false, .department, "市场监督管理部门", .order, "责令停产停业直至吊销登记证"⟩
theorem rule_a5651f64cedf_42 (e : Evidence) :
    review check_a5651f64cedf_42 e = .matched ↔ confirmed check_a5651f64cedf_42 e :=
  matched_iff check_a5651f64cedf_42 e
example : tests check_a5651f64cedf_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
