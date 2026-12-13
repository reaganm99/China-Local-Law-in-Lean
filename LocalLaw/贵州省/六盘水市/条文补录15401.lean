import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第三十六条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物，由回收处理服务企业进行资源化利用；（二）有害垃圾，由依法取得经营许可的服务企业进行无害化处理；（三）厨余垃圾，由处理服务企业采用生化、产沼、堆肥等方式进行资源化利用或者无害化处理；（四）其他垃圾，由处理服务企业通过焚烧等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_df16c6745c49_36 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理：", .candidate, ["可回收物，由回收处理服务企业进行资源化利用", "有害垃圾，由依法取得经营许可的服务企业进行无害化处理", "厨余垃圾，由处理服务企业采用生化、产沼、堆肥等方式进行资源化利用或者无害化处理", "其他垃圾，由处理服务企业通过焚烧等方式进行无害化处理"]⟩
theorem rule_df16c6745c49_36 (e : Evidence) :
    confirmed check_df16c6745c49_36 e = true ↔ e.sameCase = true ∧ e.common check_df16c6745c49_36.head = .yes ∧
      (∃ s ∈ check_df16c6745c49_36.items, matched check_df16c6745c49_36 e s = true) ∧
      (requiresAll check_df16c6745c49_36.mode = true → ∀ s ∈ check_df16c6745c49_36.items, accounted check_df16c6745c49_36 e s = true) :=
  confirmed_iff check_df16c6745c49_36 e
set_option maxRecDepth 4096 in
example : tests check_df16c6745c49_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十四条（节选）　景区管理机构应当会同有关行业主管部门做好以下工作：（一）保护景区生态系统的完整性和生物的多样性；（二）对历史遗址、古建筑、化石群、动植物等景区资源进行调查、鉴定和登记，建立档案；对重点资源设立标识，设置保护说明；（三）防治地质灾害，开展石漠化治理，整治滑坡山体，修复废弃宕口；（四）完善污水处理、垃圾收集清运等设施的建设和运行维护；（五）其他与景区保护相关的工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_d6174c76a2a0_14 : Rule :=
  ⟨"景区管理机构应当会同有关行业主管部门做好以下工作：", .duty, ["保护景区生态系统的完整性和生物的多样性", "对历史遗址、古建筑、化石群、动植物等景区资源进行调查、鉴定和登记，建立档案；对重点资源设立标识，设置保护说明", "防治地质灾害，开展石漠化治理，整治滑坡山体，修复废弃宕口", "完善污水处理、垃圾收集清运等设施的建设和运行维护", "其他与景区保护相关的工作"]⟩
theorem rule_d6174c76a2a0_14 (e : Evidence) :
    confirmed check_d6174c76a2a0_14 e = true ↔ e.sameCase = true ∧ e.common check_d6174c76a2a0_14.head = .yes ∧
      (∃ s ∈ check_d6174c76a2a0_14.items, matched check_d6174c76a2a0_14 e s = true) ∧
      (requiresAll check_d6174c76a2a0_14.mode = true → ∀ s ∈ check_d6174c76a2a0_14.items, accounted check_d6174c76a2a0_14 e s = true) :=
  confirmed_iff check_d6174c76a2a0_14 e
set_option maxRecDepth 4096 in
example : tests check_d6174c76a2a0_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
