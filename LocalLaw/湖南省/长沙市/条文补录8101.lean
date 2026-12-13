import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十四条（节选）　常务委员会立法工作机构可以对有关地方性法规具体问题的询问进行研究、予以答复，
对字限定与同案行为核对
-/
def check_d3f3ca786257_54 : Rule :=
  ⟨"常务委员会立法工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究、予以答复"⟩
theorem rule_d3f3ca786257_54 (e : Evidence) :
    review check_d3f3ca786257_54 e = .matched ↔ confirmed check_d3f3ca786257_54 e :=
  matched_iff check_d3f3ca786257_54 e
example : tests check_d3f3ca786257_54 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第三条（节选）　市、县(市)人民政府应当将城乡建设档案管理纳入经济社会发展规划,规范城乡建设档案管理工作,保障城乡建设档案管理条件适应城乡建设发展的需要。
将字限定与同案行为核对
-/
def check_f9d79e449f34_3 : Rule :=
  ⟨"市、县(市)人民政府", false, .object, "城乡建设档案管理", "纳入", "经济社会发展规划,规范城乡建设档案管理工作,保障城乡建设档案管理条件适应城乡建设发展的需要"⟩
theorem rule_f9d79e449f34_3 (e : Evidence) :
    review check_f9d79e449f34_3 e = .matched ↔ confirmed check_f9d79e449f34_3 e :=
  matched_iff check_f9d79e449f34_3 e
example : tests check_f9d79e449f34_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十九条（节选）　城市建设档案馆应当对需要永久保存的城乡建设档案,采取光盘、磁盘及其他现代技术手段备份保存。
对字限定与同案行为核对
-/
def check_f9d79e449f34_19 : Rule :=
  ⟨"城市建设档案馆", false, .regarding, "需要永久保存的城乡建设档案,", "采取", "光盘、磁盘及其他现代技术手段备份保存"⟩
theorem rule_f9d79e449f34_19 (e : Evidence) :
    review check_f9d79e449f34_19 e = .matched ↔ confirmed check_f9d79e449f34_19 e :=
  matched_iff check_f9d79e449f34_19 e
example : tests check_f9d79e449f34_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十四条（节选）　沩山风景名胜区内的国家森林公园、国家水利风景区、国家考古遗址公园等规划的制定或者调整应当与沩山风景名胜区总体规划相协调。
与字限定与同案行为核对
-/
def check_169b04385274_14 : Rule :=
  ⟨"沩山风景名胜区内的国家森林公园、国家水利风景区、国家考古遗址公园等规划的制定或者调整", false, .withParty, "沩山风景名胜区总体规划", "相协调", ""⟩
theorem rule_169b04385274_14 (e : Evidence) :
    review check_169b04385274_14 e = .matched ↔ confirmed check_169b04385274_14 e :=
  matched_iff check_169b04385274_14 e
example : tests check_169b04385274_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十五条（节选）　沩山风景名胜区管理机构应当对风景名胜区内的建设项目进行监督。
对字限定与同案行为核对
-/
def check_169b04385274_25 : Rule :=
  ⟨"沩山风景名胜区管理机构", false, .regarding, "风景名胜区内的建设项目", "进行", "监督"⟩
theorem rule_169b04385274_25 (e : Evidence) :
    review check_169b04385274_25 e = .matched ↔ confirmed check_169b04385274_25 e :=
  matched_iff check_169b04385274_25 e
example : tests check_169b04385274_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十五条（节选）　农业农村、林业等管理部门应当为湿地范围内从事农业生产及居住生活的村（居）民提供技术支持，
为字限定与同案行为核对
-/
def check_b8f0e46ee953_15 : Rule :=
  ⟨"农业农村、林业等管理部门", false, .forParty, "湿地范围内从事农业生产及居住生活的村（居）民", "提供", "技术支持"⟩
theorem rule_b8f0e46ee953_15 (e : Evidence) :
    review check_b8f0e46ee953_15 e = .matched ↔ confirmed check_b8f0e46ee953_15 e :=
  matched_iff check_b8f0e46ee953_15 e
example : tests check_b8f0e46ee953_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
