import Std

/- 《雅安市青衣江流域水环境保护条例》
雅安市人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市青衣江流域水环境保护条例»

/- 原文
第五十条　水电站未按照第四十九条规定进行整改的，市、县（区）人民政府水行政主管部门可以会同生态环境、电力主管部门将整改意见书面通知电网调度单位，电网调度单位应当配合进行生态调度。
-/

/- 第五十条的书面整改通知权限与生态调度配合义务。水电站未按第四十九条整改时，市、县（区）人民政府水行政主管部门可以会同生态环境、电力主管部门书面通知电网调度单位。电网调度单位应当配合进行生态调度。 -/
structure Article50Facts where
  failedArticle49Rectification : Bool
  competentWaterAuthority : Bool
  joinedEnvironmentalAuthority : Bool
  joinedElectricityAuthority : Bool
  writtenNoticeDeliveredToDispatcher : Bool

def mayIssueWrittenRectificationNotice (f : Article50Facts) : Bool :=
  f.failedArticle49Rectification && f.competentWaterAuthority &&
    f.joinedEnvironmentalAuthority && f.joinedElectricityAuthority

def mustCooperateInEcologicalDispatch (f : Article50Facts) : Bool :=
  mayIssueWrittenRectificationNotice f && f.writtenNoticeDeliveredToDispatcher

theorem no_cooperation_duty_without_written_notice (f : Article50Facts)
    (h : f.writtenNoticeDeliveredToDispatcher = false) :
    mustCooperateInEcologicalDispatch f = false := by
  simp [mustCooperateInEcologicalDispatch, h]

example : mustCooperateInEcologicalDispatch ⟨true, true, true, true, true⟩ = true := by
  decide

example : mustCooperateInEcologicalDispatch ⟨true, true, true, true, false⟩ = false := by
  decide

example : mayIssueWrittenRectificationNotice ⟨false, true, true, true, false⟩ = false := by
  decide

end LocalLaw.«四川省».«雅安市».«雅安市青衣江流域水环境保护条例»
