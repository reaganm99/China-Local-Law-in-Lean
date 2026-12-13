import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第一条（节选）　为加强医疗废物管理，防止疾病传播，保护环境，保障人体健康，根据有关法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2ea226a6781a_1 : Rule :=
  ⟨["加强医疗废物管理，防止疾病传播，保护环境，保障人体健康"], some "根据有关法律法规", some "结合本省实际"⟩
theorem rule_2ea226a6781a_1 (e : Review) :
    linked check_2ea226a6781a_1 e = true ↔ e.sameVersion = true ∧ check_2ea226a6781a_1.goals ≠ [] ∧
      (∀ g ∈ check_2ea226a6781a_1.goals, e.supported g = true) ∧
      (∀ s, check_2ea226a6781a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ea226a6781a_1.background = some s → e.identified s = true) :=
  linked_iff check_2ea226a6781a_1 e
set_option maxRecDepth 4096 in
example : tests check_2ea226a6781a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第一条（节选）　为了加强危险货物道路运输安全管理，预防危险货物道路运输安全事故，保障人民群众生命财产安全，根据《中华人民共和国安全生产法》《中华人民共和国道路运输条例》《危险化学品安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_65a54c1eeb4b_1 : Rule :=
  ⟨["加强危险货物道路运输安全管理，预防危险货物道路运输安全事故，保障人民群众生命财产安全"], some "根据《中华人民共和国安全生产法》《中华人民共和国道路运输条例》《危险化学品安全管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_65a54c1eeb4b_1 (e : Review) :
    linked check_65a54c1eeb4b_1 e = true ↔ e.sameVersion = true ∧ check_65a54c1eeb4b_1.goals ≠ [] ∧
      (∀ g ∈ check_65a54c1eeb4b_1.goals, e.supported g = true) ∧
      (∀ s, check_65a54c1eeb4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65a54c1eeb4b_1.background = some s → e.identified s = true) :=
  linked_iff check_65a54c1eeb4b_1 e
set_option maxRecDepth 4096 in
example : tests check_65a54c1eeb4b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第一条（节选）　为了加强学校安全教育和管理，提高安全防范能力，预防和处理学校安全事故，保障学生、教职工和学校的合法权益，维护学校秩序和社会稳定，根据《中华人民共和国教育法》《中华人民共和国突发事件应对法》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1f6be3fb7d81_1 : Rule :=
  ⟨["加强学校安全教育和管理，提高安全防范能力，预防和处理学校安全事故，保障学生、教职工和学校的合法权益，维护学校秩序和社会稳定"], some "根据《中华人民共和国教育法》《中华人民共和国突发事件应对法》等法律法规", some "结合本省实际"⟩
theorem rule_1f6be3fb7d81_1 (e : Review) :
    linked check_1f6be3fb7d81_1 e = true ↔ e.sameVersion = true ∧ check_1f6be3fb7d81_1.goals ≠ [] ∧
      (∀ g ∈ check_1f6be3fb7d81_1.goals, e.supported g = true) ∧
      (∀ s, check_1f6be3fb7d81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f6be3fb7d81_1.background = some s → e.identified s = true) :=
  linked_iff check_1f6be3fb7d81_1 e
