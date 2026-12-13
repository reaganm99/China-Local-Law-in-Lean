import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第八条（节选）　传统村落所在地村（居）民委员会履行以下工作职责：（一）按照法律、法规和传统村落保护的要求，做好传统村落保护的宣传工作；（二）组织制定保护传统村落的村规民约，指导、督促村（居）民保护文物、非物质文化遗产，合理使用历史建筑；（三）发现文物、历史建筑有损毁危险的，及时向镇人民政府、街道办事处报告；（四）协助收集、保护坍塌、散落的历史建筑的构件，并及时向镇人民政府、街道办事处报告；（五）对违反传统村落保护规定的行为进行劝阻，并及时向镇人民政府、街道办事处报告。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_654e8fc2e62e_8 : Rule :=
  ⟨"传统村落所在地村（居）民委员会履行以下工作职责：", .role, ["按照法律、法规和传统村落保护的要求，做好传统村落保护的宣传工作", "组织制定保护传统村落的村规民约，指导、督促村（居）民保护文物、非物质文化遗产，合理使用历史建筑", "发现文物、历史建筑有损毁危险的，及时向镇人民政府、街道办事处报告", "协助收集、保护坍塌、散落的历史建筑的构件，并及时向镇人民政府、街道办事处报告", "对违反传统村落保护规定的行为进行劝阻，并及时向镇人民政府、街道办事处报告"]⟩
theorem rule_654e8fc2e62e_8 (e : Evidence) :
    confirmed check_654e8fc2e62e_8 e = true ↔ e.sameCase = true ∧ e.common check_654e8fc2e62e_8.head = .yes ∧
      (∃ s ∈ check_654e8fc2e62e_8.items, matched check_654e8fc2e62e_8 e s = true) ∧
      (requiresAll check_654e8fc2e62e_8.mode = true → ∀ s ∈ check_654e8fc2e62e_8.items, accounted check_654e8fc2e62e_8 e s = true) :=
  confirmed_iff check_654e8fc2e62e_8 e
set_option maxRecDepth 4096 in
example : tests check_654e8fc2e62e_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第十二条（节选）　市、县（市、区）市场监督管理等有关部门对涉嫌生产、销售和使用含磷洗涤用品的行为进行查处时，可以行使下列职权：（一）对涉嫌违反本条例的经营场所实施现场检查；（二）向当事人和其他相关人员调查了解涉嫌违法生产、销售和使用含磷洗涤用品的相关情况；（三）查阅、复制有关的合同、票据、账簿以及其他有关资料；（四）责令停止违法行为；（五）对于直接用于生产、销售含磷洗涤用品的原辅材料、包装物、设施、设备，予以查封或者扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_52205bd049f5_12 : Rule :=
  ⟨"市、县（市、区）市场监督管理等有关部门对涉嫌生产、销售和使用含磷洗涤用品的行为进行查处时，可以行使下列职权：", .candidate, ["对涉嫌违反本条例的经营场所实施现场检查", "向当事人和其他相关人员调查了解涉嫌违法生产、销售和使用含磷洗涤用品的相关情况", "查阅、复制有关的合同、票据、账簿以及其他有关资料", "责令停止违法行为", "对于直接用于生产、销售含磷洗涤用品的原辅材料、包装物、设施、设备，予以查封或者扣押"]⟩
theorem rule_52205bd049f5_12 (e : Evidence) :
    confirmed check_52205bd049f5_12 e = true ↔ e.sameCase = true ∧ e.common check_52205bd049f5_12.head = .yes ∧
      (∃ s ∈ check_52205bd049f5_12.items, matched check_52205bd049f5_12 e s = true) ∧
      (requiresAll check_52205bd049f5_12.mode = true → ∀ s ∈ check_52205bd049f5_12.items, accounted check_52205bd049f5_12 e s = true) :=
  confirmed_iff check_52205bd049f5_12 e
set_option maxRecDepth 4096 in
example : tests check_52205bd049f5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第五条（节选）　市人民政府和北流市、玉州区人民政府有关部门按照职责做好苏烟水库饮用水水源保护的下列工作：（一）生态环境主管部门对水污染防治实施统一监督管理；（二）水行政主管部门负责水资源保护、河道等监督管理；（三）住房城乡建设主管部门负责城镇生活污水、生活垃圾处理设施建设等监督管理；（四）林业主管部门负责水源林营造、湿地保护、公益林和天然林的保护等监督管理。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cf6eaa915d_5 : Rule :=
  ⟨"市人民政府和北流市、玉州区人民政府有关部门按照职责做好苏烟水库饮用水水源保护的下列工作：", .candidate, ["生态环境主管部门对水污染防治实施统一监督管理", "水行政主管部门负责水资源保护、河道等监督管理", "住房城乡建设主管部门负责城镇生活污水、生活垃圾处理设施建设等监督管理", "林业主管部门负责水源林营造、湿地保护、公益林和天然林的保护等监督管理"]⟩
theorem rule_f9cf6eaa915d_5 (e : Evidence) :
    confirmed check_f9cf6eaa915d_5 e = true ↔ e.sameCase = true ∧ e.common check_f9cf6eaa915d_5.head = .yes ∧
      (∃ s ∈ check_f9cf6eaa915d_5.items, matched check_f9cf6eaa915d_5 e s = true) ∧
      (requiresAll check_f9cf6eaa915d_5.mode = true → ∀ s ∈ check_f9cf6eaa915d_5.items, accounted check_f9cf6eaa915d_5 e s = true) :=
  confirmed_iff check_f9cf6eaa915d_5 e
set_option maxRecDepth 4096 in
example : tests check_f9cf6eaa915d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
