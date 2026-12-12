import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第三十条（节选）　违反本条例第二十三条规定，未在管廊安全保护范围、安全控制区显著位置设置边界标识或者安全警示标识的，由城市管理主管部门责令限期改正。
限期指令核对
-/
def check_34e5a026d9a4_30 : Rule := ⟨"违反本条例第二十三条规定，未在管廊安全保护范围、安全控制区显著位置设置边界标识或者安全警示标识的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_34e5a026d9a4_30 (e : Evidence) :
    review check_34e5a026d9a4_30 e = .matched ↔ matched check_34e5a026d9a4_30 e :=
  matched_iff check_34e5a026d9a4_30 e
example : tests check_34e5a026d9a4_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十五条（节选）　违反本条例规定，擅自设置户外招牌广告设施的，由城市管理行政主管部门责令限期改正，
限期指令核对
-/
def check_b8a3b682fcd5_25 : Rule := ⟨"违反本条例规定，擅自设置户外招牌广告设施的", "城市管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_b8a3b682fcd5_25 (e : Evidence) :
    review check_b8a3b682fcd5_25 e = .matched ↔ matched check_b8a3b682fcd5_25 e :=
  matched_iff check_b8a3b682fcd5_25 e
example : tests check_b8a3b682fcd5_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三十条（节选）　违反本条例规定，以临时更换机动车排气污染控制装置、改变机动车正常工作状态等弄虚作假方式进行排放检验的，由环境保护行政主管部门责令改正，
责令事项核对
-/
def check_bb0aee8de5a2_30 : Rule := ⟨"违反本条例规定，以临时更换机动车排气污染控制装置、改变机动车正常工作状态等弄虚作假方式进行排放检验的", "环境保护行政主管部门", "", .unmarked, "改正"⟩
theorem rule_bb0aee8de5a2_30 (e : Evidence) :
    review check_bb0aee8de5a2_30 e = .matched ↔ matched check_bb0aee8de5a2_30 e :=
  matched_iff check_bb0aee8de5a2_30 e
example : tests check_bb0aee8de5a2_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第二十四条（节选）　违反本条例第十一、十二条规定的，由水行政主管部门责令停止违法行为；
责令事项核对
-/
def check_d381e2ed950a_24 : Rule := ⟨"违反本条例第十一、十二条规定的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d381e2ed950a_24 (e : Evidence) :
    review check_d381e2ed950a_24 e = .matched ↔ matched check_d381e2ed950a_24 e :=
  matched_iff check_d381e2ed950a_24 e
example : tests check_d381e2ed950a_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
