import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责，做好本辖区内乡村旅游促进相关工作。
乡镇和街道职责
-/
def check_35e5170346a1_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责，做好本辖区内乡村旅游促进相关工作", false⟩
theorem rule_35e5170346a1_5 (xs : List Entry) :
    review check_35e5170346a1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35e5170346a1_5 x :=
  witness _ _
example : tests check_35e5170346a1_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会开展乡村公共区域、闲置宅基地等清洁治理和公益卫生活动，保持乡村清洁卫生。
乡镇和街道职责
-/
def check_b649b4c03e2e_21 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会开展乡村公共区域、闲置宅基地等清洁治理和公益卫生活动，保持乡村清洁卫生", false⟩
theorem rule_b649b4c03e2e_21 (xs : List Entry) :
    review check_b649b4c03e2e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b649b4c03e2e_21 x :=
  witness _ _
example : tests check_b649b4c03e2e_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第四条（节选）　村民委员会、居民委员会应当将反餐饮浪费纳入村规民约、居民公约，倡导婚丧喜庆节约用餐。
村居委员会职责
-/
def check_771c1fab33d0_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "将反餐饮浪费纳入村规民约、居民公约，倡导婚丧喜庆节约用餐", false⟩
theorem rule_771c1fab33d0_4 (xs : List Entry) :
    review check_771c1fab33d0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_771c1fab33d0_4 x :=
  witness _ _
example : tests check_771c1fab33d0_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第八条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能，协助做好居家养老服务工作。
村居委员会职责
-/
def check_9cdedb8abc3d_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能，协助做好居家养老服务工作", false⟩
theorem rule_9cdedb8abc3d_8 (xs : List Entry) :
    review check_9cdedb8abc3d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9cdedb8abc3d_8 x :=
  witness _ _
example : tests check_9cdedb8abc3d_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定相关部门和人员负责文明行为促进工作。
乡镇和街道职责
-/
def check_54c40e0d3ebe_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，确定相关部门和人员负责文明行为促进工作", false⟩
theorem rule_54c40e0d3ebe_7 (xs : List Entry) :
    review check_54c40e0d3ebe_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54c40e0d3ebe_7 x :=
  witness _ _
example : tests check_54c40e0d3ebe_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第四十一条（节选）　乡（镇）人民政府、街道办事处应当指导村民委员会、居民委员会，将文明行为促进工作与文明村镇、文明社区建设工作结合起来，推进移风易俗，摒弃陈规陋习。
乡镇和街道职责
-/
def check_54c40e0d3ebe_41 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村民委员会、居民委员会，将文明行为促进工作与文明村镇、文明社区建设工作结合起来，推进移风易俗，摒弃陈规陋习", false⟩
theorem rule_54c40e0d3ebe_41 (xs : List Entry) :
    review check_54c40e0d3ebe_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54c40e0d3ebe_41 x :=
  witness _ _
example : tests check_54c40e0d3ebe_41 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
