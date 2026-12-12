import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第三十五条（节选）　违反本条例第十六条规定，旅行社未向旅游者提供本市旅游行业组织发布的旅游产品和服务诚信指导价的，由市、旗县区人民政府文化和旅游主管部门责令改正；
责令事项核对
-/
def check_d778c271d5ab_35 : Rule := ⟨"违反本条例第十六条规定，旅行社未向旅游者提供本市旅游行业组织发布的旅游产品和服务诚信指导价的", "市、旗县区人民政府文化和旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_d778c271d5ab_35 (e : Evidence) :
    review check_d778c271d5ab_35 e = .matched ↔ matched check_d778c271d5ab_35 e :=
  matched_iff check_d778c271d5ab_35 e
example : tests check_d778c271d5ab_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
