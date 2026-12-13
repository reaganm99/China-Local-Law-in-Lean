import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十八条（节选）　违法本办法规定，应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_07312b78c923_58 : Rule :=
  ⟨"违法本办法规定，应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_07312b78c923_58 (e : Evidence) :
    documented check_07312b78c923_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_07312b78c923_58.matter = .yes ∧
      e.identified check_07312b78c923_58.basis = .yes ∧ e.fits check_07312b78c923_58.matter check_07312b78c923_58.basis = .yes ∧
      condition check_07312b78c923_58.mode e = true ∧ e.performed check_07312b78c923_58.basis check_07312b78c923_58.action = .yes :=
  documented_iff check_07312b78c923_58 e
example : tests check_07312b78c923_58 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十四条（节选）　修改后的城乡规划，在报审批机关审批前，应当依照本办法第十五条规定办理。
转引依据与办理记录
-/
def check_751548831eca_24 : Rule :=
  ⟨"修改后的城乡规划，在报审批机关审批前，应当", "本办法第十五条规定", "办理", .direct⟩
theorem rule_751548831eca_24 (e : Evidence) :
    documented check_751548831eca_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_751548831eca_24.matter = .yes ∧
      e.identified check_751548831eca_24.basis = .yes ∧ e.fits check_751548831eca_24.matter check_751548831eca_24.basis = .yes ∧
      condition check_751548831eca_24.mode e = true ∧ e.performed check_751548831eca_24.basis check_751548831eca_24.action = .yes :=
  documented_iff check_751548831eca_24 e
example : tests check_751548831eca_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第九条（节选）　居民委员会成员的候选人由选民10人以上、户代表５人以上联名提出，居民小组也可以提名，选举小组根据多数选民的意见确定正式候选人。
转引依据与办理记录
-/
def check_e7cb6bfaa6d1_9 : Rule :=
  ⟨"居民委员会成员的候选人由选民10人以上、户代表５人以上联名提出，居民小组也可以提名，选举小组", "多数选民的意见", "确定正式候选人", .direct⟩
theorem rule_e7cb6bfaa6d1_9 (e : Evidence) :
    documented check_e7cb6bfaa6d1_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_e7cb6bfaa6d1_9.matter = .yes ∧
      e.identified check_e7cb6bfaa6d1_9.basis = .yes ∧ e.fits check_e7cb6bfaa6d1_9.matter check_e7cb6bfaa6d1_9.basis = .yes ∧
      condition check_e7cb6bfaa6d1_9.mode e = true ∧ e.performed check_e7cb6bfaa6d1_9.basis check_e7cb6bfaa6d1_9.action = .yes :=
  documented_iff check_e7cb6bfaa6d1_9 e
example : tests check_e7cb6bfaa6d1_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十二条（节选）　经营性人力资源服务机构提供免费职业介绍等公益性就业服务的，按照有关规定给予补助。
转引依据与办理记录
-/
def check_b55d1ba6d076_42 : Rule :=
  ⟨"经营性人力资源服务机构提供免费职业介绍等公益性就业服务的，", "有关规定", "给予补助", .direct⟩
theorem rule_b55d1ba6d076_42 (e : Evidence) :
    documented check_b55d1ba6d076_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_b55d1ba6d076_42.matter = .yes ∧
      e.identified check_b55d1ba6d076_42.basis = .yes ∧ e.fits check_b55d1ba6d076_42.matter check_b55d1ba6d076_42.basis = .yes ∧
      condition check_b55d1ba6d076_42.mode e = true ∧ e.performed check_b55d1ba6d076_42.basis check_b55d1ba6d076_42.action = .yes :=
  documented_iff check_b55d1ba6d076_42 e
example : tests check_b55d1ba6d076_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十七条（节选）　企业应当建立健全职业教育培训制度，按照国家和自治区有关规定提取职工教育经费，用于对职工职业技能培训和继续教育培训。
转引依据与办理记录
-/
def check_b55d1ba6d076_47 : Rule :=
  ⟨"企业应当建立健全职业教育培训制度，", "国家和自治区有关规定", "提取职工教育经费，用于对职工职业技能培训和继续教育培训", .direct⟩
theorem rule_b55d1ba6d076_47 (e : Evidence) :
    documented check_b55d1ba6d076_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_b55d1ba6d076_47.matter = .yes ∧
      e.identified check_b55d1ba6d076_47.basis = .yes ∧ e.fits check_b55d1ba6d076_47.matter check_b55d1ba6d076_47.basis = .yes ∧
      condition check_b55d1ba6d076_47.mode e = true ∧ e.performed check_b55d1ba6d076_47.basis check_b55d1ba6d076_47.action = .yes :=
  documented_iff check_b55d1ba6d076_47 e
example : tests check_b55d1ba6d076_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十八条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照《中华人民共和国就业促进法》和有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_b55d1ba6d076_58 : Rule :=
  ⟨"违反本办法规定，应当承担法律责任的其他行为，", "《中华人民共和国就业促进法》和有关法律、法规的规定", "执行", .direct⟩
theorem rule_b55d1ba6d076_58 (e : Evidence) :
    documented check_b55d1ba6d076_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_b55d1ba6d076_58.matter = .yes ∧
      e.identified check_b55d1ba6d076_58.basis = .yes ∧ e.fits check_b55d1ba6d076_58.matter check_b55d1ba6d076_58.basis = .yes ∧
      condition check_b55d1ba6d076_58.mode e = true ∧ e.performed check_b55d1ba6d076_58.basis check_b55d1ba6d076_58.action = .yes :=
  documented_iff check_b55d1ba6d076_58 e
example : tests check_b55d1ba6d076_58 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第四条（节选）　自治区各级归国华侨联合会是归侨、侨眷依法成立的人民团体，按照其章程开展活动，维护归侨、侨眷的合法权益。
转引依据与办理记录
-/
def check_cd8a871ed4fa_4 : Rule :=
  ⟨"自治区各级归国华侨联合会是归侨、侨眷依法成立的人民团体，", "其章程", "开展活动，维护归侨、侨眷的合法权益", .direct⟩
theorem rule_cd8a871ed4fa_4 (e : Evidence) :
    documented check_cd8a871ed4fa_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_4.matter = .yes ∧
      e.identified check_cd8a871ed4fa_4.basis = .yes ∧ e.fits check_cd8a871ed4fa_4.matter check_cd8a871ed4fa_4.basis = .yes ∧
      condition check_cd8a871ed4fa_4.mode e = true ∧ e.performed check_cd8a871ed4fa_4.basis check_cd8a871ed4fa_4.action = .yes :=
  documented_iff check_cd8a871ed4fa_4 e
example : tests check_cd8a871ed4fa_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十二条（节选）　依法征收、征用、拆迁归侨、侨眷私有房屋的，建设单位应当按照国家和自治区有关规定给予补偿、安置。
转引依据与办理记录
-/
def check_cd8a871ed4fa_12 : Rule :=
  ⟨"依法征收、征用、拆迁归侨、侨眷私有房屋的，建设单位应当", "国家和自治区有关规定", "给予补偿、安置", .direct⟩
theorem rule_cd8a871ed4fa_12 (e : Evidence) :
    documented check_cd8a871ed4fa_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_12.matter = .yes ∧
      e.identified check_cd8a871ed4fa_12.basis = .yes ∧ e.fits check_cd8a871ed4fa_12.matter check_cd8a871ed4fa_12.basis = .yes ∧
      condition check_cd8a871ed4fa_12.mode e = true ∧ e.performed check_cd8a871ed4fa_12.basis check_cd8a871ed4fa_12.action = .yes :=
  documented_iff check_cd8a871ed4fa_12 e
example : tests check_cd8a871ed4fa_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十四条（节选）　归侨学生、归侨子女和华侨在国内的子女报考普通高等学校、普通高中，按照自治区规定给予照顾。
转引依据与办理记录
-/
def check_cd8a871ed4fa_14 : Rule :=
  ⟨"归侨学生、归侨子女和华侨在国内的子女报考普通高等学校、普通高中，", "自治区规定", "给予照顾", .direct⟩
theorem rule_cd8a871ed4fa_14 (e : Evidence) :
    documented check_cd8a871ed4fa_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_14.matter = .yes ∧
      e.identified check_cd8a871ed4fa_14.basis = .yes ∧ e.fits check_cd8a871ed4fa_14.matter check_cd8a871ed4fa_14.basis = .yes ∧
      condition check_cd8a871ed4fa_14.mode e = true ∧ e.performed check_cd8a871ed4fa_14.basis check_cd8a871ed4fa_14.action = .yes :=
  documented_iff check_cd8a871ed4fa_14 e
example : tests check_cd8a871ed4fa_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十五条（节选）　前款所列以外单位的归侨、侨眷职工出境探亲的待遇，可以参照前款规定执行。
参照依据与可比性记录
-/
def check_cd8a871ed4fa_15 : Rule :=
  ⟨"前款所列以外单位的归侨、侨眷职工出境探亲的待遇，可以", "前款规定", "执行", .reference⟩
theorem rule_cd8a871ed4fa_15 (e : Evidence) :
    documented check_cd8a871ed4fa_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_15.matter = .yes ∧
      e.identified check_cd8a871ed4fa_15.basis = .yes ∧ e.fits check_cd8a871ed4fa_15.matter check_cd8a871ed4fa_15.basis = .yes ∧
      condition check_cd8a871ed4fa_15.mode e = true ∧ e.performed check_cd8a871ed4fa_15.basis check_cd8a871ed4fa_15.action = .yes :=
  documented_iff check_cd8a871ed4fa_15 e
example : tests check_cd8a871ed4fa_15 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十六条（节选）　本人死亡后，支付离休金、退休金、退职金的单位应按照其原工作单位的现行规定，发给丧葬费、供养直系亲属抚恤费或救济费。
转引依据与办理记录
-/
def check_cd8a871ed4fa_16 : Rule :=
  ⟨"本人死亡后，支付离休金、退休金、退职金的单位应", "其原工作单位的现行规定", "发给丧葬费、供养直系亲属抚恤费或救济费", .direct⟩
theorem rule_cd8a871ed4fa_16 (e : Evidence) :
    documented check_cd8a871ed4fa_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_16.matter = .yes ∧
      e.identified check_cd8a871ed4fa_16.basis = .yes ∧ e.fits check_cd8a871ed4fa_16.matter check_cd8a871ed4fa_16.basis = .yes ∧
      condition check_cd8a871ed4fa_16.mode e = true ∧ e.performed check_cd8a871ed4fa_16.basis check_cd8a871ed4fa_16.action = .yes :=
  documented_iff check_cd8a871ed4fa_16 e
example : tests check_cd8a871ed4fa_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十九条（节选）　归侨、侨眷出国学习学成回国工作或者创办企业的，按照国家和自治区鼓励海外留学人员回国工作、为国服务的有关规定办理。
转引依据与办理记录
-/
def check_cd8a871ed4fa_19 : Rule :=
  ⟨"归侨、侨眷出国学习学成回国工作或者创办企业的，", "国家和自治区鼓励海外留学人员回国工作、为国服务的有关规定", "办理", .direct⟩
