import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第一条（节选）　为了有效预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_056e36bc6b07_1 : Rule :=
  ⟨["有效预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_056e36bc6b07_1 (e : Review) :
    linked check_056e36bc6b07_1 e = true ↔ e.sameVersion = true ∧ check_056e36bc6b07_1.goals ≠ [] ∧
      (∀ g ∈ check_056e36bc6b07_1.goals, e.supported g = true) ∧
      (∀ s, check_056e36bc6b07_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_056e36bc6b07_1.background = some s → e.identified s = true) :=
  linked_iff check_056e36bc6b07_1 e
set_option maxRecDepth 4096 in
example : tests check_056e36bc6b07_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第一条（节选）　为了规范和加强国家安全技术保卫工作，维护国家安全，保障公民、法人和其他组织的合法权益，根据《中华人民共和国国家安全法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_68e7e3060abe_1 : Rule :=
  ⟨["规范和加强国家安全技术保卫工作，维护国家安全，保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国国家安全法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_68e7e3060abe_1 (e : Review) :
    linked check_68e7e3060abe_1 e = true ↔ e.sameVersion = true ∧ check_68e7e3060abe_1.goals ≠ [] ∧
      (∀ g ∈ check_68e7e3060abe_1.goals, e.supported g = true) ∧
      (∀ s, check_68e7e3060abe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_68e7e3060abe_1.background = some s → e.identified s = true) :=
  linked_iff check_68e7e3060abe_1 e
set_option maxRecDepth 4096 in
example : tests check_68e7e3060abe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第一条（节选）　为了保护地震监测设施与地震观测环境，提高地震监测能力和预报水平，保障防震减灾事业健康发展，根据《中华人民共和国防震减灾法》和其他有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ea48909bb21a_1 : Rule :=
  ⟨["保护地震监测设施与地震观测环境，提高地震监测能力和预报水平，保障防震减灾事业健康发展"], some "根据《中华人民共和国防震减灾法》和其他有关法律、法规", some "结合本省实际"⟩
theorem rule_ea48909bb21a_1 (e : Review) :
    linked check_ea48909bb21a_1 e = true ↔ e.sameVersion = true ∧ check_ea48909bb21a_1.goals ≠ [] ∧
      (∀ g ∈ check_ea48909bb21a_1.goals, e.supported g = true) ∧
      (∀ s, check_ea48909bb21a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea48909bb21a_1.background = some s → e.identified s = true) :=
  linked_iff check_ea48909bb21a_1 e
set_option maxRecDepth 4096 in
example : tests check_ea48909bb21a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第一条（节选）　为保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，根据《中华人民共和国野生动物保护法》，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_4f44749c8740_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设"], some "根据《中华人民共和国野生动物保护法》", some "结合本省实际"⟩
theorem rule_4f44749c8740_1 (e : Review) :
    linked check_4f44749c8740_1 e = true ↔ e.sameVersion = true ∧ check_4f44749c8740_1.goals ≠ [] ∧
      (∀ g ∈ check_4f44749c8740_1.goals, e.supported g = true) ∧
      (∀ s, check_4f44749c8740_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4f44749c8740_1.background = some s → e.identified s = true) :=
  linked_iff check_4f44749c8740_1 e
set_option maxRecDepth 4096 in
example : tests check_4f44749c8740_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第一条（节选）　为了加强建设工程抗震设防管理，提高建设工程抗震性能，减轻地震灾害损失，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》《建设工程质量管理条例》《建设工程抗震管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6d8e39b17234_1 : Rule :=
  ⟨["加强建设工程抗震设防管理，提高建设工程抗震性能，减轻地震灾害损失，保护人民生命和财产安全"], some "根据《中华人民共和国防震减灾法》《建设工程质量管理条例》《建设工程抗震管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_6d8e39b17234_1 (e : Review) :
    linked check_6d8e39b17234_1 e = true ↔ e.sameVersion = true ∧ check_6d8e39b17234_1.goals ≠ [] ∧
      (∀ g ∈ check_6d8e39b17234_1.goals, e.supported g = true) ∧
      (∀ s, check_6d8e39b17234_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6d8e39b17234_1.background = some s → e.identified s = true) :=
  linked_iff check_6d8e39b17234_1 e
set_option maxRecDepth 4096 in
example : tests check_6d8e39b17234_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第一条（节选）　为了加强测绘地理信息管理，维护地理信息安全，促进测绘地理信息事业发展，为经济社会发展、生态保护和国防建设提供服务保障，根据《中华人民共和国测绘法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c01ec17fe3ce_1 : Rule :=
  ⟨["加强测绘地理信息管理，维护地理信息安全，促进测绘地理信息事业发展，为经济社会发展、生态保护和国防建设提供服务保障"], some "根据《中华人民共和国测绘法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_c01ec17fe3ce_1 (e : Review) :
    linked check_c01ec17fe3ce_1 e = true ↔ e.sameVersion = true ∧ check_c01ec17fe3ce_1.goals ≠ [] ∧
      (∀ g ∈ check_c01ec17fe3ce_1.goals, e.supported g = true) ∧
      (∀ s, check_c01ec17fe3ce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c01ec17fe3ce_1.background = some s → e.identified s = true) :=
  linked_iff check_c01ec17fe3ce_1 e
set_option maxRecDepth 4096 in
example : tests check_c01ec17fe3ce_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e416b85a7b66_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e416b85a7b66_1 (e : Review) :
    linked check_e416b85a7b66_1 e = true ↔ e.sameVersion = true ∧ check_e416b85a7b66_1.goals ≠ [] ∧
      (∀ g ∈ check_e416b85a7b66_1.goals, e.supported g = true) ∧
      (∀ s, check_e416b85a7b66_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e416b85a7b66_1.background = some s → e.identified s = true) :=
  linked_iff check_e416b85a7b66_1 e
set_option maxRecDepth 4096 in
example : tests check_e416b85a7b66_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第一条（节选）　为了保护生物多样性，保障生态安全，推进生态文明建设，促进经济社会可持续发展，推动黄河流域生态保护和高质量发展，实现人与自然和谐共生，根据《中华人民共和国环境保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_94236d90bf1d_1 : Rule :=
  ⟨["保护生物多样性，保障生态安全，推进生态文明建设，促进经济社会可持续发展，推动黄河流域生态保护和高质量发展，实现人与自然和谐共生"], some "根据《中华人民共和国环境保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_94236d90bf1d_1 (e : Review) :
    linked check_94236d90bf1d_1 e = true ↔ e.sameVersion = true ∧ check_94236d90bf1d_1.goals ≠ [] ∧
      (∀ g ∈ check_94236d90bf1d_1.goals, e.supported g = true) ∧
      (∀ s, check_94236d90bf1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_94236d90bf1d_1.background = some s → e.identified s = true) :=
  linked_iff check_94236d90bf1d_1 e
set_option maxRecDepth 4096 in
example : tests check_94236d90bf1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第一条（节选）　为了加强退役军人保障工作，维护退役军人合法权益，让军人成为全社会尊崇的职业、让退役军人成为全社会尊重的人，根据《中华人民共和国退役军人保障法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_264d51e8f2ad_1 : Rule :=
  ⟨["加强退役军人保障工作，维护退役军人合法权益，让军人成为全社会尊崇的职业、让退役军人成为全社会尊重的人"], some "根据《中华人民共和国退役军人保障法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_264d51e8f2ad_1 (e : Review) :
    linked check_264d51e8f2ad_1 e = true ↔ e.sameVersion = true ∧ check_264d51e8f2ad_1.goals ≠ [] ∧
      (∀ g ∈ check_264d51e8f2ad_1.goals, e.supported g = true) ∧
      (∀ s, check_264d51e8f2ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_264d51e8f2ad_1.background = some s → e.identified s = true) :=
  linked_iff check_264d51e8f2ad_1 e
set_option maxRecDepth 4096 in
example : tests check_264d51e8f2ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第一条（节选）　为了规范通信基础设施建设，保障通信基础设施和通信网络安全，维护电信用户和电信业务经营者的合法权益，促进经济社会发展，根据《中华人民共和国电信条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4df7a8190f50_1 : Rule :=
  ⟨["规范通信基础设施建设，保障通信基础设施和通信网络安全，维护电信用户和电信业务经营者的合法权益，促进经济社会发展"], some "根据《中华人民共和国电信条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_4df7a8190f50_1 (e : Review) :
    linked check_4df7a8190f50_1 e = true ↔ e.sameVersion = true ∧ check_4df7a8190f50_1.goals ≠ [] ∧
      (∀ g ∈ check_4df7a8190f50_1.goals, e.supported g = true) ∧
      (∀ s, check_4df7a8190f50_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4df7a8190f50_1.background = some s → e.identified s = true) :=
  linked_iff check_4df7a8190f50_1 e
set_option maxRecDepth 4096 in
example : tests check_4df7a8190f50_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第一条（节选）　为了加强黄河防汛工作，保护人民生命财产安全，推动黄河流域生态保护和高质量发展，根据《中华人民共和国防洪法》《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_cf0311615987_1 : Rule :=
  ⟨["加强黄河防汛工作，保护人民生命财产安全，推动黄河流域生态保护和高质量发展"], some "根据《中华人民共和国防洪法》《中华人民共和国黄河保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_cf0311615987_1 (e : Review) :
    linked check_cf0311615987_1 e = true ↔ e.sameVersion = true ∧ check_cf0311615987_1.goals ≠ [] ∧
      (∀ g ∈ check_cf0311615987_1.goals, e.supported g = true) ∧
      (∀ s, check_cf0311615987_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf0311615987_1.background = some s → e.identified s = true) :=
  linked_iff check_cf0311615987_1 e
set_option maxRecDepth 4096 in
example : tests check_cf0311615987_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
