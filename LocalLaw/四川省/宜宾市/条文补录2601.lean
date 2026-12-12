import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二十八条（节选）　违反本条例第二十条规定，擅自将按照规划建成的建筑物配建停车场、城镇公共停车场等机动车停车设施停止使用或者挪作他用的，由自然资源规划部门责令限期改正；
限期指令核对
-/
def check_2cebf5a3fb07_28 : Rule := ⟨"违反本条例第二十条规定，擅自将按照规划建成的建筑物配建停车场、城镇公共停车场等机动车停车设施停止使用或者挪作他用的", "自然资源规划部门", "", .deadline, "改正"⟩
theorem rule_2cebf5a3fb07_28 (e : Evidence) :
    review check_2cebf5a3fb07_28 e = .matched ↔ matched check_2cebf5a3fb07_28 e :=
  matched_iff check_2cebf5a3fb07_28 e
example : tests check_2cebf5a3fb07_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四十三条（节选）　违反本条例规定，公民、法人和其他组织在申请进入名录的过程中弄虚作假的，由文化旅游主管部门责令改正，
责令事项核对
-/
def check_bfd71880517c_43 : Rule := ⟨"违反本条例规定，公民、法人和其他组织在申请进入名录的过程中弄虚作假的", "文化旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_bfd71880517c_43 (e : Evidence) :
    review check_bfd71880517c_43 e = .matched ↔ matched check_bfd71880517c_43 e :=
  matched_iff check_bfd71880517c_43 e
example : tests check_bfd71880517c_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第三十三条（节选）　违反本条例第十八条规定的，由有关行政主管部门责令改正，
责令事项核对
-/
def check_17c773133541_33 : Rule := ⟨"违反本条例第十八条规定的", "有关行政主管部门", "", .unmarked, "改正"⟩
theorem rule_17c773133541_33 (e : Evidence) :
    review check_17c773133541_33 e = .matched ↔ matched check_17c773133541_33 e :=
  matched_iff check_17c773133541_33 e
example : tests check_17c773133541_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第四十七条（节选）　违反本条例第三十四条第一项规定，采取拉客、揽客方式兜售商品或者提供服务的，由蜀南竹海风景名胜区管理机构责令停止违法行为；
责令事项核对
-/
def check_f07a1a038f03_47 : Rule := ⟨"违反本条例第三十四条第一项规定，采取拉客、揽客方式兜售商品或者提供服务的", "蜀南竹海风景名胜区管理机构", "", .unmarked, "停止违法行为"⟩
theorem rule_f07a1a038f03_47 (e : Evidence) :
    review check_f07a1a038f03_47 e = .matched ↔ matched check_f07a1a038f03_47 e :=
  matched_iff check_f07a1a038f03_47 e
example : tests check_f07a1a038f03_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
