import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第十七条（节选）　国家机关、社会团体、企业事业组织以及公民依法向市人大常委会书面提出的对规范性文件的审查建议，由法工委负责接收、登记，会同有关委员会审查研究。
职责分配中的具体承办事项
-/
def check_5b5b877011dc_17 : Rule :=
  ⟨"法工委", "负责接收、登记", .responsible⟩
def applies_5b5b877011dc_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "国家机关、社会团体、企业事业组织以及公民依法向市人大常委会书面提出的对规范性文件的审查建议" && review check_5b5b877011dc_17 e == .carriedOut
theorem rule_5b5b877011dc_17 (s : String → Bool) (e : Evidence) :
    applies_5b5b877011dc_17 s e = true ↔ s "国家机关、社会团体、企业事业组织以及公民依法向市人大常委会书面提出的对规范性文件的审查建议" = true ∧
    e.sameCase = true ∧ e.identity "法工委" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责接收、登记" = .yes ∧ e.conditions = .yes ∧ e.action "法工委" "负责接收、登记" = .yes := by
  unfold applies_5b5b877011dc_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5b5b877011dc_17 e
example : tests check_5b5b877011dc_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5b5b877011dc_17 (fun _ => false) e = false := rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十九条（节选）　本条例的具体应用问题，由市物价局负责解释。
职责分配中的具体承办事项
-/
def check_af5ba4684db7_39 : Rule :=
  ⟨"市物价局", "负责解释", .responsible⟩
def applies_af5ba4684db7_39 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例的具体应用问题" && review check_af5ba4684db7_39 e == .carriedOut
theorem rule_af5ba4684db7_39 (s : String → Bool) (e : Evidence) :
    applies_af5ba4684db7_39 s e = true ↔ s "本条例的具体应用问题" = true ∧
    e.sameCase = true ∧ e.identity "市物价局" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "市物价局" "负责解释" = .yes := by
  unfold applies_af5ba4684db7_39
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af5ba4684db7_39 e
example : tests check_af5ba4684db7_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af5ba4684db7_39 (fun _ => false) e = false := rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十六条（节选）　市红十字会会同市教育、卫生健康部门研究制定本市中小学生、婴幼儿住院医疗互助基金有关政策，市、区红十字会负责基金的日常运行管理。
职责分配中的具体承办事项
-/
def check_ed8919f13dc8_16 : Rule :=
  ⟨"市、区红十字会", "负责基金的日常运行管理", .responsible⟩
def applies_ed8919f13dc8_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市红十字会会同市教育、卫生健康部门研究制定本市中小学生、婴幼儿住院医疗互助基金有关政策" && review check_ed8919f13dc8_16 e == .carriedOut
theorem rule_ed8919f13dc8_16 (s : String → Bool) (e : Evidence) :
    applies_ed8919f13dc8_16 s e = true ↔ s "市红十字会会同市教育、卫生健康部门研究制定本市中小学生、婴幼儿住院医疗互助基金有关政策" = true ∧
    e.sameCase = true ∧ e.identity "市、区红十字会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责基金的日常运行管理" = .yes ∧ e.conditions = .yes ∧ e.action "市、区红十字会" "负责基金的日常运行管理" = .yes := by
  unfold applies_ed8919f13dc8_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ed8919f13dc8_16 e
example : tests check_ed8919f13dc8_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ed8919f13dc8_16 (fun _ => false) e = false := rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第二十五条（节选）　联席会议由工会负责召集，由职工代表团（组）长、民主管理专门小组（委员会）负责人、主席团成员、工会委员会委员参加。
职责分配中的具体承办事项
-/
def check_2e3e8cbd58a1_25 : Rule :=
  ⟨"工会", "负责召集", .responsible⟩
def applies_2e3e8cbd58a1_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "联席会议" && review check_2e3e8cbd58a1_25 e == .carriedOut
theorem rule_2e3e8cbd58a1_25 (s : String → Bool) (e : Evidence) :
    applies_2e3e8cbd58a1_25 s e = true ↔ s "联席会议" = true ∧
    e.sameCase = true ∧ e.identity "工会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责召集" = .yes ∧ e.conditions = .yes ∧ e.action "工会" "负责召集" = .yes := by
  unfold applies_2e3e8cbd58a1_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2e3e8cbd58a1_25 e
example : tests check_2e3e8cbd58a1_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2e3e8cbd58a1_25 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
