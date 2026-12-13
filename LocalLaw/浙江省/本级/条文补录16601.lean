import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第一条（节选）　为了传承创新发展中医药，弘扬中医药文化，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_baf7d672ccde_1 : Rule :=
  ⟨["传承创新发展中医药，弘扬中医药文化，保障和促进中医药事业发展，保护人民健康"], some "根据《中华人民共和国中医药法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_baf7d672ccde_1 (e : Review) :
    linked check_baf7d672ccde_1 e = true ↔ e.sameVersion = true ∧ check_baf7d672ccde_1.goals ≠ [] ∧
      (∀ g ∈ check_baf7d672ccde_1.goals, e.supported g = true) ∧
      (∀ s, check_baf7d672ccde_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_baf7d672ccde_1.background = some s → e.identified s = true) :=
  linked_iff check_baf7d672ccde_1 e
set_option maxRecDepth 4096 in
example : tests check_baf7d672ccde_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第一条（节选）　为了保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位的工伤风险，促进社会和谐稳定，根据《中华人民共和国社会保险法》《工伤保险条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_01e6c2befb13_1 : Rule :=
  ⟨["保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位的工伤风险，促进社会和谐稳定"], some "根据《中华人民共和国社会保险法》《工伤保险条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_01e6c2befb13_1 (e : Review) :
    linked check_01e6c2befb13_1 e = true ↔ e.sameVersion = true ∧ check_01e6c2befb13_1.goals ≠ [] ∧
      (∀ g ∈ check_01e6c2befb13_1.goals, e.supported g = true) ∧
      (∀ s, check_01e6c2befb13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_01e6c2befb13_1.background = some s → e.identified s = true) :=
  linked_iff check_01e6c2befb13_1 e
set_option maxRecDepth 4096 in
example : tests check_01e6c2befb13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第一条（节选）　为了加强国防建设，保障征兵工作顺利进行，根据《中华人民共和国兵役法》和国务院、中央军委《征兵工作条例》以及其他有关法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_639556777e20_1 : Rule :=
  ⟨["加强国防建设，保障征兵工作顺利进行"], some "根据《中华人民共和国兵役法》和国务院、中央军委《征兵工作条例》以及其他有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_639556777e20_1 (e : Review) :
    linked check_639556777e20_1 e = true ↔ e.sameVersion = true ∧ check_639556777e20_1.goals ≠ [] ∧
      (∀ g ∈ check_639556777e20_1.goals, e.supported g = true) ∧
      (∀ s, check_639556777e20_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_639556777e20_1.background = some s → e.identified s = true) :=
  linked_iff check_639556777e20_1 e
set_option maxRecDepth 4096 in
example : tests check_639556777e20_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第一条（节选）　为了加强对检验机构的管理，规范检验服务行为，维护检验各方当事人的合法权益，促进检验市场健康有序发展，根据《中华人民共和国计量法》《中华人民共和国标准化法》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_07db8d648960_1 : Rule :=
  ⟨["加强对检验机构的管理，规范检验服务行为，维护检验各方当事人的合法权益，促进检验市场健康有序发展"], some "根据《中华人民共和国计量法》《中华人民共和国标准化法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_07db8d648960_1 (e : Review) :
    linked check_07db8d648960_1 e = true ↔ e.sameVersion = true ∧ check_07db8d648960_1.goals ≠ [] ∧
      (∀ g ∈ check_07db8d648960_1.goals, e.supported g = true) ∧
      (∀ s, check_07db8d648960_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07db8d648960_1.background = some s → e.identified s = true) :=
  linked_iff check_07db8d648960_1 e
set_option maxRecDepth 4096 in
example : tests check_07db8d648960_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第一条（节选）　为了发展气象事业，规范气象活动，准确及时发布气象预报，防御气象灾害，保护和合理利用气候资源，为经济建设、国防建设、社会发展和人民生活生产提供气象服务，根据《中华人民共和国气象法》等法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7934e130489a_1 : Rule :=
  ⟨["发展气象事业，规范气象活动，准确及时发布气象预报，防御气象灾害，保护和合理利用气候资源，为经济建设、国防建设、社会发展和人民生活生产提供气象服务"], some "根据《中华人民共和国气象法》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_7934e130489a_1 (e : Review) :
    linked check_7934e130489a_1 e = true ↔ e.sameVersion = true ∧ check_7934e130489a_1.goals ≠ [] ∧
      (∀ g ∈ check_7934e130489a_1.goals, e.supported g = true) ∧
      (∀ s, check_7934e130489a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7934e130489a_1.background = some s → e.identified s = true) :=
  linked_iff check_7934e130489a_1 e
