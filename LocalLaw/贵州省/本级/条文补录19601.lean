import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十六条（节选）　征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织，本级卫生健康部门、公安机关分别负责实施，相关单位予以协助。
职责主体与前置条件
-/
def check_26decd41d314_16 : Rule :=
  ⟨"本级卫生健康部门、公安机关", "实施", .responsible⟩
def applies_26decd41d314_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织" && review check_26decd41d314_16 e == .carriedOut
theorem rule_26decd41d314_16 (s : String → Bool) (e : Evidence) :
    applies_26decd41d314_16 s e = true ↔ s "征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织" = true ∧
    e.sameCase = true ∧ e.identity "本级卫生健康部门、公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "实施" = .yes ∧ e.conditions = .yes ∧ e.action "本级卫生健康部门、公安机关" "实施" = .yes := by
  unfold applies_26decd41d314_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_26decd41d314_16 e
example : tests check_26decd41d314_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_26decd41d314_16 (fun _ => false) e = false := rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第八条（节选）　县级以上人民政府妇女儿童工作委员会是本行政区域内家庭教育议事协调机构，负责组织、协调、指导、督促有关部门做好家庭教育相关工作，其办事机构负责日常工作。
职责主体与前置条件
-/
def check_fa3cc8e38677_8 : Rule :=
  ⟨"其办事机构", "日常工作", .responsible⟩
def applies_fa3cc8e38677_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府妇女儿童工作委员会是本行政区域内家庭教育议事协调机构，负责组织、协调、指导、督促有关部门做好家庭教育相关工作" && review check_fa3cc8e38677_8 e == .carriedOut
theorem rule_fa3cc8e38677_8 (s : String → Bool) (e : Evidence) :
    applies_fa3cc8e38677_8 s e = true ↔ s "县级以上人民政府妇女儿童工作委员会是本行政区域内家庭教育议事协调机构，负责组织、协调、指导、督促有关部门做好家庭教育相关工作" = true ∧
    e.sameCase = true ∧ e.identity "其办事机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "其办事机构" "日常工作" = .yes := by
  unfold applies_fa3cc8e38677_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_fa3cc8e38677_8 e
example : tests check_fa3cc8e38677_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_fa3cc8e38677_8 (fun _ => false) e = false := rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十七条（节选）　主要林木品种在推广前应当通过国家级或者省级审定，省人民政府林业主管部门设立的省林木品种审定委员会负责省级审定工作。
职责主体与前置条件
-/
def check_bf9b91065aed_17 : Rule :=
  ⟨"省人民政府林业主管部门设立的省林木品种审定委员会", "省级审定工作", .responsible⟩
def applies_bf9b91065aed_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "主要林木品种在推广前应当通过国家级或者省级审定" && review check_bf9b91065aed_17 e == .carriedOut
theorem rule_bf9b91065aed_17 (s : String → Bool) (e : Evidence) :
    applies_bf9b91065aed_17 s e = true ↔ s "主要林木品种在推广前应当通过国家级或者省级审定" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府林业主管部门设立的省林木品种审定委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "省级审定工作" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府林业主管部门设立的省林木品种审定委员会" "省级审定工作" = .yes := by
  unfold applies_bf9b91065aed_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bf9b91065aed_17 e
example : tests check_bf9b91065aed_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bf9b91065aed_17 (fun _ => false) e = false := rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十三条（节选）　县级以上人民政府卫生健康主管部门指定的医疗保健机构负责本行政区域内的母婴保健业务工作的监测和技术指导。
职责主体与前置条件
-/
def check_2cdefc8ea881_23 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门指定的医疗保健机构", "本行政区域内的母婴保健业务工作的监测和技术指导", .responsible⟩
def applies_2cdefc8ea881_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_2cdefc8ea881_23 e == .carriedOut
theorem rule_2cdefc8ea881_23 (s : String → Bool) (e : Evidence) :
    applies_2cdefc8ea881_23 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府卫生健康主管部门指定的医疗保健机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的母婴保健业务工作的监测和技术指导" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府卫生健康主管部门指定的医疗保健机构" "本行政区域内的母婴保健业务工作的监测和技术指导" = .yes := by
  unfold applies_2cdefc8ea881_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2cdefc8ea881_23 e
example : tests check_2cdefc8ea881_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2cdefc8ea881_23 (fun _ => false) e = false := rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十二条（节选）　互助献血者，由当地献血办公室发给互助献血证明；
指定办理主体与事项
-/
def check_fc22918bcd9f_12 : Rule :=
  ⟨"当地献血办公室", "发给互助献血证明", .responsible⟩
def applies_fc22918bcd9f_12 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "互助献血者" && review check_fc22918bcd9f_12 e == .carriedOut
theorem rule_fc22918bcd9f_12 (s : String → Bool) (e : Evidence) :
    applies_fc22918bcd9f_12 s e = true ↔ s "互助献血者" = true ∧
    e.sameCase = true ∧ e.identity "当地献血办公室" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "发给互助献血证明" = .yes ∧ e.conditions = .yes ∧ e.action "当地献血办公室" "发给互助献血证明" = .yes := by
  unfold applies_fc22918bcd9f_12
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_fc22918bcd9f_12 e
example : tests check_fc22918bcd9f_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_fc22918bcd9f_12 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
