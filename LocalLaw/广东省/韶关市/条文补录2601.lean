import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十四条（节选）　违反本条例第十九条规定未依法取得建设工程规划许可证、乡村建设规划许可证、未按照规划许可证许可的内容建房的，由有关部门依法责令停止建设，
责令事项核对
-/
def check_3b9c2e28eaf3_34 : Rule := ⟨"违反本条例第十九条规定未依法取得建设工程规划许可证、乡村建设规划许可证、未按照规划许可证许可的内容建房的", "有关部门", "依法", .unmarked, "停止建设"⟩
theorem rule_3b9c2e28eaf3_34 (e : Evidence) :
    review check_3b9c2e28eaf3_34 e = .matched ↔ matched check_3b9c2e28eaf3_34 e :=
  matched_iff check_3b9c2e28eaf3_34 e
example : tests check_3b9c2e28eaf3_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第三十六条（节选）　违反本条例第十九条规定未经核准擅自设立建筑垃圾消纳场的，由环境卫生行政主管部门责令改正，
责令事项核对
-/
def check_48c968b262ab_36 : Rule := ⟨"违反本条例第十九条规定未经核准擅自设立建筑垃圾消纳场的", "环境卫生行政主管部门", "", .unmarked, "改正"⟩
theorem rule_48c968b262ab_36 (e : Evidence) :
    review check_48c968b262ab_36 e = .matched ↔ matched check_48c968b262ab_36 e :=
  matched_iff check_48c968b262ab_36 e
example : tests check_48c968b262ab_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十六条（节选）　违反本条例第二十五条规定，造成红色资源有损毁危险的，由市、县（市、区）人民政府有关主管部门责令改正。
责令事项核对
-/
def check_6ed8869a1378_36 : Rule := ⟨"违反本条例第二十五条规定，造成红色资源有损毁危险的", "市、县（市、区）人民政府有关主管部门", "", .unmarked, "改正"⟩
theorem rule_6ed8869a1378_36 (e : Evidence) :
    review check_6ed8869a1378_36 e = .matched ↔ matched check_6ed8869a1378_36 e :=
  matched_iff check_6ed8869a1378_36 e
example : tests check_6ed8869a1378_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
