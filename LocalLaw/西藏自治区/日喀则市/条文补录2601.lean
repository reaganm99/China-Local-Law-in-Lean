import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第五十二条（节选）　应当编制城乡规划而未编制的，或者未按法定程序制定、审批、实施、修改城乡规划的，或者委托不具备相应资质等级的单位制定城乡规划的，或者擅自改变城乡规划确定的用地用途的，由上级人民政府责令改正，
责令事项核对
-/
def check_0ad143170747_52 : Rule := ⟨"应当编制城乡规划而未编制的，或者未按法定程序制定、审批、实施、修改城乡规划的，或者委托不具备相应资质等级的单位制定城乡规划的，或者擅自改变城乡规划确定的用地用途的", "上级人民政府", "", .unmarked, "改正"⟩
theorem rule_0ad143170747_52 (e : Evidence) :
    review check_0ad143170747_52 e = .matched ↔ matched check_0ad143170747_52 e :=
  matched_iff check_0ad143170747_52 e
example : tests check_0ad143170747_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第五十八条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_0ad143170747_58 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_0ad143170747_58 (e : Evidence) :
    review check_0ad143170747_58 e = .matched ↔ matched check_0ad143170747_58 e :=
  matched_iff check_0ad143170747_58 e
example : tests check_0ad143170747_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第四十条（节选）　违反本条例第二十八条第三款的规定，物业服务人采取停止供电、供水、供热、供燃气等方式催交物业费的，由县（区）房地产行政主管部门责令改正。
责令事项核对
-/
def check_b6f896f333dd_40 : Rule := ⟨"违反本条例第二十八条第三款的规定，物业服务人采取停止供电、供水、供热、供燃气等方式催交物业费的", "县（区）房地产行政主管部门", "", .unmarked, "改正"⟩
theorem rule_b6f896f333dd_40 (e : Evidence) :
    review check_b6f896f333dd_40 e = .matched ↔ matched check_b6f896f333dd_40 e :=
  matched_iff check_b6f896f333dd_40 e
example : tests check_b6f896f333dd_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十二条（节选）　违反本条例规定，公民、法人和其他组织在非物质文化遗产代表性项目、代表性传承人或者项目保护单位的申报、评审中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_42c965811658_32 : Rule := ⟨"违反本条例规定，公民、法人和其他组织在非物质文化遗产代表性项目、代表性传承人或者项目保护单位的申报、评审中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_42c965811658_32 (e : Evidence) :
    review check_42c965811658_32 e = .matched ↔ matched check_42c965811658_32 e :=
  matched_iff check_42c965811658_32 e
example : tests check_42c965811658_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
