import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十六条（节选）　生活垃圾应当按照下列规定分类处理与资源化利用：（一）可回收物由资源化利用企业回收利用；（二）有害垃圾按照国家和省有关规定进行无害化处理；属于危险废物的，按照危险废物处理；（三）厨余垃圾采用制沼、堆肥、生物养殖、提取油脂或者高压脱水后焚烧等方式进行资源化利用或者无害化处理；（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_d22a4a909097_16 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理与资源化利用：", .candidate, ["可回收物由资源化利用企业回收利用", "有害垃圾按照国家和省有关规定进行无害化处理；属于危险废物的，按照危险废物处理", "厨余垃圾采用制沼、堆肥、生物养殖、提取油脂或者高压脱水后焚烧等方式进行资源化利用或者无害化处理", "其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理"]⟩
theorem rule_d22a4a909097_16 (e : Evidence) :
    confirmed check_d22a4a909097_16 e = true ↔ e.sameCase = true ∧ e.common check_d22a4a909097_16.head = .yes ∧
      (∃ s ∈ check_d22a4a909097_16.items, matched check_d22a4a909097_16 e s = true) ∧
      (requiresAll check_d22a4a909097_16.mode = true → ∀ s ∈ check_d22a4a909097_16.items, accounted check_d22a4a909097_16 e s = true) :=
  confirmed_iff check_d22a4a909097_16 e
set_option maxRecDepth 4096 in
example : tests check_d22a4a909097_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第十二条（节选）　使用管理单位，是指对电梯使用安全进行管理的责任主体，按照以下方式确定：（一）未移交所有权人的，建设单位为使用管理单位；（二）自行管理的，所有权人为使用管理单位；（三）委托物业服务人或者其他单位管理的，被委托单位为使用管理单位；（四）出租场所的电梯，可以约定使用管理单位；没有约定的，出租方为使用管理单位；未明确使用管理单位的电梯不得交付使用。
连续编号分项核对·列举事项的分项归属
-/
def check_292afea25931_12 : Rule :=
  ⟨"使用管理单位，是指对电梯使用安全进行管理的责任主体，按照以下方式确定：", .candidate, ["未移交所有权人的，建设单位为使用管理单位", "自行管理的，所有权人为使用管理单位", "委托物业服务人或者其他单位管理的，被委托单位为使用管理单位", "出租场所的电梯，可以约定使用管理单位；没有约定的，出租方为使用管理单位；未明确使用管理单位的电梯不得交付使用"]⟩
theorem rule_292afea25931_12 (e : Evidence) :
    confirmed check_292afea25931_12 e = true ↔ e.sameCase = true ∧ e.common check_292afea25931_12.head = .yes ∧
      (∃ s ∈ check_292afea25931_12.items, matched check_292afea25931_12 e s = true) ∧
      (requiresAll check_292afea25931_12.mode = true → ∀ s ∈ check_292afea25931_12.items, accounted check_292afea25931_12 e s = true) :=
  confirmed_iff check_292afea25931_12 e
set_option maxRecDepth 4096 in
example : tests check_292afea25931_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十一条（节选）　市、县（市、区）人民政府应当通过以下方式加强社会心理服务人才队伍建设，健全人才培育支持体系，优化人才发展环境：（一）培育心理咨询人员队伍，吸引具有心理学专业背景人员和经过培训的心理咨询人员从事社会心理服务工作；（二）发展医疗机构心理健康服务队伍，通过规范化培训、转岗培训提升精神科医师数量和服务水平；（三）组建心理健康领域社会工作专业队伍，开发相关社会工作岗位，发挥社会工作专业人员优势；（四）组建社会心理服务志愿者队伍，制定支持和引导志愿者参与社会心理服务的政策，鼓励和规范志愿服务的健康发展。
连续编号分项核对·列举事项的分项归属
-/
def check_c22166a9042d_11 : Rule :=
  ⟨"市、县（市、区）人民政府应当通过以下方式加强社会心理服务人才队伍建设，健全人才培育支持体系，优化人才发展环境：", .candidate, ["培育心理咨询人员队伍，吸引具有心理学专业背景人员和经过培训的心理咨询人员从事社会心理服务工作", "发展医疗机构心理健康服务队伍，通过规范化培训、转岗培训提升精神科医师数量和服务水平", "组建心理健康领域社会工作专业队伍，开发相关社会工作岗位，发挥社会工作专业人员优势", "组建社会心理服务志愿者队伍，制定支持和引导志愿者参与社会心理服务的政策，鼓励和规范志愿服务的健康发展"]⟩
theorem rule_c22166a9042d_11 (e : Evidence) :
    confirmed check_c22166a9042d_11 e = true ↔ e.sameCase = true ∧ e.common check_c22166a9042d_11.head = .yes ∧
      (∃ s ∈ check_c22166a9042d_11.items, matched check_c22166a9042d_11 e s = true) ∧
      (requiresAll check_c22166a9042d_11.mode = true → ∀ s ∈ check_c22166a9042d_11.items, accounted check_c22166a9042d_11 e s = true) :=
  confirmed_iff check_c22166a9042d_11 e
set_option maxRecDepth 4096 in
example : tests check_c22166a9042d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