theorem rule_cd8a871ed4fa_19 (e : Evidence) :
    documented check_cd8a871ed4fa_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_19.matter = .yes ∧
      e.identified check_cd8a871ed4fa_19.basis = .yes ∧ e.fits check_cd8a871ed4fa_19.matter check_cd8a871ed4fa_19.basis = .yes ∧
      condition check_cd8a871ed4fa_19.mode e = true ∧ e.performed check_cd8a871ed4fa_19.basis check_cd8a871ed4fa_19.action = .yes :=
  documented_iff check_cd8a871ed4fa_19 e
example : tests check_cd8a871ed4fa_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十五条（节选）　香港、澳门特别行政区居民及外籍华人居住在自治区的眷属的权益保护，参照本办法执行。
参照依据与可比性记录
-/
def check_cd8a871ed4fa_25 : Rule :=
  ⟨"香港、澳门特别行政区居民及外籍华人居住在自治区的眷属的权益保护，", "本办法", "执行", .reference⟩
theorem rule_cd8a871ed4fa_25 (e : Evidence) :
    documented check_cd8a871ed4fa_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd8a871ed4fa_25.matter = .yes ∧
      e.identified check_cd8a871ed4fa_25.basis = .yes ∧ e.fits check_cd8a871ed4fa_25.matter check_cd8a871ed4fa_25.basis = .yes ∧
      condition check_cd8a871ed4fa_25.mode e = true ∧ e.performed check_cd8a871ed4fa_25.basis check_cd8a871ed4fa_25.action = .yes :=
  documented_iff check_cd8a871ed4fa_25 e
example : tests check_cd8a871ed4fa_25 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第三条（节选）　新疆生产建设兵团教育管理机构，依照《中华人民共和国教师法》和本规定，负责兵团范围内的教师管理工作，并在业务上接受自治区人民政府教育行政部门的领导。
转引依据与办理记录
-/
def check_9ed8dc006024_3 : Rule :=
  ⟨"新疆生产建设兵团教育管理机构，", "《中华人民共和国教师法》和本规定", "负责兵团范围内的教师管理工作，并在业务上接受自治区人民政府教育行政部门的领导", .direct⟩
theorem rule_9ed8dc006024_3 (e : Evidence) :
    documented check_9ed8dc006024_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ed8dc006024_3.matter = .yes ∧
      e.identified check_9ed8dc006024_3.basis = .yes ∧ e.fits check_9ed8dc006024_3.matter check_9ed8dc006024_3.basis = .yes ∧
      condition check_9ed8dc006024_3.mode e = true ∧ e.performed check_9ed8dc006024_3.basis check_9ed8dc006024_3.action = .yes :=
  documented_iff check_9ed8dc006024_3 e
example : tests check_9ed8dc006024_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第七条（节选）　聘任教师应当遵循按需设岗、公平竞争、择优聘任的原则，具体实施办法由自治区教育行政部门根据国务院教育行政部门的有关规定制定。
转引依据与办理记录
-/
def check_9ed8dc006024_7 : Rule :=
  ⟨"聘任教师应当遵循按需设岗、公平竞争、择优聘任的原则，具体实施办法由自治区教育行政部门", "国务院教育行政部门的有关规定", "制定", .direct⟩
theorem rule_9ed8dc006024_7 (e : Evidence) :
    documented check_9ed8dc006024_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ed8dc006024_7.matter = .yes ∧
      e.identified check_9ed8dc006024_7.basis = .yes ∧ e.fits check_9ed8dc006024_7.matter check_9ed8dc006024_7.basis = .yes ∧
      condition check_9ed8dc006024_7.mode e = true ∧ e.performed check_9ed8dc006024_7.basis check_9ed8dc006024_7.action = .yes :=
  documented_iff check_9ed8dc006024_7 e
example : tests check_9ed8dc006024_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第四条（节选）　村民委员会办公经费、村民委员会成员报酬、村务监督委员会成员和村民小组组长岗位补贴、社会管理和服务支出等村级组织运转经费，按照国家和自治区有关规定予以保障。
转引依据与办理记录
-/
def check_e86281f5d44d_4 : Rule :=
  ⟨"村民委员会办公经费、村民委员会成员报酬、村务监督委员会成员和村民小组组长岗位补贴、社会管理和服务支出等村级组织运转经费，", "国家和自治区有关规定", "予以保障", .direct⟩
theorem rule_e86281f5d44d_4 (e : Evidence) :
    documented check_e86281f5d44d_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_e86281f5d44d_4.matter = .yes ∧
      e.identified check_e86281f5d44d_4.basis = .yes ∧ e.fits check_e86281f5d44d_4.matter check_e86281f5d44d_4.basis = .yes ∧
      condition check_e86281f5d44d_4.mode e = true ∧ e.performed check_e86281f5d44d_4.basis check_e86281f5d44d_4.action = .yes :=
  documented_iff check_e86281f5d44d_4 e
example : tests check_e86281f5d44d_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十五条（节选）　档案馆的设置、变更和管理依照国家有关规定执行。
转引依据与办理记录
-/
def check_0a95932082e7_15 : Rule :=
  ⟨"档案馆的设置、变更和管理", "国家有关规定", "执行", .direct⟩
theorem rule_0a95932082e7_15 (e : Evidence) :
    documented check_0a95932082e7_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a95932082e7_15.matter = .yes ∧
      e.identified check_0a95932082e7_15.basis = .yes ∧ e.fits check_0a95932082e7_15.matter check_0a95932082e7_15.basis = .yes ∧
      condition check_0a95932082e7_15.mode e = true ∧ e.performed check_0a95932082e7_15.basis check_0a95932082e7_15.action = .yes :=
  documented_iff check_0a95932082e7_15 e
example : tests check_0a95932082e7_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十二条（节选）　档案形成单位或者移交单位撤销、合并、职权变更的，应当按照国家有关规定移交档案。
转引依据与办理记录
-/
def check_0a95932082e7_22 : Rule :=
  ⟨"档案形成单位或者移交单位撤销、合并、职权变更的，应当", "国家有关规定", "移交档案", .direct⟩
theorem rule_0a95932082e7_22 (e : Evidence) :
    documented check_0a95932082e7_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a95932082e7_22.matter = .yes ∧
      e.identified check_0a95932082e7_22.basis = .yes ∧ e.fits check_0a95932082e7_22.matter check_0a95932082e7_22.basis = .yes ∧
      condition check_0a95932082e7_22.mode e = true ∧ e.performed check_0a95932082e7_22.basis check_0a95932082e7_22.action = .yes :=
  documented_iff check_0a95932082e7_22 e
example : tests check_0a95932082e7_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十五条（节选）　违反本办法规定应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_0a95932082e7_45 : Rule :=
  ⟨"违反本办法规定应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_0a95932082e7_45 (e : Evidence) :
    documented check_0a95932082e7_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a95932082e7_45.matter = .yes ∧
      e.identified check_0a95932082e7_45.basis = .yes ∧ e.fits check_0a95932082e7_45.matter check_0a95932082e7_45.basis = .yes ∧
      condition check_0a95932082e7_45.mode e = true ∧ e.performed check_0a95932082e7_45.basis check_0a95932082e7_45.action = .yes :=
  documented_iff check_0a95932082e7_45 e
example : tests check_0a95932082e7_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十二条（节选）　经批准的规划需要修改的，应当按照规划编制程序报原批准机关批准。
转引依据与办理记录
-/
def check_8e3612cdba1d_12 : Rule :=
  ⟨"经批准的规划需要修改的，应当", "规划编制程序", "报原批准机关批准", .direct⟩
theorem rule_8e3612cdba1d_12 (e : Evidence) :
    documented check_8e3612cdba1d_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e3612cdba1d_12.matter = .yes ∧
      e.identified check_8e3612cdba1d_12.basis = .yes ∧ e.fits check_8e3612cdba1d_12.matter check_8e3612cdba1d_12.basis = .yes ∧
      condition check_8e3612cdba1d_12.mode e = true ∧ e.performed check_8e3612cdba1d_12.basis check_8e3612cdba1d_12.action = .yes :=
  documented_iff check_8e3612cdba1d_12 e
example : tests check_8e3612cdba1d_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十一条（节选）　经批准的水土保持方案，因生产建设项目的地点、规模发生重大变化的，应当按照国家和自治区有关规定补充或者修改，并报原审批机关批准。
转引依据与办理记录
-/
def check_8e3612cdba1d_21 : Rule :=
  ⟨"经批准的水土保持方案，因生产建设项目的地点、规模发生重大变化的，应当", "国家和自治区有关规定", "补充或者修改，并报原审批机关批准", .direct⟩
theorem rule_8e3612cdba1d_21 (e : Evidence) :
    documented check_8e3612cdba1d_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e3612cdba1d_21.matter = .yes ∧
      e.identified check_8e3612cdba1d_21.basis = .yes ∧ e.fits check_8e3612cdba1d_21.matter check_8e3612cdba1d_21.basis = .yes ∧
      condition check_8e3612cdba1d_21.mode e = true ∧ e.performed check_8e3612cdba1d_21.basis check_8e3612cdba1d_21.action = .yes :=
  documented_iff check_8e3612cdba1d_21 e
example : tests check_8e3612cdba1d_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十三条（节选）　因生态治理需要，可以按照原批准程序对已经制定的水量分配方案进行调整。
转引依据与办理记录
-/
def check_c4b4ccb13a8e_23 : Rule :=
  ⟨"因生态治理需要，可以", "原批准程序", "对已经制定的水量分配方案进行调整", .direct⟩
theorem rule_c4b4ccb13a8e_23 (e : Evidence) :
    documented check_c4b4ccb13a8e_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_c4b4ccb13a8e_23.matter = .yes ∧
      e.identified check_c4b4ccb13a8e_23.basis = .yes ∧ e.fits check_c4b4ccb13a8e_23.matter check_c4b4ccb13a8e_23.basis = .yes ∧
      condition check_c4b4ccb13a8e_23.mode e = true ∧ e.performed check_c4b4ccb13a8e_23.basis check_c4b4ccb13a8e_23.action = .yes :=
  documented_iff check_c4b4ccb13a8e_23 e
example : tests check_c4b4ccb13a8e_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十四条（节选）　行政区域界线的测绘，按照国务院有关规定执行。
转引依据与办理记录
-/
def check_4b95d4548d2d_14 : Rule :=
  ⟨"行政区域界线的测绘，", "国务院有关规定", "执行", .direct⟩
theorem rule_4b95d4548d2d_14 (e : Evidence) :
    documented check_4b95d4548d2d_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b95d4548d2d_14.matter = .yes ∧
      e.identified check_4b95d4548d2d_14.basis = .yes ∧ e.fits check_4b95d4548d2d_14.matter check_4b95d4548d2d_14.basis = .yes ∧
      condition check_4b95d4548d2d_14.mode e = true ∧ e.performed check_4b95d4548d2d_14.basis check_4b95d4548d2d_14.action = .yes :=
  documented_iff check_4b95d4548d2d_14 e
example : tests check_4b95d4548d2d_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十七条（节选）　因测绘进行航空摄影的，按照国家有关规定执行。
转引依据与办理记录
-/
def check_4b95d4548d2d_17 : Rule :=
  ⟨"因测绘进行航空摄影的，", "国家有关规定", "执行", .direct⟩
