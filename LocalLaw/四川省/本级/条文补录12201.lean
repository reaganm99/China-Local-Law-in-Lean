import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第一条（节选）　为了推进和保障中国（四川）自由贸易试验区建设，根据有关法律、行政法规和《中国（四川）自由贸易试验区总体方案》，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ad3144615eaa_1 : Rule :=
  ⟨["推进和保障中国（四川）自由贸易试验区建设"], some "根据有关法律、行政法规和《中国（四川）自由贸易试验区总体方案》", some "结合四川省实际"⟩
theorem rule_ad3144615eaa_1 (e : Review) :
    linked check_ad3144615eaa_1 e = true ↔ e.sameVersion = true ∧ check_ad3144615eaa_1.goals ≠ [] ∧
      (∀ g ∈ check_ad3144615eaa_1.goals, e.supported g = true) ∧
      (∀ s, check_ad3144615eaa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad3144615eaa_1.background = some s → e.identified s = true) :=
  linked_iff check_ad3144615eaa_1 e
set_option maxRecDepth 4096 in
example : tests check_ad3144615eaa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第一条（节选）　为把四川天府新区（以下简称天府新区）建设成为新时代公园城市典范，保障和促进天府新区经济社会高质量发展，实现国家赋予天府新区的功能定位和发展目标，根据法律、行政法规和有关规定，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_58ca21d3338a_1 : Rule :=
  ⟨["把四川天府新区（以下简称天府新区）建设成为新时代公园城市典范", "保障和促进天府新区经济社会高质量发展", "实现国家赋予天府新区的功能定位和发展目标"], some "根据法律、行政法规和有关规定", some "结合四川省实际"⟩
theorem rule_58ca21d3338a_1 (e : Review) :
    linked check_58ca21d3338a_1 e = true ↔ e.sameVersion = true ∧ check_58ca21d3338a_1.goals ≠ [] ∧
      (∀ g ∈ check_58ca21d3338a_1.goals, e.supported g = true) ∧
      (∀ s, check_58ca21d3338a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_58ca21d3338a_1.background = some s → e.identified s = true) :=
  linked_iff check_58ca21d3338a_1 e
set_option maxRecDepth 4096 in
example : tests check_58ca21d3338a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第一条（节选）　为了保证义务教育的实施,根据《中华人民共和国义务教育法》,结合四川省实际,制定本实施办法。
制定目的与依据及本地背景核对
-/
def check_605d6b3b40ef_1 : Rule :=
  ⟨["保证义务教育的实施"], some "根据《中华人民共和国义务教育法》", some "结合四川省实际"⟩
theorem rule_605d6b3b40ef_1 (e : Review) :
    linked check_605d6b3b40ef_1 e = true ↔ e.sameVersion = true ∧ check_605d6b3b40ef_1.goals ≠ [] ∧
      (∀ g ∈ check_605d6b3b40ef_1.goals, e.supported g = true) ∧
      (∀ s, check_605d6b3b40ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_605d6b3b40ef_1.background = some s → e.identified s = true) :=
  linked_iff check_605d6b3b40ef_1 e
