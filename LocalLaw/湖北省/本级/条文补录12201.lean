import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第一条（节选）　为了实施乡村振兴战略，推进农业农村现代化，增进乡村居民福祉，根据国家有关法律法规和方针政策，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e980e999d395_1 : Rule :=
  ⟨["实施乡村振兴战略", "推进农业农村现代化", "增进乡村居民福祉"], some "根据国家有关法律法规和方针政策", some "结合本省实际"⟩
theorem rule_e980e999d395_1 (e : Review) :
    linked check_e980e999d395_1 e = true ↔ e.sameVersion = true ∧ check_e980e999d395_1.goals ≠ [] ∧
      (∀ g ∈ check_e980e999d395_1.goals, e.supported g = true) ∧
      (∀ s, check_e980e999d395_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e980e999d395_1.background = some s → e.identified s = true) :=
  linked_iff check_e980e999d395_1 e
set_option maxRecDepth 4096 in
example : tests check_e980e999d395_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第一条（节选）　为了保障省人民代表大会常务委员会（以下简称常委会）依法行使职权，规范常委会组成人员的议事行为，提高议事质量和效率，根据宪法和法律的有关规定，结合本省实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_38997af1f283_1 : Rule :=
  ⟨["保障省人民代表大会常务委员会（以下简称常委会）依法行使职权", "规范常委会组成人员的议事行为", "提高议事质量和效率"], some "根据宪法和法律的有关规定", some "结合本省实际"⟩
theorem rule_38997af1f283_1 (e : Review) :
    linked check_38997af1f283_1 e = true ↔ e.sameVersion = true ∧ check_38997af1f283_1.goals ≠ [] ∧
      (∀ g ∈ check_38997af1f283_1.goals, e.supported g = true) ∧
      (∀ s, check_38997af1f283_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_38997af1f283_1.background = some s → e.identified s = true) :=
  linked_iff check_38997af1f283_1 e
set_option maxRecDepth 4096 in
example : tests check_38997af1f283_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第一条（节选）　为了稳定和完善以家庭承包经营为基础、统分结合的双层经营体制，维护农村土地承包经营当事人的合法权益，促进农业农村经济发展，维持农村社会稳定，根据《中华人民共和国物权法》、《中华人民共和国土地管理法》、《中华人民共和国农村土地承包法》、《中华人民共和国农村土地承包经营纠纷调解仲裁法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5f82e110aae9_1 : Rule :=
  ⟨["稳定和完善以家庭承包经营为基础、统分结合的双层经营体制", "维护农村土地承包经营当事人的合法权益", "促进农业农村经济发展", "维持农村社会稳定"], some "根据《中华人民共和国物权法》、《中华人民共和国土地管理法》、《中华人民共和国农村土地承包法》、《中华人民共和国农村土地承包经营纠纷调解仲裁法》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_5f82e110aae9_1 (e : Review) :
    linked check_5f82e110aae9_1 e = true ↔ e.sameVersion = true ∧ check_5f82e110aae9_1.goals ≠ [] ∧
      (∀ g ∈ check_5f82e110aae9_1.goals, e.supported g = true) ∧
      (∀ s, check_5f82e110aae9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f82e110aae9_1.background = some s → e.identified s = true) :=
  linked_iff check_5f82e110aae9_1 e