theorem rule_4b95d4548d2d_17 (e : Evidence) :
    documented check_4b95d4548d2d_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b95d4548d2d_17.matter = .yes ∧
      e.identified check_4b95d4548d2d_17.basis = .yes ∧ e.fits check_4b95d4548d2d_17.matter check_4b95d4548d2d_17.basis = .yes ∧
      condition check_4b95d4548d2d_17.mode e = true ∧ e.performed check_4b95d4548d2d_17.basis check_4b95d4548d2d_17.action = .yes :=
  documented_iff check_4b95d4548d2d_17 e
example : tests check_4b95d4548d2d_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十条（节选）　开办煤矿企业，应当按照《中华人民共和国煤炭法》规定的条件和程序，办理审批手续。
转引依据与办理记录
-/
def check_c204dc3959b8_10 : Rule :=
  ⟨"开办煤矿企业，应当", "《中华人民共和国煤炭法》规定的条件和程序", "办理审批手续", .direct⟩
theorem rule_c204dc3959b8_10 (e : Evidence) :
    documented check_c204dc3959b8_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_c204dc3959b8_10.matter = .yes ∧
      e.identified check_c204dc3959b8_10.basis = .yes ∧ e.fits check_c204dc3959b8_10.matter check_c204dc3959b8_10.basis = .yes ∧
      condition check_c204dc3959b8_10.mode e = true ∧ e.performed check_c204dc3959b8_10.basis check_c204dc3959b8_10.action = .yes :=
  documented_iff check_c204dc3959b8_10 e
example : tests check_c204dc3959b8_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十一条（节选）　停办、关闭煤矿，按照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_c204dc3959b8_11 : Rule :=
  ⟨"停办、关闭煤矿，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_c204dc3959b8_11 (e : Evidence) :
    documented check_c204dc3959b8_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_c204dc3959b8_11.matter = .yes ∧
      e.identified check_c204dc3959b8_11.basis = .yes ∧ e.fits check_c204dc3959b8_11.matter check_c204dc3959b8_11.basis = .yes ∧
      condition check_c204dc3959b8_11.mode e = true ∧ e.performed check_c204dc3959b8_11.basis check_c204dc3959b8_11.action = .yes :=
  documented_iff check_c204dc3959b8_11 e
example : tests check_c204dc3959b8_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十七条（节选）　违反本办法规定，应当承担法律责任的行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_c204dc3959b8_27 : Rule :=
  ⟨"违反本办法规定，应当承担法律责任的行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_c204dc3959b8_27 (e : Evidence) :
    documented check_c204dc3959b8_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_c204dc3959b8_27.matter = .yes ∧
      e.identified check_c204dc3959b8_27.basis = .yes ∧ e.fits check_c204dc3959b8_27.matter check_c204dc3959b8_27.basis = .yes ∧
      condition check_c204dc3959b8_27.mode e = true ∧ e.performed check_c204dc3959b8_27.basis check_c204dc3959b8_27.action = .yes :=
  documented_iff check_c204dc3959b8_27 e
example : tests check_c204dc3959b8_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十四条（节选）　申请国家级主要农作物、林木、草品种审定的，按照国家有关规定执行。
转引依据与办理记录
-/
def check_4d2536d2ddb1_14 : Rule :=
  ⟨"申请国家级主要农作物、林木、草品种审定的，", "国家有关规定", "执行", .direct⟩
theorem rule_4d2536d2ddb1_14 (e : Evidence) :
    documented check_4d2536d2ddb1_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_4d2536d2ddb1_14.matter = .yes ∧
      e.identified check_4d2536d2ddb1_14.basis = .yes ∧ e.fits check_4d2536d2ddb1_14.matter check_4d2536d2ddb1_14.basis = .yes ∧
      condition check_4d2536d2ddb1_14.mode e = true ∧ e.performed check_4d2536d2ddb1_14.basis check_4d2536d2ddb1_14.action = .yes :=
  documented_iff check_4d2536d2ddb1_14 e
example : tests check_4d2536d2ddb1_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十一条（节选）　县级以上人民政府农业农村主管部门鼓励推广使用安全高效的制种采种技术和先进适用的制种采种机械，按照国家农机购置补贴政策，将先进适用的制种采种机械纳入农机具购置补贴范围。
转引依据与办理记录
-/
def check_4d2536d2ddb1_41 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门鼓励推广使用安全高效的制种采种技术和先进适用的制种采种机械，", "国家农机购置补贴政策", "将先进适用的制种采种机械纳入农机具购置补贴范围", .direct⟩
theorem rule_4d2536d2ddb1_41 (e : Evidence) :
    documented check_4d2536d2ddb1_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_4d2536d2ddb1_41.matter = .yes ∧
      e.identified check_4d2536d2ddb1_41.basis = .yes ∧ e.fits check_4d2536d2ddb1_41.matter check_4d2536d2ddb1_41.basis = .yes ∧
      condition check_4d2536d2ddb1_41.mode e = true ∧ e.performed check_4d2536d2ddb1_41.basis check_4d2536d2ddb1_41.action = .yes :=
  documented_iff check_4d2536d2ddb1_41 e
example : tests check_4d2536d2ddb1_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十五条（节选）　违反本办法规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_4d2536d2ddb1_45 : Rule :=
  ⟨"违反本办法规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_4d2536d2ddb1_45 (e : Evidence) :
    documented check_4d2536d2ddb1_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_4d2536d2ddb1_45.matter = .yes ∧
      e.identified check_4d2536d2ddb1_45.basis = .yes ∧ e.fits check_4d2536d2ddb1_45.matter check_4d2536d2ddb1_45.basis = .yes ∧
      condition check_4d2536d2ddb1_45.mode e = true ∧ e.performed check_4d2536d2ddb1_45.basis check_4d2536d2ddb1_45.action = .yes :=
  documented_iff check_4d2536d2ddb1_45 e
example : tests check_4d2536d2ddb1_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第六条（节选）　自治区人民政府根据经济和社会发展需要以及国家有关规定，制定有利于节能和环境保护的产业政策，合理调整产业结构、产业布局、企业结构、产品结构和能源消费结构，限制发展高耗能、高污染低效益行业，鼓励发展节能环保型产业，提高清洁能源消费总量，推动企业降低单位产品能耗，淘汰落后生产能力，提高能源利用效率。
转引依据与办理记录
-/
def check_9c5d8ecfc70d_6 : Rule :=
  ⟨"自治区人民政府", "经济和社会发展需要以及国家有关规定", "制定有利于节能和环境保护的产业政策，合理调整产业结构、产业布局、企业结构、产品结构和能源消费结构，限制发展高耗能、高污染低效益行业，鼓励发展节能环保型产业，提高清洁能源消费总量，推动企业降低单位产品能耗，淘汰落后生产能力，提高能源利用效率", .direct⟩
theorem rule_9c5d8ecfc70d_6 (e : Evidence) :
    documented check_9c5d8ecfc70d_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_9c5d8ecfc70d_6.matter = .yes ∧
      e.identified check_9c5d8ecfc70d_6.basis = .yes ∧ e.fits check_9c5d8ecfc70d_6.matter check_9c5d8ecfc70d_6.basis = .yes ∧
      condition check_9c5d8ecfc70d_6.mode e = true ∧ e.performed check_9c5d8ecfc70d_6.basis check_9c5d8ecfc70d_6.action = .yes :=
  documented_iff check_9c5d8ecfc70d_6 e
example : tests check_9c5d8ecfc70d_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十七条（节选）　固定资产投资项目应当按照国家规定进行节能评估审查。
转引依据与办理记录
-/
def check_9c5d8ecfc70d_17 : Rule :=
  ⟨"固定资产投资项目应当", "国家规定", "进行节能评估审查", .direct⟩
theorem rule_9c5d8ecfc70d_17 (e : Evidence) :
    documented check_9c5d8ecfc70d_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_9c5d8ecfc70d_17.matter = .yes ∧
      e.identified check_9c5d8ecfc70d_17.basis = .yes ∧ e.fits check_9c5d8ecfc70d_17.matter check_9c5d8ecfc70d_17.basis = .yes ∧
      condition check_9c5d8ecfc70d_17.mode e = true ∧ e.performed check_9c5d8ecfc70d_17.basis check_9c5d8ecfc70d_17.action = .yes :=
  documented_iff check_9c5d8ecfc70d_17 e
example : tests check_9c5d8ecfc70d_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第四十三条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_9c5d8ecfc70d_43 : Rule :=
  ⟨"违反本办法规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_9c5d8ecfc70d_43 (e : Evidence) :
    documented check_9c5d8ecfc70d_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_9c5d8ecfc70d_43.matter = .yes ∧
      e.identified check_9c5d8ecfc70d_43.basis = .yes ∧ e.fits check_9c5d8ecfc70d_43.matter check_9c5d8ecfc70d_43.basis = .yes ∧
      condition check_9c5d8ecfc70d_43.mode e = true ∧ e.performed check_9c5d8ecfc70d_43.basis check_9c5d8ecfc70d_43.action = .yes :=
  documented_iff check_9c5d8ecfc70d_43 e
example : tests check_9c5d8ecfc70d_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
原文节选
第七条（节选）　兵团和各师、团（场）任命的国家工作人员就职时，按照本办法进行宪法宣誓。
转引依据与办理记录
-/
def check_24cebdb68362_7 : Rule :=
  ⟨"兵团和各师、团（场）任命的国家工作人员就职时，", "本办法", "进行宪法宣誓", .direct⟩
theorem rule_24cebdb68362_7 (e : Evidence) :
    documented check_24cebdb68362_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_24cebdb68362_7.matter = .yes ∧
      e.identified check_24cebdb68362_7.basis = .yes ∧ e.fits check_24cebdb68362_7.matter check_24cebdb68362_7.basis = .yes ∧
      condition check_24cebdb68362_7.mode e = true ∧ e.performed check_24cebdb68362_7.basis check_24cebdb68362_7.action = .yes :=
  documented_iff check_24cebdb68362_7 e
example : tests check_24cebdb68362_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第三十一条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_fc88c3d63b66_31 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_fc88c3d63b66_31 (e : Evidence) :
    documented check_fc88c3d63b66_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc88c3d63b66_31.matter = .yes ∧
      e.identified check_fc88c3d63b66_31.basis = .yes ∧ e.fits check_fc88c3d63b66_31.matter check_fc88c3d63b66_31.basis = .yes ∧
      condition check_fc88c3d63b66_31.mode e = true ∧ e.performed check_fc88c3d63b66_31.basis check_fc88c3d63b66_31.action = .yes :=
  documented_iff check_fc88c3d63b66_31 e
example : tests check_fc88c3d63b66_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十六条（节选）　受到全国表彰的平安建设先进集体和先进个人按照相关规定落实省部级先进工作者和劳动模范待遇。
转引依据与办理记录
-/
def check_3daff42bd4b6_46 : Rule :=
  ⟨"受到全国表彰的平安建设先进集体和先进个人", "相关规定", "落实省部级先进工作者和劳动模范待遇", .direct⟩
