import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十二条（节选）　餐厨垃圾产生者将餐厨垃圾随意倾倒、抛洒、堆放至河道、雨水管道、污水排水管道、公共厕所和绿化带的，由县级以上人民政府市容环境卫生主管部门责令停止违法行为，
责令事项核对
-/
def check_bbb4d94bbf9f_22 : Rule := ⟨"餐厨垃圾产生者将餐厨垃圾随意倾倒、抛洒、堆放至河道、雨水管道、污水排水管道、公共厕所和绿化带的", "县级以上人民政府市容环境卫生主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_bbb4d94bbf9f_22 (e : Evidence) :
    review check_bbb4d94bbf9f_22 e = .matched ↔ matched check_bbb4d94bbf9f_22 e :=
  matched_iff check_bbb4d94bbf9f_22 e
example : tests check_bbb4d94bbf9f_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十五条（节选）　餐厨垃圾收集、运输单位运输餐厨垃圾过程中出现随意倾倒、遗撒、丢弃等现象的，由县级以上人民政府市容环境卫生主管部门责令停止违法行为，
责令事项核对
-/
def check_bbb4d94bbf9f_25 : Rule := ⟨"餐厨垃圾收集、运输单位运输餐厨垃圾过程中出现随意倾倒、遗撒、丢弃等现象的", "县级以上人民政府市容环境卫生主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_bbb4d94bbf9f_25 (e : Evidence) :
    review check_bbb4d94bbf9f_25 e = .matched ↔ matched check_bbb4d94bbf9f_25 e :=
  matched_iff check_bbb4d94bbf9f_25 e
example : tests check_bbb4d94bbf9f_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
