import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十六条（节选）　违反本办法第十条规定，预拌混凝土、预拌砂浆以及水泥制品生产企业使用袋装水泥的，由商务行政主管部门责令改正，
责令事项核对
-/
def check_a452a06586d9_16 : Rule := ⟨"违反本办法第十条规定，预拌混凝土、预拌砂浆以及水泥制品生产企业使用袋装水泥的", "商务行政主管部门", "", .unmarked, "改正"⟩
theorem rule_a452a06586d9_16 (e : Evidence) :
    review check_a452a06586d9_16 e = .matched ↔ matched check_a452a06586d9_16 e :=
  matched_iff check_a452a06586d9_16 e
example : tests check_a452a06586d9_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第四十条（节选）　违反本条例规定，建设单位对不符合民用建筑节能强制性标准的建筑项目出具竣工验收合格报告的，由住房城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_9dc7230bb69a_40 : Rule := ⟨"违反本条例规定，建设单位对不符合民用建筑节能强制性标准的建筑项目出具竣工验收合格报告的", "住房城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_9dc7230bb69a_40 (e : Evidence) :
    review check_9dc7230bb69a_40 e = .matched ↔ matched check_9dc7230bb69a_40 e :=
  matched_iff check_9dc7230bb69a_40 e
example : tests check_9dc7230bb69a_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第四十二条（节选）　违反本条例规定，施工单位未按照民用建筑节能强制性标准进行施工的，由住房城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_9dc7230bb69a_42 : Rule := ⟨"违反本条例规定，施工单位未按照民用建筑节能强制性标准进行施工的", "住房城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_9dc7230bb69a_42 (e : Evidence) :
    review check_9dc7230bb69a_42 e = .matched ↔ matched check_9dc7230bb69a_42 e :=
  matched_iff check_9dc7230bb69a_42 e
example : tests check_9dc7230bb69a_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第五十条（节选）　违反本条例第二十二条、第二十六条规定的，由环境保护主管部门责令停止违法行为，
责令事项核对
-/
def check_dc53312064fc_50 : Rule := ⟨"违反本条例第二十二条、第二十六条规定的", "环境保护主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_dc53312064fc_50 (e : Evidence) :
    review check_dc53312064fc_50 e = .matched ↔ matched check_dc53312064fc_50 e :=
  matched_iff check_dc53312064fc_50 e
example : tests check_dc53312064fc_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
