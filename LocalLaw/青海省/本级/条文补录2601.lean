import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十一条（节选）　违反本条例规定，擅自预售商品房的，由县级以上人民政府房产行政主管部门责令停止违法行为，
责令事项核对
-/
def check_fbe7b8f32a14_41 : Rule := ⟨"违反本条例规定，擅自预售商品房的", "县级以上人民政府房产行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_fbe7b8f32a14_41 (e : Evidence) :
    review check_fbe7b8f32a14_41 e = .matched ↔ matched check_fbe7b8f32a14_41 e :=
  matched_iff check_fbe7b8f32a14_41 e
example : tests check_fbe7b8f32a14_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十六条（节选）　矿长、主管安全生产的副矿长和特种作业人员未取得资格证书上岗的，由安全生产监督管理部门责令限期改正；
限期指令核对
-/
def check_92ee84967417_36 : Rule := ⟨"矿长、主管安全生产的副矿长和特种作业人员未取得资格证书上岗的", "安全生产监督管理部门", "", .deadline, "改正"⟩
theorem rule_92ee84967417_36 (e : Evidence) :
    review check_92ee84967417_36 e = .matched ↔ matched check_92ee84967417_36 e :=
  matched_iff check_92ee84967417_36 e
example : tests check_92ee84967417_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十七条（节选）　矿山建设工程安全设施的设计未经批准擅自施工的，由矿山企业的主管部门责令停止施工；
责令事项核对
-/
def check_92ee84967417_37 : Rule := ⟨"矿山建设工程安全设施的设计未经批准擅自施工的", "矿山企业的主管部门", "", .unmarked, "停止施工"⟩
theorem rule_92ee84967417_37 (e : Evidence) :
    review check_92ee84967417_37 e = .matched ↔ matched check_92ee84967417_37 e :=
  matched_iff check_92ee84967417_37 e
example : tests check_92ee84967417_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第二十四条（节选）　违反本条例规定，未经国家安全机关许可开展建设活动的，由国家安全机关责令改正，
责令事项核对
-/
def check_74002ef5e9ea_24 : Rule := ⟨"违反本条例规定，未经国家安全机关许可开展建设活动的", "国家安全机关", "", .unmarked, "改正"⟩
theorem rule_74002ef5e9ea_24 (e : Evidence) :
    review check_74002ef5e9ea_24 e = .matched ↔ matched check_74002ef5e9ea_24 e :=
  matched_iff check_74002ef5e9ea_24 e
example : tests check_74002ef5e9ea_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