set_option maxRecDepth 4096 in
example : tests check_7934e130489a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第一条（节选）　为了加强水利工程安全管理，保障水利工程安全正常运行，发挥水利工程效能，根据《中华人民共和国水法》、《中华人民共和国防洪法》、国务院《建设工程质量管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5235ea733c1f_1 : Rule :=
  ⟨["加强水利工程安全管理，保障水利工程安全正常运行，发挥水利工程效能"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、国务院《建设工程质量管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_5235ea733c1f_1 (e : Review) :
    linked check_5235ea733c1f_1 e = true ↔ e.sameVersion = true ∧ check_5235ea733c1f_1.goals ≠ [] ∧
      (∀ g ∈ check_5235ea733c1f_1.goals, e.supported g = true) ∧
      (∀ s, check_5235ea733c1f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5235ea733c1f_1.background = some s → e.identified s = true) :=
  linked_iff check_5235ea733c1f_1 e
set_option maxRecDepth 4096 in
example : tests check_5235ea733c1f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第一条（节选）　为了加强河湖保护治理，保持河湖水域面积，改善水生态和水环境，传承弘扬水文化，提升河湖综合功能，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0f4c5c2f849f_1 : Rule :=
  ⟨["加强河湖保护治理，保持河湖水域面积，改善水生态和水环境，传承弘扬水文化，提升河湖综合功能"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_0f4c5c2f849f_1 (e : Review) :
    linked check_0f4c5c2f849f_1 e = true ↔ e.sameVersion = true ∧ check_0f4c5c2f849f_1.goals ≠ [] ∧
      (∀ g ∈ check_0f4c5c2f849f_1.goals, e.supported g = true) ∧
      (∀ s, check_0f4c5c2f849f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0f4c5c2f849f_1.background = some s → e.identified s = true) :=
  linked_iff check_0f4c5c2f849f_1 e
set_option maxRecDepth 4096 in
example : tests check_0f4c5c2f849f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，高水平建设美丽浙江，根据《中华人民共和国湿地保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bb778b941e24_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，高水平建设美丽浙江"], some "根据《中华人民共和国湿地保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_bb778b941e24_1 (e : Review) :
    linked check_bb778b941e24_1 e = true ↔ e.sameVersion = true ∧ check_bb778b941e24_1.goals ≠ [] ∧
      (∀ g ∈ check_bb778b941e24_1.goals, e.supported g = true) ∧
      (∀ s, check_bb778b941e24_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb778b941e24_1.background = some s → e.identified s = true) :=
  linked_iff check_bb778b941e24_1 e
set_option maxRecDepth 4096 in
example : tests check_bb778b941e24_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第一条（节选）　为了规范蚕种生产经营行为，保护和合理利用蚕遗传资源，保障蚕种质量，维护蚕品种选育者和蚕种生产经营者、使用者的合法权益，促进蚕丝业的持续健康发展，根据《中华人民共和国畜牧法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ea62e8493e30_1 : Rule :=
  ⟨["规范蚕种生产经营行为，保护和合理利用蚕遗传资源，保障蚕种质量，维护蚕品种选育者和蚕种生产经营者、使用者的合法权益，促进蚕丝业的持续健康发展"], some "根据《中华人民共和国畜牧法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ea62e8493e30_1 (e : Review) :
    linked check_ea62e8493e30_1 e = true ↔ e.sameVersion = true ∧ check_ea62e8493e30_1.goals ≠ [] ∧
      (∀ g ∈ check_ea62e8493e30_1.goals, e.supported g = true) ∧
      (∀ s, check_ea62e8493e30_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea62e8493e30_1.background = some s → e.identified s = true) :=
  linked_iff check_ea62e8493e30_1 e
set_option maxRecDepth 4096 in
example : tests check_ea62e8493e30_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第一条（节选）　为加强钱塘江河道管理，发挥钱塘江水资源综合效益，保障人民的生命和财产安全，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、行政法规，结合钱塘江流域实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8361e885f9b8_1 : Rule :=
  ⟨["加强钱塘江河道管理，发挥钱塘江水资源综合效益，保障人民的生命和财产安全"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、行政法规", some "结合钱塘江流域实际"⟩
theorem rule_8361e885f9b8_1 (e : Review) :
    linked check_8361e885f9b8_1 e = true ↔ e.sameVersion = true ∧ check_8361e885f9b8_1.goals ≠ [] ∧
      (∀ g ∈ check_8361e885f9b8_1.goals, e.supported g = true) ∧
      (∀ s, check_8361e885f9b8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8361e885f9b8_1.background = some s → e.identified s = true) :=
  linked_iff check_8361e885f9b8_1 e
set_option maxRecDepth 4096 in
example : tests check_8361e885f9b8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员合法权益，维护平等、和睦、文明的家庭关系，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_87c4c658a4ee_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员合法权益，维护平等、和睦、文明的家庭关系"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_87c4c658a4ee_1 (e : Review) :
    linked check_87c4c658a4ee_1 e = true ↔ e.sameVersion = true ∧ check_87c4c658a4ee_1.goals ≠ [] ∧
      (∀ g ∈ check_87c4c658a4ee_1.goals, e.supported g = true) ∧
      (∀ s, check_87c4c658a4ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_87c4c658a4ee_1.background = some s → e.identified s = true) :=
  linked_iff check_87c4c658a4ee_1 e
set_option maxRecDepth 4096 in
example : tests check_87c4c658a4ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
