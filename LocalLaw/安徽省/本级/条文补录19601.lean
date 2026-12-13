import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第十一条（节选）　各部门、各单位每年年末应将当年参加义务植树的人数、地点、数量、成活率和下年度义务植树的人数，填写《义务植树登记卡》上报当地绿化委员会，市、县（区）绿化委员会负责核实，每年考核一次。
职责主体与前置条件
-/
def check_79391f39f5c7_11 : Rule :=
  ⟨"市、县（区）绿化委员会", "核实", .responsible⟩
def applies_79391f39f5c7_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "各部门、各单位每年年末应将当年参加义务植树的人数、地点、数量、成活率和下年度义务植树的人数，填写《义务植树登记卡》上报当地绿化委员会" && review check_79391f39f5c7_11 e == .carriedOut
theorem rule_79391f39f5c7_11 (s : String → Bool) (e : Evidence) :
    applies_79391f39f5c7_11 s e = true ↔ s "各部门、各单位每年年末应将当年参加义务植树的人数、地点、数量、成活率和下年度义务植树的人数，填写《义务植树登记卡》上报当地绿化委员会" = true ∧
    e.sameCase = true ∧ e.identity "市、县（区）绿化委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "核实" = .yes ∧ e.conditions = .yes ∧ e.action "市、县（区）绿化委员会" "核实" = .yes := by
  unfold applies_79391f39f5c7_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_79391f39f5c7_11 e
example : tests check_79391f39f5c7_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_79391f39f5c7_11 (fun _ => false) e = false := rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第五条（节选）　居民委员会由主任、副主任和委员共五至七人组成，具体人数由不设区的市、市辖区人民政府根据居民委员会的规模大小确定。
指定办理主体与事项
-/
def check_207c37535c43_5 : Rule :=
  ⟨"不设区的市、市辖区人民政府", "根据居民委员会的规模大小确定", .responsible⟩
def applies_207c37535c43_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "居民委员会由主任、副主任和委员共五至七人组成，具体人数" && review check_207c37535c43_5 e == .carriedOut
theorem rule_207c37535c43_5 (s : String → Bool) (e : Evidence) :
    applies_207c37535c43_5 s e = true ↔ s "居民委员会由主任、副主任和委员共五至七人组成，具体人数" = true ∧
    e.sameCase = true ∧ e.identity "不设区的市、市辖区人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "根据居民委员会的规模大小确定" = .yes ∧ e.conditions = .yes ∧ e.action "不设区的市、市辖区人民政府" "根据居民委员会的规模大小确定" = .yes := by
  unfold applies_207c37535c43_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_207c37535c43_5 e
example : tests check_207c37535c43_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_207c37535c43_5 (fun _ => false) e = false := rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十二条（节选）　无证或者越界勘查、开采矿产资源，非法买卖、出租或者以其他形式转让矿产资源，擅自转让探矿权、采矿权，拒不缴纳有关税费等违法行为，由登记管理机关依照有关法律、行政法规的规定予以处罚。
指定办理主体与事项
-/
def check_a5e857bb1b65_42 : Rule :=
  ⟨"登记管理机关", "依照有关法律、行政法规的规定予以处罚", .responsible⟩
def applies_a5e857bb1b65_42 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "无证或者越界勘查、开采矿产资源，非法买卖、出租或者以其他形式转让矿产资源，擅自转让探矿权、采矿权，拒不缴纳有关税费等违法行为" && review check_a5e857bb1b65_42 e == .carriedOut
theorem rule_a5e857bb1b65_42 (s : String → Bool) (e : Evidence) :
    applies_a5e857bb1b65_42 s e = true ↔ s "无证或者越界勘查、开采矿产资源，非法买卖、出租或者以其他形式转让矿产资源，擅自转让探矿权、采矿权，拒不缴纳有关税费等违法行为" = true ∧
    e.sameCase = true ∧ e.identity "登记管理机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依照有关法律、行政法规的规定予以处罚" = .yes ∧ e.conditions = .yes ∧ e.action "登记管理机关" "依照有关法律、行政法规的规定予以处罚" = .yes := by
  unfold applies_a5e857bb1b65_42
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a5e857bb1b65_42 e
example : tests check_a5e857bb1b65_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a5e857bb1b65_42 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
