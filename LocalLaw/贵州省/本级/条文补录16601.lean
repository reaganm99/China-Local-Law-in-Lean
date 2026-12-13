import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第一条（节选）　为了促进中医药传承创新，保障和促进中医药事业发展，振兴中医药产业，弘扬中医药文化，保护人民健康，根据《中华人民共和国中医药法》等有关法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4702428dd60a_1 : Rule :=
  ⟨["促进中医药传承创新，保障和促进中医药事业发展，振兴中医药产业，弘扬中医药文化，保护人民健康"], some "根据《中华人民共和国中医药法》等有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_4702428dd60a_1 (e : Review) :
    linked check_4702428dd60a_1 e = true ↔ e.sameVersion = true ∧ check_4702428dd60a_1.goals ≠ [] ∧
      (∀ g ∈ check_4702428dd60a_1.goals, e.supported g = true) ∧
      (∀ s, check_4702428dd60a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4702428dd60a_1.background = some s → e.identified s = true) :=
  linked_iff check_4702428dd60a_1 e
set_option maxRecDepth 4096 in
example : tests check_4702428dd60a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员合法权益，维护平等、和睦、文明的家庭关系，弘扬和践行社会主义核心价值观，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》和有关法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3bca8d2c5830_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员合法权益，维护平等、和睦、文明的家庭关系，弘扬和践行社会主义核心价值观，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_3bca8d2c5830_1 (e : Review) :
    linked check_3bca8d2c5830_1 e = true ↔ e.sameVersion = true ∧ check_3bca8d2c5830_1.goals ≠ [] ∧
      (∀ g ∈ check_3bca8d2c5830_1.goals, e.supported g = true) ∧
      (∀ s, check_3bca8d2c5830_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3bca8d2c5830_1.background = some s → e.identified s = true) :=
  linked_iff check_3bca8d2c5830_1 e
set_option maxRecDepth 4096 in
example : tests check_3bca8d2c5830_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第一条（节选）　为了保护和培育国有森林资源，发挥国有林场维护生物多样性和生态安全的功能，推进经济社会绿色发展，根据《中华人民共和国森林法》和有关法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d2f6205bd09d_1 : Rule :=
  ⟨["保护和培育国有森林资源，发挥国有林场维护生物多样性和生态安全的功能，推进经济社会绿色发展"], some "根据《中华人民共和国森林法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_d2f6205bd09d_1 (e : Review) :
    linked check_d2f6205bd09d_1 e = true ↔ e.sameVersion = true ∧ check_d2f6205bd09d_1.goals ≠ [] ∧
      (∀ g ∈ check_d2f6205bd09d_1.goals, e.supported g = true) ∧
      (∀ s, check_d2f6205bd09d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2f6205bd09d_1.background = some s → e.identified s = true) :=
  linked_iff check_d2f6205bd09d_1 e
set_option maxRecDepth 4096 in
example : tests check_d2f6205bd09d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第一条（节选）　为了保障大数据安全和个人信息安全，明确大数据安全责任，促进大数据发展应用，根据《中华人民共和国网络安全法》和有关法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a29264758ec6_1 : Rule :=
  ⟨["保障大数据安全和个人信息安全，明确大数据安全责任，促进大数据发展应用"], some "根据《中华人民共和国网络安全法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_a29264758ec6_1 (e : Review) :
    linked check_a29264758ec6_1 e = true ↔ e.sameVersion = true ∧ check_a29264758ec6_1.goals ≠ [] ∧
      (∀ g ∈ check_a29264758ec6_1.goals, e.supported g = true) ∧
      (∀ s, check_a29264758ec6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a29264758ec6_1.background = some s → e.identified s = true) :=
  linked_iff check_a29264758ec6_1 e
set_option maxRecDepth 4096 in
example : tests check_a29264758ec6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第一条（节选）　为预防和处理学生人身伤害事故，维护学生和学校的合法权益，保障正常的教育教学秩序，根据《中华人民共和国教育法》等法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_df810be7c986_1 : Rule :=
  ⟨["预防和处理学生人身伤害事故，维护学生和学校的合法权益，保障正常的教育教学秩序"], some "根据《中华人民共和国教育法》等法律、法规的规定", some "结合本省实际"⟩
theorem rule_df810be7c986_1 (e : Review) :
    linked check_df810be7c986_1 e = true ↔ e.sameVersion = true ∧ check_df810be7c986_1.goals ≠ [] ∧
      (∀ g ∈ check_df810be7c986_1.goals, e.supported g = true) ∧
      (∀ s, check_df810be7c986_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df810be7c986_1.background = some s → e.identified s = true) :=
  linked_iff check_df810be7c986_1 e
