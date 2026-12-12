import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十九条（节选）　违反本条例第十七条第二、三款规定，招牌破旧、图文破损、污渍明显，招牌所有人不及时清洁、修复、更换的，在城市主要街道、重点区域设置可移动的户外落地招牌的，由市容和环境卫生行政主管部门责令改正。
责令事项核对
-/
def check_3a2a65458642_29 : Rule := ⟨"违反本条例第十七条第二、三款规定，招牌破旧、图文破损、污渍明显，招牌所有人不及时清洁、修复、更换的，在城市主要街道、重点区域设置可移动的户外落地招牌的", "市容和环境卫生行政主管部门", "", .unmarked, "改正"⟩
theorem rule_3a2a65458642_29 (e : Evidence) :
    review check_3a2a65458642_29 e = .matched ↔ matched check_3a2a65458642_29 e :=
  matched_iff check_3a2a65458642_29 e
example : tests check_3a2a65458642_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
