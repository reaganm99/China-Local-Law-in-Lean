import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第五十三条（节选）　违反本条例第四十三条第一款规定,运输煤炭、砂石、土方、灰浆等散装、流体物料的车辆,未采取密闭或者其他措施防止物料遗撒的，由交通运输部门责令改正，
责令事项核对
-/
def check_56768805f4ca_53 : Rule := ⟨"违反本条例第四十三条第一款规定,运输煤炭、砂石、土方、灰浆等散装、流体物料的车辆,未采取密闭或者其他措施防止物料遗撒的", "交通运输部门", "", .unmarked, "改正"⟩
theorem rule_56768805f4ca_53 (e : Evidence) :
    review check_56768805f4ca_53 e = .matched ↔ matched check_56768805f4ca_53 e :=
  matched_iff check_56768805f4ca_53 e
example : tests check_56768805f4ca_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第五十六条（节选）　违反本条例第二十条规定，未经法定程序擅自占用或者改变用途进行建设的，由市、县（市）人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_ae5fe15a34b6_56 : Rule := ⟨"违反本条例第二十条规定，未经法定程序擅自占用或者改变用途进行建设的", "市、县（市）人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_ae5fe15a34b6_56 (e : Evidence) :
    review check_ae5fe15a34b6_56 e = .matched ↔ matched check_ae5fe15a34b6_56 e :=
  matched_iff check_ae5fe15a34b6_56 e
example : tests check_ae5fe15a34b6_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
