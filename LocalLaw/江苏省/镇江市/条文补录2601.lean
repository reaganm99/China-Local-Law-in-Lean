import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第五十二条（节选）　违反本条例规定，在建筑内的共用走道、楼梯间、安全出口等公共区域停放电动自行车，或者违反用电安全要求私拉电线和插座为电动自行车充电的，由消防救援部门责令改正，
责令事项核对
-/
def check_5f98bc38da1f_52 : Rule := ⟨"违反本条例规定，在建筑内的共用走道、楼梯间、安全出口等公共区域停放电动自行车，或者违反用电安全要求私拉电线和插座为电动自行车充电的", "消防救援部门", "", .unmarked, "改正"⟩
theorem rule_5f98bc38da1f_52 (e : Evidence) :
    review check_5f98bc38da1f_52 e = .matched ↔ matched check_5f98bc38da1f_52 e :=
  matched_iff check_5f98bc38da1f_52 e
example : tests check_5f98bc38da1f_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第三十四条（节选）　机动货车、工程车等重型车辆没有达到密闭化运输要求，驶入三山南山风景区内非公共交通道路区域的，由三山南山风景区管理机构责令改正，
责令事项核对
-/
def check_16454eef4f5d_34 : Rule := ⟨"机动货车、工程车等重型车辆没有达到密闭化运输要求，驶入三山南山风景区内非公共交通道路区域的", "三山南山风景区管理机构", "", .unmarked, "改正"⟩
theorem rule_16454eef4f5d_34 (e : Evidence) :
    review check_16454eef4f5d_34 e = .matched ↔ matched check_16454eef4f5d_34 e :=
  matched_iff check_16454eef4f5d_34 e
example : tests check_16454eef4f5d_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第二十七条（节选）　违反本条例规定，申报人在申报非遗代表性传承人的过程中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_7da007a04c20_27 : Rule := ⟨"违反本条例规定，申报人在申报非遗代表性传承人的过程中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_7da007a04c20_27 (e : Evidence) :
    review check_7da007a04c20_27 e = .matched ↔ matched check_7da007a04c20_27 e :=
  matched_iff check_7da007a04c20_27 e
example : tests check_7da007a04c20_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第三十条（节选）　违反本条例第九条第六项规定的，由食品药品监督管理部门责令改正，
责令事项核对
-/
def check_f257aa95d353_30 : Rule := ⟨"违反本条例第九条第六项规定的", "食品药品监督管理部门", "", .unmarked, "改正"⟩
theorem rule_f257aa95d353_30 (e : Evidence) :
    review check_f257aa95d353_30 e = .matched ↔ matched check_f257aa95d353_30 e :=
  matched_iff check_f257aa95d353_30 e
example : tests check_f257aa95d353_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
