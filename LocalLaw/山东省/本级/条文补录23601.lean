import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十七条（节选）　人力资源社会保障行政部门作出行政处罚决定的程序，依照《中华人民共和国行政处罚法》的规定执行。
明示公职主体的承办范围
-/
def check_87fc29f19990_17 : Rule :=
  ⟨"人力资源社会保障行政部门", "作出行政处罚决定的程序，依照《中华人民共和国行政处罚法》的规定执行", .responsible⟩
def applies_87fc29f19990_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_87fc29f19990_17 e == .carriedOut
theorem rule_87fc29f19990_17 (s : String → Bool) (e : Evidence) :
    applies_87fc29f19990_17 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "人力资源社会保障行政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "作出行政处罚决定的程序，依照《中华人民共和国行政处罚法》的规定执行" = .yes ∧ e.conditions = .yes ∧ e.action "人力资源社会保障行政部门" "作出行政处罚决定的程序，依照《中华人民共和国行政处罚法》的规定执行" = .yes := by
  unfold applies_87fc29f19990_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_87fc29f19990_17 e
example : tests check_87fc29f19990_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_87fc29f19990_17 (fun _ => false) e = false := rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第十八条（节选）　生产经营单位设置主要技术负责人的，主要技术负责人负有安全生产技术决策和指挥权，对安全生产技术方案承担管理责任。
列明单位的具体履职事项
-/
def check_f2944509df6c_18 : Rule :=
  ⟨"生产经营单位", "设置主要技术负责人的，主要技术负责人负有安全生产技术决策和指挥权，对安全生产技术方案承担管理责任", .responsible⟩
def applies_f2944509df6c_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_f2944509df6c_18 e == .carriedOut
theorem rule_f2944509df6c_18 (s : String → Bool) (e : Evidence) :
    applies_f2944509df6c_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "生产经营单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设置主要技术负责人的，主要技术负责人负有安全生产技术决策和指挥权，对安全生产技术方案承担管理责任" = .yes ∧ e.conditions = .yes ∧ e.action "生产经营单位" "设置主要技术负责人的，主要技术负责人负有安全生产技术决策和指挥权，对安全生产技术方案承担管理责任" = .yes := by
  unfold applies_f2944509df6c_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f2944509df6c_18 e
example : tests check_f2944509df6c_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f2944509df6c_18 (fun _ => false) e = false := rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第五条（节选）　县级以上人民政府煤炭管理部门按照管理权限负责煤炭行业的监督管理，其他有关部门在各自职责范围内对煤炭行业实施监督管理。
明示公职主体的承办范围
-/
def check_f44f060c38a5_5 : Rule :=
  ⟨"其他有关部门", "在各自职责范围内对煤炭行业实施监督管理", .responsible⟩
def applies_f44f060c38a5_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府煤炭管理部门按照管理权限负责煤炭行业的监督管理" && review check_f44f060c38a5_5 e == .carriedOut
theorem rule_f44f060c38a5_5 (s : String → Bool) (e : Evidence) :
    applies_f44f060c38a5_5 s e = true ↔ s "县级以上人民政府煤炭管理部门按照管理权限负责煤炭行业的监督管理" = true ∧
    e.sameCase = true ∧ e.identity "其他有关部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "在各自职责范围内对煤炭行业实施监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "其他有关部门" "在各自职责范围内对煤炭行业实施监督管理" = .yes := by
  unfold applies_f44f060c38a5_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f44f060c38a5_5 e
example : tests check_f44f060c38a5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f44f060c38a5_5 (fun _ => false) e = false := rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第九条（节选）　县级以上社会管理综合治理部门会同见义勇为基金会或者见义勇为协会，作为见义勇为确认机构。
明示公职主体的承办范围
-/
def check_0e08a8f891a9_9 : Rule :=
  ⟨"县级以上社会管理综合治理部门", "会同见义勇为基金会或者见义勇为协会，作为见义勇为确认机构", .responsible⟩
def applies_0e08a8f891a9_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_0e08a8f891a9_9 e == .carriedOut
theorem rule_0e08a8f891a9_9 (s : String → Bool) (e : Evidence) :
    applies_0e08a8f891a9_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上社会管理综合治理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同见义勇为基金会或者见义勇为协会，作为见义勇为确认机构" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上社会管理综合治理部门" "会同见义勇为基金会或者见义勇为协会，作为见义勇为确认机构" = .yes := by
  unfold applies_0e08a8f891a9_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0e08a8f891a9_9 e
example : tests check_0e08a8f891a9_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0e08a8f891a9_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
