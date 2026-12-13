import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第十三条（节选）　自治州、县（市）人民政府应当用好违约拖欠中小企业款项投诉平台，畅通劳动保障监察投诉举报专线、12345政务服务便民热线等渠道，并向社会公布投诉举报方式、受理范围和办理流程。
义务中的两项关联记录
-/
def check_dc6cc4a09377_13 : Rule :=
  ⟨"自治州、县（市）人民政府应当用好违约拖欠中小企业款项投诉平台，畅通劳动保障监察投诉举报专线、12345政务服务便民热线等渠道，并向社会公布投诉举报方式、受理范围和办理流程。", .duty, "用好违约拖欠中小企业款项投诉平台，畅通劳动保障监察投诉举报专线、12345政务服务便民热线等渠道", "向社会公布投诉举报方式、受理范围和办理流程"⟩
theorem rule_dc6cc4a09377_13 (e : Evidence)
    (hs : e.scope check_dc6cc4a09377_13.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_dc6cc4a09377_13 e = .both ↔
      e.recorded check_dc6cc4a09377_13.first = .yes ∧ e.recorded check_dc6cc4a09377_13.second = .yes :=
  complete_iff check_dc6cc4a09377_13 e hs hm
example : tests check_dc6cc4a09377_13 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
