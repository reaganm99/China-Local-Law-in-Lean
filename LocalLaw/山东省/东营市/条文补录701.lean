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

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十条（节选）　任何单位和个人不得非法干预、影响招标投标过程及结果。
普遍禁止
-/
def check_23826127f011_10 : Rule := ⟨.publicActors, "任何单位和个人", "非法干预、影响招标投标过程及结果", true⟩
theorem rule_23826127f011_10 (xs : List Entry) :
    review check_23826127f011_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23826127f011_10 x :=
  witness _ _
example : tests check_23826127f011_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将全民健身工作纳入基层公共服务体系，协调、指导本辖区全民健身工作，结合实际组织开展全民健身活动。
乡镇和街道职责
-/
def check_0bd4a23a317b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将全民健身工作纳入基层公共服务体系，协调、指导本辖区全民健身工作，结合实际组织开展全民健身活动", false⟩
theorem rule_0bd4a23a317b_4 (xs : List Entry) :
    review check_0bd4a23a317b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bd4a23a317b_4 x :=
  witness _ _
example : tests check_0bd4a23a317b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第六条（节选）　居民委员会、村民委员会应当开展依法、文明养犬的宣传教育活动，引导和督促养犬人依法履行免疫和登记等义务，配合相关部门做好养犬的日常管理工作，及时调解因养犬引起的纠纷。
村居委员会职责
-/
def check_9ef7b94ca5c5_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "开展依法、文明养犬的宣传教育活动，引导和督促养犬人依法履行免疫和登记等义务，配合相关部门做好养犬的日常管理工作，及时调解因养犬引起的纠纷", false⟩
theorem rule_9ef7b94ca5c5_6 (xs : List Entry) :
    review check_9ef7b94ca5c5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ef7b94ca5c5_6 x :=
  witness _ _
example : tests check_9ef7b94ca5c5_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四条（节选）　村民委员会、居民委员会应当加强文明行为宣传和引导，协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_e77ecc27275b_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为宣传和引导，协助相关单位开展文明行为促进工作", false⟩
theorem rule_e77ecc27275b_4 (xs : List Entry) :
    review check_e77ecc27275b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e77ecc27275b_4 x :=
  witness _ _
example : tests check_e77ecc27275b_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好辖区内的湿地保护相关工作，村民委员会、居民委员会组织群众予以协助。
乡镇和街道职责
-/
def check_68bcc2768834_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好辖区内的湿地保护相关工作，村民委员会、居民委员会组织群众予以协助", false⟩
theorem rule_68bcc2768834_5 (xs : List Entry) :
    review check_68bcc2768834_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68bcc2768834_5 x :=
  witness _ _
example : tests check_68bcc2768834_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十六条（节选）　各级人民政府以及有关部门应当采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，维护湿地生态功能稳定。
各级职责
-/
def check_68bcc2768834_16 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，维护湿地生态功能稳定", false⟩
theorem rule_68bcc2768834_16 (xs : List Entry) :
    review check_68bcc2768834_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68bcc2768834_16 x :=
  witness _ _
example : tests check_68bcc2768834_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第四条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好生活垃圾分类组织、动员、宣传、指导等工作。
村居委员会职责
-/
def check_6c99f1471f73_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好生活垃圾分类组织、动员、宣传、指导等工作", false⟩
theorem rule_6c99f1471f73_4 (xs : List Entry) :
    review check_6c99f1471f73_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c99f1471f73_4 x :=
  witness _ _
example : tests check_6c99f1471f73_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十五条（节选）　各级人民政府应当组织有关部门建立护林组织，根据实际需要建设护林设施，划定护林责任区，配备专职或者兼职护林员。
各级职责
-/
def check_5658314f30bb_25 : Rule := ⟨.localLevels, "各级人民政府", "组织有关部门建立护林组织，根据实际需要建设护林设施，划定护林责任区，配备专职或者兼职护林员", false⟩
theorem rule_5658314f30bb_25 (xs : List Entry) :
    review check_5658314f30bb_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5658314f30bb_25 x :=
  witness _ _
example : tests check_5658314f30bb_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