theorem rule_3daff42bd4b6_46 (e : Evidence) :
    documented check_3daff42bd4b6_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_3daff42bd4b6_46.matter = .yes ∧
      e.identified check_3daff42bd4b6_46.basis = .yes ∧ e.fits check_3daff42bd4b6_46.matter check_3daff42bd4b6_46.basis = .yes ∧
      condition check_3daff42bd4b6_46.mode e = true ∧ e.performed check_3daff42bd4b6_46.basis check_3daff42bd4b6_46.action = .yes :=
  documented_iff check_3daff42bd4b6_46 e
example : tests check_3daff42bd4b6_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十一条（节选）　依法必须招标的项目，使用国有资金投资或者国有资金投资占控股或者主导地位的，应当按照国家有关规定进行公开招标。
转引依据与办理记录
-/
def check_3ed6fe051900_11 : Rule :=
  ⟨"依法必须招标的项目，使用国有资金投资或者国有资金投资占控股或者主导地位的，应当", "国家有关规定", "进行公开招标", .direct⟩
theorem rule_3ed6fe051900_11 (e : Evidence) :
    documented check_3ed6fe051900_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_3ed6fe051900_11.matter = .yes ∧
      e.identified check_3ed6fe051900_11.basis = .yes ∧ e.fits check_3ed6fe051900_11.matter check_3ed6fe051900_11.basis = .yes ∧
      condition check_3ed6fe051900_11.mode e = true ∧ e.performed check_3ed6fe051900_11.basis check_3ed6fe051900_11.action = .yes :=
  documented_iff check_3ed6fe051900_11 e
example : tests check_3ed6fe051900_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十四条（节选）　因合同约定的工作量发生变化，需要调整工程价款，或因合同约定的其他事项发生变化需要变更合同内容的，合同双方应当按照有关规定及时修改或补签合同。
转引依据与办理记录
-/
def check_3ed6fe051900_24 : Rule :=
  ⟨"因合同约定的工作量发生变化，需要调整工程价款，或因合同约定的其他事项发生变化需要变更合同内容的，合同双方应当", "有关规定", "及时修改或补签合同", .direct⟩
theorem rule_3ed6fe051900_24 (e : Evidence) :
    documented check_3ed6fe051900_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_3ed6fe051900_24.matter = .yes ∧
      e.identified check_3ed6fe051900_24.basis = .yes ∧ e.fits check_3ed6fe051900_24.matter check_3ed6fe051900_24.basis = .yes ∧
      condition check_3ed6fe051900_24.mode e = true ∧ e.performed check_3ed6fe051900_24.basis check_3ed6fe051900_24.action = .yes :=
  documented_iff check_3ed6fe051900_24 e
example : tests check_3ed6fe051900_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十五条（节选）　保修期限按照《建设工程质量管理条例》的规定执行。
转引依据与办理记录
-/
def check_3ed6fe051900_35 : Rule :=
  ⟨"保修期限", "《建设工程质量管理条例》的规定", "执行", .direct⟩
theorem rule_3ed6fe051900_35 (e : Evidence) :
    documented check_3ed6fe051900_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_3ed6fe051900_35.matter = .yes ∧
      e.identified check_3ed6fe051900_35.basis = .yes ∧ e.fits check_3ed6fe051900_35.matter check_3ed6fe051900_35.basis = .yes ∧
      condition check_3ed6fe051900_35.mode e = true ∧ e.performed check_3ed6fe051900_35.basis check_3ed6fe051900_35.action = .yes :=
  documented_iff check_3ed6fe051900_35 e
example : tests check_3ed6fe051900_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第六十二条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_2f1dadf24251_62 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等有关法律、法规的规定", "执行", .direct⟩
theorem rule_2f1dadf24251_62 (e : Evidence) :
    documented check_2f1dadf24251_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_2f1dadf24251_62.matter = .yes ∧
      e.identified check_2f1dadf24251_62.basis = .yes ∧ e.fits check_2f1dadf24251_62.matter check_2f1dadf24251_62.basis = .yes ∧
      condition check_2f1dadf24251_62.mode e = true ∧ e.performed check_2f1dadf24251_62.basis check_2f1dadf24251_62.action = .yes :=
  documented_iff check_2f1dadf24251_62 e
example : tests check_2f1dadf24251_62 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十六条（节选）　因特殊情况确需修改的,应当按照原批准程序办理。
转引依据与办理记录
-/
def check_75d03c0d81c4_16 : Rule :=
  ⟨"因特殊情况确需修改的,应当", "原批准程序", "办理", .direct⟩
theorem rule_75d03c0d81c4_16 (e : Evidence) :
    documented check_75d03c0d81c4_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_75d03c0d81c4_16.matter = .yes ∧
      e.identified check_75d03c0d81c4_16.basis = .yes ∧ e.fits check_75d03c0d81c4_16.matter check_75d03c0d81c4_16.basis = .yes ∧
      condition check_75d03c0d81c4_16.mode e = true ∧ e.performed check_75d03c0d81c4_16.basis check_75d03c0d81c4_16.action = .yes :=
  documented_iff check_75d03c0d81c4_16 e
example : tests check_75d03c0d81c4_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十五条（节选）　补选具体程序和方法，按照本办法的有关选举规定办理。
转引依据与办理记录
-/
def check_dbf913d3f972_45 : Rule :=
  ⟨"补选具体程序和方法，", "本办法的有关选举规定", "办理", .direct⟩
theorem rule_dbf913d3f972_45 (e : Evidence) :
    documented check_dbf913d3f972_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_dbf913d3f972_45.matter = .yes ∧
      e.identified check_dbf913d3f972_45.basis = .yes ∧ e.fits check_dbf913d3f972_45.matter check_dbf913d3f972_45.basis = .yes ∧
      condition check_dbf913d3f972_45.mode e = true ∧ e.performed check_dbf913d3f972_45.basis check_dbf913d3f972_45.action = .yes :=
  documented_iff check_dbf913d3f972_45 e
example : tests check_dbf913d3f972_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十九条（节选）　村务监督委员会成员的选举参照本办法执行。
参照依据与可比性记录
-/
def check_dbf913d3f972_49 : Rule :=
  ⟨"村务监督委员会成员的选举", "本办法", "执行", .reference⟩
theorem rule_dbf913d3f972_49 (e : Evidence) :
    documented check_dbf913d3f972_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_dbf913d3f972_49.matter = .yes ∧
      e.identified check_dbf913d3f972_49.basis = .yes ∧ e.fits check_dbf913d3f972_49.matter check_dbf913d3f972_49.basis = .yes ∧
      condition check_dbf913d3f972_49.mode e = true ∧ e.performed check_dbf913d3f972_49.basis check_dbf913d3f972_49.action = .yes :=
  documented_iff check_dbf913d3f972_49 e
example : tests check_dbf913d3f972_49 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第八条（节选）　国家标准、行业标准的制定，按照《中华人民共和国标准化法》的有关规定执行。
转引依据与办理记录
-/
def check_6faa9a96f8e2_8 : Rule :=
  ⟨"国家标准、行业标准的制定，", "《中华人民共和国标准化法》的有关规定", "执行", .direct⟩
theorem rule_6faa9a96f8e2_8 (e : Evidence) :
    documented check_6faa9a96f8e2_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_6faa9a96f8e2_8.matter = .yes ∧
      e.identified check_6faa9a96f8e2_8.basis = .yes ∧ e.fits check_6faa9a96f8e2_8.matter check_6faa9a96f8e2_8.basis = .yes ∧
      condition check_6faa9a96f8e2_8.mode e = true ∧ e.performed check_6faa9a96f8e2_8.basis check_6faa9a96f8e2_8.action = .yes :=
  documented_iff check_6faa9a96f8e2_8 e
example : tests check_6faa9a96f8e2_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十五条（节选）　地方标准、团体标准和企业标准应当按照国务院标准化行政主管部门公布的编号规则进行编号。
转引依据与办理记录
-/
def check_6faa9a96f8e2_25 : Rule :=
  ⟨"地方标准、团体标准和企业标准应当", "国务院标准化行政主管部门公布的编号规则", "进行编号", .direct⟩
theorem rule_6faa9a96f8e2_25 (e : Evidence) :
    documented check_6faa9a96f8e2_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_6faa9a96f8e2_25.matter = .yes ∧
      e.identified check_6faa9a96f8e2_25.basis = .yes ∧ e.fits check_6faa9a96f8e2_25.matter check_6faa9a96f8e2_25.basis = .yes ∧
      condition check_6faa9a96f8e2_25.mode e = true ∧ e.performed check_6faa9a96f8e2_25.basis check_6faa9a96f8e2_25.action = .yes :=
  documented_iff check_6faa9a96f8e2_25 e
example : tests check_6faa9a96f8e2_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十六条（节选）　地方标准、团体标准、企业标准制定、实施过程中形成的有关资料，按照标准档案管理规定的要求，及时归档，妥善保管。
转引依据与办理记录
-/
def check_6faa9a96f8e2_26 : Rule :=
  ⟨"地方标准、团体标准、企业标准制定、实施过程中形成的有关资料，", "标准档案管理规定的要求", "及时归档，妥善保管", .direct⟩
theorem rule_6faa9a96f8e2_26 (e : Evidence) :
    documented check_6faa9a96f8e2_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_6faa9a96f8e2_26.matter = .yes ∧
      e.identified check_6faa9a96f8e2_26.basis = .yes ∧ e.fits check_6faa9a96f8e2_26.matter check_6faa9a96f8e2_26.basis = .yes ∧
      condition check_6faa9a96f8e2_26.mode e = true ∧ e.performed check_6faa9a96f8e2_26.basis check_6faa9a96f8e2_26.action = .yes :=
  documented_iff check_6faa9a96f8e2_26 e
example : tests check_6faa9a96f8e2_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十七条（节选）　团体标准、企业标准文本的公开按照团体标准、企业标准自我声明公开有关要求执行。
转引依据与办理记录
-/
def check_6faa9a96f8e2_27 : Rule :=
  ⟨"团体标准、企业标准文本的公开", "团体标准、企业标准自我声明公开有关要求", "执行", .direct⟩
theorem rule_6faa9a96f8e2_27 (e : Evidence) :
    documented check_6faa9a96f8e2_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_6faa9a96f8e2_27.matter = .yes ∧
      e.identified check_6faa9a96f8e2_27.basis = .yes ∧ e.fits check_6faa9a96f8e2_27.matter check_6faa9a96f8e2_27.basis = .yes ∧
      condition check_6faa9a96f8e2_27.mode e = true ∧ e.performed check_6faa9a96f8e2_27.basis check_6faa9a96f8e2_27.action = .yes :=
  documented_iff check_6faa9a96f8e2_27 e
example : tests check_6faa9a96f8e2_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第五十三条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_6faa9a96f8e2_53 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_6faa9a96f8e2_53 (e : Evidence) :
    documented check_6faa9a96f8e2_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_6faa9a96f8e2_53.matter = .yes ∧
      e.identified check_6faa9a96f8e2_53.basis = .yes ∧ e.fits check_6faa9a96f8e2_53.matter check_6faa9a96f8e2_53.basis = .yes ∧
      condition check_6faa9a96f8e2_53.mode e = true ∧ e.performed check_6faa9a96f8e2_53.basis check_6faa9a96f8e2_53.action = .yes :=
  documented_iff check_6faa9a96f8e2_53 e
