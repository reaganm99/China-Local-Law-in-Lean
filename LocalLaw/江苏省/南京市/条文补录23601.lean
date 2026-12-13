import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十四条（节选）　常务委员会会议审议地方性法规案，主要就法规草案内容的合法性、制度规范的合理性、具体规定的适当性、体例结构的科学性以及法律用语的规范性进行审议。
明示公职主体的承办范围
-/
def check_6e31a4b6b7a9_44 : Rule :=
  ⟨"常务委员会会议", "审议地方性法规案，主要就法规草案内容的合法性、制度规范的合理性、具体规定的适当性、体例结构的科学性以及法律用语的规范性进行审议", .responsible⟩
def applies_6e31a4b6b7a9_44 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_6e31a4b6b7a9_44 e == .carriedOut
theorem rule_6e31a4b6b7a9_44 (s : String → Bool) (e : Evidence) :
    applies_6e31a4b6b7a9_44 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "审议地方性法规案，主要就法规草案内容的合法性、制度规范的合理性、具体规定的适当性、体例结构的科学性以及法律用语的规范性进行审议" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会会议" "审议地方性法规案，主要就法规草案内容的合法性、制度规范的合理性、具体规定的适当性、体例结构的科学性以及法律用语的规范性进行审议" = .yes := by
  unfold applies_6e31a4b6b7a9_44
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6e31a4b6b7a9_44 e
example : tests check_6e31a4b6b7a9_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6e31a4b6b7a9_44 (fun _ => false) e = false := rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十三条（节选）　（三）城乡建设、交通运输、水务等负有建设管理职能的行政主管部门按照各自职责对建设工程设计、施工、监理等活动的消防安全实施管理，督促建设、设计、施工、监理等单位履行消防安全责任；
明示公职主体的承办范围
-/
def check_46663b52e1c9_13 : Rule :=
  ⟨"（三）城乡建设、交通运输、水务等负有建设管理职能的行政主管部门", "按照各自职责对建设工程设计、施工、监理等活动的消防安全实施管理，督促建设、设计、施工、监理等单位履行消防安全责任", .responsible⟩
def applies_46663b52e1c9_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_46663b52e1c9_13 e == .carriedOut
theorem rule_46663b52e1c9_13 (s : String → Bool) (e : Evidence) :
    applies_46663b52e1c9_13 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（三）城乡建设、交通运输、水务等负有建设管理职能的行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "按照各自职责对建设工程设计、施工、监理等活动的消防安全实施管理，督促建设、设计、施工、监理等单位履行消防安全责任" = .yes ∧ e.conditions = .yes ∧ e.action "（三）城乡建设、交通运输、水务等负有建设管理职能的行政主管部门" "按照各自职责对建设工程设计、施工、监理等活动的消防安全实施管理，督促建设、设计、施工、监理等单位履行消防安全责任" = .yes := by
  unfold applies_46663b52e1c9_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_46663b52e1c9_13 e
example : tests check_46663b52e1c9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_46663b52e1c9_13 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
