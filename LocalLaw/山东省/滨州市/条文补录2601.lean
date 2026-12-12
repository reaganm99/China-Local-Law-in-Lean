import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第二十三条（节选）　违反本条例第二十条规定，擅自设置、撤除、占用城区道路路沿石至两侧合法建筑物之间区域的停车泊位或者设置地桩、地锁以及其他停车障碍的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_7656ce213235_23 : Rule := ⟨"违反本条例第二十条规定，擅自设置、撤除、占用城区道路路沿石至两侧合法建筑物之间区域的停车泊位或者设置地桩、地锁以及其他停车障碍的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_7656ce213235_23 (e : Evidence) :
    review check_7656ce213235_23 e = .matched ↔ matched check_7656ce213235_23 e :=
  matched_iff check_7656ce213235_23 e
example : tests check_7656ce213235_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三十六条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由市、县（市、区）人民政府城市管理部门责令停止建设；
责令事项核对
-/
def check_6b1adc7dcc75_36 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "市、县（市、区）人民政府城市管理部门", "", .unmarked, "停止建设"⟩
theorem rule_6b1adc7dcc75_36 (e : Evidence) :
    review check_6b1adc7dcc75_36 e = .matched ↔ matched check_6b1adc7dcc75_36 e :=
  matched_iff check_6b1adc7dcc75_36 e
example : tests check_6b1adc7dcc75_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十七条（节选）　违反本条例第十一条规定，建设单位或者个人未经批准在划定的保护范围和建设控制地带内擅自进行新建、改建或者扩建建筑物、构筑物等与保护无关的其他工程建设的，由市、县（区）文物行政部门责令改正，
责令事项核对
-/
def check_c429629f25af_27 : Rule := ⟨"违反本条例第十一条规定，建设单位或者个人未经批准在划定的保护范围和建设控制地带内擅自进行新建、改建或者扩建建筑物、构筑物等与保护无关的其他工程建设的", "市、县（区）文物行政部门", "", .unmarked, "改正"⟩
theorem rule_c429629f25af_27 (e : Evidence) :
    review check_c429629f25af_27 e = .matched ↔ matched check_c429629f25af_27 e :=
  matched_iff check_c429629f25af_27 e
example : tests check_c429629f25af_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
