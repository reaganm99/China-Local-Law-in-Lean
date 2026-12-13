import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十六条（节选）　森林防火期内，在林区从事烧灰积肥、烧田坎草等农业生产性用火，用火个人应当向村民委员会报告，由村民委员会统一向县级人民政府或者其委托的林业行政主管部门、乡人民政府申请办理生产用火许可。
明列经办方与办理记录
-/
def check_d5c92af4539d_16 : Rule :=
  ⟨"森林防火期内，在林区从事烧灰积肥、烧田坎草等农业生产性用火，用火个人应当向村民委员会报告，", "村民委员会", .listed, "统一向县级人民政府或者其委托的林业行政主管部门、乡人民政府申请办理生产用火许可"⟩
theorem rule_d5c92af4539d_16 (e : Evidence) :
    recorded check_d5c92af4539d_16 e = true ↔ e.inScope check_d5c92af4539d_16.context = true ∧
      e.sameMatter = true ∧ required check_d5c92af4539d_16 e :=
  recorded_iff check_d5c92af4539d_16 e
example : tests check_d5c92af4539d_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第十二条（节选）　从事网络餐饮的小餐饮店，应当逐步实现以视频形式在网络订餐第三方平台实时公开食品加工制作过程，具体办法由省市场监督管理部门规定。
明列经办方与办理记录
-/
def check_e8f2963ffbec_12 : Rule :=
  ⟨"从事网络餐饮的小餐饮店，应当逐步实现以视频形式在网络订餐第三方平台实时公开食品加工制作过程，具体办法", "省市场监督管理部门", .listed, "规定"⟩
theorem rule_e8f2963ffbec_12 (e : Evidence) :
    recorded check_e8f2963ffbec_12 e = true ↔ e.inScope check_e8f2963ffbec_12.context = true ∧
      e.sameMatter = true ∧ required check_e8f2963ffbec_12 e :=
  recorded_iff check_e8f2963ffbec_12 e
example : tests check_e8f2963ffbec_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
