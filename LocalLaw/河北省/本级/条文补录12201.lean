import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第一条（节选）　为了推进和保障中国（河北）自由贸易试验区建设和发展，根据《中华人民共和国外商投资法》《优化营商环境条例》等法律、行政法规和国务院批准的《中国（河北）自由贸易试验区总体方案》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_655c23a0381a_1 : Rule :=
  ⟨["推进和保障中国（河北）自由贸易试验区建设和发展"], some "根据《中华人民共和国外商投资法》《优化营商环境条例》等法律、行政法规和国务院批准的《中国（河北）自由贸易试验区总体方案》", some "结合本省实际"⟩
theorem rule_655c23a0381a_1 (e : Review) :
    linked check_655c23a0381a_1 e = true ↔ e.sameVersion = true ∧ check_655c23a0381a_1.goals ≠ [] ∧
      (∀ g ∈ check_655c23a0381a_1.goals, e.supported g = true) ∧
      (∀ s, check_655c23a0381a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_655c23a0381a_1.background = some s → e.identified s = true) :=
  linked_iff check_655c23a0381a_1 e
set_option maxRecDepth 4096 in
example : tests check_655c23a0381a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第一条（节选）　为了加强对承德避暑山庄及周围寺庙的保护和管理，根据《中华人民共和国文物保护法》及有关法律法规，结合承德避暑山庄及周围寺庙实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_110a8015eabd_1 : Rule :=
  ⟨["加强对承德避暑山庄及周围寺庙的保护和管理"], some "根据《中华人民共和国文物保护法》及有关法律法规", some "结合承德避暑山庄及周围寺庙实际"⟩
theorem rule_110a8015eabd_1 (e : Review) :
    linked check_110a8015eabd_1 e = true ↔ e.sameVersion = true ∧ check_110a8015eabd_1.goals ≠ [] ∧
      (∀ g ∈ check_110a8015eabd_1.goals, e.supported g = true) ∧
      (∀ s, check_110a8015eabd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_110a8015eabd_1.background = some s → e.identified s = true) :=
  linked_iff check_110a8015eabd_1 e
set_option maxRecDepth 4096 in
example : tests check_110a8015eabd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第一条（节选）　为了保护和改善乡村环境，推进宜居乡村建设，倡导文明健康的生产生活方式，促进经济社会可持续发展,根据《中华人民共和国环境保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7b6cd4d00a7e_1 : Rule :=
  ⟨["保护和改善乡村环境", "推进宜居乡村建设", "倡导文明健康的生产生活方式", "促进经济社会可持续发展"], some "根据《中华人民共和国环境保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7b6cd4d00a7e_1 (e : Review) :
    linked check_7b6cd4d00a7e_1 e = true ↔ e.sameVersion = true ∧ check_7b6cd4d00a7e_1.goals ≠ [] ∧
      (∀ g ∈ check_7b6cd4d00a7e_1.goals, e.supported g = true) ∧
      (∀ s, check_7b6cd4d00a7e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7b6cd4d00a7e_1.background = some s → e.identified s = true) :=
  linked_iff check_7b6cd4d00a7e_1 e
set_option maxRecDepth 4096 in
example : tests check_7b6cd4d00a7e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第一条（节选）　为了加强基层政权和民主法治建设，根据《中华人民共和国宪法》（以下简称《宪法》）和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称《地方组织法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称《代表法》）等有关法律的规定，结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_adb475454362_1 : Rule :=
  ⟨["加强基层政权和民主法治建设"], some "根据《中华人民共和国宪法》（以下简称《宪法》）和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称《地方组织法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称《代表法》）等有关法律的规定", some "结合我省实际"⟩
theorem rule_adb475454362_1 (e : Review) :
    linked check_adb475454362_1 e = true ↔ e.sameVersion = true ∧ check_adb475454362_1.goals ≠ [] ∧
      (∀ g ∈ check_adb475454362_1.goals, e.supported g = true) ∧
      (∀ s, check_adb475454362_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_adb475454362_1.background = some s → e.identified s = true) :=
  linked_iff check_adb475454362_1 e