example : tests check_6faa9a96f8e2_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十七条（节选）　自治区人民政府发展改革部门应当会同有关部门，按照国家和自治区有关规定，负责棉花目标价格政策的制定、发布、实施、监督、评估等工作，保障棉花种植者利益。
转引依据与办理记录
-/
def check_f236b964ad48_27 : Rule :=
  ⟨"自治区人民政府发展改革部门应当会同有关部门，", "国家和自治区有关规定", "负责棉花目标价格政策的制定、发布、实施、监督、评估等工作，保障棉花种植者利益", .direct⟩
theorem rule_f236b964ad48_27 (e : Evidence) :
    documented check_f236b964ad48_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_f236b964ad48_27.matter = .yes ∧
      e.identified check_f236b964ad48_27.basis = .yes ∧ e.fits check_f236b964ad48_27.matter check_f236b964ad48_27.basis = .yes ∧
      condition check_f236b964ad48_27.mode e = true ∧ e.performed check_f236b964ad48_27.basis check_f236b964ad48_27.action = .yes :=
  documented_iff check_f236b964ad48_27 e
example : tests check_f236b964ad48_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_f236b964ad48_36 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_f236b964ad48_36 (e : Evidence) :
    documented check_f236b964ad48_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_f236b964ad48_36.matter = .yes ∧
      e.identified check_f236b964ad48_36.basis = .yes ∧ e.fits check_f236b964ad48_36.matter check_f236b964ad48_36.basis = .yes ∧
      condition check_f236b964ad48_36.mode e = true ∧ e.performed check_f236b964ad48_36.basis check_f236b964ad48_36.action = .yes :=
  documented_iff check_f236b964ad48_36 e
example : tests check_f236b964ad48_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十条（节选）　境外组织、机构和个人开展气候资源探测，应当按照国家有关规定程序报请批准，并在批准范围内探测。
转引依据与办理记录
-/
def check_23e9330b4222_10 : Rule :=
  ⟨"境外组织、机构和个人开展气候资源探测，应当", "国家有关规定程序", "报请批准，并在批准范围内探测", .direct⟩
theorem rule_23e9330b4222_10 (e : Evidence) :
    documented check_23e9330b4222_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_23e9330b4222_10.matter = .yes ∧
      e.identified check_23e9330b4222_10.basis = .yes ∧ e.fits check_23e9330b4222_10.matter check_23e9330b4222_10.basis = .yes ∧
      condition check_23e9330b4222_10.mode e = true ∧ e.performed check_23e9330b4222_10.basis check_23e9330b4222_10.action = .yes :=
  documented_iff check_23e9330b4222_10 e
example : tests check_23e9330b4222_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十条（节选）　气候资源保护区域的划分标准和技术规范，按照国家有关规定执行。
转引依据与办理记录
-/
def check_23e9330b4222_20 : Rule :=
  ⟨"气候资源保护区域的划分标准和技术规范，", "国家有关规定", "执行", .direct⟩
theorem rule_23e9330b4222_20 (e : Evidence) :
    documented check_23e9330b4222_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_23e9330b4222_20.matter = .yes ∧
      e.identified check_23e9330b4222_20.basis = .yes ∧ e.fits check_23e9330b4222_20.matter check_23e9330b4222_20.basis = .yes ∧
      condition check_23e9330b4222_20.mode e = true ∧ e.performed check_23e9330b4222_20.basis check_23e9330b4222_20.action = .yes :=
  documented_iff check_23e9330b4222_20 e
example : tests check_23e9330b4222_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十四条（节选）　开展气候可行性论证工作，应当按照国家有关标准和技术规范编制气候可行性论证报告，并使用符合国家气象技术标准的气象资料。
转引依据与办理记录
-/
def check_23e9330b4222_24 : Rule :=
  ⟨"开展气候可行性论证工作，应当", "国家有关标准和技术规范", "编制气候可行性论证报告，并使用符合国家气象技术标准的气象资料", .direct⟩
theorem rule_23e9330b4222_24 (e : Evidence) :
    documented check_23e9330b4222_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_23e9330b4222_24.matter = .yes ∧
      e.identified check_23e9330b4222_24.basis = .yes ∧ e.fits check_23e9330b4222_24.matter check_23e9330b4222_24.basis = .yes ∧
      condition check_23e9330b4222_24.mode e = true ∧ e.performed check_23e9330b4222_24.basis check_23e9330b4222_24.action = .yes :=
  documented_iff check_23e9330b4222_24 e
example : tests check_23e9330b4222_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第七条（节选）　各级河道主管机关及其授权的河流流域管理机构，依照国家法律、法规，负责河道的保护和管理工作，执行供水计划和防洪调度命令，维护水工程和人民生命财产安全。
转引依据与办理记录
-/
def check_4345d7e6c99b_7 : Rule :=
  ⟨"各级河道主管机关及其授权的河流流域管理机构，", "国家法律、法规", "负责河道的保护和管理工作，执行供水计划和防洪调度命令，维护水工程和人民生命财产安全", .direct⟩
theorem rule_4345d7e6c99b_7 (e : Evidence) :
    documented check_4345d7e6c99b_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_4345d7e6c99b_7.matter = .yes ∧
      e.identified check_4345d7e6c99b_7.basis = .yes ∧ e.fits check_4345d7e6c99b_7.matter check_4345d7e6c99b_7.basis = .yes ∧
      condition check_4345d7e6c99b_7.mode e = true ∧ e.performed check_4345d7e6c99b_7.basis check_4345d7e6c99b_7.action = .yes :=
  documented_iff check_4345d7e6c99b_7 e
example : tests check_4345d7e6c99b_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十五条（节选）　对壅水、阻水严重的桥涵、引水口和其他跨河工程设施，根据国家规定的防洪标准，由河道主管机关提出意见，报同级人民政府批准后，责成原建设单位在规定期限内改建或拆除。
转引依据与办理记录
-/
def check_4345d7e6c99b_25 : Rule :=
  ⟨"对壅水、阻水严重的桥涵、引水口和其他跨河工程设施，", "国家规定的防洪标准", "由河道主管机关提出意见，报同级人民政府批准后，责成原建设单位在规定期限内改建或拆除", .direct⟩
theorem rule_4345d7e6c99b_25 (e : Evidence) :
    documented check_4345d7e6c99b_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_4345d7e6c99b_25.matter = .yes ∧
      e.identified check_4345d7e6c99b_25.basis = .yes ∧ e.fits check_4345d7e6c99b_25.matter check_4345d7e6c99b_25.basis = .yes ∧
      condition check_4345d7e6c99b_25.mode e = true ∧ e.performed check_4345d7e6c99b_25.basis check_4345d7e6c99b_25.action = .yes :=
  documented_iff check_4345d7e6c99b_25 e
example : tests check_4345d7e6c99b_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二条（节选）　香港特别行政区居民、澳门特别行政区居民、台湾地区居民、华侨和外国人、无国籍人的服务管理，按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_d4995dd07292_2 : Rule :=
  ⟨"香港特别行政区居民、澳门特别行政区居民、台湾地区居民、华侨和外国人、无国籍人的服务管理，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_d4995dd07292_2 (e : Evidence) :
    documented check_d4995dd07292_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4995dd07292_2.matter = .yes ∧
      e.identified check_d4995dd07292_2.basis = .yes ∧ e.fits check_d4995dd07292_2.matter check_d4995dd07292_2.basis = .yes ∧
      condition check_d4995dd07292_2.mode e = true ∧ e.performed check_d4995dd07292_2.basis check_d4995dd07292_2.action = .yes :=
  documented_iff check_d4995dd07292_2 e
example : tests check_d4995dd07292_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十七条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_d4995dd07292_37 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_d4995dd07292_37 (e : Evidence) :
    documented check_d4995dd07292_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4995dd07292_37.matter = .yes ∧
      e.identified check_d4995dd07292_37.basis = .yes ∧ e.fits check_d4995dd07292_37.matter check_d4995dd07292_37.basis = .yes ∧
      condition check_d4995dd07292_37.mode e = true ∧ e.performed check_d4995dd07292_37.basis check_d4995dd07292_37.action = .yes :=
  documented_iff check_d4995dd07292_37 e
example : tests check_d4995dd07292_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第三十四条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_a8a0ffc29d56_34 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_a8a0ffc29d56_34 (e : Evidence) :
    documented check_a8a0ffc29d56_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_a8a0ffc29d56_34.matter = .yes ∧
      e.identified check_a8a0ffc29d56_34.basis = .yes ∧ e.fits check_a8a0ffc29d56_34.matter check_a8a0ffc29d56_34.basis = .yes ∧
      condition check_a8a0ffc29d56_34.mode e = true ∧ e.performed check_a8a0ffc29d56_34.basis check_a8a0ffc29d56_34.action = .yes :=
  documented_iff check_a8a0ffc29d56_34 e
example : tests check_a8a0ffc29d56_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十条（节选）　对在爱国卫生工作中做出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_a50b22545b23_10 : Rule :=
  ⟨"对在爱国卫生工作中做出突出贡献的单位和个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_a50b22545b23_10 (e : Evidence) :
    documented check_a50b22545b23_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_a50b22545b23_10.matter = .yes ∧
      e.identified check_a50b22545b23_10.basis = .yes ∧ e.fits check_a50b22545b23_10.matter check_a50b22545b23_10.basis = .yes ∧
      condition check_a50b22545b23_10.mode e = true ∧ e.performed check_a50b22545b23_10.basis check_a50b22545b23_10.action = .yes :=
  documented_iff check_a50b22545b23_10 e
example : tests check_a50b22545b23_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第四十三条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_a50b22545b23_43 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_a50b22545b23_43 (e : Evidence) :
    documented check_a50b22545b23_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_a50b22545b23_43.matter = .yes ∧
      e.identified check_a50b22545b23_43.basis = .yes ∧ e.fits check_a50b22545b23_43.matter check_a50b22545b23_43.basis = .yes ∧
      condition check_a50b22545b23_43.mode e = true ∧ e.performed check_a50b22545b23_43.basis check_a50b22545b23_43.action = .yes :=
  documented_iff check_a50b22545b23_43 e
example : tests check_a50b22545b23_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十九条（节选）　非物质文化遗产馆、图书馆、文化馆、博物馆、档案馆、青少年活动中心、基层文化活动中心等公共机构，按照各自业务范围，组织开展玛纳斯非物质文化遗产的研究、收藏、展示、研学、传承等活动。
转引依据与办理记录
-/
def check_f1681b35eb3d_19 : Rule :=
  ⟨"非物质文化遗产馆、图书馆、文化馆、博物馆、档案馆、青少年活动中心、基层文化活动中心等公共机构，", "各自业务范围", "组织开展玛纳斯非物质文化遗产的研究、收藏、展示、研学、传承等活动", .direct⟩
