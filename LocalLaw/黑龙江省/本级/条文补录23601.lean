import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十二条（节选）　新区综合行政执法机构集中统一行使行政处罚权以及法律、法规规定的与行政处罚权有关的行政强制措施。
列明单位的具体履职事项
-/
def check_f25e31399f35_52 : Rule :=
  ⟨"新区综合行政执法机构", "集中统一行使行政处罚权以及法律、法规规定的与行政处罚权有关的行政强制措施", .responsible⟩
def applies_f25e31399f35_52 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_f25e31399f35_52 e == .carriedOut
theorem rule_f25e31399f35_52 (s : String → Bool) (e : Evidence) :
    applies_f25e31399f35_52 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "新区综合行政执法机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "集中统一行使行政处罚权以及法律、法规规定的与行政处罚权有关的行政强制措施" = .yes ∧ e.conditions = .yes ∧ e.action "新区综合行政执法机构" "集中统一行使行政处罚权以及法律、法规规定的与行政处罚权有关的行政强制措施" = .yes := by
  unfold applies_f25e31399f35_52
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f25e31399f35_52 e
example : tests check_f25e31399f35_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f25e31399f35_52 (fun _ => false) e = false := rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十六条（节选）　违反本条例第二十六条、第二十八条第（一）、（二）、（三）项、第四十条规定的，由质量技术监督、工商行政、物价管理部门依法处罚。
指定单位办理及其前提
-/
def check_0256bb63654b_46 : Rule :=
  ⟨"质量技术监督、工商行政、物价管理部门", "依法处罚", .responsible⟩
def applies_0256bb63654b_46 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第二十六条、第二十八条第（一）、（二）、（三）项、第四十条规定的" && review check_0256bb63654b_46 e == .carriedOut
theorem rule_0256bb63654b_46 (s : String → Bool) (e : Evidence) :
    applies_0256bb63654b_46 s e = true ↔ s "违反本条例第二十六条、第二十八条第（一）、（二）、（三）项、第四十条规定的" = true ∧
    e.sameCase = true ∧ e.identity "质量技术监督、工商行政、物价管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法处罚" = .yes ∧ e.conditions = .yes ∧ e.action "质量技术监督、工商行政、物价管理部门" "依法处罚" = .yes := by
  unfold applies_0256bb63654b_46
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0256bb63654b_46 e
example : tests check_0256bb63654b_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0256bb63654b_46 (fun _ => false) e = false := rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第五条（节选）　县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
指定单位办理及其前提
-/
def check_b3b514684164_5 : Rule :=
  ⟨"本级人民政府消防救援机构", "负责实施", .responsible⟩
def applies_b3b514684164_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并" && review check_b3b514684164_5 e == .carriedOut
theorem rule_b3b514684164_5 (s : String → Bool) (e : Evidence) :
    applies_b3b514684164_5 s e = true ↔ s "县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并" = true ∧
    e.sameCase = true ∧ e.identity "本级人民政府消防救援机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责实施" = .yes ∧ e.conditions = .yes ∧ e.action "本级人民政府消防救援机构" "负责实施" = .yes := by
  unfold applies_b3b514684164_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b3b514684164_5 e
example : tests check_b3b514684164_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b3b514684164_5 (fun _ => false) e = false := rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十八条（节选）　（二）行政机关组织的有关活动或者其主管的中介机构提供的有关服务无规定期限的，由该行政机关确定并向社会公开；
指定单位办理及其前提
-/
def check_5c0b07f7e66c_38 : Rule :=
  ⟨"该行政机关", "确定并向社会公开", .responsible⟩
def applies_5c0b07f7e66c_38 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）行政机关组织的有关活动或者其主管的中介机构提供的有关服务无规定期限的" && review check_5c0b07f7e66c_38 e == .carriedOut
theorem rule_5c0b07f7e66c_38 (s : String → Bool) (e : Evidence) :
    applies_5c0b07f7e66c_38 s e = true ↔ s "（二）行政机关组织的有关活动或者其主管的中介机构提供的有关服务无规定期限的" = true ∧
    e.sameCase = true ∧ e.identity "该行政机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "确定并向社会公开" = .yes ∧ e.conditions = .yes ∧ e.action "该行政机关" "确定并向社会公开" = .yes := by
  unfold applies_5c0b07f7e66c_38
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5c0b07f7e66c_38 e
example : tests check_5c0b07f7e66c_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5c0b07f7e66c_38 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