set_option maxRecDepth 4096 in
example : tests check_adb475454362_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第一条（节选）　为了保障省人民代表大会常务委员会（以下简称“常务委员会”）依法行使任免权，规范人事任免工作，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国监察法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等法律以及全国人民代表大会常务委员会的有关决定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_ed6cacded8fd_1 : Rule :=
  ⟨["保障省人民代表大会常务委员会（以下简称“常务委员会”）依法行使任免权", "规范人事任免工作"], some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国监察法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等法律以及全国人民代表大会常务委员会的有关决定", some "结合本省实际"⟩
theorem rule_ed6cacded8fd_1 (e : Review) :
    linked check_ed6cacded8fd_1 e = true ↔ e.sameVersion = true ∧ check_ed6cacded8fd_1.goals ≠ [] ∧
      (∀ g ∈ check_ed6cacded8fd_1.goals, e.supported g = true) ∧
      (∀ s, check_ed6cacded8fd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ed6cacded8fd_1.background = some s → e.identified s = true) :=
  linked_iff check_ed6cacded8fd_1 e
set_option maxRecDepth 4096 in
example : tests check_ed6cacded8fd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第一条（节选）　为了规范本省地方立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》的有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_acb76ce5812d_1 : Rule :=
  ⟨["规范本省地方立法活动", "健全立法制度", "提高立法质量", "发挥立法的引领和推动作用"], some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》的有关规定", some "结合本省实际"⟩
theorem rule_acb76ce5812d_1 (e : Review) :
    linked check_acb76ce5812d_1 e = true ↔ e.sameVersion = true ∧ check_acb76ce5812d_1.goals ≠ [] ∧
      (∀ g ∈ check_acb76ce5812d_1.goals, e.supported g = true) ∧
      (∀ s, check_acb76ce5812d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_acb76ce5812d_1.background = some s → e.identified s = true) :=
  linked_iff check_acb76ce5812d_1 e
set_option maxRecDepth 4096 in
example : tests check_acb76ce5812d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第一条（节选）　为了对基本农田实行特殊保护，促进农业生产和社会经济的可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国农业法》和国务院《基本农田保护条例》等法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_701435618c7e_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》、《中华人民共和国农业法》和国务院《基本农田保护条例》等法律法规", some "结合本省实际"⟩
theorem rule_701435618c7e_1 (e : Review) :
    linked check_701435618c7e_1 e = true ↔ e.sameVersion = true ∧ check_701435618c7e_1.goals ≠ [] ∧
      (∀ g ∈ check_701435618c7e_1.goals, e.supported g = true) ∧
      (∀ s, check_701435618c7e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_701435618c7e_1.background = some s → e.identified s = true) :=
  linked_iff check_701435618c7e_1 e
set_option maxRecDepth 4096 in
example : tests check_701435618c7e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第一条（节选）　为了保护好、传承好、利用好大运河文化遗产，弘扬中华优秀传统文化，坚定文化自信，凝聚民族精神，传承人类文明，促进大运河沿线经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等有关法律、行政法规和国家相关规划纲要的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c9a2d7f9d701_1 : Rule :=
  ⟨["保护好、传承好、利用好大运河文化遗产", "弘扬中华优秀传统文化", "坚定文化自信", "凝聚民族精神", "传承人类文明", "促进大运河沿线经济社会高质量发展"], some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等有关法律、行政法规和国家相关规划纲要的规定", some "结合本省实际"⟩
theorem rule_c9a2d7f9d701_1 (e : Review) :
    linked check_c9a2d7f9d701_1 e = true ↔ e.sameVersion = true ∧ check_c9a2d7f9d701_1.goals ≠ [] ∧
      (∀ g ∈ check_c9a2d7f9d701_1.goals, e.supported g = true) ∧
      (∀ s, check_c9a2d7f9d701_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c9a2d7f9d701_1.background = some s → e.identified s = true) :=
  linked_iff check_c9a2d7f9d701_1 e
