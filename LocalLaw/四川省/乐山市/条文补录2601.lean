import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三十七条（节选）　未按照批准内容从事建设活动的，由市城市行政管理执法部门责令停止建设；
责令事项核对
-/
def check_97f6520b1cbd_37 : Rule := ⟨"未按照批准内容从事建设活动的", "市城市行政管理执法部门", "", .unmarked, "停止建设"⟩
theorem rule_97f6520b1cbd_37 (e : Evidence) :
    review check_97f6520b1cbd_37 e = .matched ↔ matched check_97f6520b1cbd_37 e :=
  matched_iff check_97f6520b1cbd_37 e
example : tests check_97f6520b1cbd_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第二十三条（节选）　违反本条例第二十一条规定，擅自挖掘、拆除、改动、侵占、损毁海绵城市设施及其配套监测设备的，由住房城乡建设主管部门责令限期改正，
限期指令核对
-/
def check_0388459e1c40_23 : Rule := ⟨"违反本条例第二十一条规定，擅自挖掘、拆除、改动、侵占、损毁海绵城市设施及其配套监测设备的", "住房城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_0388459e1c40_23 (e : Evidence) :
    review check_0388459e1c40_23 e = .matched ↔ matched check_0388459e1c40_23 e :=
  matched_iff check_0388459e1c40_23 e
example : tests check_0388459e1c40_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第四十三条（节选）　未按照批准内容从事建设活动的，由相关行政机关责令停止建设；
责令事项核对
-/
def check_6ddf28d3f5e0_43 : Rule := ⟨"未按照批准内容从事建设活动的", "相关行政机关", "", .unmarked, "停止建设"⟩
theorem rule_6ddf28d3f5e0_43 (e : Evidence) :
    review check_6ddf28d3f5e0_43 e = .matched ↔ matched check_6ddf28d3f5e0_43 e :=
  matched_iff check_6ddf28d3f5e0_43 e
example : tests check_6ddf28d3f5e0_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
