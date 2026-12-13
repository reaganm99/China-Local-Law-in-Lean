import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十五条（节选）　违反本条例第十六条第（七）、（八）项规定及其他构成违反治安管理行为的，由敦煌市公安机关依法给予处罚。
指定单位办理及其前提
-/
def check_5c4892e7d977_35 : Rule :=
  ⟨"敦煌市公安机关", "依法给予处罚", .responsible⟩
def applies_5c4892e7d977_35 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第十六条第（七）、（八）项规定及其他构成违反治安管理行为的" && review check_5c4892e7d977_35 e == .carriedOut
theorem rule_5c4892e7d977_35 (s : String → Bool) (e : Evidence) :
    applies_5c4892e7d977_35 s e = true ↔ s "违反本条例第十六条第（七）、（八）项规定及其他构成违反治安管理行为的" = true ∧
    e.sameCase = true ∧ e.identity "敦煌市公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法给予处罚" = .yes ∧ e.conditions = .yes ∧ e.action "敦煌市公安机关" "依法给予处罚" = .yes := by
  unfold applies_5c4892e7d977_35
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5c4892e7d977_35 e
example : tests check_5c4892e7d977_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5c4892e7d977_35 (fun _ => false) e = false := rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十七条（节选）　违反本条例第二十六条规定的，由敦煌莫高窟保护管理机构责令停止拍摄，没收拍摄所得全部文物资料，情节严重的，移送公安机关处理。
指定单位办理及其前提
-/
def check_5c4892e7d977_37 : Rule :=
  ⟨"敦煌莫高窟保护管理机构", "责令停止拍摄，没收拍摄所得全部文物资料，情节严重的，移送公安机关处理", .responsible⟩
def applies_5c4892e7d977_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第二十六条规定的" && review check_5c4892e7d977_37 e == .carriedOut
theorem rule_5c4892e7d977_37 (s : String → Bool) (e : Evidence) :
    applies_5c4892e7d977_37 s e = true ↔ s "违反本条例第二十六条规定的" = true ∧
    e.sameCase = true ∧ e.identity "敦煌莫高窟保护管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令停止拍摄，没收拍摄所得全部文物资料，情节严重的，移送公安机关处理" = .yes ∧ e.conditions = .yes ∧ e.action "敦煌莫高窟保护管理机构" "责令停止拍摄，没收拍摄所得全部文物资料，情节严重的，移送公安机关处理" = .yes := by
  unfold applies_5c4892e7d977_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5c4892e7d977_37 e
example : tests check_5c4892e7d977_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5c4892e7d977_37 (fun _ => false) e = false := rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第六条（节选）　省人民政府财政部门管理全省会计工作，市（州）、县（市、区）人民政府财政部门管理本行政区域内的会计工作。
明示公职主体的承办范围
-/
def check_e3ba323f7c05_6 : Rule :=
  ⟨"省人民政府财政部门", "管理全省会计工作，市（州）、县（市、区）人民政府财政部门管理本行政区域内的会计工作", .responsible⟩
def applies_e3ba323f7c05_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_e3ba323f7c05_6 e == .carriedOut
theorem rule_e3ba323f7c05_6 (s : String → Bool) (e : Evidence) :
    applies_e3ba323f7c05_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府财政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "管理全省会计工作，市（州）、县（市、区）人民政府财政部门管理本行政区域内的会计工作" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府财政部门" "管理全省会计工作，市（州）、县（市、区）人民政府财政部门管理本行政区域内的会计工作" = .yes := by
  unfold applies_e3ba323f7c05_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e3ba323f7c05_6 e
example : tests check_e3ba323f7c05_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e3ba323f7c05_6 (fun _ => false) e = false := rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十条（节选）　（四）一次死亡10人以上的特大矿山事故，由省人民政府组织矿山企业主管部门、劳动、公安、监察部门和工会组成事故调查组，进行调查；
指定单位办理及其前提
-/
def check_921601252106_20 : Rule :=
  ⟨"省人民政府", "组织矿山企业主管部门、劳动、公安、监察部门和工会组成事故调查组，进行调查", .responsible⟩
def applies_921601252106_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（四）一次死亡10人以上的特大矿山事故" && review check_921601252106_20 e == .carriedOut
theorem rule_921601252106_20 (s : String → Bool) (e : Evidence) :
    applies_921601252106_20 s e = true ↔ s "（四）一次死亡10人以上的特大矿山事故" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织矿山企业主管部门、劳动、公安、监察部门和工会组成事故调查组，进行调查" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "组织矿山企业主管部门、劳动、公安、监察部门和工会组成事故调查组，进行调查" = .yes := by
  unfold applies_921601252106_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_921601252106_20 e
example : tests check_921601252106_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_921601252106_20 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