set_option maxRecDepth 4096 in
example : tests check_c9a2d7f9d701_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和《宗教事务条例》等行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_111af4b3a8ea_1 : Rule :=
  ⟨["保障公民宗教信仰自由", "维护宗教和睦与社会和谐", "规范宗教事务管理", "提高宗教工作法治化水平"], some "根据宪法、有关法律和《宗教事务条例》等行政法规的规定", some "结合本省实际"⟩
theorem rule_111af4b3a8ea_1 (e : Review) :
    linked check_111af4b3a8ea_1 e = true ↔ e.sameVersion = true ∧ check_111af4b3a8ea_1.goals ≠ [] ∧
      (∀ g ∈ check_111af4b3a8ea_1.goals, e.supported g = true) ∧
      (∀ s, check_111af4b3a8ea_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_111af4b3a8ea_1.background = some s → e.identified s = true) :=
  linked_iff check_111af4b3a8ea_1 e
set_option maxRecDepth 4096 in
example : tests check_111af4b3a8ea_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第一条（节选）　为实施《中华人民共和国义务教育法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_f9114d1f9da8_1 : Rule :=
  ⟨["实施《中华人民共和国义务教育法》"], none, some "结合本省实际"⟩
theorem rule_f9114d1f9da8_1 (e : Review) :
    linked check_f9114d1f9da8_1 e = true ↔ e.sameVersion = true ∧ check_f9114d1f9da8_1.goals ≠ [] ∧
      (∀ g ∈ check_f9114d1f9da8_1.goals, e.supported g = true) ∧
      (∀ s, check_f9114d1f9da8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9114d1f9da8_1.background = some s → e.identified s = true) :=
  linked_iff check_f9114d1f9da8_1 e
set_option maxRecDepth 4096 in
example : tests check_f9114d1f9da8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第一条（节选）　为贯彻实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法），保证本省各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_ba99343dfed8_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）", "保证本省各级人民代表大会代表依法行使代表职权", "履行代表义务", "发挥代表作用"], none, some "结合本省实际"⟩
theorem rule_ba99343dfed8_1 (e : Review) :
    linked check_ba99343dfed8_1 e = true ↔ e.sameVersion = true ∧ check_ba99343dfed8_1.goals ≠ [] ∧
      (∀ g ∈ check_ba99343dfed8_1.goals, e.supported g = true) ∧
      (∀ s, check_ba99343dfed8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ba99343dfed8_1.background = some s → e.identified s = true) :=
  linked_iff check_ba99343dfed8_1 e
set_option maxRecDepth 4096 in
example : tests check_ba99343dfed8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会依法行使监督职权，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律规定，制定本办法。
制定目的与明列依据核对
-/
def check_8d5e0ad5b425_1 : Rule :=
  ⟨["保障本省各级人民代表大会常务委员会依法行使监督职权"], some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律规定", none⟩
theorem rule_8d5e0ad5b425_1 (e : Review) :
    linked check_8d5e0ad5b425_1 e = true ↔ e.sameVersion = true ∧ check_8d5e0ad5b425_1.goals ≠ [] ∧
      (∀ g ∈ check_8d5e0ad5b425_1.goals, e.supported g = true) ∧
      (∀ s, check_8d5e0ad5b425_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d5e0ad5b425_1.background = some s → e.identified s = true) :=
  linked_iff check_8d5e0ad5b425_1 e
set_option maxRecDepth 4096 in
example : tests check_8d5e0ad5b425_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_a3679e52960b_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本省实际"⟩
theorem rule_a3679e52960b_1 (e : Review) :
    linked check_a3679e52960b_1 e = true ↔ e.sameVersion = true ∧ check_a3679e52960b_1.goals ≠ [] ∧
      (∀ g ∈ check_a3679e52960b_1.goals, e.supported g = true) ∧
      (∀ s, check_a3679e52960b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3679e52960b_1.background = some s → e.identified s = true) :=
  linked_iff check_a3679e52960b_1 e
