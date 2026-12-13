import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十三条（节选）　在维护乡村文明方面，自觉遵守下列规定：（一）积极参与乡村振兴工作，培育文明乡风、良好家风、淳朴民风，不断提高乡村社会文明程度；（二）遵守村庄规划、农房管控和村庄风貌提升等村庄建设管理规定；（三）不得随意丢弃病死畜禽、农药及其包装物，科学合理处置农用薄膜、农作物秸秆、农业物资包装等农业生产废弃物；（四）保持房前屋后卫生整洁，使用无害化卫生户厕；（五）自觉保护文物古迹、古树名木、古民居、古村落等乡村人文和自然资源；（六）不得在公路上晒粮，堆放物品，设置路障；（七）其他应当遵守的乡村文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_d797307f3cdf_13 : Rule :=
  ⟨"在维护乡村文明方面，自觉遵守下列规定：", .candidate, ["积极参与乡村振兴工作，培育文明乡风、良好家风、淳朴民风，不断提高乡村社会文明程度", "遵守村庄规划、农房管控和村庄风貌提升等村庄建设管理规定", "不得随意丢弃病死畜禽、农药及其包装物，科学合理处置农用薄膜、农作物秸秆、农业物资包装等农业生产废弃物", "保持房前屋后卫生整洁，使用无害化卫生户厕", "自觉保护文物古迹、古树名木、古民居、古村落等乡村人文和自然资源", "不得在公路上晒粮，堆放物品，设置路障", "其他应当遵守的乡村文明行为规范"]⟩
theorem rule_d797307f3cdf_13 (e : Evidence) :
    confirmed check_d797307f3cdf_13 e = true ↔ e.sameCase = true ∧ e.common check_d797307f3cdf_13.head = .yes ∧
      (∃ s ∈ check_d797307f3cdf_13.items, matched check_d797307f3cdf_13 e s = true) ∧
      (requiresAll check_d797307f3cdf_13.mode = true → ∀ s ∈ check_d797307f3cdf_13.items, accounted check_d797307f3cdf_13 e s = true) :=
  confirmed_iff check_d797307f3cdf_13 e
set_option maxRecDepth 4096 in
example : tests check_d797307f3cdf_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十七条（节选）　在践行绿色发展理念方面，倡导下列文明健康绿色环保的生活方式和行为：（一）节约水、电、气等资源；（二）爱惜粮食，避免餐饮浪费；（三）优先使用可循环利用产品，减少使用塑料袋和一次性用品；（四）优先选择乘坐、使用公共交通工具或者非机动车出行；（五）倡导移风易俗，文明节俭操办节庆、婚庆等事宜，不铺张浪费，不盲目攀比；（六）其他文明健康绿色环保的生活方式和行为。
连续编号分项核对·列举事项的分项归属
-/
def check_d797307f3cdf_17 : Rule :=
  ⟨"在践行绿色发展理念方面，倡导下列文明健康绿色环保的生活方式和行为：", .candidate, ["节约水、电、气等资源", "爱惜粮食，避免餐饮浪费", "优先使用可循环利用产品，减少使用塑料袋和一次性用品", "优先选择乘坐、使用公共交通工具或者非机动车出行", "倡导移风易俗，文明节俭操办节庆、婚庆等事宜，不铺张浪费，不盲目攀比", "其他文明健康绿色环保的生活方式和行为"]⟩
theorem rule_d797307f3cdf_17 (e : Evidence) :
    confirmed check_d797307f3cdf_17 e = true ↔ e.sameCase = true ∧ e.common check_d797307f3cdf_17.head = .yes ∧
      (∃ s ∈ check_d797307f3cdf_17.items, matched check_d797307f3cdf_17 e s = true) ∧
      (requiresAll check_d797307f3cdf_17.mode = true → ∀ s ∈ check_d797307f3cdf_17.items, accounted check_d797307f3cdf_17 e s = true) :=
  confirmed_iff check_d797307f3cdf_17 e
set_option maxRecDepth 4096 in
example : tests check_d797307f3cdf_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第三十条（节选）　石材生产加工经营者违反本条例第十二条规定，有以下行为之一的，由生态环境主管部门责令其限期改正，并依照《中华人民共和国生态环境法典》等法律法规规定予以处罚：（一）建设单位未依法提交石材生产加工建设项目生态环境影响评价文件或者生态环境影响评价文件未经批准，擅自开工建设的；（二）需要配套建设的生态环境保护设施未建成、未经验收或者验收不合格，主体工程即投入生产或者使用的；（三）未依法取得排污许可证排放污染物的，或者不按照排污许可证的要求排放污染物的。
连续编号分项核对·择一事由的触发
-/
def check_4f588c050059_30 : Rule :=
  ⟨"石材生产加工经营者违反本条例第十二条规定，有以下行为之一的，由生态环境主管部门责令其限期改正，并依照《中华人民共和国生态环境法典》等法律法规规定予以处罚：", .reason, ["建设单位未依法提交石材生产加工建设项目生态环境影响评价文件或者生态环境影响评价文件未经批准，擅自开工建设的", "需要配套建设的生态环境保护设施未建成、未经验收或者验收不合格，主体工程即投入生产或者使用的", "未依法取得排污许可证排放污染物的，或者不按照排污许可证的要求排放污染物的"]⟩
theorem rule_4f588c050059_30 (e : Evidence) :
    confirmed check_4f588c050059_30 e = true ↔ e.sameCase = true ∧ e.common check_4f588c050059_30.head = .yes ∧
      (∃ s ∈ check_4f588c050059_30.items, matched check_4f588c050059_30 e s = true) ∧
      (requiresAll check_4f588c050059_30.mode = true → ∀ s ∈ check_4f588c050059_30.items, accounted check_4f588c050059_30 e s = true) :=
  confirmed_iff check_4f588c050059_30 e
set_option maxRecDepth 4096 in
example : tests check_4f588c050059_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
