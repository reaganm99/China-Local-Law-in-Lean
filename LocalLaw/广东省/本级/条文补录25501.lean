import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十七条（节选）　农村公路养护应当按照国家和省规定
明示依据与义务适用事项
-/
def check_03304b9e1c24_27 : Rule :=
  ⟨"农村公路养护", "国家和省规定", "应当按照", .direct⟩
theorem rule_03304b9e1c24_27 (e : Evidence) :
    documented check_03304b9e1c24_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_03304b9e1c24_27.matter = .yes ∧
      e.identified check_03304b9e1c24_27.basis = .yes ∧ e.fits check_03304b9e1c24_27.matter check_03304b9e1c24_27.basis = .yes ∧
      condition check_03304b9e1c24_27.mode e = true ∧ e.performed check_03304b9e1c24_27.basis check_03304b9e1c24_27.action = .yes :=
  documented_iff check_03304b9e1c24_27 e
example : tests check_03304b9e1c24_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十条（节选）　公安、市场监督管理、城市管理等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_1f6be3fb7d81_40 : Rule :=
  ⟨"公安、市场监督管理、城市管理等部门", "各自职责", "应当按照", .direct⟩
theorem rule_1f6be3fb7d81_40 (e : Evidence) :
    documented check_1f6be3fb7d81_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f6be3fb7d81_40.matter = .yes ∧
      e.identified check_1f6be3fb7d81_40.basis = .yes ∧ e.fits check_1f6be3fb7d81_40.matter check_1f6be3fb7d81_40.basis = .yes ∧
      condition check_1f6be3fb7d81_40.mode e = true ∧ e.performed check_1f6be3fb7d81_40.basis check_1f6be3fb7d81_40.action = .yes :=
  documented_iff check_1f6be3fb7d81_40 e
example : tests check_1f6be3fb7d81_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十一条（节选）　新闻出版、电影、广播电视、文化和旅游、公安、市场监督管理等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_1f6be3fb7d81_41 : Rule :=
  ⟨"新闻出版、电影、广播电视、文化和旅游、公安、市场监督管理等部门", "各自职责", "应当按照", .direct⟩
theorem rule_1f6be3fb7d81_41 (e : Evidence) :
    documented check_1f6be3fb7d81_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f6be3fb7d81_41.matter = .yes ∧
      e.identified check_1f6be3fb7d81_41.basis = .yes ∧ e.fits check_1f6be3fb7d81_41.matter check_1f6be3fb7d81_41.basis = .yes ∧
      condition check_1f6be3fb7d81_41.mode e = true ∧ e.performed check_1f6be3fb7d81_41.basis check_1f6be3fb7d81_41.action = .yes :=
  documented_iff check_1f6be3fb7d81_41 e
example : tests check_1f6be3fb7d81_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第三十四条（节选）　县级以上人民政府安全生产监督管理部门和其他监管部门应当依照各自职责
明示依据与义务适用事项
-/
def check_030df7071791_34 : Rule :=
  ⟨"县级以上人民政府安全生产监督管理部门和其他监管部门", "各自职责", "应当依照", .direct⟩
theorem rule_030df7071791_34 (e : Evidence) :
    documented check_030df7071791_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_030df7071791_34.matter = .yes ∧
      e.identified check_030df7071791_34.basis = .yes ∧ e.fits check_030df7071791_34.matter check_030df7071791_34.basis = .yes ∧
      condition check_030df7071791_34.mode e = true ∧ e.performed check_030df7071791_34.basis check_030df7071791_34.action = .yes :=
  documented_iff check_030df7071791_34 e
example : tests check_030df7071791_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十九条（节选）　县、自治县、不设区的市、市辖区人民政府征兵办公室应当按照国家有关规定
明示依据与义务适用事项
-/
def check_6d95c28e5955_19 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区人民政府征兵办公室", "国家有关规定", "应当按照", .direct⟩
theorem rule_6d95c28e5955_19 (e : Evidence) :
    documented check_6d95c28e5955_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_6d95c28e5955_19.matter = .yes ∧
      e.identified check_6d95c28e5955_19.basis = .yes ∧ e.fits check_6d95c28e5955_19.matter check_6d95c28e5955_19.basis = .yes ∧
      condition check_6d95c28e5955_19.mode e = true ∧ e.performed check_6d95c28e5955_19.basis check_6d95c28e5955_19.action = .yes :=
  documented_iff check_6d95c28e5955_19 e
example : tests check_6d95c28e5955_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
