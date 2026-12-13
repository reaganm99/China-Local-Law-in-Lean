import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十二条（节选）　市、县级人民政府、乡（镇）人民政府和街道办事处负责统筹建设本行政区域内下列各类农村环境卫生基础设施：（一）供水、供电、供气、排水设施；（二）垃圾收集、转运、处理设施；（三）污水及粪污处理设施；（四）秸秆、废旧农膜、农业投入品包装物、病死畜禽收集处理设施；（五）其他农村环境卫生基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_b4f1c5c264b9_12 : Rule :=
  ⟨"市、县级人民政府、乡（镇）人民政府和街道办事处负责统筹建设本行政区域内下列各类农村环境卫生基础设施：", .candidate, ["供水、供电、供气、排水设施", "垃圾收集、转运、处理设施", "污水及粪污处理设施", "秸秆、废旧农膜、农业投入品包装物、病死畜禽收集处理设施", "其他农村环境卫生基础设施"]⟩
theorem rule_b4f1c5c264b9_12 (e : Evidence) :
    confirmed check_b4f1c5c264b9_12 e = true ↔ e.sameCase = true ∧ e.common check_b4f1c5c264b9_12.head = .yes ∧
      (∃ s ∈ check_b4f1c5c264b9_12.items, matched check_b4f1c5c264b9_12 e s = true) ∧
      (requiresAll check_b4f1c5c264b9_12.mode = true → ∀ s ∈ check_b4f1c5c264b9_12.items, accounted check_b4f1c5c264b9_12 e s = true) :=
  confirmed_iff check_b4f1c5c264b9_12 e
set_option maxRecDepth 4096 in
example : tests check_b4f1c5c264b9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第十四条（节选）　本条例第十三条规定范围以外，但符合下列条件的，经申请可以列入名录，予以保护：（一）能够反映白酒传统酿造技艺，连续生产浓香型、酱香型白酒三十年以上且仍在生产使用的老窖池、老作坊和贮酒场所；（二）历史上各时代具有宜宾白酒历史文化价值的重要实物、艺术品、文献、手稿和图书影像资料等；（三）熟练掌握、运用和传承白酒传统酿造技艺项目相关技艺，具有代表性、典型性、影响力和传承传播特点的专业人员或者团体（以下简称“技艺代表人”）；（四）具有宜宾白酒历史文化价值的民间文学、艺术和民俗等；（五）其他需要保护的白酒历史文化资源。
连续编号分项核对·列举事项的分项归属
-/
def check_bfd71880517c_14 : Rule :=
  ⟨"本条例第十三条规定范围以外，但符合下列条件的，经申请可以列入名录，予以保护：", .candidate, ["能够反映白酒传统酿造技艺，连续生产浓香型、酱香型白酒三十年以上且仍在生产使用的老窖池、老作坊和贮酒场所", "历史上各时代具有宜宾白酒历史文化价值的重要实物、艺术品、文献、手稿和图书影像资料等", "熟练掌握、运用和传承白酒传统酿造技艺项目相关技艺，具有代表性、典型性、影响力和传承传播特点的专业人员或者团体（以下简称“技艺代表人”）", "具有宜宾白酒历史文化价值的民间文学、艺术和民俗等", "其他需要保护的白酒历史文化资源"]⟩
theorem rule_bfd71880517c_14 (e : Evidence) :
    confirmed check_bfd71880517c_14 e = true ↔ e.sameCase = true ∧ e.common check_bfd71880517c_14.head = .yes ∧
      (∃ s ∈ check_bfd71880517c_14.items, matched check_bfd71880517c_14 e s = true) ∧
      (requiresAll check_bfd71880517c_14.mode = true → ∀ s ∈ check_bfd71880517c_14.items, accounted check_bfd71880517c_14 e s = true) :=
  confirmed_iff check_bfd71880517c_14 e
