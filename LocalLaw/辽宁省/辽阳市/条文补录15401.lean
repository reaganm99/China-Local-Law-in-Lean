import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第七条（节选）　镇（乡）规划按照下列规定组织编制和审批：（一）辽阳县人民政府所在地镇的总体规划，由县人民政府组织编制，经本级人民代表大会常务委员会审议后，报市人民政府审批，报省城乡规划主管部门备案；（二）其他镇的总体规划和乡规划，由镇（乡）人民政府组织编制，经本级人民代表大会审议，隶属于区的，由区人民政府报市人民政府审批；隶属于县（市）的，报县（市）人民政府审批。
连续编号分项核对·列举事项的分项归属
-/
def check_bfe44ea86808_7 : Rule :=
  ⟨"镇（乡）规划按照下列规定组织编制和审批：", .candidate, ["辽阳县人民政府所在地镇的总体规划，由县人民政府组织编制，经本级人民代表大会常务委员会审议后，报市人民政府审批，报省城乡规划主管部门备案", "其他镇的总体规划和乡规划，由镇（乡）人民政府组织编制，经本级人民代表大会审议，隶属于区的，由区人民政府报市人民政府审批；隶属于县（市）的，报县（市）人民政府审批"]⟩
theorem rule_bfe44ea86808_7 (e : Evidence) :
    confirmed check_bfe44ea86808_7 e = true ↔ e.sameCase = true ∧ e.common check_bfe44ea86808_7.head = .yes ∧
      (∃ s ∈ check_bfe44ea86808_7.items, matched check_bfe44ea86808_7 e s = true) ∧
      (requiresAll check_bfe44ea86808_7.mode = true → ∀ s ∈ check_bfe44ea86808_7.items, accounted check_bfe44ea86808_7 e s = true) :=
  confirmed_iff check_bfe44ea86808_7 e
set_option maxRecDepth 4096 in
example : tests check_bfe44ea86808_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第三十条（节选）　生活垃圾应当按照下列方式分类处置：（一）可回收物由再生资源回收企业，采取资源化回收、利用等方式处置；（二）厨余垃圾由专业处置企业采取生化处理等方式进行无害化处置或者资源化利用；（三）有害垃圾由具有相应资质的企业进行无害化处置，其中属于危险废物的，由取得危险废物经营许可证的单位进行无害化处置；（四）其他垃圾由生活垃圾处置企业采取焚烧发电、供热等资源化利用的方式处置。
连续编号分项核对·列举事项的分项归属
-/
def check_83e6d764a761_30 : Rule :=
  ⟨"生活垃圾应当按照下列方式分类处置：", .candidate, ["可回收物由再生资源回收企业，采取资源化回收、利用等方式处置", "厨余垃圾由专业处置企业采取生化处理等方式进行无害化处置或者资源化利用", "有害垃圾由具有相应资质的企业进行无害化处置，其中属于危险废物的，由取得危险废物经营许可证的单位进行无害化处置", "其他垃圾由生活垃圾处置企业采取焚烧发电、供热等资源化利用的方式处置"]⟩
theorem rule_83e6d764a761_30 (e : Evidence) :
    confirmed check_83e6d764a761_30 e = true ↔ e.sameCase = true ∧ e.common check_83e6d764a761_30.head = .yes ∧
      (∃ s ∈ check_83e6d764a761_30.items, matched check_83e6d764a761_30 e s = true) ∧
      (requiresAll check_83e6d764a761_30.mode = true → ∀ s ∈ check_83e6d764a761_30.items, accounted check_83e6d764a761_30 e s = true) :=
  confirmed_iff check_83e6d764a761_30 e
set_option maxRecDepth 4096 in
example : tests check_83e6d764a761_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
