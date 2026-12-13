import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十四条（节选）　市、州、直管市、神农架林区全面深化改革领导机构及县（市、区）有关机构负责落实和推进本行政区域内的全面深化改革工作。
职责主体与前置条件
-/
def check_48e33b1633c8_14 : Rule :=
  ⟨"市、州、直管市、神农架林区全面深化改革领导机构及县（市、区）有关机构", "落实和推进本行政区域内的全面深化改革工作", .responsible⟩
def applies_48e33b1633c8_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_48e33b1633c8_14 e == .carriedOut
theorem rule_48e33b1633c8_14 (s : String → Bool) (e : Evidence) :
    applies_48e33b1633c8_14 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、州、直管市、神农架林区全面深化改革领导机构及县（市、区）有关机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "落实和推进本行政区域内的全面深化改革工作" = .yes ∧ e.conditions = .yes ∧ e.action "市、州、直管市、神农架林区全面深化改革领导机构及县（市、区）有关机构" "落实和推进本行政区域内的全面深化改革工作" = .yes := by
  unfold applies_48e33b1633c8_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_48e33b1633c8_14 e
example : tests check_48e33b1633c8_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_48e33b1633c8_14 (fun _ => false) e = false := rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十四条（节选）　除国务院文物行政部门按规定调用重要出土文物外，本省境内考古发掘的出土文物统一由省文物行政部门指定国有文物收藏单位收藏。
指定办理主体与事项
-/
def check_803b2cd5f430_14 : Rule :=
  ⟨"省文物行政部门", "指定国有文物收藏单位收藏", .responsible⟩
def applies_803b2cd5f430_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "除国务院文物行政部门按规定调用重要出土文物外，本省境内考古发掘的出土文物统一" && review check_803b2cd5f430_14 e == .carriedOut
theorem rule_803b2cd5f430_14 (s : String → Bool) (e : Evidence) :
    applies_803b2cd5f430_14 s e = true ↔ s "除国务院文物行政部门按规定调用重要出土文物外，本省境内考古发掘的出土文物统一" = true ∧
    e.sameCase = true ∧ e.identity "省文物行政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "指定国有文物收藏单位收藏" = .yes ∧ e.conditions = .yes ∧ e.action "省文物行政部门" "指定国有文物收藏单位收藏" = .yes := by
  unfold applies_803b2cd5f430_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_803b2cd5f430_14 e
example : tests check_803b2cd5f430_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_803b2cd5f430_14 (fun _ => false) e = false := rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十条（节选）　献血公民由献血办公室发给《无偿献血证》。
指定办理主体与事项
-/
def check_464f23542bda_10 : Rule :=
  ⟨"献血办公室", "发给《无偿献血证》", .responsible⟩
def applies_464f23542bda_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "献血公民" && review check_464f23542bda_10 e == .carriedOut
theorem rule_464f23542bda_10 (s : String → Bool) (e : Evidence) :
    applies_464f23542bda_10 s e = true ↔ s "献血公民" = true ∧
    e.sameCase = true ∧ e.identity "献血办公室" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "发给《无偿献血证》" = .yes ∧ e.conditions = .yes ∧ e.action "献血办公室" "发给《无偿献血证》" = .yes := by
  unfold applies_464f23542bda_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_464f23542bda_10 e
example : tests check_464f23542bda_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_464f23542bda_10 (fun _ => false) e = false := rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第三十条（节选）　补偿的标准、程序、范围由省人民政府另行规定。
指定办理主体与事项
-/
def check_1b3e925060c1_30 : Rule :=
  ⟨"省人民政府", "另行规定", .responsible⟩
def applies_1b3e925060c1_30 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "补偿的标准、程序、范围" && review check_1b3e925060c1_30 e == .carriedOut
theorem rule_1b3e925060c1_30 (s : String → Bool) (e : Evidence) :
    applies_1b3e925060c1_30 s e = true ↔ s "补偿的标准、程序、范围" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "另行规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "另行规定" = .yes := by
  unfold applies_1b3e925060c1_30
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1b3e925060c1_30 e
example : tests check_1b3e925060c1_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1b3e925060c1_30 (fun _ => false) e = false := rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十一条（节选）　基础测绘由县级以上人民政府纳入本级国民经济和社会发展年度计划及财政预算。
指定办理主体与事项
-/
def check_ee0d4604dfa3_11 : Rule :=
  ⟨"县级以上人民政府", "纳入本级国民经济和社会发展年度计划及财政预算", .responsible⟩
def applies_ee0d4604dfa3_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "基础测绘" && review check_ee0d4604dfa3_11 e == .carriedOut
theorem rule_ee0d4604dfa3_11 (s : String → Bool) (e : Evidence) :
    applies_ee0d4604dfa3_11 s e = true ↔ s "基础测绘" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "纳入本级国民经济和社会发展年度计划及财政预算" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府" "纳入本级国民经济和社会发展年度计划及财政预算" = .yes := by
  unfold applies_ee0d4604dfa3_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ee0d4604dfa3_11 e
example : tests check_ee0d4604dfa3_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ee0d4604dfa3_11 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