set_option maxRecDepth 4096 in
example : tests check_a3679e52960b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第一条（节选）　为贯彻实施《中华人民共和国民族区域自治法》、《国务院实施〈中华人民共和国民族区域自治法〉若干规定》，加快自治县经济社会发展，促进各民族的团结和共同繁荣发展，结合本省实际，制定本规定。
制定目的与本地前提核对
-/
def check_5756c71ddf44_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国民族区域自治法》、《国务院实施〈中华人民共和国民族区域自治法〉若干规定》", "加快自治县经济社会发展", "促进各民族的团结和共同繁荣发展"], none, some "结合本省实际"⟩
theorem rule_5756c71ddf44_1 (e : Review) :
    linked check_5756c71ddf44_1 e = true ↔ e.sameVersion = true ∧ check_5756c71ddf44_1.goals ≠ [] ∧
      (∀ g ∈ check_5756c71ddf44_1.goals, e.supported g = true) ∧
      (∀ s, check_5756c71ddf44_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5756c71ddf44_1.background = some s → e.identified s = true) :=
  linked_iff check_5756c71ddf44_1 e
set_option maxRecDepth 4096 in
example : tests check_5756c71ddf44_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第一条（节选）　为了实施《中华人民共和国集会游行示威法》，保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，结合本省实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_899137d7a792_1 : Rule :=
  ⟨["实施《中华人民共和国集会游行示威法》", "保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序"], none, some "结合本省实际情况"⟩
theorem rule_899137d7a792_1 (e : Review) :
    linked check_899137d7a792_1 e = true ↔ e.sameVersion = true ∧ check_899137d7a792_1.goals ≠ [] ∧
      (∀ g ∈ check_899137d7a792_1.goals, e.supported g = true) ∧
      (∀ s, check_899137d7a792_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_899137d7a792_1.background = some s → e.identified s = true) :=
  linked_iff check_899137d7a792_1 e
set_option maxRecDepth 4096 in
example : tests check_899137d7a792_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第一条（节选）　为了建立健全京津冀社会保障卡一卡通服务管理体系，提升公共服务便民化水平，推进京津冀公共服务共建共享，推动京津冀协同发展走深走实，根据国家有关规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_e02e09e1c7c2_1 : Rule :=
  ⟨["建立健全京津冀社会保障卡一卡通服务管理体系", "提升公共服务便民化水平", "推进京津冀公共服务共建共享", "推动京津冀协同发展走深走实"], some "根据国家有关规定", some "结合本省实际"⟩
theorem rule_e02e09e1c7c2_1 (e : Review) :
    linked check_e02e09e1c7c2_1 e = true ↔ e.sameVersion = true ∧ check_e02e09e1c7c2_1.goals ≠ [] ∧
      (∀ g ∈ check_e02e09e1c7c2_1.goals, e.supported g = true) ∧
      (∀ s, check_e02e09e1c7c2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e02e09e1c7c2_1.background = some s → e.identified s = true) :=
  linked_iff check_e02e09e1c7c2_1 e
set_option maxRecDepth 4096 in
example : tests check_e02e09e1c7c2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第一条（节选）　为规范新闻工作管理，维护新闻活动秩序，促进新闻事业健康发展，根据宪法和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8a75f6250797_1 : Rule :=
  ⟨["规范新闻工作管理", "维护新闻活动秩序", "促进新闻事业健康发展"], some "根据宪法和有关法律、法规", some "结合本省实际"⟩
theorem rule_8a75f6250797_1 (e : Review) :
    linked check_8a75f6250797_1 e = true ↔ e.sameVersion = true ∧ check_8a75f6250797_1.goals ≠ [] ∧
      (∀ g ∈ check_8a75f6250797_1.goals, e.supported g = true) ∧
      (∀ s, check_8a75f6250797_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8a75f6250797_1.background = some s → e.identified s = true) :=
  linked_iff check_8a75f6250797_1 e
