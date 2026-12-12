import Std

/- 《南京市长江桥梁隧道条例》
南京市人民代表大会常务委员会 · 索引公布日 2023-10-10，施行日 2023-10-10
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
-/

namespace LocalLaw.«江苏省».«南京市».«南京市长江桥梁隧道条例»

/- 原文
第十七条　长江桥梁隧道的命名、更名应当按照规定的程序申报、办理，根据地理名称、历史文化等要素确定。
新建长江桥梁隧道的命名，应当在申领建设工程规划许可证前，由有关单位向市交通运输行政主管部门提出申请；市交通运输行政主管部门批准前应当征求市地名行政主管部门意见，批准后报市地名行政主管部门备案。
-/

/- 新建长江桥梁隧道命名程序。有关单位在申领建设工程规划许可证前向市交通运输行政主管部门申请命名，该部门在批准前征求市地名行政主管部门意见，并在批准后向该部门备案。 -/
def namingSequence
    (nameApplication permitApplication consultation approval filing : Nat) : Bool :=
  decide (nameApplication < permitApplication) &&
  decide (consultation < approval) && decide (approval < filing)

theorem same_time_filing_fails (nameApplication permitApplication consultation approval : Nat) :
    namingSequence nameApplication permitApplication consultation approval approval = false := by
  simp [namingSequence]

example : namingSequence 1 5 2 3 4 = true := by decide
example : namingSequence 5 1 2 3 4 = false := by decide

/- 原文
第五十条　交通运输、公安、水务等行政主管部门应当建立长江桥梁隧道管理投诉举报制度，公开举报电话、通信地址或者电子邮件信箱，属于本部门职责范围内的举报事项，应当依法及时处理；不属于本部门职责范围的，应当及时移送有权部门处理。
-/

/- 长江桥梁隧道举报的处理与移送。交通运输、公安、水务等行政主管部门收到举报后，对本部门职责范围内的事项依法及时处理，对范围外事项及时移送有权部门。 -/
inductive ReportAction where
  | handlePromptly
  | referPromptlyToCompetentDepartment
  deriving DecidableEq

def reportAction : Bool → ReportAction
  | true => .handlePromptly
  | false => .referPromptlyToCompetentDepartment

theorem outside_responsibility_requires_referral :
    reportAction false = .referPromptlyToCompetentDepartment := rfl

example : reportAction true = .handlePromptly := by decide
example : reportAction false ≠ .handlePromptly := by decide

end LocalLaw.«江苏省».«南京市».«南京市长江桥梁隧道条例»
