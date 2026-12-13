import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第九条（节选）　本市市容和环境卫生“门前三包”责任人应当保持责任区内市容市貌整洁，履行下列责任要求：（一）不得违反规定超出门窗、外墙经营；（二）不得违反规定实施搭建、放置、悬挂、张贴、涂写、刻画等行为；（三）户外广告、招牌设置符合国家城市容貌标准；（四）饮食业油烟净化、排放符合国家饮食业油烟排放标准；（五）机动车有序停放在公安机关交通管理部门划定的停放点。
连续编号分项核对·逐项要求的履行记录
-/
def check_9f76b7a09ac8_9 : Rule :=
  ⟨"本市市容和环境卫生“门前三包”责任人应当保持责任区内市容市貌整洁，履行下列责任要求：", .duty, ["不得违反规定超出门窗、外墙经营", "不得违反规定实施搭建、放置、悬挂、张贴、涂写、刻画等行为", "户外广告、招牌设置符合国家城市容貌标准", "饮食业油烟净化、排放符合国家饮食业油烟排放标准", "机动车有序停放在公安机关交通管理部门划定的停放点"]⟩
theorem rule_9f76b7a09ac8_9 (e : Evidence) :
    confirmed check_9f76b7a09ac8_9 e = true ↔ e.sameCase = true ∧ e.common check_9f76b7a09ac8_9.head = .yes ∧
      (∃ s ∈ check_9f76b7a09ac8_9.items, matched check_9f76b7a09ac8_9 e s = true) ∧
      (requiresAll check_9f76b7a09ac8_9.mode = true → ∀ s ∈ check_9f76b7a09ac8_9.items, accounted check_9f76b7a09ac8_9 e s = true) :=
  confirmed_iff check_9f76b7a09ac8_9 e
set_option maxRecDepth 4096 in
example : tests check_9f76b7a09ac8_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十二条（节选）　市、县（区）人民政府应当采取以下措施，为海绵城市建设管理提供支持和保障：（一）创新海绵城市建设投融资模式和运营机制，通过特许经营、政府和社会资本合作、政府购买服务等模式，吸引社会资本参与海绵城市设施建设、运行、维护和管理；（二）加强人才队伍建设，鼓励企事业单位、科研机构、公益组织和个人积极参与海绵城市建设新技术、新工艺、新材料、新产品的研发与应用；（三）结合海绵城市建设的具体工作开展业务培训，提升海绵城市的建设管理水平。
连续编号分项核对·逐项要求的履行记录
-/
def check_643663e2c9d1_22 : Rule :=
  ⟨"市、县（区）人民政府应当采取以下措施，为海绵城市建设管理提供支持和保障：", .duty, ["创新海绵城市建设投融资模式和运营机制，通过特许经营、政府和社会资本合作、政府购买服务等模式，吸引社会资本参与海绵城市设施建设、运行、维护和管理", "加强人才队伍建设，鼓励企事业单位、科研机构、公益组织和个人积极参与海绵城市建设新技术、新工艺、新材料、新产品的研发与应用", "结合海绵城市建设的具体工作开展业务培训，提升海绵城市的建设管理水平"]⟩
theorem rule_643663e2c9d1_22 (e : Evidence) :
    confirmed check_643663e2c9d1_22 e = true ↔ e.sameCase = true ∧ e.common check_643663e2c9d1_22.head = .yes ∧
      (∃ s ∈ check_643663e2c9d1_22.items, matched check_643663e2c9d1_22 e s = true) ∧
      (requiresAll check_643663e2c9d1_22.mode = true → ∀ s ∈ check_643663e2c9d1_22.items, accounted check_643663e2c9d1_22 e s = true) :=
  confirmed_iff check_643663e2c9d1_22 e
set_option maxRecDepth 4096 in
example : tests check_643663e2c9d1_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
