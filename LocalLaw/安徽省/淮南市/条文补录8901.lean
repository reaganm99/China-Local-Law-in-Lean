import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四十二条（节选）　违反本条例第三十一条第三款规定，物业服务企业采取停用门禁卡、电梯卡或者停电、停水、停气等限制方式催收物业服务费的，由街道办事处、乡镇人民政府或者县区住房和城乡建设管理部门责令限期改正。
责令限期改正事项核对
-/
def check_07db8bafcc31_42 : Rule :=
  ⟨"违反本条例第三十一条第三款规定，物业服务企业采取停用门禁卡、电梯卡或者停电、停水、停气等限制方式催收物业服务费的", "街道办事处、乡镇人民政府或者县区住房和城乡建设管理部门", "改正", .deadline⟩
theorem rule_07db8bafcc31_42 (e : Evidence) :
    review check_07db8bafcc31_42 e = .matched ↔ confirmed check_07db8bafcc31_42 e :=
  matched_iff check_07db8bafcc31_42 e
example : tests check_07db8bafcc31_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第三十条（节选）　违反本条例第二十一条第一款规定，未及时将公共资源交易合同备案的，由公共资源交易监督管理机构责令限期改正；
责令限期改正事项核对
-/
def check_ce3e65f7da7d_30 : Rule :=
  ⟨"违反本条例第二十一条第一款规定，未及时将公共资源交易合同备案的", "公共资源交易监督管理机构", "改正", .deadline⟩
theorem rule_ce3e65f7da7d_30 (e : Evidence) :
    review check_ce3e65f7da7d_30 e = .matched ↔ confirmed check_ce3e65f7da7d_30 e :=
  matched_iff check_ce3e65f7da7d_30 e
example : tests check_ce3e65f7da7d_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第四十二条（节选）　各级人民政府、城乡规划主管部门和其他有关部门及其工作人员未依法履行城乡规划编制、审批、实施、修改以及监督检查等职责的，由相关人民政府、上级人民政府城乡规划主管部门或者监察机关依法责令改正，
责令改正事项核对
-/
def check_52f23aa4c87d_42 : Rule :=
  ⟨"各级人民政府、城乡规划主管部门和其他有关部门及其工作人员未依法履行城乡规划编制、审批、实施、修改以及监督检查等职责的", "相关人民政府、上级人民政府城乡规划主管部门或者监察机关依法", "改正", .unspecified⟩
theorem rule_52f23aa4c87d_42 (e : Evidence) :
    review check_52f23aa4c87d_42 e = .matched ↔ confirmed check_52f23aa4c87d_42 e :=
  matched_iff check_52f23aa4c87d_42 e
example : tests check_52f23aa4c87d_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十五条（节选）　违反本条例第十条规定，未经许可擅自举办学前教育机构的，由教育行政部门责令停止办学，
责令停止事项核对
-/
def check_ce006ee71984_35 : Rule :=
  ⟨"违反本条例第十条规定，未经许可擅自举办学前教育机构的", "教育行政部门", "停止办学", .unspecified⟩
theorem rule_ce006ee71984_35 (e : Evidence) :
    review check_ce006ee71984_35 e = .matched ↔ confirmed check_ce006ee71984_35 e :=
  matched_iff check_ce006ee71984_35 e
example : tests check_ce006ee71984_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会团体和其他组织不履行本条例规定的法治宣传教育职责的，由司法行政部门责令限期改正；
责令限期改正事项核对
-/
def check_ab71613475ed_32 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织不履行本条例规定的法治宣传教育职责的", "司法行政部门", "改正", .deadline⟩
theorem rule_ab71613475ed_32 (e : Evidence) :
    review check_ab71613475ed_32 e = .matched ↔ confirmed check_ab71613475ed_32 e :=
  matched_iff check_ab71613475ed_32 e
example : tests check_ab71613475ed_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