theorem rule_f1681b35eb3d_19 (e : Evidence) :
    documented check_f1681b35eb3d_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_f1681b35eb3d_19.matter = .yes ∧
      e.identified check_f1681b35eb3d_19.basis = .yes ∧ e.fits check_f1681b35eb3d_19.matter check_f1681b35eb3d_19.basis = .yes ∧
      condition check_f1681b35eb3d_19.mode e = true ∧ e.performed check_f1681b35eb3d_19.basis check_f1681b35eb3d_19.action = .yes :=
  documented_iff check_f1681b35eb3d_19 e
example : tests check_f1681b35eb3d_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十五条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_f1681b35eb3d_25 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "有关法律、法规", "执行", .direct⟩
theorem rule_f1681b35eb3d_25 (e : Evidence) :
    documented check_f1681b35eb3d_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_f1681b35eb3d_25.matter = .yes ∧
      e.identified check_f1681b35eb3d_25.basis = .yes ∧ e.fits check_f1681b35eb3d_25.matter check_f1681b35eb3d_25.basis = .yes ∧
      condition check_f1681b35eb3d_25.mode e = true ∧ e.performed check_f1681b35eb3d_25.basis check_f1681b35eb3d_25.action = .yes :=
  documented_iff check_f1681b35eb3d_25 e
example : tests check_f1681b35eb3d_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十条（节选）　生猪定点屠宰场所的分级管理按照国家有关规定执行。
转引依据与办理记录
-/
def check_fa1568400a61_30 : Rule :=
  ⟨"生猪定点屠宰场所的分级管理", "国家有关规定", "执行", .direct⟩
theorem rule_fa1568400a61_30 (e : Evidence) :
    documented check_fa1568400a61_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_fa1568400a61_30.matter = .yes ∧
      e.identified check_fa1568400a61_30.basis = .yes ∧ e.fits check_fa1568400a61_30.matter check_fa1568400a61_30.basis = .yes ∧
      condition check_fa1568400a61_30.mode e = true ∧ e.performed check_fa1568400a61_30.basis check_fa1568400a61_30.action = .yes :=
  documented_iff check_fa1568400a61_30 e
example : tests check_fa1568400a61_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十七条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_fa1568400a61_47 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_fa1568400a61_47 (e : Evidence) :
    documented check_fa1568400a61_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_fa1568400a61_47.matter = .yes ∧
      e.identified check_fa1568400a61_47.basis = .yes ∧ e.fits check_fa1568400a61_47.matter check_fa1568400a61_47.basis = .yes ∧
      condition check_fa1568400a61_47.mode e = true ∧ e.performed check_fa1568400a61_47.basis check_fa1568400a61_47.action = .yes :=
  documented_iff check_fa1568400a61_47 e
example : tests check_fa1568400a61_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第六条（节选）　勘查、开采矿产资源，应当依照国家和自治区有关规定申请登记，依法取得探矿权或者采矿权。
转引依据与办理记录
-/
def check_262cd64c1084_6 : Rule :=
  ⟨"勘查、开采矿产资源，应当", "国家和自治区有关规定", "申请登记，依法取得探矿权或者采矿权", .direct⟩
theorem rule_262cd64c1084_6 (e : Evidence) :
    documented check_262cd64c1084_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_262cd64c1084_6.matter = .yes ∧
      e.identified check_262cd64c1084_6.basis = .yes ∧ e.fits check_262cd64c1084_6.matter check_262cd64c1084_6.basis = .yes ∧
      condition check_262cd64c1084_6.mode e = true ∧ e.performed check_262cd64c1084_6.basis check_262cd64c1084_6.action = .yes :=
  documented_iff check_262cd64c1084_6 e
example : tests check_262cd64c1084_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十三条（节选）　矿产资源的勘查，依照国务院有关规定实行区块登记管理。
转引依据与办理记录
-/
def check_262cd64c1084_13 : Rule :=
  ⟨"矿产资源的勘查，", "国务院有关规定", "实行区块登记管理", .direct⟩
theorem rule_262cd64c1084_13 (e : Evidence) :
    documented check_262cd64c1084_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_262cd64c1084_13.matter = .yes ∧
      e.identified check_262cd64c1084_13.basis = .yes ∧ e.fits check_262cd64c1084_13.matter check_262cd64c1084_13.basis = .yes ∧
      condition check_262cd64c1084_13.mode e = true ∧ e.performed check_262cd64c1084_13.basis check_262cd64c1084_13.action = .yes :=
  documented_iff check_262cd64c1084_13 e
example : tests check_262cd64c1084_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十六条（节选）　矿产储量规模的划分标准，按照国务院矿产储量审批机构的规定执行。
转引依据与办理记录
-/
def check_262cd64c1084_26 : Rule :=
  ⟨"矿产储量规模的划分标准，", "国务院矿产储量审批机构的规定", "执行", .direct⟩
theorem rule_262cd64c1084_26 (e : Evidence) :
    documented check_262cd64c1084_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_262cd64c1084_26.matter = .yes ∧
      e.identified check_262cd64c1084_26.basis = .yes ∧ e.fits check_262cd64c1084_26.matter check_262cd64c1084_26.basis = .yes ∧
      condition check_262cd64c1084_26.mode e = true ∧ e.performed check_262cd64c1084_26.basis check_262cd64c1084_26.action = .yes :=
  documented_iff check_262cd64c1084_26 e
example : tests check_262cd64c1084_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十八条（节选）　自治区按照国家有关规定，向重点矿山企业派出矿产督察员，向矿山企业集中的地区派出巡回矿产督察员，对矿产资源开发利用依法进行监督检查。
转引依据与办理记录
-/
def check_262cd64c1084_38 : Rule :=
  ⟨"自治区", "国家有关规定", "向重点矿山企业派出矿产督察员，向矿山企业集中的地区派出巡回矿产督察员，对矿产资源开发利用依法进行监督检查", .direct⟩
theorem rule_262cd64c1084_38 (e : Evidence) :
    documented check_262cd64c1084_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_262cd64c1084_38.matter = .yes ∧
      e.identified check_262cd64c1084_38.basis = .yes ∧ e.fits check_262cd64c1084_38.matter check_262cd64c1084_38.basis = .yes ∧
      condition check_262cd64c1084_38.mode e = true ∧ e.performed check_262cd64c1084_38.basis check_262cd64c1084_38.action = .yes :=
  documented_iff check_262cd64c1084_38 e
example : tests check_262cd64c1084_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十九条（节选）　关闭、停办矿山企业，应当按照有关规定申请批准。
转引依据与办理记录
-/
def check_262cd64c1084_39 : Rule :=
  ⟨"关闭、停办矿山企业，应当", "有关规定", "申请批准", .direct⟩
theorem rule_262cd64c1084_39 (e : Evidence) :
    documented check_262cd64c1084_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_262cd64c1084_39.matter = .yes ∧
      e.identified check_262cd64c1084_39.basis = .yes ∧ e.fits check_262cd64c1084_39.matter check_262cd64c1084_39.basis = .yes ∧
      condition check_262cd64c1084_39.mode e = true ∧ e.performed check_262cd64c1084_39.basis check_262cd64c1084_39.action = .yes :=
  documented_iff check_262cd64c1084_39 e
example : tests check_262cd64c1084_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十条（节选）　法律、法规规定对该组织的法定代表人、主要负责人、实际控制人作出惩戒的，应当按照法律、法规的规定执行。
转引依据与办理记录
-/
def check_e1a22fb29741_40 : Rule :=
  ⟨"法律、法规规定对该组织的法定代表人、主要负责人、实际控制人作出惩戒的，应当", "法律、法规的规定", "执行", .direct⟩
theorem rule_e1a22fb29741_40 (e : Evidence) :
    documented check_e1a22fb29741_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_e1a22fb29741_40.matter = .yes ∧
      e.identified check_e1a22fb29741_40.basis = .yes ∧ e.fits check_e1a22fb29741_40.matter check_e1a22fb29741_40.basis = .yes ∧
      condition check_e1a22fb29741_40.mode e = true ∧ e.performed check_e1a22fb29741_40.basis check_e1a22fb29741_40.action = .yes :=
  documented_iff check_e1a22fb29741_40 e
example : tests check_e1a22fb29741_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第五十条（节选）　违反本条例规定应当承担法律责任的其他行为，按照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_e1a22fb29741_50 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_e1a22fb29741_50 (e : Evidence) :
    documented check_e1a22fb29741_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_e1a22fb29741_50.matter = .yes ∧
      e.identified check_e1a22fb29741_50.basis = .yes ∧ e.fits check_e1a22fb29741_50.matter check_e1a22fb29741_50.basis = .yes ∧
      condition check_e1a22fb29741_50.mode e = true ∧ e.performed check_e1a22fb29741_50.basis check_e1a22fb29741_50.action = .yes :=
  documented_iff check_e1a22fb29741_50 e
example : tests check_e1a22fb29741_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第六条（节选）　县级以上人民政府对在社会科学普及事业中作出突出贡献的组织和个人，按照有关规定给予表彰或者奖励。
转引依据与办理记录
-/
def check_2908167ed3f8_6 : Rule :=
  ⟨"县级以上人民政府对在社会科学普及事业中作出突出贡献的组织和个人，", "有关规定", "给予表彰或者奖励", .direct⟩
theorem rule_2908167ed3f8_6 (e : Evidence) :
    documented check_2908167ed3f8_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_2908167ed3f8_6.matter = .yes ∧
      e.identified check_2908167ed3f8_6.basis = .yes ∧ e.fits check_2908167ed3f8_6.matter check_2908167ed3f8_6.basis = .yes ∧
      condition check_2908167ed3f8_6.mode e = true ∧ e.performed check_2908167ed3f8_6.basis check_2908167ed3f8_6.action = .yes :=
  documented_iff check_2908167ed3f8_6 e
example : tests check_2908167ed3f8_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第八条（节选）　对在科协工作和科学技术活动中做出突出贡献的单位、组织和个人，按照国家和自治区有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_ea2f880d44ee_8 : Rule :=
  ⟨"对在科协工作和科学技术活动中做出突出贡献的单位、组织和个人，", "国家和自治区有关规定", "给予表彰和奖励", .direct⟩
theorem rule_ea2f880d44ee_8 (e : Evidence) :
    documented check_ea2f880d44ee_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_ea2f880d44ee_8.matter = .yes ∧
      e.identified check_ea2f880d44ee_8.basis = .yes ∧ e.fits check_ea2f880d44ee_8.matter check_ea2f880d44ee_8.basis = .yes ∧
      condition check_ea2f880d44ee_8.mode e = true ∧ e.performed check_ea2f880d44ee_8.basis check_ea2f880d44ee_8.action = .yes :=
  documented_iff check_ea2f880d44ee_8 e
example : tests check_ea2f880d44ee_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第三十一条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照有关法律法规执行。
转引依据与办理记录
-/
def check_ea2f880d44ee_31 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "有关法律法规", "执行", .direct⟩
theorem rule_ea2f880d44ee_31 (e : Evidence) :
    documented check_ea2f880d44ee_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_ea2f880d44ee_31.matter = .yes ∧
      e.identified check_ea2f880d44ee_31.basis = .yes ∧ e.fits check_ea2f880d44ee_31.matter check_ea2f880d44ee_31.basis = .yes ∧
      condition check_ea2f880d44ee_31.mode e = true ∧ e.performed check_ea2f880d44ee_31.basis check_ea2f880d44ee_31.action = .yes :=
  documented_iff check_ea2f880d44ee_31 e