set_option maxRecDepth 4096 in
example : tests check_1f6be3fb7d81_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第一条（节选）　为了预防和制止家庭暴力，及时救助家庭暴力受害人，保护家庭成员的合法权益，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等法律法规，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_ba712d508c39_1 : Rule :=
  ⟨["预防和制止家庭暴力，及时救助家庭暴力受害人，保护家庭成员的合法权益，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等法律法规", some "结合本省实际"⟩
theorem rule_ba712d508c39_1 (e : Review) :
    linked check_ba712d508c39_1 e = true ↔ e.sameVersion = true ∧ check_ba712d508c39_1.goals ≠ [] ∧
      (∀ g ∈ check_ba712d508c39_1.goals, e.supported g = true) ∧
      (∀ s, check_ba712d508c39_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ba712d508c39_1.background = some s → e.identified s = true) :=
  linked_iff check_ba712d508c39_1 e
set_option maxRecDepth 4096 in
example : tests check_ba712d508c39_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第一条（节选）　为了加强岭南中药材保护，规范利用岭南中药材资源，促进中医药产业持续健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9a527fc6e3f4_1 : Rule :=
  ⟨["加强岭南中药材保护，规范利用岭南中药材资源，促进中医药产业持续健康发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_9a527fc6e3f4_1 (e : Review) :
    linked check_9a527fc6e3f4_1 e = true ↔ e.sameVersion = true ∧ check_9a527fc6e3f4_1.goals ≠ [] ∧
      (∀ g ∈ check_9a527fc6e3f4_1.goals, e.supported g = true) ∧
      (∀ s, check_9a527fc6e3f4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a527fc6e3f4_1.background = some s → e.identified s = true) :=
  linked_iff check_9a527fc6e3f4_1 e
set_option maxRecDepth 4096 in
example : tests check_9a527fc6e3f4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第一条（节选）　为了保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位的工伤风险，根据《中华人民共和国社会保险法》、《工伤保险条例》，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bc79c915c2e6_1 : Rule :=
  ⟨["保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位的工伤风险"], some "根据《中华人民共和国社会保险法》、《工伤保险条例》", some "结合本省实际"⟩
theorem rule_bc79c915c2e6_1 (e : Review) :
    linked check_bc79c915c2e6_1 e = true ↔ e.sameVersion = true ∧ check_bc79c915c2e6_1.goals ≠ [] ∧
      (∀ g ∈ check_bc79c915c2e6_1.goals, e.supported g = true) ∧
      (∀ s, check_bc79c915c2e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc79c915c2e6_1.background = some s → e.identified s = true) :=
  linked_iff check_bc79c915c2e6_1 e
set_option maxRecDepth 4096 in
example : tests check_bc79c915c2e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第一条（节选）　为了规范和加强征兵工作，保证兵员质量，根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规，结合本省实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_6d95c28e5955_1 : Rule :=
  ⟨["规范和加强征兵工作，保证兵员质量"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_6d95c28e5955_1 (e : Review) :
    linked check_6d95c28e5955_1 e = true ↔ e.sameVersion = true ∧ check_6d95c28e5955_1.goals ≠ [] ∧
      (∀ g ∈ check_6d95c28e5955_1.goals, e.supported g = true) ∧
      (∀ s, check_6d95c28e5955_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6d95c28e5955_1.background = some s → e.identified s = true) :=
  linked_iff check_6d95c28e5955_1 e
set_option maxRecDepth 4096 in
example : tests check_6d95c28e5955_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第一条（节选）　为了加强气瓶安全工作，预防气瓶安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《危险化学品安全管理条例》《城镇燃气管理条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_77abbe477540_1 : Rule :=
  ⟨["加强气瓶安全工作，预防气瓶安全事故，保障人身和财产安全"], some "根据《中华人民共和国特种设备安全法》《危险化学品安全管理条例》《城镇燃气管理条例》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_77abbe477540_1 (e : Review) :
    linked check_77abbe477540_1 e = true ↔ e.sameVersion = true ∧ check_77abbe477540_1.goals ≠ [] ∧
      (∀ g ∈ check_77abbe477540_1.goals, e.supported g = true) ∧
      (∀ s, check_77abbe477540_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77abbe477540_1.background = some s → e.identified s = true) :=
  linked_iff check_77abbe477540_1 e
set_option maxRecDepth 4096 in
example : tests check_77abbe477540_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第一条（节选）　为加强水利工程的管理，保障水利工程的安全与正常运行，充分发挥水利工程的功能和效益，根据《中华人民共和国水法》、《中华人民共和国水土保持法》、《中华人民共和国防洪法》等有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_986893156eb5_1 : Rule :=
  ⟨["加强水利工程的管理，保障水利工程的安全与正常运行，充分发挥水利工程的功能和效益"], some "根据《中华人民共和国水法》、《中华人民共和国水土保持法》、《中华人民共和国防洪法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_986893156eb5_1 (e : Review) :
    linked check_986893156eb5_1 e = true ↔ e.sameVersion = true ∧ check_986893156eb5_1.goals ≠ [] ∧
      (∀ g ∈ check_986893156eb5_1.goals, e.supported g = true) ∧
      (∀ s, check_986893156eb5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_986893156eb5_1.background = some s → e.identified s = true) :=
  linked_iff check_986893156eb5_1 e
set_option maxRecDepth 4096 in
example : tests check_986893156eb5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，发展水文事业，为水资源管理、防灾减灾和水环境保护服务，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a1b48d54ba55_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，发展水文事业，为水资源管理、防灾减灾和水环境保护服务"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》等法律法规", some "结合本省实际"⟩
theorem rule_a1b48d54ba55_1 (e : Review) :
    linked check_a1b48d54ba55_1 e = true ↔ e.sameVersion = true ∧ check_a1b48d54ba55_1.goals ≠ [] ∧
      (∀ g ∈ check_a1b48d54ba55_1.goals, e.supported g = true) ∧
      (∀ s, check_a1b48d54ba55_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1b48d54ba55_1.background = some s → e.identified s = true) :=
  linked_iff check_a1b48d54ba55_1 e
set_option maxRecDepth 4096 in
example : tests check_a1b48d54ba55_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第一条（节选）　为加强河口滩涂管理，保障河道行洪纳潮，维护人民生命财产安全，保护和合理开发利用河口滩涂资源，促进经济可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》及有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1097b28602ee_1 : Rule :=
  ⟨["加强河口滩涂管理，保障河道行洪纳潮，维护人民生命财产安全，保护和合理开发利用河口滩涂资源，促进经济可持续发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》及有关法律、法规", some "结合本省实际"⟩
theorem rule_1097b28602ee_1 (e : Review) :
    linked check_1097b28602ee_1 e = true ↔ e.sameVersion = true ∧ check_1097b28602ee_1.goals ≠ [] ∧
      (∀ g ∈ check_1097b28602ee_1.goals, e.supported g = true) ∧
      (∀ s, check_1097b28602ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1097b28602ee_1.background = some s → e.identified s = true) :=
  linked_iff check_1097b28602ee_1 e
set_option maxRecDepth 4096 in
example : tests check_1097b28602ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第一条（节选）　为了加强河道管理，维护河势稳定，保障防洪安全，改善河道生态环境，发挥河道综合功能，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0a4d2fb00dff_1 : Rule :=
  ⟨["加强河道管理，维护河势稳定，保障防洪安全，改善河道生态环境，发挥河道综合功能"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律法规", some "结合本省实际"⟩
theorem rule_0a4d2fb00dff_1 (e : Review) :
    linked check_0a4d2fb00dff_1 e = true ↔ e.sameVersion = true ∧ check_0a4d2fb00dff_1.goals ≠ [] ∧
      (∀ g ∈ check_0a4d2fb00dff_1.goals, e.supported g = true) ∧
      (∀ s, check_0a4d2fb00dff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a4d2fb00dff_1.background = some s → e.identified s = true) :=
  linked_iff check_0a4d2fb00dff_1 e
set_option maxRecDepth 4096 in
example : tests check_0a4d2fb00dff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第一条（节选）　为了加强河道采砂管理，保障防洪、供水、水工程和航运安全，保护生态环境，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国航道法》《中华人民共和国内河交通安全管理条例》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bdb86caab565_1 : Rule :=
  ⟨["加强河道采砂管理，保障防洪、供水、水工程和航运安全，保护生态环境"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国航道法》《中华人民共和国内河交通安全管理条例》等法律法规", some "结合本省实际"⟩
theorem rule_bdb86caab565_1 (e : Review) :
    linked check_bdb86caab565_1 e = true ↔ e.sameVersion = true ∧ check_bdb86caab565_1.goals ≠ [] ∧
      (∀ g ∈ check_bdb86caab565_1.goals, e.supported g = true) ∧
      (∀ s, check_bdb86caab565_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bdb86caab565_1.background = some s → e.identified s = true) :=
  linked_iff check_bdb86caab565_1 e
set_option maxRecDepth 4096 in
example : tests check_bdb86caab565_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第一条（节选）　为了贯彻落实《粤港澳大湾区发展规划纲要》，加强粤港澳大湾区内地九市临床急需进口港澳药品医疗器械管理，满足粤港澳大湾区居民用药用械需求，保障用药用械安全，保护和促进公众健康，根据《中华人民共和国药品管理法》《医疗器械监督管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8311c39bb2bf_1 : Rule :=
  ⟨["贯彻落实《粤港澳大湾区发展规划纲要》，加强粤港澳大湾区内地九市临床急需进口港澳药品医疗器械管理，满足粤港澳大湾区居民用药用械需求，保障用药用械安全，保护和促进公众健康"], some "根据《中华人民共和国药品管理法》《医疗器械监督管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8311c39bb2bf_1 (e : Review) :
    linked check_8311c39bb2bf_1 e = true ↔ e.sameVersion = true ∧ check_8311c39bb2bf_1.goals ≠ [] ∧
      (∀ g ∈ check_8311c39bb2bf_1.goals, e.supported g = true) ∧
      (∀ s, check_8311c39bb2bf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8311c39bb2bf_1.background = some s → e.identified s = true) :=
  linked_iff check_8311c39bb2bf_1 e
set_option maxRecDepth 4096 in
example : tests check_8311c39bb2bf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第一条（节选）　为了加强野生动物保护管理，维护生物多样性和生态平衡，防范重大公共卫生风险，保障人民群众生命健康安全，推进生态文明建设，根据《中华人民共和国野生动物保护法》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_325032f06bc0_1 : Rule :=
  ⟨["加强野生动物保护管理，维护生物多样性和生态平衡，防范重大公共卫生风险，保障人民群众生命健康安全，推进生态文明建设"], some "根据《中华人民共和国野生动物保护法》等法律法规", some "结合本省实际"⟩
theorem rule_325032f06bc0_1 (e : Review) :
    linked check_325032f06bc0_1 e = true ↔ e.sameVersion = true ∧ check_325032f06bc0_1.goals ≠ [] ∧
      (∀ g ∈ check_325032f06bc0_1.goals, e.supported g = true) ∧
      (∀ s, check_325032f06bc0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_325032f06bc0_1.background = some s → e.identified s = true) :=
  linked_iff check_325032f06bc0_1 e
set_option maxRecDepth 4096 in
example : tests check_325032f06bc0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
