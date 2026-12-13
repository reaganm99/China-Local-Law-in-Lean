import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第一条（节选）　为了加强专业技术人员继续教育工作，提高专业技术人员素质，适应社会发展和经济建设的需要，根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_580fd4d878e2_1 : Rule :=
  ⟨["加强专业技术人员继续教育工作", "提高专业技术人员素质", "适应社会发展和经济建设的需要"], some "根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_580fd4d878e2_1 (e : Review) :
    linked check_580fd4d878e2_1 e = true ↔ e.sameVersion = true ∧ check_580fd4d878e2_1.goals ≠ [] ∧
      (∀ g ∈ check_580fd4d878e2_1.goals, e.supported g = true) ∧
      (∀ s, check_580fd4d878e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_580fd4d878e2_1.background = some s → e.identified s = true) :=
  linked_iff check_580fd4d878e2_1 e
set_option maxRecDepth 4096 in
example : tests check_580fd4d878e2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第一条（节选）　为加强基层政权建设，有效地发挥乡、镇人民政府的职能作用，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3612aca98493_1 : Rule :=
  ⟨["加强基层政权建设", "有效地发挥乡、镇人民政府的职能作用"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定", some "结合自治区实际"⟩
theorem rule_3612aca98493_1 (e : Review) :
    linked check_3612aca98493_1 e = true ↔ e.sameVersion = true ∧ check_3612aca98493_1.goals ≠ [] ∧
      (∀ g ∈ check_3612aca98493_1.goals, e.supported g = true) ∧
      (∀ s, check_3612aca98493_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3612aca98493_1.background = some s → e.identified s = true) :=
  linked_iff check_3612aca98493_1 e
set_option maxRecDepth 4096 in
example : tests check_3612aca98493_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1b117e7da3da_1 : Rule :=
  ⟨["加强对产品质量的监督管理", "提高产品质量水平", "明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], some "根据《中华人民共和国产品质量法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_1b117e7da3da_1 (e : Review) :
    linked check_1b117e7da3da_1 e = true ↔ e.sameVersion = true ∧ check_1b117e7da3da_1.goals ≠ [] ∧
      (∀ g ∈ check_1b117e7da3da_1.goals, e.supported g = true) ∧
      (∀ s, check_1b117e7da3da_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b117e7da3da_1.background = some s → e.identified s = true) :=
  linked_iff check_1b117e7da3da_1 e
set_option maxRecDepth 4096 in
example : tests check_1b117e7da3da_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第一条（节选）　为了规范地方性法规草案公示工作，促进地方立法的民主化、科学化，保障地方立法的公正性、公开性，根据《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》，制定本规定。
制定目的与明列依据核对
-/
def check_400a51e4ba9e_1 : Rule :=
  ⟨["规范地方性法规草案公示工作", "促进地方立法的民主化、科学化", "保障地方立法的公正性、公开性"], some "根据《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》", none⟩
theorem rule_400a51e4ba9e_1 (e : Review) :
    linked check_400a51e4ba9e_1 e = true ↔ e.sameVersion = true ∧ check_400a51e4ba9e_1.goals ≠ [] ∧
      (∀ g ∈ check_400a51e4ba9e_1.goals, e.supported g = true) ∧
      (∀ s, check_400a51e4ba9e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_400a51e4ba9e_1.background = some s → e.identified s = true) :=
  linked_iff check_400a51e4ba9e_1 e
set_option maxRecDepth 4096 in
example : tests check_400a51e4ba9e_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第一条（节选）　为了规范地方立法听证活动，促进地方立法的民主化、科学化，提高地方性法规质量，根据《中华人民共和国立法法》的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_56df9d197ce4_1 : Rule :=
  ⟨["规范地方立法听证活动", "促进地方立法的民主化、科学化", "提高地方性法规质量"], some "根据《中华人民共和国立法法》的规定", some "结合自治区实际"⟩
theorem rule_56df9d197ce4_1 (e : Review) :
    linked check_56df9d197ce4_1 e = true ↔ e.sameVersion = true ∧ check_56df9d197ce4_1.goals ≠ [] ∧
      (∀ g ∈ check_56df9d197ce4_1.goals, e.supported g = true) ∧
      (∀ s, check_56df9d197ce4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56df9d197ce4_1.background = some s → e.identified s = true) :=
  linked_iff check_56df9d197ce4_1 e
set_option maxRecDepth 4096 in
example : tests check_56df9d197ce4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第一条（节选）　为了保护消费者的合法权益，加强对商品生产、销售和服务的监督，根据《中华人民共和国消费者权益保护法》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3bcca7453f14_1 : Rule :=
  ⟨["保护消费者的合法权益", "加强对商品生产、销售和服务的监督"], some "根据《中华人民共和国消费者权益保护法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_3bcca7453f14_1 (e : Review) :
    linked check_3bcca7453f14_1 e = true ↔ e.sameVersion = true ∧ check_3bcca7453f14_1.goals ≠ [] ∧
      (∀ g ∈ check_3bcca7453f14_1.goals, e.supported g = true) ∧
      (∀ s, check_3bcca7453f14_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3bcca7453f14_1.background = some s → e.identified s = true) :=
  linked_iff check_3bcca7453f14_1 e
set_option maxRecDepth 4096 in
example : tests check_3bcca7453f14_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，促进农业机械化，建设现代农业，根据《中华人民共和国农业机械化促进法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7e82613b92be_1 : Rule :=
  ⟨["鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "促进农业机械化", "建设现代农业"], some "根据《中华人民共和国农业机械化促进法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_7e82613b92be_1 (e : Review) :
    linked check_7e82613b92be_1 e = true ↔ e.sameVersion = true ∧ check_7e82613b92be_1.goals ≠ [] ∧
      (∀ g ∈ check_7e82613b92be_1.goals, e.supported g = true) ∧
      (∀ s, check_7e82613b92be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7e82613b92be_1.background = some s → e.identified s = true) :=
  linked_iff check_7e82613b92be_1 e
set_option maxRecDepth 4096 in
example : tests check_7e82613b92be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第一条（节选）　为了完善劳动合同制度，保护劳动合同当事人的合法权益，根据《中华人民共和国劳动法》（以下简称劳动法）和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_99e644f36e45_1 : Rule :=
  ⟨["完善劳动合同制度", "保护劳动合同当事人的合法权益"], some "根据《中华人民共和国劳动法》（以下简称劳动法）和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_99e644f36e45_1 (e : Review) :
    linked check_99e644f36e45_1 e = true ↔ e.sameVersion = true ∧ check_99e644f36e45_1.goals ≠ [] ∧
      (∀ g ∈ check_99e644f36e45_1.goals, e.supported g = true) ∧
      (∀ s, check_99e644f36e45_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99e644f36e45_1.background = some s → e.identified s = true) :=
  linked_iff check_99e644f36e45_1 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第一条（节选）　为加强企业民主制度建设，保障职工依法行使选举权、知情权、参与权、监督权等民主权利，维护职工合法权益，促进企业发展，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_09f06efc14a4_1 : Rule :=
  ⟨["加强企业民主制度建设", "保障职工依法行使选举权、知情权、参与权、监督权等民主权利", "维护职工合法权益", "促进企业发展"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_09f06efc14a4_1 (e : Review) :
    linked check_09f06efc14a4_1 e = true ↔ e.sameVersion = true ∧ check_09f06efc14a4_1.goals ≠ [] ∧
      (∀ g ∈ check_09f06efc14a4_1.goals, e.supported g = true) ∧
      (∀ s, check_09f06efc14a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_09f06efc14a4_1.background = some s → e.identified s = true) :=
  linked_iff check_09f06efc14a4_1 e
set_option maxRecDepth 4096 in
example : tests check_09f06efc14a4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第一条（节选）　为了加强教师队伍建设，促进我区教育事业的发展，根据《中华人民共和国教师法》和有关法律、法规的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_0b1039559448_1 : Rule :=
  ⟨["加强教师队伍建设", "促进我区教育事业的发展"], some "根据《中华人民共和国教师法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_0b1039559448_1 (e : Review) :
    linked check_0b1039559448_1 e = true ↔ e.sameVersion = true ∧ check_0b1039559448_1.goals ≠ [] ∧
      (∀ g ∈ check_0b1039559448_1.goals, e.supported g = true) ∧
      (∀ s, check_0b1039559448_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0b1039559448_1.background = some s → e.identified s = true) :=
  linked_iff check_0b1039559448_1 e
set_option maxRecDepth 4096 in
example : tests check_0b1039559448_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第一条（节选）　为了加强对文物的保护、利用和管理，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_c16c85cf3155_1 : Rule :=
  ⟨["加强对文物的保护、利用和管理"], some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》的规定", some "结合自治区实际"⟩
theorem rule_c16c85cf3155_1 (e : Review) :
    linked check_c16c85cf3155_1 e = true ↔ e.sameVersion = true ∧ check_c16c85cf3155_1.goals ≠ [] ∧
      (∀ g ∈ check_c16c85cf3155_1.goals, e.supported g = true) ∧
      (∀ s, check_c16c85cf3155_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c16c85cf3155_1.background = some s → e.identified s = true) :=
  linked_iff check_c16c85cf3155_1 e
set_option maxRecDepth 4096 in
example : tests check_c16c85cf3155_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第一条（节选）　为了加强标准化工作，促进技术进步，提高产品质量和经济效益，维护社会主义市场经济秩序，保护消费者合法权益，根据《中华人民共和国标准化法》和《中华人民共和国标准化法实施条例》，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_f50ca03f939c_1 : Rule :=
  ⟨["加强标准化工作", "促进技术进步", "提高产品质量和经济效益", "维护社会主义市场经济秩序", "保护消费者合法权益"], some "根据《中华人民共和国标准化法》和《中华人民共和国标准化法实施条例》", some "结合自治区实际"⟩
theorem rule_f50ca03f939c_1 (e : Review) :
    linked check_f50ca03f939c_1 e = true ↔ e.sameVersion = true ∧ check_f50ca03f939c_1.goals ≠ [] ∧
      (∀ g ∈ check_f50ca03f939c_1.goals, e.supported g = true) ∧
      (∀ s, check_f50ca03f939c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f50ca03f939c_1.background = some s → e.identified s = true) :=
  linked_iff check_f50ca03f939c_1 e
set_option maxRecDepth 4096 in
example : tests check_f50ca03f939c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第一条（节选）　为了加强城市市容环境卫生监督管理，创造整洁、文明的市容环境，保障居民身体健康，依据有关法律、行政法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_788d88d6087e_1 : Rule :=
  ⟨["加强城市市容环境卫生监督管理", "创造整洁、文明的市容环境", "保障居民身体健康"], some "依据有关法律、行政法规规定", some "结合自治区实际"⟩
theorem rule_788d88d6087e_1 (e : Review) :
    linked check_788d88d6087e_1 e = true ↔ e.sameVersion = true ∧ check_788d88d6087e_1.goals ≠ [] ∧
      (∀ g ∈ check_788d88d6087e_1.goals, e.supported g = true) ∧
      (∀ s, check_788d88d6087e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_788d88d6087e_1.background = some s → e.identified s = true) :=
  linked_iff check_788d88d6087e_1 e
set_option maxRecDepth 4096 in
example : tests check_788d88d6087e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第一条（节选）　为了繁荣技术市场，维护技术市场秩序，保障技术交易当事人的合法权益，促进科技进步和经济发展，根据《中华人民共和国科学技术进步法》、《中华人民共和国合同法》和国家有关法律、法规的规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3a00ab540ea8_1 : Rule :=
  ⟨["繁荣技术市场", "维护技术市场秩序", "保障技术交易当事人的合法权益", "促进科技进步和经济发展"], some "根据《中华人民共和国科学技术进步法》、《中华人民共和国合同法》和国家有关法律、法规的规定", some "结合本自治区实际"⟩
theorem rule_3a00ab540ea8_1 (e : Review) :
    linked check_3a00ab540ea8_1 e = true ↔ e.sameVersion = true ∧ check_3a00ab540ea8_1.goals ≠ [] ∧
      (∀ g ∈ check_3a00ab540ea8_1.goals, e.supported g = true) ∧
      (∀ s, check_3a00ab540ea8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a00ab540ea8_1.background = some s → e.identified s = true) :=
  linked_iff check_3a00ab540ea8_1 e
set_option maxRecDepth 4096 in
example : tests check_3a00ab540ea8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第一条（节选）　为了加强收费公路的建设、经营和管理，规范公路收费行为，促进公路事业的发展，根据《中华人民共和国公路法》、国务院《收费公路管理条例》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7c328f5835db_1 : Rule :=
  ⟨["加强收费公路的建设、经营和管理", "规范公路收费行为", "促进公路事业的发展"], some "根据《中华人民共和国公路法》、国务院《收费公路管理条例》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_7c328f5835db_1 (e : Review) :
    linked check_7c328f5835db_1 e = true ↔ e.sameVersion = true ∧ check_7c328f5835db_1.goals ≠ [] ∧
      (∀ g ∈ check_7c328f5835db_1.goals, e.supported g = true) ∧
      (∀ s, check_7c328f5835db_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7c328f5835db_1.background = some s → e.identified s = true) :=
  linked_iff check_7c328f5835db_1 e
set_option maxRecDepth 4096 in
example : tests check_7c328f5835db_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第一条（节选）　为了加强教育督导工作，促进教育事业的发展，根据《中华人民共和国教育法》及有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_333fa1257d65_1 : Rule :=
  ⟨["加强教育督导工作", "促进教育事业的发展"], some "根据《中华人民共和国教育法》及有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_333fa1257d65_1 (e : Review) :
    linked check_333fa1257d65_1 e = true ↔ e.sameVersion = true ∧ check_333fa1257d65_1.goals ≠ [] ∧
      (∀ g ∈ check_333fa1257d65_1.goals, e.supported g = true) ∧
      (∀ s, check_333fa1257d65_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_333fa1257d65_1.background = some s → e.identified s = true) :=
  linked_iff check_333fa1257d65_1 e
set_option maxRecDepth 4096 in
example : tests check_333fa1257d65_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第一条（节选）　为了加强水工程管理与保护，保障人民生命财产安全，充分发挥水工程的综合效益，实现水资源的可持续利用，促进经济发展，根据《中华人民共和国水法》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1c7120a31bcb_1 : Rule :=
  ⟨["加强水工程管理与保护", "保障人民生命财产安全", "充分发挥水工程的综合效益", "实现水资源的可持续利用", "促进经济发展"], some "根据《中华人民共和国水法》", some "结合自治区实际"⟩
theorem rule_1c7120a31bcb_1 (e : Review) :
    linked check_1c7120a31bcb_1 e = true ↔ e.sameVersion = true ∧ check_1c7120a31bcb_1.goals ≠ [] ∧
      (∀ g ∈ check_1c7120a31bcb_1.goals, e.supported g = true) ∧
      (∀ s, check_1c7120a31bcb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1c7120a31bcb_1.background = some s → e.identified s = true) :=
  linked_iff check_1c7120a31bcb_1 e
set_option maxRecDepth 4096 in
example : tests check_1c7120a31bcb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第一条（节选）　为了加强法制宣传教育工作，提高全社会的法律意识和法制观念，增强公民的法律素质，保障宪法、法律、法规的实施，根据《中华人民共和国宪法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e83f645c482c_1 : Rule :=
  ⟨["加强法制宣传教育工作", "提高全社会的法律意识和法制观念", "增强公民的法律素质", "保障宪法、法律、法规的实施"], some "根据《中华人民共和国宪法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_e83f645c482c_1 (e : Review) :
    linked check_e83f645c482c_1 e = true ↔ e.sameVersion = true ∧ check_e83f645c482c_1.goals ≠ [] ∧
      (∀ g ∈ check_e83f645c482c_1.goals, e.supported g = true) ∧
      (∀ s, check_e83f645c482c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e83f645c482c_1.background = some s → e.identified s = true) :=
  linked_iff check_e83f645c482c_1 e
set_option maxRecDepth 4096 in
example : tests check_e83f645c482c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第一条（节选）　为了加强法治宣传教育，建设社会主义法治文化，推动全社会尊法学法守法用法，推进法治宁夏建设，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_66198c7e8493_1 : Rule :=
  ⟨["加强法治宣传教育", "建设社会主义法治文化", "推动全社会尊法学法守法用法", "推进法治宁夏建设"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_66198c7e8493_1 (e : Review) :
    linked check_66198c7e8493_1 e = true ↔ e.sameVersion = true ∧ check_66198c7e8493_1.goals ≠ [] ∧
      (∀ g ∈ check_66198c7e8493_1.goals, e.supported g = true) ∧
      (∀ s, check_66198c7e8493_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_66198c7e8493_1.background = some s → e.identified s = true) :=
  linked_iff check_66198c7e8493_1 e
set_option maxRecDepth 4096 in
example : tests check_66198c7e8493_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第一条（节选）　为了加强测绘管理，保障测绘事业发展，依据《中华人民共和国测绘法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2ddb56b6a1aa_1 : Rule :=
  ⟨["加强测绘管理", "保障测绘事业发展"], some "依据《中华人民共和国测绘法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_2ddb56b6a1aa_1 (e : Review) :
    linked check_2ddb56b6a1aa_1 e = true ↔ e.sameVersion = true ∧ check_2ddb56b6a1aa_1.goals ≠ [] ∧
      (∀ g ∈ check_2ddb56b6a1aa_1.goals, e.supported g = true) ∧
      (∀ s, check_2ddb56b6a1aa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ddb56b6a1aa_1.background = some s → e.identified s = true) :=
  linked_iff check_2ddb56b6a1aa_1 e
set_option maxRecDepth 4096 in
example : tests check_2ddb56b6a1aa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第一条（节选）　为了维护私营企业职工合法权益，协调劳动关系，促进私营企业健康发展，根据《中华人民共和国工会法》、《中华人民共和国劳动法》等有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7c3127bc424e_1 : Rule :=
  ⟨["维护私营企业职工合法权益", "协调劳动关系", "促进私营企业健康发展"], some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》等有关法律、法规", some "结合自治区实际"⟩
theorem rule_7c3127bc424e_1 (e : Review) :
    linked check_7c3127bc424e_1 e = true ↔ e.sameVersion = true ∧ check_7c3127bc424e_1.goals ≠ [] ∧
      (∀ g ∈ check_7c3127bc424e_1.goals, e.supported g = true) ∧
      (∀ s, check_7c3127bc424e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7c3127bc424e_1.background = some s → e.identified s = true) :=
  linked_iff check_7c3127bc424e_1 e
set_option maxRecDepth 4096 in
example : tests check_7c3127bc424e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第一条（节选）　为了保障科学技术协会依法开展活动，发挥科学技术协会在社会主义现代化建设中的作用，推进科教兴宁战略的实施，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ae48ca3e0447_1 : Rule :=
  ⟨["保障科学技术协会依法开展活动", "发挥科学技术协会在社会主义现代化建设中的作用", "推进科教兴宁战略的实施"], some "根据《中华人民共和国科学技术进步法》和有关法律、法规", some "结合本自治区实际"⟩
theorem rule_ae48ca3e0447_1 (e : Review) :
    linked check_ae48ca3e0447_1 e = true ↔ e.sameVersion = true ∧ check_ae48ca3e0447_1.goals ≠ [] ∧
      (∀ g ∈ check_ae48ca3e0447_1.goals, e.supported g = true) ∧
      (∀ s, check_ae48ca3e0447_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ae48ca3e0447_1.background = some s → e.identified s = true) :=
  linked_iff check_ae48ca3e0447_1 e
set_option maxRecDepth 4096 in
example : tests check_ae48ca3e0447_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第一条（节选）　为了加强对统计工作的管理，有效、科学地组织统计工作，根据《中华人民共和国统计法》及其他有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_08ed4e88bc27_1 : Rule :=
  ⟨["加强对统计工作的管理", "有效、科学地组织统计工作"], some "根据《中华人民共和国统计法》及其他有关规定", some "结合自治区实际"⟩
theorem rule_08ed4e88bc27_1 (e : Review) :
    linked check_08ed4e88bc27_1 e = true ↔ e.sameVersion = true ∧ check_08ed4e88bc27_1.goals ≠ [] ∧
      (∀ g ∈ check_08ed4e88bc27_1.goals, e.supported g = true) ∧
      (∀ s, check_08ed4e88bc27_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_08ed4e88bc27_1.background = some s → e.identified s = true) :=
  linked_iff check_08ed4e88bc27_1 e
set_option maxRecDepth 4096 in
example : tests check_08ed4e88bc27_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
