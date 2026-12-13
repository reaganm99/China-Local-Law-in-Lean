import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第三十五条（节选）　港澳台同胞、华侨、外国人士的殡葬活动，按国家有关规定管理。
明列依据与办理记录核对
-/
def check_dca72305f2b7_35 : Rule :=
  ⟨"港澳台同胞、华侨、外国人士的殡葬活动，", .record, .rule, "按国家有关规定", "管理"⟩
theorem rule_dca72305f2b7_35 (e : Evidence) :
    review check_dca72305f2b7_35 e = .matched ↔ confirmed check_dca72305f2b7_35 e :=
  matched_iff check_dca72305f2b7_35 e
example : tests check_dca72305f2b7_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十一条（节选）　县级水资源综合规划由本级人民政府水行政主管部门按照职责权限，会同有关部门依据市水资源综合规划编制，
明列依据与办理记录核对
-/
def check_c434f227a4e4_11 : Rule :=
  ⟨"县级水资源综合规划由本级人民政府水行政主管部门", .record, .division, "按照职责权限", "会同有关部门依据市水资源综合规划编制"⟩
theorem rule_c434f227a4e4_11 (e : Evidence) :
    review check_c434f227a4e4_11 e = .matched ↔ confirmed check_c434f227a4e4_11 e :=
  matched_iff check_c434f227a4e4_11 e
example : tests check_c434f227a4e4_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第三十一条（节选）　建设、购买、运行绿色建筑按照国家和河北省有关规定，享受因墙体保温增加的建筑面积不计入房屋不动产登记面积、容积率奖励等优惠政策。
明列依据与办理记录核对
-/
def check_28825b784aff_31 : Rule :=
  ⟨"建设、购买、运行绿色建筑", .record, .rule, "按照国家和河北省有关规定", "享受因墙体保温增加的建筑面积不计入房屋不动产登记面积、容积率奖励等优惠政策"⟩
theorem rule_28825b784aff_31 (e : Evidence) :
    review check_28825b784aff_31 e = .matched ↔ confirmed check_28825b784aff_31 e :=
  matched_iff check_28825b784aff_31 e
example : tests check_28825b784aff_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
