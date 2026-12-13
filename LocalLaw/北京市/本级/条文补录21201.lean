import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十三条（节选）　北京历史文化名城的范围涵盖本市全部行政区域，主要包括老城、三山五园地区以及大运河文化带、长城文化带、西山永定河文化带（以下统称三条文化带）等。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_dfbd274d6aa0_13 : Rule := ⟨"北京历史文化名城的范围涵盖本市全部行政区域", "老城、三山五园地区以及大运河文化带、长城文化带、西山永定河文化带（以下统称三条文化带）等"⟩
def included_dfbd274d6aa0_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_dfbd274d6aa0_13.term = .yes ∧
  r.description check_dfbd274d6aa0_13.meaning = .yes
theorem rule_dfbd274d6aa0_13 (r : Review) (h : included_dfbd274d6aa0_13 r) :
    assess check_dfbd274d6aa0_13 r = .conflict ↔ r.usage check_dfbd274d6aa0_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_dfbd274d6aa0_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_dfbd274d6aa0_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二条（节选）　乡、民族乡、镇人民代表大会是地方国家权力机关。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e99c62bae113_2 : Rule := ⟨"地方国家权力机关", "乡、民族乡、镇人民代表大会"⟩
def included_e99c62bae113_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e99c62bae113_2.term = .yes ∧
  r.description check_e99c62bae113_2.meaning = .yes
theorem rule_e99c62bae113_2 (r : Review) (h : included_e99c62bae113_2 r) :
    assess check_e99c62bae113_2 r = .conflict ↔ r.usage check_e99c62bae113_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e99c62bae113_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e99c62bae113_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第四条（节选）　市和区体育部门是体育设施管理工作的主管部门。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4ef847ad2add_4 : Rule := ⟨"体育设施管理工作的主管部门", "市和区体育部门"⟩
def included_4ef847ad2add_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4ef847ad2add_4.term = .yes ∧
  r.description check_4ef847ad2add_4.meaning = .yes
theorem rule_4ef847ad2add_4 (r : Review) (h : included_4ef847ad2add_4 r) :
    assess check_4ef847ad2add_4 r = .conflict ↔ r.usage check_4ef847ad2add_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4ef847ad2add_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4ef847ad2add_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十三条（节选）　土壤污染防治相关信息包括农用地分类管理、农业投入品使用及回收、土壤污染重点监管单位情况、关停退出企业情况、地块污染状况、风险管控和修复名录、土壤环境监测数据、建设用地用途变更信息、建设工程规划许可情况、建筑工程施工许可情况等内容。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d51425112e1d_13 : Rule := ⟨"土壤污染防治相关信息", "农用地分类管理、农业投入品使用及回收、土壤污染重点监管单位情况、关停退出企业情况、地块污染状况、风险管控和修复名录、土壤环境监测数据、建设用地用途变更信息、建设工程规划许可情况、建筑工程施工许可情况等内容"⟩
def included_d51425112e1d_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d51425112e1d_13.term = .yes ∧
  r.description check_d51425112e1d_13.meaning = .yes
theorem rule_d51425112e1d_13 (r : Review) (h : included_d51425112e1d_13 r) :
    assess check_d51425112e1d_13 r = .conflict ↔ r.usage check_d51425112e1d_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d51425112e1d_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d51425112e1d_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第三条（节选）　市和区、县红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，依法取得社会团体法人资格，独立自主地开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_660db7bdec4b_3 : Rule := ⟨"中国红十字会的地方组织", "市和区、县红十字会"⟩
def included_660db7bdec4b_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_660db7bdec4b_3.term = .yes ∧
  r.description check_660db7bdec4b_3.meaning = .yes
theorem rule_660db7bdec4b_3 (r : Review) (h : included_660db7bdec4b_3 r) :
    assess check_660db7bdec4b_3 r = .conflict ↔ r.usage check_660db7bdec4b_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_660db7bdec4b_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_660db7bdec4b_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十条（节选）　招标分为公开招标和邀请招标。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2acedd4bc502_10 : Rule := ⟨"招标", "公开招标和邀请招标"⟩
def included_2acedd4bc502_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2acedd4bc502_10.term = .yes ∧
  r.description check_2acedd4bc502_10.meaning = .yes
theorem rule_2acedd4bc502_10 (r : Review) (h : included_2acedd4bc502_10 r) :
    assess check_2acedd4bc502_10 r = .conflict ↔ r.usage check_2acedd4bc502_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2acedd4bc502_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2acedd4bc502_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
