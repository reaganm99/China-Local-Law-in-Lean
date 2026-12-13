import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第一条（节选）　为了健全云南省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，总结常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_3160e2171dd0_1 : Rule :=
  ⟨["健全云南省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，总结常务委员会工作的实践经验", none⟩
theorem rule_3160e2171dd0_1 (e : Review) :
    linked check_3160e2171dd0_1 e = true ↔ e.sameVersion = true ∧ check_3160e2171dd0_1.goals ≠ [] ∧
      (∀ g ∈ check_3160e2171dd0_1.goals, e.supported g = true) ∧
      (∀ s, check_3160e2171dd0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3160e2171dd0_1.background = some s → e.identified s = true) :=
  linked_iff check_3160e2171dd0_1 e
set_option maxRecDepth 4096 in
example : tests check_3160e2171dd0_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员合法权益，发挥警务辅助人员在协助人民警察维护社会治安、预防和制止违法犯罪活动、服务人民群众等方面的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_78a7762085a8_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员合法权益，发挥警务辅助人员在协助人民警察维护社会治安、预防和制止违法犯罪活动、服务人民群众等方面的作用"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_78a7762085a8_1 (e : Review) :
    linked check_78a7762085a8_1 e = true ↔ e.sameVersion = true ∧ check_78a7762085a8_1.goals ≠ [] ∧
      (∀ g ∈ check_78a7762085a8_1.goals, e.supported g = true) ∧
      (∀ s, check_78a7762085a8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78a7762085a8_1.background = some s → e.identified s = true) :=
  linked_iff check_78a7762085a8_1 e
set_option maxRecDepth 4096 in
example : tests check_78a7762085a8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第一条（节选）　为了发展农村医疗卫生事业，保障农村居民的健康，促进全省农村经济社会协调发展，根据有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_60583ffdd8c4_1 : Rule :=
  ⟨["发展农村医疗卫生事业，保障农村居民的健康，促进全省农村经济社会协调发展"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_60583ffdd8c4_1 (e : Review) :
    linked check_60583ffdd8c4_1 e = true ↔ e.sameVersion = true ∧ check_60583ffdd8c4_1.goals ≠ [] ∧
      (∀ g ∈ check_60583ffdd8c4_1.goals, e.supported g = true) ∧
      (∀ s, check_60583ffdd8c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60583ffdd8c4_1.background = some s → e.identified s = true) :=
  linked_iff check_60583ffdd8c4_1 e
set_option maxRecDepth 4096 in
example : tests check_60583ffdd8c4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第一条（节选）　为了加强医疗机构管理，提高医疗机构服务水平，促进医疗卫生事业发展，根据《中华人民共和国执业医师法》和《医疗机构管理条例》等法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_eb51bd8a8dac_1 : Rule :=
  ⟨["加强医疗机构管理，提高医疗机构服务水平，促进医疗卫生事业发展"], some "根据《中华人民共和国执业医师法》和《医疗机构管理条例》等法律、法规", some "结合本省实际"⟩
theorem rule_eb51bd8a8dac_1 (e : Review) :
    linked check_eb51bd8a8dac_1 e = true ↔ e.sameVersion = true ∧ check_eb51bd8a8dac_1.goals ≠ [] ∧
      (∀ g ∈ check_eb51bd8a8dac_1.goals, e.supported g = true) ∧
      (∀ s, check_eb51bd8a8dac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb51bd8a8dac_1.background = some s → e.identified s = true) :=
  linked_iff check_eb51bd8a8dac_1 e
set_option maxRecDepth 4096 in
example : tests check_eb51bd8a8dac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第一条（节选）　为了保障学生、教职员工和学校的安全，预防和处理学校安全事故，维护学校教育教学秩序，为培养德智体美劳全面发展的社会主义建设者和接班人创造安全环境，根据《中华人民共和国教育法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_97b28c9ae061_1 : Rule :=
  ⟨["保障学生、教职员工和学校的安全，预防和处理学校安全事故，维护学校教育教学秩序，为培养德智体美劳全面发展的社会主义建设者和接班人创造安全环境"], some "根据《中华人民共和国教育法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_97b28c9ae061_1 (e : Review) :
    linked check_97b28c9ae061_1 e = true ↔ e.sameVersion = true ∧ check_97b28c9ae061_1.goals ≠ [] ∧
      (∀ g ∈ check_97b28c9ae061_1.goals, e.supported g = true) ∧
      (∀ s, check_97b28c9ae061_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97b28c9ae061_1.background = some s → e.identified s = true) :=
  linked_iff check_97b28c9ae061_1 e
set_option maxRecDepth 4096 in
example : tests check_97b28c9ae061_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第一条（节选）　为了维护供用电秩序和社会公共安全，预防和打击窃电行为，保障电网经营企业、电力供应企业（以下统称供电企业）和电力用户的合法权益，根据《中华人民共和国电力法》和有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_14a00067ac08_1 : Rule :=
  ⟨["维护供用电秩序和社会公共安全，预防和打击窃电行为，保障电网经营企业、电力供应企业（以下统称供电企业）和电力用户的合法权益"], some "根据《中华人民共和国电力法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_14a00067ac08_1 (e : Review) :
    linked check_14a00067ac08_1 e = true ↔ e.sameVersion = true ∧ check_14a00067ac08_1.goals ≠ [] ∧
      (∀ g ∈ check_14a00067ac08_1.goals, e.supported g = true) ∧
      (∀ s, check_14a00067ac08_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_14a00067ac08_1.background = some s → e.identified s = true) :=
  linked_iff check_14a00067ac08_1 e
set_option maxRecDepth 4096 in
example : tests check_14a00067ac08_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第一条（节选）　为了防御和减轻气象灾害，合理开发利用和保护气候资源，促进经济建设和社会发展，保障人民生命财产安全，根据《中华人民共和国气象法》和有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c062fce615cc_1 : Rule :=
  ⟨["防御和减轻气象灾害，合理开发利用和保护气候资源，促进经济建设和社会发展，保障人民生命财产安全"], some "根据《中华人民共和国气象法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_c062fce615cc_1 (e : Review) :
    linked check_c062fce615cc_1 e = true ↔ e.sameVersion = true ∧ check_c062fce615cc_1.goals ≠ [] ∧
      (∀ g ∈ check_c062fce615cc_1.goals, e.supported g = true) ∧
      (∀ s, check_c062fce615cc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c062fce615cc_1.background = some s → e.identified s = true) :=
  linked_iff check_c062fce615cc_1 e
set_option maxRecDepth 4096 in
example : tests check_c062fce615cc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第一条（节选）　为了加强气象灾害防御，避免和减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会全面协调可持续发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f9edccf1ee61_1 : Rule :=
  ⟨["加强气象灾害防御，避免和减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会全面协调可持续发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规的规定", some "结合本省实际"⟩
theorem rule_f9edccf1ee61_1 (e : Review) :
    linked check_f9edccf1ee61_1 e = true ↔ e.sameVersion = true ∧ check_f9edccf1ee61_1.goals ≠ [] ∧
      (∀ g ∈ check_f9edccf1ee61_1.goals, e.supported g = true) ∧
      (∀ s, check_f9edccf1ee61_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9edccf1ee61_1.background = some s → e.identified s = true) :=
  linked_iff check_f9edccf1ee61_1 e
set_option maxRecDepth 4096 in
example : tests check_f9edccf1ee61_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_abd02babb14d_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，改善生态环境，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_abd02babb14d_1 (e : Review) :
    linked check_abd02babb14d_1 e = true ↔ e.sameVersion = true ∧ check_abd02babb14d_1.goals ≠ [] ∧
      (∀ g ∈ check_abd02babb14d_1.goals, e.supported g = true) ∧
      (∀ s, check_abd02babb14d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_abd02babb14d_1.background = some s → e.identified s = true) :=
  linked_iff check_abd02babb14d_1 e
set_option maxRecDepth 4096 in
example : tests check_abd02babb14d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第一条（节选）　为加强社会治安综合治理，预防和惩治违法犯罪，维护社会治安秩序，维护国家和社会的稳定，保护公民的合法权益，保障改革开放和社会主义现代化建设的顺利进行，根据宪法、有关法律、法规和《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7782c8f83ee5_1 : Rule :=
  ⟨["加强社会治安综合治理，预防和惩治违法犯罪，维护社会治安秩序，维护国家和社会的稳定，保护公民的合法权益，保障改革开放和社会主义现代化建设的顺利进行"], some "根据宪法、有关法律、法规和《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》", some "结合本省实际"⟩
theorem rule_7782c8f83ee5_1 (e : Review) :
    linked check_7782c8f83ee5_1 e = true ↔ e.sameVersion = true ∧ check_7782c8f83ee5_1.goals ≠ [] ∧
      (∀ g ∈ check_7782c8f83ee5_1.goals, e.supported g = true) ∧
      (∀ s, check_7782c8f83ee5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7782c8f83ee5_1.background = some s → e.identified s = true) :=
  linked_iff check_7782c8f83ee5_1 e
set_option maxRecDepth 4096 in
example : tests check_7782c8f83ee5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第一条（节选）　为了预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动，根据《中华人民共和国突发事件应对法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_52075afc5d6d_1 : Rule :=
  ⟨["预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动"], some "根据《中华人民共和国突发事件应对法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_52075afc5d6d_1 (e : Review) :
    linked check_52075afc5d6d_1 e = true ↔ e.sameVersion = true ∧ check_52075afc5d6d_1.goals ≠ [] ∧
      (∀ g ∈ check_52075afc5d6d_1.goals, e.supported g = true) ∧
      (∀ s, check_52075afc5d6d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_52075afc5d6d_1.background = some s → e.identified s = true) :=
  linked_iff check_52075afc5d6d_1 e
set_option maxRecDepth 4096 in
example : tests check_52075afc5d6d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ad2cf94bfbcd_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ad2cf94bfbcd_1 (e : Review) :
    linked check_ad2cf94bfbcd_1 e = true ↔ e.sameVersion = true ∧ check_ad2cf94bfbcd_1.goals ≠ [] ∧
      (∀ g ∈ check_ad2cf94bfbcd_1.goals, e.supported g = true) ∧
      (∀ s, check_ad2cf94bfbcd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad2cf94bfbcd_1.background = some s → e.identified s = true) :=
  linked_iff check_ad2cf94bfbcd_1 e
set_option maxRecDepth 4096 in
example : tests check_ad2cf94bfbcd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
