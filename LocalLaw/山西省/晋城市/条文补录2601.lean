import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十八条（节选）　未按照规划要求配套建设养老服务设施的，由市、县（市、区）人民政府相关部门责令停止建设；
责令事项核对
-/
def check_63739f6a5d7f_58 : Rule := ⟨"未按照规划要求配套建设养老服务设施的", "市、县（市、区）人民政府相关部门", "", .unmarked, "停止建设"⟩
theorem rule_63739f6a5d7f_58 (e : Evidence) :
    review check_63739f6a5d7f_58 e = .matched ↔ matched check_63739f6a5d7f_58 e :=
  matched_iff check_63739f6a5d7f_58 e
example : tests check_63739f6a5d7f_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第二十四条（节选）　违反本条例规定，未经批准擅自取水，或者未依照批准的取水许可规定条件取水的，由市、县（市、区）人民政府确定的行政部门责令停止违法行为，
责令事项核对
-/
def check_9391715c42a3_24 : Rule := ⟨"违反本条例规定，未经批准擅自取水，或者未依照批准的取水许可规定条件取水的", "市、县（市、区）人民政府确定的行政部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9391715c42a3_24 (e : Evidence) :
    review check_9391715c42a3_24 e = .matched ↔ matched check_9391715c42a3_24 e :=
  matched_iff check_9391715c42a3_24 e
example : tests check_9391715c42a3_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第四十二条（节选）　违反本条例第二十四条规定，擅自将公共停车场改作他用或者停止使用的，由停车管理主管部门责令限期改正；
限期指令核对
-/
def check_75f9b2eea2da_42 : Rule := ⟨"违反本条例第二十四条规定，擅自将公共停车场改作他用或者停止使用的", "停车管理主管部门", "", .deadline, "改正"⟩
theorem rule_75f9b2eea2da_42 (e : Evidence) :
    review check_75f9b2eea2da_42 e = .matched ↔ matched check_75f9b2eea2da_42 e :=
  matched_iff check_75f9b2eea2da_42 e
example : tests check_75f9b2eea2da_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五十二条（节选）　违反本条例第十九条规定，建设单位未按照标准配套建设生活垃圾分类设施的，由市、县（市、区）人民政府相关部门责令停止建设；
责令事项核对
-/
def check_f9da8cd4ec11_52 : Rule := ⟨"违反本条例第十九条规定，建设单位未按照标准配套建设生活垃圾分类设施的", "市、县（市、区）人民政府相关部门", "", .unmarked, "停止建设"⟩
theorem rule_f9da8cd4ec11_52 (e : Evidence) :
    review check_f9da8cd4ec11_52 e = .matched ↔ matched check_f9da8cd4ec11_52 e :=
  matched_iff check_f9da8cd4ec11_52 e
example : tests check_f9da8cd4ec11_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
