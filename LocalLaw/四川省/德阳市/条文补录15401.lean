import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十九条（节选）　市、县（市、区）精神文明建设委员会办事机构和发展改革主管部门按照国家有关法律、法规将下列信息纳入社会信用体系管理：（一）因见义勇为、志愿服务、慈善公益等受到表彰（表扬）的；（二）因实施不文明行为受到行政处罚，且拒不履行处罚决定的；（三）以威胁、侮辱、殴打等方式打击报复不文明行为劝阻人、投诉人、举报人，受到行政处罚的。
连续编号分项核对·列举事项的分项归属
-/
def check_75944c281c74_39 : Rule :=
  ⟨"市、县（市、区）精神文明建设委员会办事机构和发展改革主管部门按照国家有关法律、法规将下列信息纳入社会信用体系管理：", .candidate, ["因见义勇为、志愿服务、慈善公益等受到表彰（表扬）的", "因实施不文明行为受到行政处罚，且拒不履行处罚决定的", "以威胁、侮辱、殴打等方式打击报复不文明行为劝阻人、投诉人、举报人，受到行政处罚的"]⟩
theorem rule_75944c281c74_39 (e : Evidence) :
    confirmed check_75944c281c74_39 e = true ↔ e.sameCase = true ∧ e.common check_75944c281c74_39.head = .yes ∧
      (∃ s ∈ check_75944c281c74_39.items, matched check_75944c281c74_39 e s = true) ∧
      (requiresAll check_75944c281c74_39.mode = true → ∀ s ∈ check_75944c281c74_39.items, accounted check_75944c281c74_39 e s = true) :=
  confirmed_iff check_75944c281c74_39 e
set_option maxRecDepth 4096 in
example : tests check_75944c281c74_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第二十条（节选）　市和区（市、县）人民政府应当采取下列措施，支持和保障海绵城市建设管理：（一）加强专业人才队伍建设，开展行业培训、技术交流等活动；（二）开展科学技术研究和创新，推广新技术、新工艺、新材料、新设备；（三）采取政府购买服务、政府和社会资本合作、财政补贴、特许经营等多种形式，吸引社会资本参与非常规水资源利用等海绵城市设施投资建设和运营维护；（四）其他支持和保障海绵城市建设管理的措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_6807aac419f3_20 : Rule :=
  ⟨"市和区（市、县）人民政府应当采取下列措施，支持和保障海绵城市建设管理：", .duty, ["加强专业人才队伍建设，开展行业培训、技术交流等活动", "开展科学技术研究和创新，推广新技术、新工艺、新材料、新设备", "采取政府购买服务、政府和社会资本合作、财政补贴、特许经营等多种形式，吸引社会资本参与非常规水资源利用等海绵城市设施投资建设和运营维护", "其他支持和保障海绵城市建设管理的措施"]⟩
theorem rule_6807aac419f3_20 (e : Evidence) :
    confirmed check_6807aac419f3_20 e = true ↔ e.sameCase = true ∧ e.common check_6807aac419f3_20.head = .yes ∧
      (∃ s ∈ check_6807aac419f3_20.items, matched check_6807aac419f3_20 e s = true) ∧
      (requiresAll check_6807aac419f3_20.mode = true → ∀ s ∈ check_6807aac419f3_20.items, accounted check_6807aac419f3_20 e s = true) :=
  confirmed_iff check_6807aac419f3_20 e
set_option maxRecDepth 4096 in
example : tests check_6807aac419f3_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
