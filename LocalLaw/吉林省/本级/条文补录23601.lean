import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四条（节选）　主任会议处理常务委员会的重要日常工作。
列明单位的具体履职事项
-/
def check_896b435b3e96_4 : Rule :=
  ⟨"主任会议", "处理常务委员会的重要日常工作", .responsible⟩
def applies_896b435b3e96_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_896b435b3e96_4 e == .carriedOut
theorem rule_896b435b3e96_4 (s : String → Bool) (e : Evidence) :
    applies_896b435b3e96_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "处理常务委员会的重要日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "处理常务委员会的重要日常工作" = .yes := by
  unfold applies_896b435b3e96_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_896b435b3e96_4 e
example : tests check_896b435b3e96_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_896b435b3e96_4 (fun _ => false) e = false := rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十九条（节选）　（五）人民法院、人民检察院、其他相关行业主管部门按照各自职责做好金融风险防范与处置工作。
明示公职主体的承办范围
-/
def check_3654ed5b08b4_39 : Rule :=
  ⟨"（五）人民法院、人民检察院、其他相关行业主管部门", "按照各自职责做好金融风险防范与处置工作", .responsible⟩
def applies_3654ed5b08b4_39 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_3654ed5b08b4_39 e == .carriedOut
theorem rule_3654ed5b08b4_39 (s : String → Bool) (e : Evidence) :
    applies_3654ed5b08b4_39 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（五）人民法院、人民检察院、其他相关行业主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "按照各自职责做好金融风险防范与处置工作" = .yes ∧ e.conditions = .yes ∧ e.action "（五）人民法院、人民检察院、其他相关行业主管部门" "按照各自职责做好金融风险防范与处置工作" = .yes := by
  unfold applies_3654ed5b08b4_39
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3654ed5b08b4_39 e
example : tests check_3654ed5b08b4_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3654ed5b08b4_39 (fun _ => false) e = false := rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三条（节选）　县级以上人民政府卫生行政部门管理本行政区域内的母婴保健工作；
明示公职主体的承办范围
-/
def check_ef929c25537b_3 : Rule :=
  ⟨"县级以上人民政府卫生行政部门", "管理本行政区域内的母婴保健工作", .responsible⟩
def applies_ef929c25537b_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ef929c25537b_3 e == .carriedOut
theorem rule_ef929c25537b_3 (s : String → Bool) (e : Evidence) :
    applies_ef929c25537b_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府卫生行政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "管理本行政区域内的母婴保健工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府卫生行政部门" "管理本行政区域内的母婴保健工作" = .yes := by
  unfold applies_ef929c25537b_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ef929c25537b_3 e
example : tests check_ef929c25537b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ef929c25537b_3 (fun _ => false) e = false := rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十七条（节选）　水网工程管理范围和保护范围由水网工程管理单位设立界桩、界碑、公告牌、警示标志等标识标牌，并在重要部位采取相应的安全防护措施。
指定单位办理及其前提
-/
def check_c24229e3dc52_27 : Rule :=
  ⟨"水网工程管理单位", "设立界桩、界碑、公告牌、警示标志等标识标牌，并在重要部位采取相应的安全防护措施", .responsible⟩
def applies_c24229e3dc52_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "水网工程管理范围和保护范围" && review check_c24229e3dc52_27 e == .carriedOut
theorem rule_c24229e3dc52_27 (s : String → Bool) (e : Evidence) :
    applies_c24229e3dc52_27 s e = true ↔ s "水网工程管理范围和保护范围" = true ∧
    e.sameCase = true ∧ e.identity "水网工程管理单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设立界桩、界碑、公告牌、警示标志等标识标牌，并在重要部位采取相应的安全防护措施" = .yes ∧ e.conditions = .yes ∧ e.action "水网工程管理单位" "设立界桩、界碑、公告牌、警示标志等标识标牌，并在重要部位采取相应的安全防护措施" = .yes := by
  unfold applies_c24229e3dc52_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c24229e3dc52_27 e
example : tests check_c24229e3dc52_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c24229e3dc52_27 (fun _ => false) e = false := rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第二十一条（节选）　违反本条例第十四条（一）、（三）、（四）、（六）项规定，采取破坏性开采方法开采矿产资源的，由县级以上人民政府地质矿产主管部门责令改正，并处以相当于矿产资源损失价值10％以上50％以下的罚款；
指定单位办理及其前提
-/
def check_60f8bc77ca1d_21 : Rule :=
  ⟨"县级以上人民政府地质矿产主管部门", "责令改正，并处以相当于矿产资源损失价值10％以上50％以下的罚款", .responsible⟩
def applies_60f8bc77ca1d_21 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第十四条（一）、（三）、（四）、（六）项规定，采取破坏性开采方法开采矿产资源的" && review check_60f8bc77ca1d_21 e == .carriedOut
theorem rule_60f8bc77ca1d_21 (s : String → Bool) (e : Evidence) :
    applies_60f8bc77ca1d_21 s e = true ↔ s "违反本条例第十四条（一）、（三）、（四）、（六）项规定，采取破坏性开采方法开采矿产资源的" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府地质矿产主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正，并处以相当于矿产资源损失价值10％以上50％以下的罚款" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府地质矿产主管部门" "责令改正，并处以相当于矿产资源损失价值10％以上50％以下的罚款" = .yes := by
  unfold applies_60f8bc77ca1d_21
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_60f8bc77ca1d_21 e
example : tests check_60f8bc77ca1d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_60f8bc77ca1d_21 (fun _ => false) e = false := rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十一条（节选）　公安机关依法对涉嫌吸毒人员进行吸毒检测。
明示公职主体的承办范围
-/
def check_d544f69c1a05_21 : Rule :=
  ⟨"公安机关", "依法对涉嫌吸毒人员进行吸毒检测", .responsible⟩
def applies_d544f69c1a05_21 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d544f69c1a05_21 e == .carriedOut
theorem rule_d544f69c1a05_21 (s : String → Bool) (e : Evidence) :
    applies_d544f69c1a05_21 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法对涉嫌吸毒人员进行吸毒检测" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "依法对涉嫌吸毒人员进行吸毒检测" = .yes := by
  unfold applies_d544f69c1a05_21
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d544f69c1a05_21 e
example : tests check_d544f69c1a05_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d544f69c1a05_21 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