set_option maxRecDepth 4096 in
example : tests check_bfd71880517c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十九条（节选）　市、县级人民政府结合本地实际，采取下列措施促进茶文化与旅游融合发展：（一）在国土空间规划和城乡建设中融入茶文化元素；（二）建设具有休闲、体验、研学、康养功能的文化公园、特色街区、特色小镇、特色茶园等茶旅项目；（三）举办或者支持企业参加与茶文化、茶产业相关的境内外商贸活动，开展茶文化宣传交流；（四）支持发展与茶相关的休闲农业、乡村旅游等产业，打造与川酒、川菜、川剧等多元素融合的新业态、新模式、新场景；（五）支持与茶相关的文学艺术创作、文创产品打造和文献影像资料传播；（六）支持发掘利用茶馆文化，以及与茶相关的老字号文化、地名文化；（七）其他茶文化与旅游融合发展措施。
连续编号分项核对·列举事项的分项归属
-/
def check_e092c89d0bea_19 : Rule :=
  ⟨"市、县级人民政府结合本地实际，采取下列措施促进茶文化与旅游融合发展：", .candidate, ["在国土空间规划和城乡建设中融入茶文化元素", "建设具有休闲、体验、研学、康养功能的文化公园、特色街区、特色小镇、特色茶园等茶旅项目", "举办或者支持企业参加与茶文化、茶产业相关的境内外商贸活动，开展茶文化宣传交流", "支持发展与茶相关的休闲农业、乡村旅游等产业，打造与川酒、川菜、川剧等多元素融合的新业态、新模式、新场景", "支持与茶相关的文学艺术创作、文创产品打造和文献影像资料传播", "支持发掘利用茶馆文化，以及与茶相关的老字号文化、地名文化", "其他茶文化与旅游融合发展措施"]⟩
theorem rule_e092c89d0bea_19 (e : Evidence) :
    confirmed check_e092c89d0bea_19 e = true ↔ e.sameCase = true ∧ e.common check_e092c89d0bea_19.head = .yes ∧
      (∃ s ∈ check_e092c89d0bea_19.items, matched check_e092c89d0bea_19 e s = true) ∧
      (requiresAll check_e092c89d0bea_19.mode = true → ∀ s ∈ check_e092c89d0bea_19.items, accounted check_e092c89d0bea_19 e s = true) :=
  confirmed_iff check_e092c89d0bea_19 e
set_option maxRecDepth 4096 in
example : tests check_e092c89d0bea_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第三条（节选）　本条例所称违法建设，是指违反国土空间规划有关法律、法规规定建设的行为和建筑物、构筑物，包括下列情形：（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；（三）未经批准进行临时建设或者未按照批准内容进行临时建设的；（四）临时建筑物、构筑物超过批准期限不拆除的；（五）其他违反国土空间规划有关法律、法规规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_dbf9364c4ded_3 : Rule :=
  ⟨"本条例所称违法建设，是指违反国土空间规划有关法律、法规规定建设的行为和建筑物、构筑物，包括下列情形：", .candidate, ["未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "未经批准进行临时建设或者未按照批准内容进行临时建设的", "临时建筑物、构筑物超过批准期限不拆除的", "其他违反国土空间规划有关法律、法规规定的"]⟩
theorem rule_dbf9364c4ded_3 (e : Evidence) :
    confirmed check_dbf9364c4ded_3 e = true ↔ e.sameCase = true ∧ e.common check_dbf9364c4ded_3.head = .yes ∧
      (∃ s ∈ check_dbf9364c4ded_3.items, matched check_dbf9364c4ded_3 e s = true) ∧
      (requiresAll check_dbf9364c4ded_3.mode = true → ∀ s ∈ check_dbf9364c4ded_3.items, accounted check_dbf9364c4ded_3 e s = true) :=
  confirmed_iff check_dbf9364c4ded_3 e
set_option maxRecDepth 4096 in
example : tests check_dbf9364c4ded_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
