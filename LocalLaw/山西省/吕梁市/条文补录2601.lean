import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第三十四条（节选）　违反本条例规定，建设单位未按照批准的建筑物配建停车设施设计方案进行建设的，由规划和自然资源管理部门责令停止建设；
责令事项核对
-/
def check_c0ab153d938a_34 : Rule := ⟨"违反本条例规定，建设单位未按照批准的建筑物配建停车设施设计方案进行建设的", "规划和自然资源管理部门", "", .unmarked, "停止建设"⟩
theorem rule_c0ab153d938a_34 (e : Evidence) :
    review check_c0ab153d938a_34 e = .matched ↔ matched check_c0ab153d938a_34 e :=
  matched_iff check_c0ab153d938a_34 e
example : tests check_c0ab153d938a_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第三十七条（节选）　违反本条例规定，擅自占用公共停车设施和路内停车泊位从事其他活动的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_c0ab153d938a_37 : Rule := ⟨"违反本条例规定，擅自占用公共停车设施和路内停车泊位从事其他活动的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_c0ab153d938a_37 (e : Evidence) :
    review check_c0ab153d938a_37 e = .matched ↔ matched check_c0ab153d938a_37 e :=
  matched_iff check_c0ab153d938a_37 e
example : tests check_c0ab153d938a_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第三十一条（节选）　违反本条例规定，建设单位未按照批准的绿化工程设计方案进行建设的，由规划和自然资源管理部门责令停止建设；
责令事项核对
-/
def check_a7dab256e405_31 : Rule := ⟨"违反本条例规定，建设单位未按照批准的绿化工程设计方案进行建设的", "规划和自然资源管理部门", "", .unmarked, "停止建设"⟩
theorem rule_a7dab256e405_31 (e : Evidence) :
    review check_a7dab256e405_31 e = .matched ↔ matched check_a7dab256e405_31 e :=
  matched_iff check_a7dab256e405_31 e
example : tests check_a7dab256e405_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十九条（节选）　违反本条例规定，以临时更换机动车污染控制装置等弄虚作假的方式使机动车通过排放检验，或者破坏车载排放诊断系统的，由县级以上人民政府环境保护主管部门责令改正，
责令事项核对
-/
def check_5b4100ec8d2b_29 : Rule := ⟨"违反本条例规定，以临时更换机动车污染控制装置等弄虚作假的方式使机动车通过排放检验，或者破坏车载排放诊断系统的", "县级以上人民政府环境保护主管部门", "", .unmarked, "改正"⟩
theorem rule_5b4100ec8d2b_29 (e : Evidence) :
    review check_5b4100ec8d2b_29 e = .matched ↔ matched check_5b4100ec8d2b_29 e :=
  matched_iff check_5b4100ec8d2b_29 e
example : tests check_5b4100ec8d2b_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
