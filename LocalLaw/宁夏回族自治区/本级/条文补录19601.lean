import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第七条（节选）　常务委员会会议由主任召集并主持或者委托副主任主持会议。
指定办理主体与事项
-/
def check_aff1184042ef_7 : Rule :=
  ⟨"主任召集并主持或者委托副主任", "主持会议", .responsible⟩
def applies_aff1184042ef_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会会议" && review check_aff1184042ef_7 e == .carriedOut
theorem rule_aff1184042ef_7 (s : String → Bool) (e : Evidence) :
    applies_aff1184042ef_7 s e = true ↔ s "常务委员会会议" = true ∧
    e.sameCase = true ∧ e.identity "主任召集并主持或者委托副主任" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主持会议" = .yes ∧ e.conditions = .yes ∧ e.action "主任召集并主持或者委托副主任" "主持会议" = .yes := by
  unfold applies_aff1184042ef_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_aff1184042ef_7 e
example : tests check_aff1184042ef_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_aff1184042ef_7 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十八条（节选）　前款所规定的具体周边距离，由自治区人民政府规定。
指定办理主体与事项
-/
def check_a9b58b671801_18 : Rule :=
  ⟨"自治区人民政府", "规定", .responsible⟩
def applies_a9b58b671801_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所规定的具体周边距离" && review check_a9b58b671801_18 e == .carriedOut
theorem rule_a9b58b671801_18 (s : String → Bool) (e : Evidence) :
    applies_a9b58b671801_18 s e = true ↔ s "前款所规定的具体周边距离" = true ∧
    e.sameCase = true ∧ e.identity "自治区人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "自治区人民政府" "规定" = .yes := by
  unfold applies_a9b58b671801_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a9b58b671801_18 e
example : tests check_a9b58b671801_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a9b58b671801_18 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第九条（节选）　女兵征集由自治区或者设区的市人民政府征兵办公室组织实施，县级人民政府征兵办公室负责政治考核、公示和办理入伍手续等工作。
职责主体与前置条件
-/
def check_2e6d9f9fe35d_9 : Rule :=
  ⟨"县级人民政府征兵办公室", "政治考核、公示和办理入伍手续等工作", .responsible⟩
def applies_2e6d9f9fe35d_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "女兵征集由自治区或者设区的市人民政府征兵办公室组织实施" && review check_2e6d9f9fe35d_9 e == .carriedOut
theorem rule_2e6d9f9fe35d_9 (s : String → Bool) (e : Evidence) :
    applies_2e6d9f9fe35d_9 s e = true ↔ s "女兵征集由自治区或者设区的市人民政府征兵办公室组织实施" = true ∧
    e.sameCase = true ∧ e.identity "县级人民政府征兵办公室" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "政治考核、公示和办理入伍手续等工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级人民政府征兵办公室" "政治考核、公示和办理入伍手续等工作" = .yes := by
  unfold applies_2e6d9f9fe35d_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2e6d9f9fe35d_9 e
example : tests check_2e6d9f9fe35d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2e6d9f9fe35d_9 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十六条（节选）　征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织，本级卫生健康部门、公安机关分别负责实施，有关单位予以协助。
职责主体与前置条件
-/
def check_2e6d9f9fe35d_16 : Rule :=
  ⟨"本级卫生健康部门、公安机关", "实施", .responsible⟩
def applies_2e6d9f9fe35d_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织" && review check_2e6d9f9fe35d_16 e == .carriedOut
theorem rule_2e6d9f9fe35d_16 (s : String → Bool) (e : Evidence) :
    applies_2e6d9f9fe35d_16 s e = true ↔ s "征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织" = true ∧
    e.sameCase = true ∧ e.identity "本级卫生健康部门、公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "实施" = .yes ∧ e.conditions = .yes ∧ e.action "本级卫生健康部门、公安机关" "实施" = .yes := by
  unfold applies_2e6d9f9fe35d_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2e6d9f9fe35d_16 e
example : tests check_2e6d9f9fe35d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2e6d9f9fe35d_16 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十条（节选）　县级以上人民政府征兵办公室成立由公安机关负责人担任组长，兵役机关、教育部门等有关人员组成的政治考核组，对预定征集对象的政治态度、现实表现及其家庭成员等情况进行考核，出具考核意见，形成考核结论。
指定办理主体与事项
-/
def check_2e6d9f9fe35d_20 : Rule :=
  ⟨"公安机关", "负责人担任组长", .responsible⟩
def applies_2e6d9f9fe35d_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府征兵办公室成立" && review check_2e6d9f9fe35d_20 e == .carriedOut
theorem rule_2e6d9f9fe35d_20 (s : String → Bool) (e : Evidence) :
    applies_2e6d9f9fe35d_20 s e = true ↔ s "县级以上人民政府征兵办公室成立" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责人担任组长" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "负责人担任组长" = .yes := by
  unfold applies_2e6d9f9fe35d_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2e6d9f9fe35d_20 e
example : tests check_2e6d9f9fe35d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2e6d9f9fe35d_20 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十二条（节选）　自治区水行政主管部门所属的灌溉渠道、排水沟道、水文水资源等国有水工程管理机构负责所辖范围内水工程管理范围和保护范围的水行政监督检查工作，维护水事秩序。
职责主体与前置条件
-/
def check_1c7120a31bcb_12 : Rule :=
  ⟨"自治区水行政主管部门所属的灌溉渠道、排水沟道、水文水资源等国有水工程管理机构", "所辖范围内水工程管理范围和保护范围的水行政监督检查工作", .responsible⟩
def applies_1c7120a31bcb_12 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1c7120a31bcb_12 e == .carriedOut
theorem rule_1c7120a31bcb_12 (s : String → Bool) (e : Evidence) :
    applies_1c7120a31bcb_12 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区水行政主管部门所属的灌溉渠道、排水沟道、水文水资源等国有水工程管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "所辖范围内水工程管理范围和保护范围的水行政监督检查工作" = .yes ∧ e.conditions = .yes ∧ e.action "自治区水行政主管部门所属的灌溉渠道、排水沟道、水文水资源等国有水工程管理机构" "所辖范围内水工程管理范围和保护范围的水行政监督检查工作" = .yes := by
  unfold applies_1c7120a31bcb_12
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1c7120a31bcb_12 e
example : tests check_1c7120a31bcb_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1c7120a31bcb_12 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三条（节选）　中华人民共和国宁夏进出口商品检验局（以下简称宁夏商检局）主管全自治区进出口商品检验工作，其所属分支机构负责所辖地区的进出口商品检验工作。
职责主体与前置条件
-/
def check_f48e19602511_3 : Rule :=
  ⟨"其所属分支机构", "所辖地区的进出口商品检验工作", .responsible⟩
def applies_f48e19602511_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "中华人民共和国宁夏进出口商品检验局（以下简称宁夏商检局）主管全自治区进出口商品检验工作" && review check_f48e19602511_3 e == .carriedOut
theorem rule_f48e19602511_3 (s : String → Bool) (e : Evidence) :
    applies_f48e19602511_3 s e = true ↔ s "中华人民共和国宁夏进出口商品检验局（以下简称宁夏商检局）主管全自治区进出口商品检验工作" = true ∧
    e.sameCase = true ∧ e.identity "其所属分支机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "所辖地区的进出口商品检验工作" = .yes ∧ e.conditions = .yes ∧ e.action "其所属分支机构" "所辖地区的进出口商品检验工作" = .yes := by
  unfold applies_f48e19602511_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f48e19602511_3 e
example : tests check_f48e19602511_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f48e19602511_3 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