set_option maxRecDepth 4096 in
example : tests check_605d6b3b40ef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第一条（节选）　为保证我省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）和有关法律的规定，结合四川省实际，制定本实施办法。
制定目的与依据及本地背景核对
-/
def check_2b47bed82cb9_1 : Rule :=
  ⟨["保证我省各级人民代表大会代表依法行使代表的职权", "履行代表的义务", "发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）和有关法律的规定", some "结合四川省实际"⟩
theorem rule_2b47bed82cb9_1 (e : Review) :
    linked check_2b47bed82cb9_1 e = true ↔ e.sameVersion = true ∧ check_2b47bed82cb9_1.goals ≠ [] ∧
      (∀ g ∈ check_2b47bed82cb9_1.goals, e.supported g = true) ∧
      (∀ s, check_2b47bed82cb9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b47bed82cb9_1.background = some s → e.identified s = true) :=
  linked_iff check_2b47bed82cb9_1 e
set_option maxRecDepth 4096 in
example : tests check_2b47bed82cb9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第一条（节选）　为了实施《中华人民共和国教师法》（以下简称《教师法》），依据国家有关法律、行政法规的规定，结合四川省实际，制定本实施办法。
制定目的与依据及本地背景核对
-/
def check_76e25cb8a3bc_1 : Rule :=
  ⟨["实施《中华人民共和国教师法》（以下简称《教师法》）"], some "依据国家有关法律、行政法规的规定", some "结合四川省实际"⟩
theorem rule_76e25cb8a3bc_1 (e : Review) :
    linked check_76e25cb8a3bc_1 e = true ↔ e.sameVersion = true ∧ check_76e25cb8a3bc_1.goals ≠ [] ∧
      (∀ g ∈ check_76e25cb8a3bc_1.goals, e.supported g = true) ∧
      (∀ s, check_76e25cb8a3bc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76e25cb8a3bc_1.background = some s → e.identified s = true) :=
  linked_iff check_76e25cb8a3bc_1 e
set_option maxRecDepth 4096 in
example : tests check_76e25cb8a3bc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第一条（节选）　为了加强三星堆遗址的保护，确保三星堆遗址真实性、完整性，促进三星堆遗址考古工作和历史研究，挖掘、阐释、展示和传播优秀历史文化，坚定文化自信，增进人类文明交流互鉴，根据《中华人民共和国文物保护法》等法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_510d09dfe268_1 : Rule :=
  ⟨["加强三星堆遗址的保护", "确保三星堆遗址真实性、完整性", "促进三星堆遗址考古工作和历史研究", "挖掘、阐释、展示和传播优秀历史文化", "坚定文化自信", "增进人类文明交流互鉴"], some "根据《中华人民共和国文物保护法》等法律、法规", some "结合实际"⟩
theorem rule_510d09dfe268_1 (e : Review) :
    linked check_510d09dfe268_1 e = true ↔ e.sameVersion = true ∧ check_510d09dfe268_1.goals ≠ [] ∧
      (∀ g ∈ check_510d09dfe268_1.goals, e.supported g = true) ∧
      (∀ s, check_510d09dfe268_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_510d09dfe268_1.background = some s → e.identified s = true) :=
  linked_iff check_510d09dfe268_1 e
set_option maxRecDepth 4096 in
example : tests check_510d09dfe268_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第一条（节选）　为了建立社会主义市场经济的价格管理体制，加强对市场价格的调控管理，规范价格行为，保护消费者和经营者的合法权益，促进经济发展，维护社会稳定，根据国家有关法律、法规，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b18bf3acba7a_1 : Rule :=
  ⟨["建立社会主义市场经济的价格管理体制", "加强对市场价格的调控管理", "规范价格行为", "保护消费者和经营者的合法权益", "促进经济发展", "维护社会稳定"], some "根据国家有关法律、法规", some "结合四川实际"⟩
theorem rule_b18bf3acba7a_1 (e : Review) :
    linked check_b18bf3acba7a_1 e = true ↔ e.sameVersion = true ∧ check_b18bf3acba7a_1.goals ≠ [] ∧
      (∀ g ∈ check_b18bf3acba7a_1.goals, e.supported g = true) ∧
      (∀ s, check_b18bf3acba7a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b18bf3acba7a_1.background = some s → e.identified s = true) :=
  linked_iff check_b18bf3acba7a_1 e
set_option maxRecDepth 4096 in
example : tests check_b18bf3acba7a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第一条（节选）　为了加强内部审计工作，规范内部审计行为，提升内部审计工作质量，充分发挥内部审计作用，根据《中华人民共和国审计法》、国务院《中华人民共和国审计法实施条例》等法律、行政法规，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d6cd9254226c_1 : Rule :=
  ⟨["加强内部审计工作", "规范内部审计行为", "提升内部审计工作质量", "充分发挥内部审计作用"], some "根据《中华人民共和国审计法》、国务院《中华人民共和国审计法实施条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_d6cd9254226c_1 (e : Review) :
    linked check_d6cd9254226c_1 e = true ↔ e.sameVersion = true ∧ check_d6cd9254226c_1.goals ≠ [] ∧
      (∀ g ∈ check_d6cd9254226c_1.goals, e.supported g = true) ∧
      (∀ s, check_d6cd9254226c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6cd9254226c_1.background = some s → e.identified s = true) :=
  linked_iff check_d6cd9254226c_1 e
set_option maxRecDepth 4096 in
example : tests check_d6cd9254226c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第一条（节选）　为了保护和合理利用农作物种质资源，规范品种选育、种子生产经营和管理行为，维护种子生产经营者、使用者的合法权益，促进现代种业发展，保障供种安全和粮食安全，根据《中华人民共和国种子法》，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8eec834cef52_1 : Rule :=
  ⟨["保护和合理利用农作物种质资源", "规范品种选育、种子生产经营和管理行为", "维护种子生产经营者、使用者的合法权益", "促进现代种业发展", "保障供种安全和粮食安全"], some "根据《中华人民共和国种子法》", some "结合四川省实际"⟩
theorem rule_8eec834cef52_1 (e : Review) :
    linked check_8eec834cef52_1 e = true ↔ e.sameVersion = true ∧ check_8eec834cef52_1.goals ≠ [] ∧
      (∀ g ∈ check_8eec834cef52_1.goals, e.supported g = true) ∧
      (∀ s, check_8eec834cef52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8eec834cef52_1.background = some s → e.identified s = true) :=
  linked_iff check_8eec834cef52_1 e
set_option maxRecDepth 4096 in
example : tests check_8eec834cef52_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第一条（节选）　为了建好、管好、护好、运营好农村公路，促进农村公路高质量发展，满足人民群众生产生活需要，推进乡村全面振兴，根据《中华人民共和国公路法》和国务院《中华人民共和国道路运输条例》、《公路安全保护条例》等法律、行政法规，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a98e25c936a4_1 : Rule :=
  ⟨["建好、管好、护好、运营好农村公路", "促进农村公路高质量发展", "满足人民群众生产生活需要", "推进乡村全面振兴"], some "根据《中华人民共和国公路法》和国务院《中华人民共和国道路运输条例》、《公路安全保护条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_a98e25c936a4_1 (e : Review) :
    linked check_a98e25c936a4_1 e = true ↔ e.sameVersion = true ∧ check_a98e25c936a4_1.goals ≠ [] ∧
      (∀ g ∈ check_a98e25c936a4_1.goals, e.supported g = true) ∧
      (∀ s, check_a98e25c936a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a98e25c936a4_1.background = some s → e.identified s = true) :=
  linked_iff check_a98e25c936a4_1 e
set_option maxRecDepth 4096 in
example : tests check_a98e25c936a4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第一条（节选）　为了规范农村扶贫开发活动，推动贫困地区经济社会发展，实现扶贫对象脱贫致富，缩小发展差距，全面建成小康社会，结合四川省实际，制定本条例。
制定目的与本地前提核对
-/
def check_e3cbfb10407a_1 : Rule :=
  ⟨["规范农村扶贫开发活动", "推动贫困地区经济社会发展", "实现扶贫对象脱贫致富", "缩小发展差距", "全面建成小康社会"], none, some "结合四川省实际"⟩
theorem rule_e3cbfb10407a_1 (e : Review) :
    linked check_e3cbfb10407a_1 e = true ↔ e.sameVersion = true ∧ check_e3cbfb10407a_1.goals ≠ [] ∧
      (∀ g ∈ check_e3cbfb10407a_1.goals, e.supported g = true) ∧
      (∀ s, check_e3cbfb10407a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e3cbfb10407a_1.background = some s → e.identified s = true) :=
  linked_iff check_e3cbfb10407a_1 e
set_option maxRecDepth 4096 in
example : tests check_e3cbfb10407a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第一条（节选）　为了保护华侨的合法权益，根据宪法和有关法律、行政法规，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3b792411e3e0_1 : Rule :=
  ⟨["保护华侨的合法权益"], some "根据宪法和有关法律、行政法规", some "结合四川省实际"⟩
theorem rule_3b792411e3e0_1 (e : Review) :
    linked check_3b792411e3e0_1 e = true ↔ e.sameVersion = true ∧ check_3b792411e3e0_1.goals ≠ [] ∧
      (∀ g ∈ check_3b792411e3e0_1.goals, e.supported g = true) ∧
      (∀ s, check_3b792411e3e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3b792411e3e0_1.background = some s → e.identified s = true) :=
  linked_iff check_3b792411e3e0_1 e
set_option maxRecDepth 4096 in
example : tests check_3b792411e3e0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿行为，维护公共利益，保障被征收房屋所有权人的合法权益，根据《中华人民共和国物权法》、《中华人民共和国城市房地产管理法》和国务院《国有土地上房屋征收与补偿条例》等法律法规，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_22082081f069_1 : Rule :=
  ⟨["规范国有土地上房屋征收与补偿行为", "维护公共利益", "保障被征收房屋所有权人的合法权益"], some "根据《中华人民共和国物权法》、《中华人民共和国城市房地产管理法》和国务院《国有土地上房屋征收与补偿条例》等法律法规", some "结合四川省实际"⟩
theorem rule_22082081f069_1 (e : Review) :
    linked check_22082081f069_1 e = true ↔ e.sameVersion = true ∧ check_22082081f069_1.goals ≠ [] ∧
      (∀ g ∈ check_22082081f069_1.goals, e.supported g = true) ∧
      (∀ s, check_22082081f069_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_22082081f069_1.background = some s → e.identified s = true) :=
  linked_iff check_22082081f069_1 e
set_option maxRecDepth 4096 in
example : tests check_22082081f069_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第一条（节选）　为了保障土地管理法律、法规的贯彻实施，依法查处土地违法行为，维护和监督国土资源行政主管部门依法行使土地管理职权，根据《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》等法律、法规的规定，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_adafe324f6f5_1 : Rule :=
  ⟨["保障土地管理法律、法规的贯彻实施", "依法查处土地违法行为", "维护和监督国土资源行政主管部门依法行使土地管理职权"], some "根据《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》等法律、法规的规定", some "结合四川实际"⟩
theorem rule_adafe324f6f5_1 (e : Review) :
    linked check_adafe324f6f5_1 e = true ↔ e.sameVersion = true ∧ check_adafe324f6f5_1.goals ≠ [] ∧
      (∀ g ∈ check_adafe324f6f5_1.goals, e.supported g = true) ∧
      (∀ s, check_adafe324f6f5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_adafe324f6f5_1.background = some s → e.identified s = true) :=
  linked_iff check_adafe324f6f5_1 e
set_option maxRecDepth 4096 in
example : tests check_adafe324f6f5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第一条（节选）　为全面、客观、系统地记述本行政区域地情，科学地积累、保存与开发、利用地方文献，依据国务院《地方志工作条例》，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aae3b2e48026_1 : Rule :=
  ⟨["全面、客观、系统地记述本行政区域地情", "科学地积累、保存与开发、利用地方文献"], some "依据国务院《地方志工作条例》", some "结合四川省实际"⟩
theorem rule_aae3b2e48026_1 (e : Review) :
    linked check_aae3b2e48026_1 e = true ↔ e.sameVersion = true ∧ check_aae3b2e48026_1.goals ≠ [] ∧
      (∀ g ∈ check_aae3b2e48026_1.goals, e.supported g = true) ∧
      (∀ s, check_aae3b2e48026_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aae3b2e48026_1.background = some s → e.identified s = true) :=
  linked_iff check_aae3b2e48026_1 e
set_option maxRecDepth 4096 in
example : tests check_aae3b2e48026_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第一条（节选）　为发展城市园林绿化事业，改善生态环境，美化生活环境，适应公众游憩需要，增进人民身心健康，根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》等法律、法规，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_69c6da57150c_1 : Rule :=
  ⟨["发展城市园林绿化事业", "改善生态环境", "美化生活环境", "适应公众游憩需要", "增进人民身心健康"], some "根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》等法律、法规", some "结合四川实际"⟩
theorem rule_69c6da57150c_1 (e : Review) :
    linked check_69c6da57150c_1 e = true ↔ e.sameVersion = true ∧ check_69c6da57150c_1.goals ≠ [] ∧
      (∀ g ∈ check_69c6da57150c_1.goals, e.supported g = true) ∧
      (∀ s, check_69c6da57150c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_69c6da57150c_1.background = some s → e.identified s = true) :=
  linked_iff check_69c6da57150c_1 e
set_option maxRecDepth 4096 in
example : tests check_69c6da57150c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第一条（节选）　为了规范市辖区、不设区的市人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的组织和工作制度，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ea068b789041_1 : Rule :=
  ⟨["规范市辖区、不设区的市人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的组织和工作制度"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定", some "结合四川省实际"⟩
theorem rule_ea068b789041_1 (e : Review) :
    linked check_ea068b789041_1 e = true ↔ e.sameVersion = true ∧ check_ea068b789041_1.goals ≠ [] ∧
      (∀ g ∈ check_ea068b789041_1.goals, e.supported g = true) ∧
      (∀ s, check_ea068b789041_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea068b789041_1.background = some s → e.identified s = true) :=
  linked_iff check_ea068b789041_1 e
set_option maxRecDepth 4096 in
example : tests check_ea068b789041_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第一条（节选）　为了贯彻落实成渝地区双城经济圈建设战略部署，建设具有全国影响力的科技创新中心，为建设社会主义现代化四川提供科技支撑，根据《中华人民共和国科学技术进步法》等法律、行政法规，制定本条例。
制定目的与明列依据核对
-/
def check_9d06f69eb09e_1 : Rule :=
  ⟨["贯彻落实成渝地区双城经济圈建设战略部署", "建设具有全国影响力的科技创新中心", "为建设社会主义现代化四川提供科技支撑"], some "根据《中华人民共和国科学技术进步法》等法律、行政法规", none⟩
theorem rule_9d06f69eb09e_1 (e : Review) :
    linked check_9d06f69eb09e_1 e = true ↔ e.sameVersion = true ∧ check_9d06f69eb09e_1.goals ≠ [] ∧
      (∀ g ∈ check_9d06f69eb09e_1.goals, e.supported g = true) ∧
      (∀ s, check_9d06f69eb09e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d06f69eb09e_1.background = some s → e.identified s = true) :=
  linked_iff check_9d06f69eb09e_1 e
set_option maxRecDepth 4096 in
example : tests check_9d06f69eb09e_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第一条（节选）　为了铸牢中华民族共同体意识，巩固中华民族多元一体格局，加强中华民族共同体建设，推进新时代民族团结进步事业高质量发展，根据宪法和有关法律法规，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3442ad3a94db_1 : Rule :=
  ⟨["铸牢中华民族共同体意识", "巩固中华民族多元一体格局", "加强中华民族共同体建设", "推进新时代民族团结进步事业高质量发展"], some "根据宪法和有关法律法规", some "结合四川省实际"⟩
theorem rule_3442ad3a94db_1 (e : Review) :
    linked check_3442ad3a94db_1 e = true ↔ e.sameVersion = true ∧ check_3442ad3a94db_1.goals ≠ [] ∧
      (∀ g ∈ check_3442ad3a94db_1.goals, e.supported g = true) ∧
      (∀ s, check_3442ad3a94db_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3442ad3a94db_1.background = some s → e.identified s = true) :=
  linked_iff check_3442ad3a94db_1 e
set_option maxRecDepth 4096 in
example : tests check_3442ad3a94db_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第一条（节选）　为规范四川省民族自治地方自治条例和单行条例的报批程序，根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》相关规定，结合四川省民族自治地方实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_b079fe003397_1 : Rule :=
  ⟨["规范四川省民族自治地方自治条例和单行条例的报批程序"], some "根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》相关规定", some "结合四川省民族自治地方实际"⟩
theorem rule_b079fe003397_1 (e : Review) :
    linked check_b079fe003397_1 e = true ↔ e.sameVersion = true ∧ check_b079fe003397_1.goals ≠ [] ∧
      (∀ g ∈ check_b079fe003397_1.goals, e.supported g = true) ∧
      (∀ s, check_b079fe003397_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b079fe003397_1.background = some s → e.identified s = true) :=
  linked_iff check_b079fe003397_1 e
set_option maxRecDepth 4096 in
example : tests check_b079fe003397_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第一条（节选）　为保障民用航空器在民用机场净空区域内的运行安全，根据《中华人民共和国民用航空法》、《中华人民共和国城市规划法》、《中华人民共和国大气污染防治法》、《中华人民共和国无线电管理条例》等有关法律法规，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1547c0c6a78f_1 : Rule :=
  ⟨["保障民用航空器在民用机场净空区域内的运行安全"], some "根据《中华人民共和国民用航空法》、《中华人民共和国城市规划法》、《中华人民共和国大气污染防治法》、《中华人民共和国无线电管理条例》等有关法律法规", some "结合四川实际"⟩
theorem rule_1547c0c6a78f_1 (e : Review) :
    linked check_1547c0c6a78f_1 e = true ↔ e.sameVersion = true ∧ check_1547c0c6a78f_1.goals ≠ [] ∧
      (∀ g ∈ check_1547c0c6a78f_1.goals, e.supported g = true) ∧
      (∀ s, check_1547c0c6a78f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1547c0c6a78f_1.background = some s → e.identified s = true) :=
  linked_iff check_1547c0c6a78f_1 e
set_option maxRecDepth 4096 in
example : tests check_1547c0c6a78f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第一条（节选）　为了加强泸沽湖的保护和管理，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》、国务院《风景名胜区条例》等法律、行政法规和国家关于自然保护地管理的相关规定，结合泸沽湖实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1c156a77d699_1 : Rule :=
  ⟨["加强泸沽湖的保护和管理", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》、国务院《风景名胜区条例》等法律、行政法规和国家关于自然保护地管理的相关规定", some "结合泸沽湖实际"⟩
theorem rule_1c156a77d699_1 (e : Review) :
    linked check_1c156a77d699_1 e = true ↔ e.sameVersion = true ∧ check_1c156a77d699_1.goals ≠ [] ∧
      (∀ g ∈ check_1c156a77d699_1.goals, e.supported g = true) ∧
      (∀ s, check_1c156a77d699_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1c156a77d699_1.background = some s → e.identified s = true) :=
  linked_iff check_1c156a77d699_1 e
set_option maxRecDepth 4096 in
example : tests check_1c156a77d699_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第一条（节选）　为了保护公民、法人和其他组织的合法权益，保障司法、行政执法公正进行，规范涉案财物价格鉴证行为，根据《中华人民共和国价格法》等法律法规，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c5d6f5f885ee_1 : Rule :=
  ⟨["保护公民、法人和其他组织的合法权益", "保障司法、行政执法公正进行", "规范涉案财物价格鉴证行为"], some "根据《中华人民共和国价格法》等法律法规", some "结合四川实际"⟩
theorem rule_c5d6f5f885ee_1 (e : Review) :
    linked check_c5d6f5f885ee_1 e = true ↔ e.sameVersion = true ∧ check_c5d6f5f885ee_1.goals ≠ [] ∧
      (∀ g ∈ check_c5d6f5f885ee_1.goals, e.supported g = true) ∧
      (∀ s, check_c5d6f5f885ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c5d6f5f885ee_1.background = some s → e.identified s = true) :=
  linked_iff check_c5d6f5f885ee_1 e
set_option maxRecDepth 4096 in
example : tests check_c5d6f5f885ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第一条（节选）　为绿化四川，改善自然生态环境，建设长江上游生态屏障，促进社会主义物质文明和精神文明建设，根据《中华人民共和国森林法》等法律、法规的规定，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1da57659e7a6_1 : Rule :=
  ⟨["绿化四川", "改善自然生态环境", "建设长江上游生态屏障", "促进社会主义物质文明和精神文明建设"], some "根据《中华人民共和国森林法》等法律、法规的规定", some "结合四川实际"⟩
theorem rule_1da57659e7a6_1 (e : Review) :
    linked check_1da57659e7a6_1 e = true ↔ e.sameVersion = true ∧ check_1da57659e7a6_1.goals ≠ [] ∧
      (∀ g ∈ check_1da57659e7a6_1.goals, e.supported g = true) ∧
      (∀ s, check_1da57659e7a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1da57659e7a6_1.background = some s → e.identified s = true) :=
  linked_iff check_1da57659e7a6_1 e
set_option maxRecDepth 4096 in
example : tests check_1da57659e7a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，有利于生产、贸易和科学技术的发展，保护消费者、生产者和经营者的合法权益，根据《中华人民共和国计量法》等有关法律、法规的规定，结合四川实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1cb93e0d50bb_1 : Rule :=
  ⟨["加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", "有利于生产、贸易和科学技术的发展", "保护消费者、生产者和经营者的合法权益"], some "根据《中华人民共和国计量法》等有关法律、法规的规定", some "结合四川实际"⟩
theorem rule_1cb93e0d50bb_1 (e : Review) :
    linked check_1cb93e0d50bb_1 e = true ↔ e.sameVersion = true ∧ check_1cb93e0d50bb_1.goals ≠ [] ∧
      (∀ g ∈ check_1cb93e0d50bb_1.goals, e.supported g = true) ∧
      (∀ s, check_1cb93e0d50bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1cb93e0d50bb_1.background = some s → e.identified s = true) :=
  linked_iff check_1cb93e0d50bb_1 e
set_option maxRecDepth 4096 in
example : tests check_1cb93e0d50bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第一条（节选）　为了加强高标准农田建设管理，全力提升耕地质量，提高粮食综合生产能力，保障粮食稳定安全供给，根据《中华人民共和国土地管理法》、《中华人民共和国粮食安全保障法》和国务院《中华人民共和国土地管理法实施条例》、《基本农田保护条例》等法律、行政法规，结合四川省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fb28649ae4bb_1 : Rule :=
  ⟨["加强高标准农田建设管理", "全力提升耕地质量", "提高粮食综合生产能力", "保障粮食稳定安全供给"], some "根据《中华人民共和国土地管理法》、《中华人民共和国粮食安全保障法》和国务院《中华人民共和国土地管理法实施条例》、《基本农田保护条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_fb28649ae4bb_1 (e : Review) :
    linked check_fb28649ae4bb_1 e = true ↔ e.sameVersion = true ∧ check_fb28649ae4bb_1.goals ≠ [] ∧
      (∀ g ∈ check_fb28649ae4bb_1.goals, e.supported g = true) ∧
      (∀ s, check_fb28649ae4bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fb28649ae4bb_1.background = some s → e.identified s = true) :=
  linked_iff check_fb28649ae4bb_1 e
set_option maxRecDepth 4096 in
example : tests check_fb28649ae4bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
