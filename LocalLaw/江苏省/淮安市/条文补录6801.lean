import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十一条（节选）　城市管理部门负责农村生活垃圾管理工作业务指导和督查考核，
分工和事项分别核对
-/
def check_cea68238e033_21 : Rule :=
  ⟨"城市管理部门", "", .responsible, none, "农村生活垃圾管理工作业务指导和督查考核"⟩
theorem rule_cea68238e033_21 (e : Evidence) :
    review check_cea68238e033_21 e = .matched ↔ confirmed check_cea68238e033_21 e :=
  matched_iff check_cea68238e033_21 e
example : tests check_cea68238e033_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第四十条（节选）　建设单位负责选聘前期物业服务企业，
分工和事项分别核对
-/
def check_103ab5ba880e_40 : Rule :=
  ⟨"建设单位", "", .responsible, none, "选聘前期物业服务企业"⟩
theorem rule_103ab5ba880e_40 (e : Evidence) :
    review check_103ab5ba880e_40 e = .matched ↔ confirmed check_103ab5ba880e_40 e :=
  matched_iff check_103ab5ba880e_40 e
example : tests check_103ab5ba880e_40 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第三十三条（节选）　住房和城乡建设主管部门负责涉及住宅电梯选型、配置建设工程施工图审查的监督管理以及电梯机房、井道、底坑、通道等工程的质量监督，
分工和事项分别核对
-/
def check_ff2e9311b668_33 : Rule :=
  ⟨"住房和城乡建设主管部门", "", .responsible, none, "涉及住宅电梯选型、配置建设工程施工图审查的监督管理以及电梯机房、井道、底坑、通道等工程的质量监督"⟩
theorem rule_ff2e9311b668_33 (e : Evidence) :
    review check_ff2e9311b668_33 e = .matched ↔ confirmed check_ff2e9311b668_33 e :=
  matched_iff check_ff2e9311b668_33 e
example : tests check_ff2e9311b668_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第六条（节选）　市城市管理部门负责建立和管理全市智慧停车信息系统，
分工和事项分别核对
-/
def check_abb0fd635a27_6 : Rule :=
  ⟨"市城市管理部门", "", .responsible, none, "建立和管理全市智慧停车信息系统"⟩
theorem rule_abb0fd635a27_6 (e : Evidence) :
    review check_abb0fd635a27_6 e = .matched ↔ confirmed check_abb0fd635a27_6 e :=
  matched_iff check_abb0fd635a27_6 e
example : tests check_abb0fd635a27_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十七条（节选）　自然资源主管部门负责本行政区域内湿地资源的监督管理，
分工和明示地域核对
-/
def check_bfc91567ae57_27 : Rule :=
  ⟨"自然资源主管部门", "", .responsible, (some "本行政区域内"), "湿地资源的监督管理"⟩
theorem rule_bfc91567ae57_27 (e : Evidence) :
    review check_bfc91567ae57_27 e = .matched ↔ confirmed check_bfc91567ae57_27 e :=
  matched_iff check_bfc91567ae57_27 e
example : tests check_bfc91567ae57_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
