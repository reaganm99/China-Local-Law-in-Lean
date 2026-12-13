import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第五条（节选）　青海湖景区保护利用管理局（以下简称景区管理局）是省人民政府对青海湖景区实施统一保护、统一规划、统一管理、统一利用的管理机构，负责青海湖景区规划建设、保护利用、监督管理和旅游发展等工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ca7e241896f9_5 : Rule := ⟨"省人民政府对青海湖景区实施统一保护、统一规划、统一管理、统一利用的管理机构", "青海湖景区保护利用管理局（以下简称景区管理局）"⟩
def included_ca7e241896f9_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ca7e241896f9_5.term = .yes ∧
  r.description check_ca7e241896f9_5.meaning = .yes
theorem rule_ca7e241896f9_5 (r : Review) (h : included_ca7e241896f9_5 r) :
    assess check_ca7e241896f9_5 r = .conflict ↔ r.usage check_ca7e241896f9_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ca7e241896f9_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ca7e241896f9_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第八条（节选）　青海湖景区规划主要包括青海湖国家级风景名胜区总体规划以及依据总体规划编制的详细规划。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ca7e241896f9_8 : Rule := ⟨"青海湖景区规划", "青海湖国家级风景名胜区总体规划以及依据总体规划编制的详细规划"⟩
def included_ca7e241896f9_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ca7e241896f9_8.term = .yes ∧
  r.description check_ca7e241896f9_8.meaning = .yes
theorem rule_ca7e241896f9_8 (r : Review) (h : included_ca7e241896f9_8 r) :
    assess check_ca7e241896f9_8 r = .conflict ↔ r.usage check_ca7e241896f9_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ca7e241896f9_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ca7e241896f9_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二条（节选）　常务委员会是省人民代表大会的常设机关，对省人民代表大会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_07c7abefa00e_2 : Rule := ⟨"省人民代表大会的常设机关", "常务委员会"⟩
def included_07c7abefa00e_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_07c7abefa00e_2.term = .yes ∧
  r.description check_07c7abefa00e_2.meaning = .yes
theorem rule_07c7abefa00e_2 (r : Review) (h : included_07c7abefa00e_2 r) :
    assess check_07c7abefa00e_2 r = .conflict ↔ r.usage check_07c7abefa00e_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_07c7abefa00e_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_07c7abefa00e_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十三条（节选）　人民调解员包括人民调解委员会主任、副主任、委员、调解员。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b40bb51e2733_13 : Rule := ⟨"人民调解员", "人民调解委员会主任、副主任、委员、调解员"⟩
def included_b40bb51e2733_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b40bb51e2733_13.term = .yes ∧
  r.description check_b40bb51e2733_13.meaning = .yes
theorem rule_b40bb51e2733_13 (r : Review) (h : included_b40bb51e2733_13 r) :
    assess check_b40bb51e2733_13 r = .conflict ↔ r.usage check_b40bb51e2733_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b40bb51e2733_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b40bb51e2733_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第二条（节选）　县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，依法取得社会团体法人资格。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_47495c5b81e5_2 : Rule := ⟨"中国红十字会的地方组织", "县级以上红十字会"⟩
def included_47495c5b81e5_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_47495c5b81e5_2.term = .yes ∧
  r.description check_47495c5b81e5_2.meaning = .yes
theorem rule_47495c5b81e5_2 (r : Review) (h : included_47495c5b81e5_2 r) :
    assess check_47495c5b81e5_2 r = .conflict ↔ r.usage check_47495c5b81e5_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_47495c5b81e5_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_47495c5b81e5_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第四条（节选）　县级以上工商行政管理机关是户外广告的监督管理机关，负责本行政区域内户外广告的监督管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0466b24a3275_4 : Rule := ⟨"户外广告的监督管理机关", "县级以上工商行政管理机关"⟩
def included_0466b24a3275_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0466b24a3275_4.term = .yes ∧
  r.description check_0466b24a3275_4.meaning = .yes
theorem rule_0466b24a3275_4 (r : Review) (h : included_0466b24a3275_4 r) :
    assess check_0466b24a3275_4 r = .conflict ↔ r.usage check_0466b24a3275_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0466b24a3275_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0466b24a3275_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二条（节选）　科协是科学技术工作者的群众团体，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9bed4676d564_2 : Rule := ⟨"科学技术工作者的群众团体", "科协"⟩
def included_9bed4676d564_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9bed4676d564_2.term = .yes ∧
  r.description check_9bed4676d564_2.meaning = .yes
theorem rule_9bed4676d564_2 (r : Review) (h : included_9bed4676d564_2 r) :
    assess check_9bed4676d564_2 r = .conflict ↔ r.usage check_9bed4676d564_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9bed4676d564_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9bed4676d564_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十七条（节选）　部门预算管理综合绩效考评和对下级人民政府财政运行综合绩效考评内容主要包括预算编制、预算执行、财经纪律执行情况等。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_90d2ae39de53_27 : Rule := ⟨"部门预算管理综合绩效考评和对下级人民政府财政运行综合绩效考评内容", "预算编制、预算执行、财经纪律执行情况等"⟩
def included_90d2ae39de53_27 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_90d2ae39de53_27.term = .yes ∧
  r.description check_90d2ae39de53_27.meaning = .yes
theorem rule_90d2ae39de53_27 (r : Review) (h : included_90d2ae39de53_27 r) :
    assess check_90d2ae39de53_27 r = .conflict ↔ r.usage check_90d2ae39de53_27.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_90d2ae39de53_27 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_90d2ae39de53_27 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