set_option maxRecDepth 4096 in
example : tests check_8a75f6250797_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第一条（节选）　为了保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_78aeaaba71f9_1 : Rule :=
  ⟨["保障母亲和婴儿健康", "提高出生人口素质"], some "根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）和有关法律、法规", some "结合本省实际"⟩
theorem rule_78aeaaba71f9_1 (e : Review) :
    linked check_78aeaaba71f9_1 e = true ↔ e.sameVersion = true ∧ check_78aeaaba71f9_1.goals ≠ [] ∧
      (∀ g ∈ check_78aeaaba71f9_1.goals, e.supported g = true) ∧
      (∀ s, check_78aeaaba71f9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78aeaaba71f9_1.background = some s → e.identified s = true) :=
  linked_iff check_78aeaaba71f9_1 e
set_option maxRecDepth 4096 in
example : tests check_78aeaaba71f9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第一条（节选）　为尊重少数民族风俗习惯，加强对清真食品的管理，发展少数民族经济，维护民族团结，根据宪法和国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_68f1d18be020_1 : Rule :=
  ⟨["尊重少数民族风俗习惯", "加强对清真食品的管理", "发展少数民族经济", "维护民族团结"], some "根据宪法和国家有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_68f1d18be020_1 (e : Review) :
    linked check_68f1d18be020_1 e = true ↔ e.sameVersion = true ∧ check_68f1d18be020_1.goals ≠ [] ∧
      (∀ g ∈ check_68f1d18be020_1.goals, e.supported g = true) ∧
      (∀ s, check_68f1d18be020_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_68f1d18be020_1.background = some s → e.identified s = true) :=
  linked_iff check_68f1d18be020_1 e
set_option maxRecDepth 4096 in
example : tests check_68f1d18be020_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第一条（节选）　为了实施科教兴冀战略，加强科学技术普及（以下简称科普）工作，推动科学技术进步，建设经济强省，根据《中华人民共和国宪法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a84fe293e96d_1 : Rule :=
  ⟨["实施科教兴冀战略", "加强科学技术普及（以下简称科普）工作", "推动科学技术进步", "建设经济强省"], some "根据《中华人民共和国宪法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_a84fe293e96d_1 (e : Review) :
    linked check_a84fe293e96d_1 e = true ↔ e.sameVersion = true ∧ check_a84fe293e96d_1.goals ≠ [] ∧
      (∀ g ∈ check_a84fe293e96d_1.goals, e.supported g = true) ∧
      (∀ s, check_a84fe293e96d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a84fe293e96d_1.background = some s → e.identified s = true) :=
  linked_iff check_a84fe293e96d_1 e
set_option maxRecDepth 4096 in
example : tests check_a84fe293e96d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第一条（节选）　为了推进全社会节约能源（以下简称节能），提高能源利用效率，保护和改善环境，实现绿色低碳可持续发展，根据《中华人民共和国节约能源法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4c37fd95da13_1 : Rule :=
  ⟨["推进全社会节约能源（以下简称节能）", "提高能源利用效率", "保护和改善环境", "实现绿色低碳可持续发展"], some "根据《中华人民共和国节约能源法》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_4c37fd95da13_1 (e : Review) :
    linked check_4c37fd95da13_1 e = true ↔ e.sameVersion = true ∧ check_4c37fd95da13_1.goals ≠ [] ∧
      (∀ g ∈ check_4c37fd95da13_1.goals, e.supported g = true) ∧
      (∀ s, check_4c37fd95da13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4c37fd95da13_1.background = some s → e.identified s = true) :=
  linked_iff check_4c37fd95da13_1 e
set_option maxRecDepth 4096 in
example : tests check_4c37fd95da13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第一条（节选）　为了加强对政府预算的审查监督，规范预算行为，强化预算约束，提高预算绩效，保障经济社会高质量发展，根据《中华人民共和国预算法》（以下简称预算法）、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7de628630cf4_1 : Rule :=
  ⟨["加强对政府预算的审查监督", "规范预算行为", "强化预算约束", "提高预算绩效", "保障经济社会高质量发展"], some "根据《中华人民共和国预算法》（以下简称预算法）、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_7de628630cf4_1 (e : Review) :
    linked check_7de628630cf4_1 e = true ↔ e.sameVersion = true ∧ check_7de628630cf4_1.goals ≠ [] ∧
      (∀ g ∈ check_7de628630cf4_1.goals, e.supported g = true) ∧
      (∀ s, check_7de628630cf4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7de628630cf4_1.background = some s → e.identified s = true) :=
  linked_iff check_7de628630cf4_1 e
