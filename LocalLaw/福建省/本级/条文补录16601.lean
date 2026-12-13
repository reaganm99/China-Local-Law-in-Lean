import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等法律、行政法规，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_428e7be28098_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_428e7be28098_1 (e : Review) :
    linked check_428e7be28098_1 e = true ↔ e.sameVersion = true ∧ check_428e7be28098_1.goals ≠ [] ∧
      (∀ g ∈ check_428e7be28098_1.goals, e.supported g = true) ∧
      (∀ s, check_428e7be28098_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_428e7be28098_1.background = some s → e.identified s = true) :=
  linked_iff check_428e7be28098_1 e
set_option maxRecDepth 4096 in
example : tests check_428e7be28098_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第一条（节选）　为保障征兵工作顺利实施，确保兵员质量，根据《中华人民共和国兵役法》和国务院、中央军委《征兵工作条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_39a786f2b6fd_1 : Rule :=
  ⟨["保障征兵工作顺利实施，确保兵员质量"], some "根据《中华人民共和国兵役法》和国务院、中央军委《征兵工作条例》等法律、法规", some "结合本省实际"⟩
theorem rule_39a786f2b6fd_1 (e : Review) :
    linked check_39a786f2b6fd_1 e = true ↔ e.sameVersion = true ∧ check_39a786f2b6fd_1.goals ≠ [] ∧
      (∀ g ∈ check_39a786f2b6fd_1.goals, e.supported g = true) ∧
      (∀ s, check_39a786f2b6fd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_39a786f2b6fd_1.background = some s → e.identified s = true) :=
  linked_iff check_39a786f2b6fd_1 e
set_option maxRecDepth 4096 in
example : tests check_39a786f2b6fd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第一条（节选）　为保障水法律、法规的贯彻实施，加强水行政执法，维护正常水事秩序，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水土保持法》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5bae0adced72_1 : Rule :=
  ⟨["保障水法律、法规的贯彻实施，加强水行政执法，维护正常水事秩序"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水土保持法》等法律、法规", some "结合本省实际"⟩
theorem rule_5bae0adced72_1 (e : Review) :
    linked check_5bae0adced72_1 e = true ↔ e.sameVersion = true ∧ check_5bae0adced72_1.goals ≠ [] ∧
      (∀ g ∈ check_5bae0adced72_1.goals, e.supported g = true) ∧
      (∀ s, check_5bae0adced72_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5bae0adced72_1.background = some s → e.identified s = true) :=
  linked_iff check_5bae0adced72_1 e
set_option maxRecDepth 4096 in
example : tests check_5bae0adced72_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第一条（节选）　为了加强河道保护管理，保障防洪安全，维护河道生态环境，发挥河道综合功能，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_798fa7fb70fa_1 : Rule :=
  ⟨["加强河道保护管理，保障防洪安全，维护河道生态环境，发挥河道综合功能"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规", some "结合本省实际"⟩
theorem rule_798fa7fb70fa_1 (e : Review) :
    linked check_798fa7fb70fa_1 e = true ↔ e.sameVersion = true ∧ check_798fa7fb70fa_1.goals ≠ [] ∧
      (∀ g ∈ check_798fa7fb70fa_1.goals, e.supported g = true) ∧
      (∀ s, check_798fa7fb70fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_798fa7fb70fa_1.background = some s → e.identified s = true) :=
  linked_iff check_798fa7fb70fa_1 e
set_option maxRecDepth 4096 in
example : tests check_798fa7fb70fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第一条（节选）　为了加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5ca802163610_1 : Rule :=
  ⟨["加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_5ca802163610_1 (e : Review) :
    linked check_5ca802163610_1 e = true ↔ e.sameVersion = true ∧ check_5ca802163610_1.goals ≠ [] ∧
      (∀ g ∈ check_5ca802163610_1.goals, e.supported g = true) ∧
      (∀ s, check_5ca802163610_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5ca802163610_1.background = some s → e.identified s = true) :=
  linked_iff check_5ca802163610_1 e
set_option maxRecDepth 4096 in
example : tests check_5ca802163610_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_34bc449f8e32_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_34bc449f8e32_1 (e : Review) :
    linked check_34bc449f8e32_1 e = true ↔ e.sameVersion = true ∧ check_34bc449f8e32_1.goals ≠ [] ∧
      (∀ g ∈ check_34bc449f8e32_1.goals, e.supported g = true) ∧
      (∀ s, check_34bc449f8e32_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_34bc449f8e32_1.background = some s → e.identified s = true) :=
  linked_iff check_34bc449f8e32_1 e
set_option maxRecDepth 4096 in
example : tests check_34bc449f8e32_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第一条（节选）　为了规范电信设施建设，维护电信设施安全，保障电信网络安全畅通，促进经济社会发展，根据《中华人民共和国电信条例》等相关法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fdf5f53d1ffe_1 : Rule :=
  ⟨["规范电信设施建设，维护电信设施安全，保障电信网络安全畅通，促进经济社会发展"], some "根据《中华人民共和国电信条例》等相关法律法规", some "结合本省实际"⟩
theorem rule_fdf5f53d1ffe_1 (e : Review) :
    linked check_fdf5f53d1ffe_1 e = true ↔ e.sameVersion = true ∧ check_fdf5f53d1ffe_1.goals ≠ [] ∧
      (∀ g ∈ check_fdf5f53d1ffe_1.goals, e.supported g = true) ∧
      (∀ s, check_fdf5f53d1ffe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fdf5f53d1ffe_1.background = some s → e.identified s = true) :=
  linked_iff check_fdf5f53d1ffe_1 e
set_option maxRecDepth 4096 in
example : tests check_fdf5f53d1ffe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第一条（节选）　为了规范遗体、器官的捐献行为，保障捐献、接受等各方的合法权益，弘扬无私奉献精神，发展医学科学事业，推动社会进步，根据本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4c08378a8bc7_1 : Rule :=
  ⟨["规范遗体、器官的捐献行为，保障捐献、接受等各方的合法权益，弘扬无私奉献精神，发展医学科学事业，推动社会进步"], none, some "根据本省实际"⟩
theorem rule_4c08378a8bc7_1 (e : Review) :
    linked check_4c08378a8bc7_1 e = true ↔ e.sameVersion = true ∧ check_4c08378a8bc7_1.goals ≠ [] ∧
      (∀ g ∈ check_4c08378a8bc7_1.goals, e.supported g = true) ∧
      (∀ s, check_4c08378a8bc7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4c08378a8bc7_1.background = some s → e.identified s = true) :=
  linked_iff check_4c08378a8bc7_1 e
set_option maxRecDepth 4096 in
example : tests check_4c08378a8bc7_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
