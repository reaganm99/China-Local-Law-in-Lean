import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第三十五条（节选）　业主委员会任期内，业主委员会成员、业主代表出现空缺时，应当按照业主大会议事规则及时补足。
当时履责分支核对
-/
def check_d7f796a17a9e_35 : Rule := ⟨"业主委员会任期内，业主委员会成员、业主代表出现空缺时", .atEvent, "", .duty, "按照业主大会议事规则及时补足"⟩
theorem rule_d7f796a17a9e_35 (e : Evidence) :
    favorable (review check_d7f796a17a9e_35 e) ↔ supported check_d7f796a17a9e_35 e :=
  review_iff check_d7f796a17a9e_35 e
example : tests check_d7f796a17a9e_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十四条（节选）　农村公路经过集镇、村庄、学校、景点、工业园区等路段的，应当参照城市道路标准，同步建设市政公用设施。
条件履责分支核对
-/
def check_55469f52a95f_14 : Rule := ⟨"农村公路经过集镇、村庄、学校、景点、工业园区等路段的", .caseFact, "", .duty, "参照城市道路标准，同步建设市政公用设施"⟩
theorem rule_55469f52a95f_14 (e : Evidence) :
    favorable (review check_55469f52a95f_14 e) ↔ supported check_55469f52a95f_14 e :=
  review_iff check_55469f52a95f_14 e
example : tests check_55469f52a95f_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十五条（节选）　对有损毁危险的历史建筑，保护责任人不具备修缮能力的，所在地镇人民政府或者街道办事处应当组织维护和修缮。
条件履责分支核对
-/
def check_cb9e1d1b3a21_45 : Rule := ⟨"对有损毁危险的历史建筑，保护责任人不具备修缮能力的", .caseFact, "所在地镇人民政府或者街道办事处", .duty, "组织维护和修缮"⟩
theorem rule_cb9e1d1b3a21_45 (e : Evidence) :
    favorable (review check_cb9e1d1b3a21_45 e) ↔ supported check_cb9e1d1b3a21_45 e :=
  review_iff check_cb9e1d1b3a21_45 e
example : tests check_cb9e1d1b3a21_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十八条（节选）　工业固体废物污染环境、破坏生态，致使国家利益或者社会公共利益受到侵害，负有监督管理职责的行政机关违法行使职权或者不作为的，人民检察院应当依法履行督促职责。
条件履责分支核对
-/
def check_422cbb0e73f5_18 : Rule := ⟨"工业固体废物污染环境、破坏生态，致使国家利益或者社会公共利益受到侵害，负有监督管理职责的行政机关违法行使职权或者不作为的", .caseFact, "人民检察院", .duty, "依法履行督促职责"⟩
theorem rule_422cbb0e73f5_18 (e : Evidence) :
    favorable (review check_422cbb0e73f5_18 e) ↔ supported check_422cbb0e73f5_18 e :=
  review_iff check_422cbb0e73f5_18 e
example : tests check_422cbb0e73f5_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第十六条（节选）　对符合条件的未成年残疾人家庭申请无障碍改造的，县级市（区）人民政府应当给予适当补贴，或者按照规定的项目和标准给予免费改造。
条件履责分支核对
-/
def check_f7c25936246c_16 : Rule := ⟨"对符合条件的未成年残疾人家庭申请无障碍改造的", .caseFact, "县级市（区）人民政府", .duty, "给予适当补贴，或者按照规定的项目和标准给予免费改造"⟩
theorem rule_f7c25936246c_16 (e : Evidence) :
    favorable (review check_f7c25936246c_16 e) ↔ supported check_f7c25936246c_16 e :=
  review_iff check_f7c25936246c_16 e
example : tests check_f7c25936246c_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第十八条（节选）　在三山南山风景区内进行建设活动的，施工单位和个人应当服从三山南山风景区管理机构和有关部门的监督管理，采取措施保护周围景物、水体、野生动植物资源和地形地貌及公共设施，确保安全。
条件履责分支核对
-/
def check_16454eef4f5d_18 : Rule := ⟨"在三山南山风景区内进行建设活动的", .caseFact, "施工单位和个人", .duty, "服从三山南山风景区管理机构和有关部门的监督管理，采取措施保护周围景物、水体、野生动植物资源和地形地貌及公共设施，确保安全"⟩
theorem rule_16454eef4f5d_18 (e : Evidence) :
    favorable (review check_16454eef4f5d_18 e) ↔ supported check_16454eef4f5d_18 e :=
  review_iff check_16454eef4f5d_18 e
example : tests check_16454eef4f5d_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
