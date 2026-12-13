import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十六条（节选）　天府新区管委会依法负责直管区的土地征收和国有土地上房屋征收与补偿工作。
职责分配中的具体承办事项
-/
def check_58ca21d3338a_16 : Rule :=
  ⟨"天府新区管委会", "依法负责直管区的土地征收和国有土地上房屋征收与补偿工作", .responsible⟩
def applies_58ca21d3338a_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_58ca21d3338a_16 e == .carriedOut
theorem rule_58ca21d3338a_16 (s : String → Bool) (e : Evidence) :
    applies_58ca21d3338a_16 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "天府新区管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法负责直管区的土地征收和国有土地上房屋征收与补偿工作" = .yes ∧ e.conditions = .yes ∧ e.action "天府新区管委会" "依法负责直管区的土地征收和国有土地上房屋征收与补偿工作" = .yes := by
  unfold applies_58ca21d3338a_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_58ca21d3338a_16 e
example : tests check_58ca21d3338a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_58ca21d3338a_16 (fun _ => false) e = false := rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十五条（节选）　秘书处在秘书长领导下，办理主席团交付的事项和处理会议日常事务工作，副秘书长协助秘书长工作。
协同办理与事项范围
-/
def check_9e9f764b8b56_15 : Rule :=
  ⟨"副秘书长", "协助秘书长工作", .responsible⟩
def applies_9e9f764b8b56_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "秘书处在秘书长领导下，办理主席团交付的事项和处理会议日常事务工作" && review check_9e9f764b8b56_15 e == .carriedOut
theorem rule_9e9f764b8b56_15 (s : String → Bool) (e : Evidence) :
    applies_9e9f764b8b56_15 s e = true ↔ s "秘书处在秘书长领导下，办理主席团交付的事项和处理会议日常事务工作" = true ∧
    e.sameCase = true ∧ e.identity "副秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助秘书长工作" = .yes ∧ e.conditions = .yes ∧ e.action "副秘书长" "协助秘书长工作" = .yes := by
  unfold applies_9e9f764b8b56_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9e9f764b8b56_15 e
example : tests check_9e9f764b8b56_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9e9f764b8b56_15 (fun _ => false) e = false := rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第三条（节选）　中国民用航空西南管理局（以下简称民航西南管理局）行使四川省行政区域内民用机场净空及电磁环境保护的行政管理职能，负责组织本条例的实施。
职责分配中的具体承办事项
-/
def check_1547c0c6a78f_3 : Rule :=
  ⟨"中国民用航空西南管理局（以下简称民航西南管理局）", "行使四川省行政区域内民用机场净空及电磁环境保护的行政管理职能", .responsible⟩
def applies_1547c0c6a78f_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1547c0c6a78f_3 e == .carriedOut
theorem rule_1547c0c6a78f_3 (s : String → Bool) (e : Evidence) :
    applies_1547c0c6a78f_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "中国民用航空西南管理局（以下简称民航西南管理局）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "行使四川省行政区域内民用机场净空及电磁环境保护的行政管理职能" = .yes ∧ e.conditions = .yes ∧ e.action "中国民用航空西南管理局（以下简称民航西南管理局）" "行使四川省行政区域内民用机场净空及电磁环境保护的行政管理职能" = .yes := by
  unfold applies_1547c0c6a78f_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1547c0c6a78f_3 e
example : tests check_1547c0c6a78f_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1547c0c6a78f_3 (fun _ => false) e = false := rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五条（节选）　村（居）民委员会和物业服务人依法配合做好安全用气宣传、燃气用户安全隐患整改等安全用气相关工作，及时劝阻违规用气行为，上报发现的安全隐患。
协同办理与事项范围
-/
def check_ce5c5d4d2554_5 : Rule :=
  ⟨"村（居）民委员会和物业服务人", "依法配合做好安全用气宣传、燃气用户安全隐患整改等安全用气相关工作", .responsible⟩
def applies_ce5c5d4d2554_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ce5c5d4d2554_5 e == .carriedOut
theorem rule_ce5c5d4d2554_5 (s : String → Bool) (e : Evidence) :
    applies_ce5c5d4d2554_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "村（居）民委员会和物业服务人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法配合做好安全用气宣传、燃气用户安全隐患整改等安全用气相关工作" = .yes ∧ e.conditions = .yes ∧ e.action "村（居）民委员会和物业服务人" "依法配合做好安全用气宣传、燃气用户安全隐患整改等安全用气相关工作" = .yes := by
  unfold applies_ce5c5d4d2554_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ce5c5d4d2554_5 e