set_option maxRecDepth 4096 in
example : tests check_7de628630cf4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第一条（节选）　为了加强风景名胜区管理，有效保护和合理利用风景名胜资源，根据《中华人民共和国城乡规划法》、国务院《风景名胜区条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f177ee929501_1 : Rule :=
  ⟨["加强风景名胜区管理", "有效保护和合理利用风景名胜资源"], some "根据《中华人民共和国城乡规划法》、国务院《风景名胜区条例》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_f177ee929501_1 (e : Review) :
    linked check_f177ee929501_1 e = true ↔ e.sameVersion = true ∧ check_f177ee929501_1.goals ≠ [] ∧
      (∀ g ∈ check_f177ee929501_1.goals, e.supported g = true) ∧
      (∀ s, check_f177ee929501_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f177ee929501_1.background = some s → e.identified s = true) :=
  linked_iff check_f177ee929501_1 e
set_option maxRecDepth 4096 in
example : tests check_f177ee929501_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第一条（节选）　为消除碘缺乏危害，保护公民健康，根据国务院颁布的《食盐加碘消除碘缺乏危害管理条例》和其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_47ccbc2a936c_1 : Rule :=
  ⟨["消除碘缺乏危害", "保护公民健康"], some "根据国务院颁布的《食盐加碘消除碘缺乏危害管理条例》和其他有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_47ccbc2a936c_1 (e : Review) :
    linked check_47ccbc2a936c_1 e = true ↔ e.sameVersion = true ∧ check_47ccbc2a936c_1.goals ≠ [] ∧
      (∀ g ∈ check_47ccbc2a936c_1.goals, e.supported g = true) ∧
      (∀ s, check_47ccbc2a936c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_47ccbc2a936c_1.background = some s → e.identified s = true) :=
  linked_iff check_47ccbc2a936c_1 e
set_option maxRecDepth 4096 in
example : tests check_47ccbc2a936c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第一条（节选）　为了深入推进京津冀协同发展，有序承接北京非首都功能疏解，把河北雄安新区（以下简称雄安新区）建设成为北京非首都功能疏解集中承载地、高质量高水平社会主义现代化城市，根据《中共中央国务院关于支持河北雄安新区全面深化改革和扩大开放的指导意见》《河北雄安新区规划纲要》《河北雄安新区总体规划（2018---2035年）》和法律、行政法规以及国家有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c3cbbfd622d8_1 : Rule :=
  ⟨["深入推进京津冀协同发展", "有序承接北京非首都功能疏解", "把河北雄安新区（以下简称雄安新区）建设成为北京非首都功能疏解集中承载地、高质量高水平社会主义现代化城市"], some "根据《中共中央国务院关于支持河北雄安新区全面深化改革和扩大开放的指导意见》《河北雄安新区规划纲要》《河北雄安新区总体规划（2018---2035年）》和法律、行政法规以及国家有关规定", some "结合本省实际"⟩
theorem rule_c3cbbfd622d8_1 (e : Review) :
    linked check_c3cbbfd622d8_1 e = true ↔ e.sameVersion = true ∧ check_c3cbbfd622d8_1.goals ≠ [] ∧
      (∀ g ∈ check_c3cbbfd622d8_1.goals, e.supported g = true) ∧
      (∀ s, check_c3cbbfd622d8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c3cbbfd622d8_1.background = some s → e.identified s = true) :=
  linked_iff check_c3cbbfd622d8_1 e
set_option maxRecDepth 4096 in
example : tests check_c3cbbfd622d8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
