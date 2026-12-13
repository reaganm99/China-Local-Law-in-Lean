import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第一条（节选）　为了加强和规范区县（自治县）人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_678f18e02841_1 : Rule :=
  ⟨["加强和规范区县（自治县）人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律", some "结合本市实际"⟩
theorem rule_678f18e02841_1 (e : Review) :
    linked check_678f18e02841_1 e = true ↔ e.sameVersion = true ∧ check_678f18e02841_1.goals ≠ [] ∧
      (∀ g ∈ check_678f18e02841_1.goals, e.supported g = true) ∧
      (∀ s, check_678f18e02841_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_678f18e02841_1.background = some s → e.identified s = true) :=
  linked_iff check_678f18e02841_1 e
set_option maxRecDepth 4096 in
example : tests check_678f18e02841_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第一条（节选）　为了实施《中华人民共和国农村土地承包法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_209bd84f4ce5_1 : Rule :=
  ⟨["实施《中华人民共和国农村土地承包法》"], none, some "结合本市实际"⟩
theorem rule_209bd84f4ce5_1 (e : Review) :
    linked check_209bd84f4ce5_1 e = true ↔ e.sameVersion = true ∧ check_209bd84f4ce5_1.goals ≠ [] ∧
      (∀ g ∈ check_209bd84f4ce5_1.goals, e.supported g = true) ∧
      (∀ s, check_209bd84f4ce5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_209bd84f4ce5_1.background = some s → e.identified s = true) :=
  linked_iff check_209bd84f4ce5_1 e
set_option maxRecDepth 4096 in
example : tests check_209bd84f4ce5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第一条（节选）　为了实施《中华人民共和国农民专业合作社法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_e7d876fb22de_1 : Rule :=
  ⟨["实施《中华人民共和国农民专业合作社法》"], none, some "结合本市实际"⟩
theorem rule_e7d876fb22de_1 (e : Review) :
    linked check_e7d876fb22de_1 e = true ↔ e.sameVersion = true ∧ check_e7d876fb22de_1.goals ≠ [] ∧
      (∀ g ∈ check_e7d876fb22de_1.goals, e.supported g = true) ∧
      (∀ s, check_e7d876fb22de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e7d876fb22de_1.background = some s → e.identified s = true) :=
  linked_iff check_e7d876fb22de_1 e
set_option maxRecDepth 4096 in
example : tests check_e7d876fb22de_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国国旗法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_493407d72339_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国国旗法》"], none, some "结合本市实际"⟩
theorem rule_493407d72339_1 (e : Review) :
    linked check_493407d72339_1 e = true ↔ e.sameVersion = true ∧ check_493407d72339_1.goals ≠ [] ∧
      (∀ g ∈ check_493407d72339_1.goals, e.supported g = true) ∧
      (∀ s, check_493407d72339_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_493407d72339_1.background = some s → e.identified s = true) :=
  linked_iff check_493407d72339_1 e
set_option maxRecDepth 4096 in
example : tests check_493407d72339_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国红十字会法》，保护人的生命和健康，维护人的尊严，培育和践行社会主义核心价值观，弘扬人道、博爱、奉献精神，弘扬正能量，引领新风尚，保障和规范红十字会依法履行职责，根据有关法律、行政法规，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_19c49ad7ff09_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国红十字会法》", "保护人的生命和健康", "维护人的尊严", "培育和践行社会主义核心价值观", "弘扬人道、博爱、奉献精神", "弘扬正能量", "引领新风尚", "保障和规范红十字会依法履行职责"], some "根据有关法律、行政法规", some "结合本市实际"⟩
theorem rule_19c49ad7ff09_1 (e : Review) :
    linked check_19c49ad7ff09_1 e = true ↔ e.sameVersion = true ∧ check_19c49ad7ff09_1.goals ≠ [] ∧
      (∀ g ∈ check_19c49ad7ff09_1.goals, e.supported g = true) ∧
      (∀ s, check_19c49ad7ff09_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_19c49ad7ff09_1.background = some s → e.identified s = true) :=
  linked_iff check_19c49ad7ff09_1 e
set_option maxRecDepth 4096 in
example : tests check_19c49ad7ff09_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第一条（节选）　为了加强和规范水文管理工作，发展水文事业，为防灾减灾、水资源的开发利用与节约保护、城乡饮用水和水生态安全服务，促进经济社会的可持续发展，根据《中华人民共和国水文条例》,结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0a720ed8e961_1 : Rule :=
  ⟨["加强和规范水文管理工作", "发展水文事业", "为防灾减灾、水资源的开发利用与节约保护、城乡饮用水和水生态安全服务", "促进经济社会的可持续发展"], some "根据《中华人民共和国水文条例》", some "结合本市实际"⟩
theorem rule_0a720ed8e961_1 (e : Review) :
    linked check_0a720ed8e961_1 e = true ↔ e.sameVersion = true ∧ check_0a720ed8e961_1.goals ≠ [] ∧
      (∀ g ∈ check_0a720ed8e961_1.goals, e.supported g = true) ∧
      (∀ s, check_0a720ed8e961_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a720ed8e961_1.background = some s → e.identified s = true) :=
  linked_iff check_0a720ed8e961_1 e
set_option maxRecDepth 4096 in
example : tests check_0a720ed8e961_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第一条（节选）　为了规范涉案财物价格认定（以下简称价格认定）行为，保障价格认定的客观公正，维护国家利益，保护公民、法人和其他组织的合法权益，根据《中华人民共和国价格法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8bf2674a0b5d_1 : Rule :=
  ⟨["规范涉案财物价格认定（以下简称价格认定）行为", "保障价格认定的客观公正", "维护国家利益", "保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国价格法》和有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_8bf2674a0b5d_1 (e : Review) :
    linked check_8bf2674a0b5d_1 e = true ↔ e.sameVersion = true ∧ check_8bf2674a0b5d_1.goals ≠ [] ∧
      (∀ g ∈ check_8bf2674a0b5d_1.goals, e.supported g = true) ∧
      (∀ s, check_8bf2674a0b5d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8bf2674a0b5d_1.background = some s → e.identified s = true) :=
  linked_iff check_8bf2674a0b5d_1 e
set_option maxRecDepth 4096 in
example : tests check_8bf2674a0b5d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第一条（节选）　为了禁止非法增加企业负担的行为，保护企业的合法权益，创造良好的经营环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e2af3ded93f5_1 : Rule :=
  ⟨["禁止非法增加企业负担的行为", "保护企业的合法权益", "创造良好的经营环境"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_e2af3ded93f5_1 (e : Review) :
    linked check_e2af3ded93f5_1 e = true ↔ e.sameVersion = true ∧ check_e2af3ded93f5_1.goals ≠ [] ∧
      (∀ g ∈ check_e2af3ded93f5_1.goals, e.supported g = true) ∧
      (∀ s, check_e2af3ded93f5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2af3ded93f5_1.background = some s → e.identified s = true) :=
  linked_iff check_e2af3ded93f5_1 e
set_option maxRecDepth 4096 in
example : tests check_e2af3ded93f5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第一条（节选）　为了加强行政性收费和事业性收费管理，规范收费行为，维护国家利益，保护公民、法人和其他组织的合法权益，根据国家有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c7cd60342733_1 : Rule :=
  ⟨["加强行政性收费和事业性收费管理", "规范收费行为", "维护国家利益", "保护公民、法人和其他组织的合法权益"], some "根据国家有关规定", some "结合本市实际"⟩
theorem rule_c7cd60342733_1 (e : Review) :
    linked check_c7cd60342733_1 e = true ↔ e.sameVersion = true ∧ check_c7cd60342733_1.goals ≠ [] ∧
      (∀ g ∈ check_c7cd60342733_1.goals, e.supported g = true) ∧
      (∀ s, check_c7cd60342733_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c7cd60342733_1.background = some s → e.identified s = true) :=
  linked_iff check_c7cd60342733_1 e
set_option maxRecDepth 4096 in
example : tests check_c7cd60342733_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