set_option maxRecDepth 4096 in
example : tests check_5f82e110aae9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第一条（节选）　为了加强对农民负担的监督管理，减轻农民负担，保护农民的合法权益，促进社会主义新农村建设和农村社会和谐稳定，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b9f8042eab38_1 : Rule :=
  ⟨["加强对农民负担的监督管理", "减轻农民负担", "保护农民的合法权益", "促进社会主义新农村建设和农村社会和谐稳定"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b9f8042eab38_1 (e : Review) :
    linked check_b9f8042eab38_1 e = true ↔ e.sameVersion = true ∧ check_b9f8042eab38_1.goals ≠ [] ∧
      (∀ g ∈ check_b9f8042eab38_1.goals, e.supported g = true) ∧
      (∀ s, check_b9f8042eab38_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b9f8042eab38_1.background = some s → e.identified s = true) :=
  linked_iff check_b9f8042eab38_1 e
set_option maxRecDepth 4096 in
example : tests check_b9f8042eab38_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第一条（节选）　为了保护华侨的合法权益，根据宪法和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e4b29cf23f13_1 : Rule :=
  ⟨["保护华侨的合法权益"], some "根据宪法和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e4b29cf23f13_1 (e : Review) :
    linked check_e4b29cf23f13_1 e = true ↔ e.sameVersion = true ∧ check_e4b29cf23f13_1.goals ≠ [] ∧
      (∀ g ∈ check_e4b29cf23f13_1.goals, e.supported g = true) ∧
      (∀ s, check_e4b29cf23f13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e4b29cf23f13_1.background = some s → e.identified s = true) :=
  linked_iff check_e4b29cf23f13_1 e
set_option maxRecDepth 4096 in
example : tests check_e4b29cf23f13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第一条（节选）　为了保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定重大事项的职权，根据宪法和有关法律的规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_0944aa481ec4_1 : Rule :=
  ⟨["保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定重大事项的职权"], some "根据宪法和有关法律的规定", some "结合本省实际"⟩
theorem rule_0944aa481ec4_1 (e : Review) :
    linked check_0944aa481ec4_1 e = true ↔ e.sameVersion = true ∧ check_0944aa481ec4_1.goals ≠ [] ∧
      (∀ g ∈ check_0944aa481ec4_1.goals, e.supported g = true) ∧
      (∀ s, check_0944aa481ec4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0944aa481ec4_1.background = some s → e.identified s = true) :=
  linked_iff check_0944aa481ec4_1 e
set_option maxRecDepth 4096 in
example : tests check_0944aa481ec4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第一条（节选）　为了规范合同行为，维护市场交易秩序，保护国家利益、社会公共利益和合同当事人的合法权益，根据《中华人民共和国民法典》、《中华人民共和国消费者权益保护法》和其他有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9334f90994ee_1 : Rule :=
  ⟨["规范合同行为", "维护市场交易秩序", "保护国家利益、社会公共利益和合同当事人的合法权益"], some "根据《中华人民共和国民法典》、《中华人民共和国消费者权益保护法》和其他有关法律法规", some "结合本省实际"⟩
theorem rule_9334f90994ee_1 (e : Review) :
    linked check_9334f90994ee_1 e = true ↔ e.sameVersion = true ∧ check_9334f90994ee_1.goals ≠ [] ∧
      (∀ g ∈ check_9334f90994ee_1.goals, e.supported g = true) ∧
      (∀ s, check_9334f90994ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9334f90994ee_1.background = some s → e.identified s = true) :=
  linked_iff check_9334f90994ee_1 e
set_option maxRecDepth 4096 in
example : tests check_9334f90994ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第一条（节选）　为了实施《中华人民共和国产品质量法》（以下简称《产品质量法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_eb8144c73feb_1 : Rule :=
  ⟨["实施《中华人民共和国产品质量法》（以下简称《产品质量法》）"], none, some "结合本省实际"⟩
theorem rule_eb8144c73feb_1 (e : Review) :
    linked check_eb8144c73feb_1 e = true ↔ e.sameVersion = true ∧ check_eb8144c73feb_1.goals ≠ [] ∧
      (∀ g ∈ check_eb8144c73feb_1.goals, e.supported g = true) ∧
      (∀ s, check_eb8144c73feb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb8144c73feb_1.background = some s → e.identified s = true) :=
  linked_iff check_eb8144c73feb_1 e
set_option maxRecDepth 4096 in
example : tests check_eb8144c73feb_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第一条（节选）　为了实施《中华人民共和国会计法》（以下简称《会计法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_b2205d435db5_1 : Rule :=
  ⟨["实施《中华人民共和国会计法》（以下简称《会计法》）"], none, some "结合本省实际"⟩
theorem rule_b2205d435db5_1 (e : Review) :
    linked check_b2205d435db5_1 e = true ↔ e.sameVersion = true ∧ check_b2205d435db5_1.goals ≠ [] ∧
      (∀ g ∈ check_b2205d435db5_1.goals, e.supported g = true) ∧
      (∀ s, check_b2205d435db5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b2205d435db5_1.background = some s → e.identified s = true) :=
  linked_iff check_b2205d435db5_1 e
set_option maxRecDepth 4096 in
example : tests check_b2205d435db5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第一条（节选）　为了实施《中华人民共和国促进科技成果转化法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_3c92c55ac398_1 : Rule :=
  ⟨["实施《中华人民共和国促进科技成果转化法》"], none, some "结合本省实际"⟩
theorem rule_3c92c55ac398_1 (e : Review) :
    linked check_3c92c55ac398_1 e = true ↔ e.sameVersion = true ∧ check_3c92c55ac398_1.goals ≠ [] ∧
      (∀ g ∈ check_3c92c55ac398_1.goals, e.supported g = true) ∧
      (∀ s, check_3c92c55ac398_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3c92c55ac398_1.background = some s → e.identified s = true) :=
  linked_iff check_3c92c55ac398_1 e
set_option maxRecDepth 4096 in
example : tests check_3c92c55ac398_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律的规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_7398f4c8ec8c_1 : Rule :=
  ⟨["保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权"], some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律的规定", some "结合本省实际"⟩
theorem rule_7398f4c8ec8c_1 (e : Review) :
    linked check_7398f4c8ec8c_1 e = true ↔ e.sameVersion = true ∧ check_7398f4c8ec8c_1.goals ≠ [] ∧
      (∀ g ∈ check_7398f4c8ec8c_1.goals, e.supported g = true) ∧
      (∀ s, check_7398f4c8ec8c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7398f4c8ec8c_1.background = some s → e.identified s = true) :=
  linked_iff check_7398f4c8ec8c_1 e
set_option maxRecDepth 4096 in
example : tests check_7398f4c8ec8c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第一条（节选）　为了加强推广普通话和推行规范汉字的工作，更好地为我省经济建设和社会发展服务，依据《中华人民共和国国家通用语言文字法》（以下简称国家通用语言文字法），结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_bedfb3cb109e_1 : Rule :=
  ⟨["加强推广普通话和推行规范汉字的工作", "更好地为我省经济建设和社会发展服务"], some "依据《中华人民共和国国家通用语言文字法》（以下简称国家通用语言文字法）", some "结合本省实际"⟩
theorem rule_bedfb3cb109e_1 (e : Review) :
    linked check_bedfb3cb109e_1 e = true ↔ e.sameVersion = true ∧ check_bedfb3cb109e_1.goals ≠ [] ∧
      (∀ g ∈ check_bedfb3cb109e_1.goals, e.supported g = true) ∧
      (∀ s, check_bedfb3cb109e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bedfb3cb109e_1.background = some s → e.identified s = true) :=
  linked_iff check_bedfb3cb109e_1 e
set_option maxRecDepth 4096 in
example : tests check_bedfb3cb109e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第一条（节选）　为了实施《中华人民共和国未成年人保护法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_e363feb4d1f9_1 : Rule :=
  ⟨["实施《中华人民共和国未成年人保护法》"], none, some "结合本省实际"⟩
theorem rule_e363feb4d1f9_1 (e : Review) :
    linked check_e363feb4d1f9_1 e = true ↔ e.sameVersion = true ∧ check_e363feb4d1f9_1.goals ≠ [] ∧
      (∀ g ∈ check_e363feb4d1f9_1.goals, e.supported g = true) ∧
      (∀ s, check_e363feb4d1f9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e363feb4d1f9_1.background = some s → e.identified s = true) :=
  linked_iff check_e363feb4d1f9_1 e
set_option maxRecDepth 4096 in
example : tests check_e363feb4d1f9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第一条（节选）　为了贯彻《中华人民共和国气象法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_cb57d4479c58_1 : Rule :=
  ⟨["贯彻《中华人民共和国气象法》"], none, some "结合本省实际"⟩
theorem rule_cb57d4479c58_1 (e : Review) :
    linked check_cb57d4479c58_1 e = true ↔ e.sameVersion = true ∧ check_cb57d4479c58_1.goals ≠ [] ∧
      (∀ g ∈ check_cb57d4479c58_1.goals, e.supported g = true) ∧
      (∀ s, check_cb57d4479c58_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb57d4479c58_1.background = some s → e.identified s = true) :=
  linked_iff check_cb57d4479c58_1 e
set_option maxRecDepth 4096 in
example : tests check_cb57d4479c58_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第一条（节选）　为贯彻实施《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_2ebef7767791_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》"], none, some "结合本省实际"⟩
theorem rule_2ebef7767791_1 (e : Review) :
    linked check_2ebef7767791_1 e = true ↔ e.sameVersion = true ∧ check_2ebef7767791_1.goals ≠ [] ∧
      (∀ g ∈ check_2ebef7767791_1.goals, e.supported g = true) ∧
      (∀ s, check_2ebef7767791_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ebef7767791_1.background = some s → e.identified s = true) :=
  linked_iff check_2ebef7767791_1 e
set_option maxRecDepth 4096 in
example : tests check_2ebef7767791_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第一条（节选）　为了实施《中华人民共和国节约能源法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_60eb3371f326_1 : Rule :=
  ⟨["实施《中华人民共和国节约能源法》"], none, some "结合本省实际"⟩
theorem rule_60eb3371f326_1 (e : Review) :
    linked check_60eb3371f326_1 e = true ↔ e.sameVersion = true ∧ check_60eb3371f326_1.goals ≠ [] ∧
      (∀ g ∈ check_60eb3371f326_1.goals, e.supported g = true) ∧
      (∀ s, check_60eb3371f326_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60eb3371f326_1.background = some s → e.identified s = true) :=
  linked_iff check_60eb3371f326_1 e
set_option maxRecDepth 4096 in
example : tests check_60eb3371f326_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第一条（节选）　为了规范行政执法行为，推进依法行政，保护公民、法人和其他组织的合法权益，根据宪法、法律、行政法规的有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5c25e84629db_1 : Rule :=
  ⟨["规范行政执法行为", "推进依法行政", "保护公民、法人和其他组织的合法权益"], some "根据宪法、法律、行政法规的有关规定", some "结合本省实际"⟩
theorem rule_5c25e84629db_1 (e : Review) :
    linked check_5c25e84629db_1 e = true ↔ e.sameVersion = true ∧ check_5c25e84629db_1.goals ≠ [] ∧
      (∀ g ∈ check_5c25e84629db_1.goals, e.supported g = true) ∧
      (∀ s, check_5c25e84629db_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5c25e84629db_1.background = some s → e.identified s = true) :=
  linked_iff check_5c25e84629db_1 e
set_option maxRecDepth 4096 in
example : tests check_5c25e84629db_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