example : tests check_ea2f880d44ee_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十八条（节选）　需认定的，按照国家有关规定执行。
转引依据与办理记录
-/
def check_48693efb5448_28 : Rule :=
  ⟨"需认定的，", "国家有关规定", "执行", .direct⟩
theorem rule_48693efb5448_28 (e : Evidence) :
    documented check_48693efb5448_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_48693efb5448_28.matter = .yes ∧
      e.identified check_48693efb5448_28.basis = .yes ∧ e.fits check_48693efb5448_28.matter check_48693efb5448_28.basis = .yes ∧
      condition check_48693efb5448_28.mode e = true ∧ e.performed check_48693efb5448_28.basis check_48693efb5448_28.action = .yes :=
  documented_iff check_48693efb5448_28 e
example : tests check_48693efb5448_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十四条（节选）　县级以上人民政府市场监督管理、粮食和储备行政管理部门发现超标粮食，应当责令经营主体立即停止销售、召回已售粮食，并按照有关规定进行处置。
转引依据与办理记录
-/
def check_66cf3fe83bc4_44 : Rule :=
  ⟨"县级以上人民政府市场监督管理、粮食和储备行政管理部门发现超标粮食，应当责令经营主体立即停止销售、召回已售粮食，并", "有关规定", "进行处置", .direct⟩
theorem rule_66cf3fe83bc4_44 (e : Evidence) :
    documented check_66cf3fe83bc4_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_66cf3fe83bc4_44.matter = .yes ∧
      e.identified check_66cf3fe83bc4_44.basis = .yes ∧ e.fits check_66cf3fe83bc4_44.matter check_66cf3fe83bc4_44.basis = .yes ∧
      condition check_66cf3fe83bc4_44.mode e = true ∧ e.performed check_66cf3fe83bc4_44.basis check_66cf3fe83bc4_44.action = .yes :=
  documented_iff check_66cf3fe83bc4_44 e
example : tests check_66cf3fe83bc4_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第三十二条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_d5b18d4c8fee_32 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_d5b18d4c8fee_32 (e : Evidence) :
    documented check_d5b18d4c8fee_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5b18d4c8fee_32.matter = .yes ∧
      e.identified check_d5b18d4c8fee_32.basis = .yes ∧ e.fits check_d5b18d4c8fee_32.matter check_d5b18d4c8fee_32.basis = .yes ∧
      condition check_d5b18d4c8fee_32.mode e = true ∧ e.performed check_d5b18d4c8fee_32.basis check_d5b18d4c8fee_32.action = .yes :=
  documented_iff check_d5b18d4c8fee_32 e
example : tests check_d5b18d4c8fee_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十六条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照有关法律法规执行。
转引依据与办理记录
-/
def check_5483536fd485_46 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "有关法律法规", "执行", .direct⟩
theorem rule_5483536fd485_46 (e : Evidence) :
    documented check_5483536fd485_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_5483536fd485_46.matter = .yes ∧
      e.identified check_5483536fd485_46.basis = .yes ∧ e.fits check_5483536fd485_46.matter check_5483536fd485_46.basis = .yes ∧
      condition check_5483536fd485_46.mode e = true ∧ e.performed check_5483536fd485_46.basis check_5483536fd485_46.action = .yes :=
  documented_iff check_5483536fd485_46 e
example : tests check_5483536fd485_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十三条（节选）　本条例第九条、第十条、第十一条、第十二条规定以外的其他组织，其职工代表大会职权，参照本条例相关规定执行。
参照依据与可比性记录
-/
def check_f5bd4de48afe_13 : Rule :=
  ⟨"本条例第九条、第十条、第十一条、第十二条规定以外的其他组织，其职工代表大会职权，", "本条例相关规定", "执行", .reference⟩
theorem rule_f5bd4de48afe_13 (e : Evidence) :
    documented check_f5bd4de48afe_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5bd4de48afe_13.matter = .yes ∧
      e.identified check_f5bd4de48afe_13.basis = .yes ∧ e.fits check_f5bd4de48afe_13.matter check_f5bd4de48afe_13.basis = .yes ∧
      condition check_f5bd4de48afe_13.mode e = true ∧ e.performed check_f5bd4de48afe_13.basis check_f5bd4de48afe_13.action = .yes :=
  documented_iff check_f5bd4de48afe_13 e
example : tests check_f5bd4de48afe_13 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十六条（节选）　职工大会行使职权与职工代表大会相同，其召开会议的程序参照职工代表大会的规定执行。
参照依据与可比性记录
-/
def check_f5bd4de48afe_26 : Rule :=
  ⟨"职工大会行使职权与职工代表大会相同，其召开会议的程序", "职工代表大会的规定", "执行", .reference⟩
theorem rule_f5bd4de48afe_26 (e : Evidence) :
    documented check_f5bd4de48afe_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5bd4de48afe_26.matter = .yes ∧
      e.identified check_f5bd4de48afe_26.basis = .yes ∧ e.fits check_f5bd4de48afe_26.matter check_f5bd4de48afe_26.basis = .yes ∧
      condition check_f5bd4de48afe_26.mode e = true ∧ e.performed check_f5bd4de48afe_26.basis check_f5bd4de48afe_26.action = .yes :=
  documented_iff check_f5bd4de48afe_26 e
example : tests check_f5bd4de48afe_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十九条（节选）　区域（行业）职工代表大会的职权、组织制度、工作机构职责等参照相关规定执行。
参照依据与可比性记录
-/
def check_f5bd4de48afe_39 : Rule :=
  ⟨"区域（行业）职工代表大会的职权、组织制度、工作机构职责等", "相关规定", "执行", .reference⟩
theorem rule_f5bd4de48afe_39 (e : Evidence) :
    documented check_f5bd4de48afe_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5bd4de48afe_39.matter = .yes ∧
      e.identified check_f5bd4de48afe_39.basis = .yes ∧ e.fits check_f5bd4de48afe_39.matter check_f5bd4de48afe_39.basis = .yes ∧
      condition check_f5bd4de48afe_39.mode e = true ∧ e.performed check_f5bd4de48afe_39.basis check_f5bd4de48afe_39.action = .yes :=
  documented_iff check_f5bd4de48afe_39 e
example : tests check_f5bd4de48afe_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第四十条（节选）　企业事业单位、社会组织职工代表大会可依据本条例制定实施细则。
转引依据与办理记录
-/
def check_f5bd4de48afe_40 : Rule :=
  ⟨"企业事业单位、社会组织职工代表大会可", "本条例", "制定实施细则", .direct⟩
theorem rule_f5bd4de48afe_40 (e : Evidence) :
    documented check_f5bd4de48afe_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5bd4de48afe_40.matter = .yes ∧
      e.identified check_f5bd4de48afe_40.basis = .yes ∧ e.fits check_f5bd4de48afe_40.matter check_f5bd4de48afe_40.basis = .yes ∧
      condition check_f5bd4de48afe_40.mode e = true ∧ e.performed check_f5bd4de48afe_40.basis check_f5bd4de48afe_40.action = .yes :=
  documented_iff check_f5bd4de48afe_40 e
example : tests check_f5bd4de48afe_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第四十一条（节选）　机关建立职工（代表）大会制度的，参照本条例执行。
参照依据与可比性记录
-/
def check_f5bd4de48afe_41 : Rule :=
  ⟨"机关建立职工（代表）大会制度的，", "本条例", "执行", .reference⟩
theorem rule_f5bd4de48afe_41 (e : Evidence) :
    documented check_f5bd4de48afe_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5bd4de48afe_41.matter = .yes ∧
      e.identified check_f5bd4de48afe_41.basis = .yes ∧ e.fits check_f5bd4de48afe_41.matter check_f5bd4de48afe_41.basis = .yes ∧
      condition check_f5bd4de48afe_41.mode e = true ∧ e.performed check_f5bd4de48afe_41.basis check_f5bd4de48afe_41.action = .yes :=
  documented_iff check_f5bd4de48afe_41 e
example : tests check_f5bd4de48afe_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第八条（节选）　对在行政执法监督工作中做出显著成绩的单位和个人，由县级以上人民政府按照有关规定给予表彰或者奖励。
转引依据与办理记录
-/
def check_a1852eeacfb2_8 : Rule :=
  ⟨"对在行政执法监督工作中做出显著成绩的单位和个人，由县级以上人民政府", "有关规定", "给予表彰或者奖励", .direct⟩
theorem rule_a1852eeacfb2_8 (e : Evidence) :
    documented check_a1852eeacfb2_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_a1852eeacfb2_8.matter = .yes ∧
      e.identified check_a1852eeacfb2_8.basis = .yes ∧ e.fits check_a1852eeacfb2_8.matter check_a1852eeacfb2_8.basis = .yes ∧
      condition check_a1852eeacfb2_8.mode e = true ∧ e.performed check_a1852eeacfb2_8.basis check_a1852eeacfb2_8.action = .yes :=
  documented_iff check_a1852eeacfb2_8 e
example : tests check_a1852eeacfb2_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十七条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_a1852eeacfb2_37 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_a1852eeacfb2_37 (e : Evidence) :
    documented check_a1852eeacfb2_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_a1852eeacfb2_37.matter = .yes ∧
      e.identified check_a1852eeacfb2_37.basis = .yes ∧ e.fits check_a1852eeacfb2_37.matter check_a1852eeacfb2_37.basis = .yes ∧
      condition check_a1852eeacfb2_37.mode e = true ∧ e.performed check_a1852eeacfb2_37.basis check_a1852eeacfb2_37.action = .yes :=
  documented_iff check_a1852eeacfb2_37 e
example : tests check_a1852eeacfb2_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十八条（节选）　行政复议、监察、审计和行政规范性文件备案审查等监督活动，依照有关法律、法规和自治区有关规定执行。
转引依据与办理记录
-/
def check_a1852eeacfb2_38 : Rule :=
  ⟨"行政复议、监察、审计和行政规范性文件备案审查等监督活动，", "有关法律、法规和自治区有关规定", "执行", .direct⟩
theorem rule_a1852eeacfb2_38 (e : Evidence) :
    documented check_a1852eeacfb2_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_a1852eeacfb2_38.matter = .yes ∧
      e.identified check_a1852eeacfb2_38.basis = .yes ∧ e.fits check_a1852eeacfb2_38.matter check_a1852eeacfb2_38.basis = .yes ∧
      condition check_a1852eeacfb2_38.mode e = true ∧ e.performed check_a1852eeacfb2_38.basis check_a1852eeacfb2_38.action = .yes :=
  documented_iff check_a1852eeacfb2_38 e
example : tests check_a1852eeacfb2_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第五条（节选）　由市场监督管理部门依法设置或授权的计量检定机构，应当按照授权的项目和区域范围开展计量器具检定业务。
转引依据与办理记录
-/
def check_5b2bb085cd4e_5 : Rule :=
  ⟨"由市场监督管理部门依法设置或授权的计量检定机构，应当", "授权的项目和区域范围", "开展计量器具检定业务", .direct⟩