set_option maxRecDepth 4096 in
example : tests check_df810be7c986_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第一条（节选）　为了保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位工伤风险，根据《中华人民共和国社会保险法》、《工伤保险条例》等法律、行政法规的规定，结合我省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7494040a8b7c_1 : Rule :=
  ⟨["保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位工伤风险"], some "根据《中华人民共和国社会保险法》、《工伤保险条例》等法律、行政法规的规定", some "结合我省实际"⟩
theorem rule_7494040a8b7c_1 (e : Review) :
    linked check_7494040a8b7c_1 e = true ↔ e.sameVersion = true ∧ check_7494040a8b7c_1.goals ≠ [] ∧
      (∀ g ∈ check_7494040a8b7c_1.goals, e.supported g = true) ∧
      (∀ s, check_7494040a8b7c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7494040a8b7c_1.background = some s → e.identified s = true) :=
  linked_iff check_7494040a8b7c_1 e
set_option maxRecDepth 4096 in
example : tests check_7494040a8b7c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第一条（节选）　为了加强国防建设，规范和加强征兵工作，保障征兵工作顺利进行，根据《中华人民共和国兵役法》《征兵工作条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_26decd41d314_1 : Rule :=
  ⟨["加强国防建设，规范和加强征兵工作，保障征兵工作顺利进行"], some "根据《中华人民共和国兵役法》《征兵工作条例》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_26decd41d314_1 (e : Review) :
    linked check_26decd41d314_1 e = true ↔ e.sameVersion = true ∧ check_26decd41d314_1.goals ≠ [] ∧
      (∀ g ∈ check_26decd41d314_1.goals, e.supported g = true) ∧
      (∀ s, check_26decd41d314_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26decd41d314_1.background = some s → e.identified s = true) :=
  linked_iff check_26decd41d314_1 e
set_option maxRecDepth 4096 in
example : tests check_26decd41d314_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第一条（节选）　为了加强测绘管理，规范测绘行为，促进测绘事业发展，发挥地理信息要素支撑作用，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_67148e06e594_1 : Rule :=
  ⟨["加强测绘管理，规范测绘行为，促进测绘事业发展，发挥地理信息要素支撑作用，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_67148e06e594_1 (e : Review) :
    linked check_67148e06e594_1 e = true ↔ e.sameVersion = true ∧ check_67148e06e594_1.goals ≠ [] ∧
      (∀ g ∈ check_67148e06e594_1.goals, e.supported g = true) ∧
      (∀ s, check_67148e06e594_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67148e06e594_1.background = some s → e.identified s = true) :=
  linked_iff check_67148e06e594_1 e
set_option maxRecDepth 4096 in
example : tests check_67148e06e594_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态系统功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设和经济社会发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e9596a42e5c3_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态系统功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设和经济社会发展"], some "根据有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_e9596a42e5c3_1 (e : Review) :
    linked check_e9596a42e5c3_1 e = true ↔ e.sameVersion = true ∧ check_e9596a42e5c3_1.goals ≠ [] ∧
      (∀ g ∈ check_e9596a42e5c3_1.goals, e.supported g = true) ∧
      (∀ s, check_e9596a42e5c3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e9596a42e5c3_1.background = some s → e.identified s = true) :=
  linked_iff check_e9596a42e5c3_1 e
set_option maxRecDepth 4096 in
example : tests check_e9596a42e5c3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第一条（节选）　为了加强本省特色畜禽遗传资源保护，培育和推广畜禽优良品种，促进畜禽种业高质量发展，根据《中华人民共和国畜牧法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_41498039b0bb_1 : Rule :=
  ⟨["加强本省特色畜禽遗传资源保护，培育和推广畜禽优良品种，促进畜禽种业高质量发展"], some "根据《中华人民共和国畜牧法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_41498039b0bb_1 (e : Review) :
    linked check_41498039b0bb_1 e = true ↔ e.sameVersion = true ∧ check_41498039b0bb_1.goals ≠ [] ∧
      (∀ g ∈ check_41498039b0bb_1.goals, e.supported g = true) ∧
      (∀ s, check_41498039b0bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_41498039b0bb_1.background = some s → e.identified s = true) :=
  linked_iff check_41498039b0bb_1 e
set_option maxRecDepth 4096 in
example : tests check_41498039b0bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e5c89c2fbe26_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_e5c89c2fbe26_1 (e : Review) :
    linked check_e5c89c2fbe26_1 e = true ↔ e.sameVersion = true ∧ check_e5c89c2fbe26_1.goals ≠ [] ∧
      (∀ g ∈ check_e5c89c2fbe26_1.goals, e.supported g = true) ∧
      (∀ s, check_e5c89c2fbe26_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e5c89c2fbe26_1.background = some s → e.identified s = true) :=
  linked_iff check_e5c89c2fbe26_1 e
set_option maxRecDepth 4096 in
example : tests check_e5c89c2fbe26_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