example : tests check_ce5c5d4d2554_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ce5c5d4d2554_5 (fun _ => false) e = false := rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十九条（节选）　本条例具体应用中的问题，由四川省林业厅负责解释。
职责分配中的具体承办事项
-/
def check_e5ac3e7d973e_49 : Rule :=
  ⟨"四川省林业厅", "负责解释", .responsible⟩
def applies_e5ac3e7d973e_49 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例具体应用中的问题" && review check_e5ac3e7d973e_49 e == .carriedOut
theorem rule_e5ac3e7d973e_49 (s : String → Bool) (e : Evidence) :
    applies_e5ac3e7d973e_49 s e = true ↔ s "本条例具体应用中的问题" = true ∧
    e.sameCase = true ∧ e.identity "四川省林业厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "四川省林业厅" "负责解释" = .yes := by
  unfold applies_e5ac3e7d973e_49
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e5ac3e7d973e_49 e
example : tests check_e5ac3e7d973e_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e5ac3e7d973e_49 (fun _ => false) e = false := rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第二十二条（节选）　本条例实施中的具体问题，由省卫生厅负责解释。
职责分配中的具体承办事项
-/
def check_875c5f4972a4_22 : Rule :=
  ⟨"省卫生厅", "负责解释", .responsible⟩
def applies_875c5f4972a4_22 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例实施中的具体问题" && review check_875c5f4972a4_22 e == .carriedOut
theorem rule_875c5f4972a4_22 (s : String → Bool) (e : Evidence) :
    applies_875c5f4972a4_22 s e = true ↔ s "本条例实施中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "省卫生厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省卫生厅" "负责解释" = .yes := by
  unfold applies_875c5f4972a4_22
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_875c5f4972a4_22 e
example : tests check_875c5f4972a4_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_875c5f4972a4_22 (fun _ => false) e = false := rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十五条（节选）　三江新区管委会依法承担三江新区范围内的土地征收和国有土地上房屋征收、补偿与人员安置的具体工作。
职责分配中的具体承办事项
-/
def check_0f9fd624a703_15 : Rule :=
  ⟨"三江新区管委会", "依法承担三江新区范围内的土地征收和国有土地上房屋征收、补偿与人员安置的具体工作", .responsible⟩
def applies_0f9fd624a703_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_0f9fd624a703_15 e == .carriedOut
theorem rule_0f9fd624a703_15 (s : String → Bool) (e : Evidence) :
    applies_0f9fd624a703_15 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "三江新区管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法承担三江新区范围内的土地征收和国有土地上房屋征收、补偿与人员安置的具体工作" = .yes ∧ e.conditions = .yes ∧ e.action "三江新区管委会" "依法承担三江新区范围内的土地征收和国有土地上房屋征收、补偿与人员安置的具体工作" = .yes := by
  unfold applies_0f9fd624a703_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0f9fd624a703_15 e
example : tests check_0f9fd624a703_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0f9fd624a703_15 (fun _ => false) e = false := rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十七条（节选）　东部新区管委会依法承担东部新区范围内的土地征收和国有土地上房屋征收与补偿的具体工作。
职责分配中的具体承办事项
-/
def check_422eb1c415b2_17 : Rule :=
  ⟨"东部新区管委会", "依法承担东部新区范围内的土地征收和国有土地上房屋征收与补偿的具体工作", .responsible⟩
def applies_422eb1c415b2_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_422eb1c415b2_17 e == .carriedOut
theorem rule_422eb1c415b2_17 (s : String → Bool) (e : Evidence) :
    applies_422eb1c415b2_17 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "东部新区管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法承担东部新区范围内的土地征收和国有土地上房屋征收与补偿的具体工作" = .yes ∧ e.conditions = .yes ∧ e.action "东部新区管委会" "依法承担东部新区范围内的土地征收和国有土地上房屋征收与补偿的具体工作" = .yes := by
  unfold applies_422eb1c415b2_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_422eb1c415b2_17 e
example : tests check_422eb1c415b2_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_422eb1c415b2_17 (fun _ => false) e = false := rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第五十三条（节选）　管委会负责示范区政府采购和国有资产管理，接受成都市财政、国有资产管理部门的指导和监督。
职责分配中的具体承办事项
-/
def check_98d30541d00d_53 : Rule :=
  ⟨"管委会", "负责示范区政府采购和国有资产管理", .responsible⟩
def applies_98d30541d00d_53 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_98d30541d00d_53 e == .carriedOut
theorem rule_98d30541d00d_53 (s : String → Bool) (e : Evidence) :
    applies_98d30541d00d_53 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责示范区政府采购和国有资产管理" = .yes ∧ e.conditions = .yes ∧ e.action "管委会" "负责示范区政府采购和国有资产管理" = .yes := by
  unfold applies_98d30541d00d_53
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_98d30541d00d_53 e
example : tests check_98d30541d00d_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_98d30541d00d_53 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