theorem rule_5b2bb085cd4e_5 (e : Evidence) :
    documented check_5b2bb085cd4e_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b2bb085cd4e_5.matter = .yes ∧
      e.identified check_5b2bb085cd4e_5.basis = .yes ∧ e.fits check_5b2bb085cd4e_5.matter check_5b2bb085cd4e_5.basis = .yes ∧
      condition check_5b2bb085cd4e_5.mode e = true ∧ e.performed check_5b2bb085cd4e_5.basis check_5b2bb085cd4e_5.action = .yes :=
  documented_iff check_5b2bb085cd4e_5 e
example : tests check_5b2bb085cd4e_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十七条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_5b2bb085cd4e_17 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_5b2bb085cd4e_17 (e : Evidence) :
    documented check_5b2bb085cd4e_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b2bb085cd4e_17.matter = .yes ∧
      e.identified check_5b2bb085cd4e_17.basis = .yes ∧ e.fits check_5b2bb085cd4e_17.matter check_5b2bb085cd4e_17.basis = .yes ∧
      condition check_5b2bb085cd4e_17.mode e = true ∧ e.performed check_5b2bb085cd4e_17.basis check_5b2bb085cd4e_17.action = .yes :=
  documented_iff check_5b2bb085cd4e_17 e
example : tests check_5b2bb085cd4e_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第九条（节选）　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）对边境管理作出显著成绩的组织和个人，按照国家和自治区有关规定予以表彰和奖励。
转引依据与办理记录
-/
def check_a83d2f297a4a_9 : Rule :=
  ⟨"自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）对边境管理作出显著成绩的组织和个人，", "国家和自治区有关规定", "予以表彰和奖励", .direct⟩
theorem rule_a83d2f297a4a_9 (e : Evidence) :
    documented check_a83d2f297a4a_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_a83d2f297a4a_9.matter = .yes ∧
      e.identified check_a83d2f297a4a_9.basis = .yes ∧ e.fits check_a83d2f297a4a_9.matter check_a83d2f297a4a_9.basis = .yes ∧
      condition check_a83d2f297a4a_9.mode e = true ∧ e.performed check_a83d2f297a4a_9.basis check_a83d2f297a4a_9.action = .yes :=
  documented_iff check_a83d2f297a4a_9 e
example : tests check_a83d2f297a4a_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十三条（节选）　出入跨境经贸合作区的人员以及交通运输工具，参照出入境边防检查有关规定进行检查。
参照依据与可比性记录
-/
def check_a83d2f297a4a_13 : Rule :=
  ⟨"出入跨境经贸合作区的人员以及交通运输工具，", "出入境边防检查有关规定", "进行检查", .reference⟩
theorem rule_a83d2f297a4a_13 (e : Evidence) :
    documented check_a83d2f297a4a_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_a83d2f297a4a_13.matter = .yes ∧
      e.identified check_a83d2f297a4a_13.basis = .yes ∧ e.fits check_a83d2f297a4a_13.matter check_a83d2f297a4a_13.basis = .yes ∧
      condition check_a83d2f297a4a_13.mode e = true ∧ e.performed check_a83d2f297a4a_13.basis check_a83d2f297a4a_13.action = .yes :=
  documented_iff check_a83d2f297a4a_13 e
example : tests check_a83d2f297a4a_13 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十八条（节选）　对国内从事国际道路运输车辆的收费，按照自治区价格管理部门核定的收费项目、标准执行。
转引依据与办理记录
-/
def check_cf90d061170f_28 : Rule :=
  ⟨"对国内从事国际道路运输车辆的收费，", "自治区价格管理部门核定的收费项目、标准", "执行", .direct⟩
theorem rule_cf90d061170f_28 (e : Evidence) :
    documented check_cf90d061170f_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf90d061170f_28.matter = .yes ∧
      e.identified check_cf90d061170f_28.basis = .yes ∧ e.fits check_cf90d061170f_28.matter check_cf90d061170f_28.basis = .yes ∧
      condition check_cf90d061170f_28.mode e = true ∧ e.performed check_cf90d061170f_28.basis check_cf90d061170f_28.action = .yes :=
  documented_iff check_cf90d061170f_28 e
example : tests check_cf90d061170f_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十三条（节选）　道路运输车辆应当按照国家有关规定进行年度审验。
转引依据与办理记录
-/
def check_cf90d061170f_33 : Rule :=
  ⟨"道路运输车辆应当", "国家有关规定", "进行年度审验", .direct⟩
theorem rule_cf90d061170f_33 (e : Evidence) :
    documented check_cf90d061170f_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf90d061170f_33.matter = .yes ∧
      e.identified check_cf90d061170f_33.basis = .yes ∧ e.fits check_cf90d061170f_33.matter check_cf90d061170f_33.basis = .yes ∧
      condition check_cf90d061170f_33.mode e = true ∧ e.performed check_cf90d061170f_33.basis check_cf90d061170f_33.action = .yes :=
  documented_iff check_cf90d061170f_33 e
example : tests check_cf90d061170f_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十五条（节选）　违反本条例规定应当承担法律责任的其他行为，依照法律、法规执行。
转引依据与办理记录
-/
def check_cf90d061170f_45 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "法律、法规", "执行", .direct⟩
theorem rule_cf90d061170f_45 (e : Evidence) :
    documented check_cf90d061170f_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf90d061170f_45.matter = .yes ∧
      e.identified check_cf90d061170f_45.basis = .yes ∧ e.fits check_cf90d061170f_45.matter check_cf90d061170f_45.basis = .yes ∧
      condition check_cf90d061170f_45.mode e = true ∧ e.performed check_cf90d061170f_45.basis check_cf90d061170f_45.action = .yes :=
  documented_iff check_cf90d061170f_45 e
example : tests check_cf90d061170f_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十六条（节选）　邮政企业提供邮政普遍服务和特殊服务业务的，按照国家和自治区有关规定实行税收优惠。
转引依据与办理记录
-/
def check_2a37d639f7de_26 : Rule :=
  ⟨"邮政企业提供邮政普遍服务和特殊服务业务的，", "国家和自治区有关规定", "实行税收优惠", .direct⟩
theorem rule_2a37d639f7de_26 (e : Evidence) :
    documented check_2a37d639f7de_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_2a37d639f7de_26.matter = .yes ∧
      e.identified check_2a37d639f7de_26.basis = .yes ∧ e.fits check_2a37d639f7de_26.matter check_2a37d639f7de_26.basis = .yes ∧
      condition check_2a37d639f7de_26.mode e = true ∧ e.performed check_2a37d639f7de_26.basis check_2a37d639f7de_26.action = .yes :=
  documented_iff check_2a37d639f7de_26 e
example : tests check_2a37d639f7de_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十五条（节选）　国家重点保护野生植物的保护、管理和利用，按照《中华人民共和国野生植物保护条例》的规定执行。
转引依据与办理记录
-/
def check_e2f21b789202_15 : Rule :=
  ⟨"国家重点保护野生植物的保护、管理和利用，", "《中华人民共和国野生植物保护条例》的规定", "执行", .direct⟩
theorem rule_e2f21b789202_15 (e : Evidence) :
    documented check_e2f21b789202_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_e2f21b789202_15.matter = .yes ∧
      e.identified check_e2f21b789202_15.basis = .yes ∧ e.fits check_e2f21b789202_15.matter check_e2f21b789202_15.basis = .yes ∧
      condition check_e2f21b789202_15.mode e = true ∧ e.performed check_e2f21b789202_15.basis check_e2f21b789202_15.action = .yes :=
  documented_iff check_e2f21b789202_15 e
example : tests check_e2f21b789202_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十四条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_4dbc59060259_44 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_4dbc59060259_44 (e : Evidence) :
    documented check_4dbc59060259_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_4dbc59060259_44.matter = .yes ∧
      e.identified check_4dbc59060259_44.basis = .yes ∧ e.fits check_4dbc59060259_44.matter check_4dbc59060259_44.basis = .yes ∧
      condition check_4dbc59060259_44.mode e = true ∧ e.performed check_4dbc59060259_44.basis check_4dbc59060259_44.action = .yes :=
  documented_iff check_4dbc59060259_44 e
example : tests check_4dbc59060259_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十五条（节选）　专用铁路、铁路专用线的安全活动及其监督管理参照本条例的规定执行。
参照依据与可比性记录
-/
def check_4dbc59060259_45 : Rule :=
  ⟨"专用铁路、铁路专用线的安全活动及其监督管理", "本条例的规定", "执行", .reference⟩
theorem rule_4dbc59060259_45 (e : Evidence) :
    documented check_4dbc59060259_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_4dbc59060259_45.matter = .yes ∧
      e.identified check_4dbc59060259_45.basis = .yes ∧ e.fits check_4dbc59060259_45.matter check_4dbc59060259_45.basis = .yes ∧
      condition check_4dbc59060259_45.mode e = true ∧ e.performed check_4dbc59060259_45.basis check_4dbc59060259_45.action = .yes :=
  documented_iff check_4dbc59060259_45 e
example : tests check_4dbc59060259_45 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第九条（节选）　对推进集体协商工作成绩突出的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_505ecf508649_9 : Rule :=
  ⟨"对推进集体协商工作成绩突出的单位和个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_505ecf508649_9 (e : Evidence) :
    documented check_505ecf508649_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_505ecf508649_9.matter = .yes ∧
      e.identified check_505ecf508649_9.basis = .yes ∧ e.fits check_505ecf508649_9.matter check_505ecf508649_9.basis = .yes ∧
      condition check_505ecf508649_9.mode e = true ∧ e.performed check_505ecf508649_9.basis check_505ecf508649_9.action = .yes :=
  documented_iff check_505ecf508649_9 e
example : tests check_505ecf508649_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十九条（节选）　集体合同草案应当按照有关规定提交职工（代表）大会或者全体职工讨论通过。
转引依据与办理记录
-/
def check_505ecf508649_29 : Rule :=
  ⟨"集体合同草案应当", "有关规定", "提交职工（代表）大会或者全体职工讨论通过", .direct⟩
theorem rule_505ecf508649_29 (e : Evidence) :
    documented check_505ecf508649_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_505ecf508649_29.matter = .yes ∧
      e.identified check_505ecf508649_29.basis = .yes ∧ e.fits check_505ecf508649_29.matter check_505ecf508649_29.basis = .yes ∧
      condition check_505ecf508649_29.mode e = true ∧ e.performed check_505ecf508649_29.basis check_505ecf508649_29.action = .yes :=
  documented_iff check_505ecf508649_29 e
example : tests check_505ecf508649_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第五十条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_505ecf508649_50 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_505ecf508649_50 (e : Evidence) :
    documented check_505ecf508649_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_505ecf508649_50.matter = .yes ∧
      e.identified check_505ecf508649_50.basis = .yes ∧ e.fits check_505ecf508649_50.matter check_505ecf508649_50.basis = .yes ∧
      condition check_505ecf508649_50.mode e = true ∧ e.performed check_505ecf508649_50.basis check_505ecf508649_50.action = .yes :=
  documented_iff check_505ecf508649_50 e
example : tests check_505ecf508649_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
