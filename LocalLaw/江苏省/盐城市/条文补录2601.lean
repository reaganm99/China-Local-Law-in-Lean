import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第四十条（节选）　违反本条例第十四条第三款规定，在建筑退让红线区域擅自设置、撤除停车泊位，或者设置地桩、地锁等障碍物侵占停车泊位的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_03b784ddc9c4_40 : Rule := ⟨"违反本条例第十四条第三款规定，在建筑退让红线区域擅自设置、撤除停车泊位，或者设置地桩、地锁等障碍物侵占停车泊位的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_03b784ddc9c4_40 (e : Evidence) :
    review check_03b784ddc9c4_40 e = .matched ↔ matched check_03b784ddc9c4_40 e :=
  matched_iff check_03b784ddc9c4_40 e
example : tests check_03b784ddc9c4_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第五十条（节选）　城乡规划编制单位违反国家和省有关标准编制城乡规划，或者设计单位未按照建设工程规划许可证、乡村建设规划许可证确定的内容向建设单位或者个人提供施工图纸的，由城乡规划主管部门责令限期改正，
限期指令核对
-/
def check_28c886dec12c_50 : Rule := ⟨"城乡规划编制单位违反国家和省有关标准编制城乡规划，或者设计单位未按照建设工程规划许可证、乡村建设规划许可证确定的内容向建设单位或者个人提供施工图纸的", "城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_28c886dec12c_50 (e : Evidence) :
    review check_28c886dec12c_50 e = .matched ↔ matched check_28c886dec12c_50 e :=
  matched_iff check_28c886dec12c_50 e
example : tests check_28c886dec12c_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十三条（节选）　违反本条例规定，在申报淮剧保护项目及其保护单位或者代表性传承人过程中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_d3e36e1a80fc_43 : Rule := ⟨"违反本条例规定，在申报淮剧保护项目及其保护单位或者代表性传承人过程中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_d3e36e1a80fc_43 (e : Evidence) :
    review check_d3e36e1a80fc_43 e = .matched ↔ matched check_d3e36e1a80fc_43 e :=
  matched_iff check_d3e36e1a80fc_43 e
example : tests check_d3e36e1a80fc_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
