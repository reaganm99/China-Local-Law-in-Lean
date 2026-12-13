import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第一条（节选）　为了深入贯彻落实党中央关于加强“四个机关”建设的部署要求，保证省人大常委会组成人员依法履行职责，打造政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的人大工作队伍，依据宪法、法律和法规的有关规定，制定本守则。
制定目的与明列依据核对
-/
def check_f9c75906eda6_1 : Rule :=
  ⟨["深入贯彻落实党中央关于加强“四个机关”建设的部署要求", "保证省人大常委会组成人员依法履行职责", "打造政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的人大工作队伍"], some "依据宪法、法律和法规的有关规定", none⟩
theorem rule_f9c75906eda6_1 (e : Review) :
    linked check_f9c75906eda6_1 e = true ↔ e.sameVersion = true ∧ check_f9c75906eda6_1.goals ≠ [] ∧
      (∀ g ∈ check_f9c75906eda6_1.goals, e.supported g = true) ∧
      (∀ s, check_f9c75906eda6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9c75906eda6_1.background = some s → e.identified s = true) :=
  linked_iff check_f9c75906eda6_1 e
set_option maxRecDepth 4096 in
example : tests check_f9c75906eda6_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第一条（节选）　为保障吉林省人民代表大会专门委员会依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《吉林省人民代表大会议事规则》等有关法律、法规，结合工作实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3f7a809d3a08_1 : Rule :=
  ⟨["保障吉林省人民代表大会专门委员会依法履行职责"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《吉林省人民代表大会议事规则》等有关法律、法规", some "结合工作实际"⟩
theorem rule_3f7a809d3a08_1 (e : Review) :
    linked check_3f7a809d3a08_1 e = true ↔ e.sameVersion = true ∧ check_3f7a809d3a08_1.goals ≠ [] ∧
      (∀ g ∈ check_3f7a809d3a08_1.goals, e.supported g = true) ∧
      (∀ s, check_3f7a809d3a08_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f7a809d3a08_1.background = some s → e.identified s = true) :=
  linked_iff check_3f7a809d3a08_1 e
set_option maxRecDepth 4096 in
example : tests check_3f7a809d3a08_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第一条（节选）　为了保障省人民代表大会常务委员会主任会议依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《吉林省人民代表大会常务委员会议事规则》等法律、法规，结合工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_896b435b3e96_1 : Rule :=
  ⟨["保障省人民代表大会常务委员会主任会议依法履行职责"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《吉林省人民代表大会常务委员会议事规则》等法律、法规", some "结合工作实际"⟩
theorem rule_896b435b3e96_1 (e : Review) :
    linked check_896b435b3e96_1 e = true ↔ e.sameVersion = true ∧ check_896b435b3e96_1.goals ≠ [] ∧
      (∀ g ∈ check_896b435b3e96_1.goals, e.supported g = true) ∧
      (∀ s, check_896b435b3e96_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_896b435b3e96_1.background = some s → e.identified s = true) :=
  linked_iff check_896b435b3e96_1 e
set_option maxRecDepth 4096 in
example : tests check_896b435b3e96_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第一条（节选）　为保障和规范吉林省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》的有关规定，结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9dd387639822_1 : Rule :=
  ⟨["保障和规范吉林省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》的有关规定", some "结合我省实际"⟩
theorem rule_9dd387639822_1 (e : Review) :
    linked check_9dd387639822_1 e = true ↔ e.sameVersion = true ∧ check_9dd387639822_1.goals ≠ [] ∧
      (∀ g ∈ check_9dd387639822_1.goals, e.supported g = true) ∧
      (∀ s, check_9dd387639822_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9dd387639822_1.background = some s → e.identified s = true) :=
  linked_iff check_9dd387639822_1 e
set_option maxRecDepth 4096 in
example : tests check_9dd387639822_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第一条（节选）　为了规范农村土地承包经营管理，保障承包经营者依法取得的土地承包经营权和发包方的合法权益，稳定和完善以家庭承包经营为基础、统分结合的双层经营体制，促进农村经济发展，依据《中华人民共和国农村土地承包法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a225ee1f527c_1 : Rule :=
  ⟨["规范农村土地承包经营管理", "保障承包经营者依法取得的土地承包经营权和发包方的合法权益", "稳定和完善以家庭承包经营为基础、统分结合的双层经营体制", "促进农村经济发展"], some "依据《中华人民共和国农村土地承包法》等法律、法规的规定", some "结合本省实际"⟩
theorem rule_a225ee1f527c_1 (e : Review) :
    linked check_a225ee1f527c_1 e = true ↔ e.sameVersion = true ∧ check_a225ee1f527c_1.goals ≠ [] ∧
      (∀ g ∈ check_a225ee1f527c_1.goals, e.supported g = true) ∧
      (∀ s, check_a225ee1f527c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a225ee1f527c_1.background = some s → e.identified s = true) :=
  linked_iff check_a225ee1f527c_1 e
set_option maxRecDepth 4096 in
example : tests check_a225ee1f527c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定重大事项的职权，根据宪法和有关法律，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_f34db8474072_1 : Rule :=
  ⟨["保障本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定重大事项的职权"], some "根据宪法和有关法律", some "结合本省实际"⟩
theorem rule_f34db8474072_1 (e : Review) :
    linked check_f34db8474072_1 e = true ↔ e.sameVersion = true ∧ check_f34db8474072_1.goals ≠ [] ∧
      (∀ g ∈ check_f34db8474072_1.goals, e.supported g = true) ∧
      (∀ s, check_f34db8474072_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f34db8474072_1.background = some s → e.identified s = true) :=
  linked_iff check_f34db8474072_1 e
set_option maxRecDepth 4096 in
example : tests check_f34db8474072_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第一条（节选）　为了规范地方志的编纂、开发利用和管理，根据国务院《地方志工作条例》，结合本省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c89f8631037f_1 : Rule :=
  ⟨["规范地方志的编纂、开发利用和管理"], some "根据国务院《地方志工作条例》", some "结合本省实际情况"⟩
theorem rule_c89f8631037f_1 (e : Review) :
    linked check_c89f8631037f_1 e = true ↔ e.sameVersion = true ∧ check_c89f8631037f_1.goals ≠ [] ∧
      (∀ g ∈ check_c89f8631037f_1.goals, e.supported g = true) ∧
      (∀ s, check_c89f8631037f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c89f8631037f_1.background = some s → e.identified s = true) :=
  linked_iff check_c89f8631037f_1 e
set_option maxRecDepth 4096 in
example : tests check_c89f8631037f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国各级人民代表大会常务委员会监督法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_8c311be551e7_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国各级人民代表大会常务委员会监督法》"], none, some "结合本省实际"⟩
theorem rule_8c311be551e7_1 (e : Review) :
    linked check_8c311be551e7_1 e = true ↔ e.sameVersion = true ∧ check_8c311be551e7_1.goals ≠ [] ∧
      (∀ g ∈ check_8c311be551e7_1.goals, e.supported g = true) ∧
      (∀ s, check_8c311be551e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c311be551e7_1.background = some s → e.identified s = true) :=
  linked_iff check_8c311be551e7_1 e
set_option maxRecDepth 4096 in
example : tests check_8c311be551e7_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第一条（节选）　为实施《中华人民共和国妇女权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_f642563e0525_1 : Rule :=
  ⟨["实施《中华人民共和国妇女权益保障法》"], none, some "结合本省实际"⟩
theorem rule_f642563e0525_1 (e : Review) :
    linked check_f642563e0525_1 e = true ↔ e.sameVersion = true ∧ check_f642563e0525_1.goals ≠ [] ∧
      (∀ g ∈ check_f642563e0525_1.goals, e.supported g = true) ∧
      (∀ s, check_f642563e0525_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f642563e0525_1.background = some s → e.identified s = true) :=
  linked_iff check_f642563e0525_1 e
set_option maxRecDepth 4096 in
example : tests check_f642563e0525_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国工会法》，结合本省实际，制定本规定。
制定目的与本地前提核对
-/
def check_bef7a32f49c4_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》"], none, some "结合本省实际"⟩
theorem rule_bef7a32f49c4_1 (e : Review) :
    linked check_bef7a32f49c4_1 e = true ↔ e.sameVersion = true ∧ check_bef7a32f49c4_1.goals ≠ [] ∧
      (∀ g ∈ check_bef7a32f49c4_1.goals, e.supported g = true) ∧
      (∀ s, check_bef7a32f49c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bef7a32f49c4_1.background = some s → e.identified s = true) :=
  linked_iff check_bef7a32f49c4_1 e
set_option maxRecDepth 4096 in
example : tests check_bef7a32f49c4_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第一条（节选）　为了实施《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_cf489207f45e_1 : Rule :=
  ⟨["实施《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》"], none, some "结合本省实际"⟩
theorem rule_cf489207f45e_1 (e : Review) :
    linked check_cf489207f45e_1 e = true ↔ e.sameVersion = true ∧ check_cf489207f45e_1.goals ≠ [] ∧
      (∀ g ∈ check_cf489207f45e_1.goals, e.supported g = true) ∧
      (∀ s, check_cf489207f45e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf489207f45e_1.background = some s → e.identified s = true) :=
  linked_iff check_cf489207f45e_1 e
set_option maxRecDepth 4096 in
example : tests check_cf489207f45e_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第一条（节选）　为了实施《中华人民共和国集会游行示威法》，结合我省实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_2a25dc7ad2b1_1 : Rule :=
  ⟨["实施《中华人民共和国集会游行示威法》"], none, some "结合我省实际情况"⟩
theorem rule_2a25dc7ad2b1_1 (e : Review) :
    linked check_2a25dc7ad2b1_1 e = true ↔ e.sameVersion = true ∧ check_2a25dc7ad2b1_1.goals ≠ [] ∧
      (∀ g ∈ check_2a25dc7ad2b1_1.goals, e.supported g = true) ∧
      (∀ s, check_2a25dc7ad2b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a25dc7ad2b1_1.background = some s → e.identified s = true) :=
  linked_iff check_2a25dc7ad2b1_1 e
set_option maxRecDepth 4096 in
example : tests check_2a25dc7ad2b1_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第一条（节选）　为发展少数民族教育，依据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国教育法》和国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6fad89b6f5e2_1 : Rule :=
  ⟨["发展少数民族教育"], some "依据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国教育法》和国家有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_6fad89b6f5e2_1 (e : Review) :
    linked check_6fad89b6f5e2_1 e = true ↔ e.sameVersion = true ∧ check_6fad89b6f5e2_1.goals ≠ [] ∧
      (∀ g ∈ check_6fad89b6f5e2_1.goals, e.supported g = true) ∧
      (∀ s, check_6fad89b6f5e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6fad89b6f5e2_1.background = some s → e.identified s = true) :=
  linked_iff check_6fad89b6f5e2_1 e
set_option maxRecDepth 4096 in
example : tests check_6fad89b6f5e2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第一条（节选）　为了加强对建设工程勘察设计（以下简称勘察设计）活动的管理，规范勘察设计行为，保证勘察设计质量，保障社会公共利益、公众安全，根据有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_35b941641280_1 : Rule :=
  ⟨["加强对建设工程勘察设计（以下简称勘察设计）活动的管理", "规范勘察设计行为", "保证勘察设计质量", "保障社会公共利益、公众安全"], some "根据有关法律法规", some "结合本省实际"⟩
theorem rule_35b941641280_1 (e : Review) :
    linked check_35b941641280_1 e = true ↔ e.sameVersion = true ∧ check_35b941641280_1.goals ≠ [] ∧
      (∀ g ∈ check_35b941641280_1.goals, e.supported g = true) ∧
      (∀ s, check_35b941641280_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_35b941641280_1.background = some s → e.identified s = true) :=
  linked_iff check_35b941641280_1 e
set_option maxRecDepth 4096 in
example : tests check_35b941641280_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第一条（节选）　为了促进民族团结进步，铸牢中华民族共同体意识，推进中华民族共同体建设，推动实现中华民族伟大复兴，根据宪法、《中华人民共和国民族团结进步促进法》和有关法律，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a981f432ac65_1 : Rule :=
  ⟨["促进民族团结进步", "铸牢中华民族共同体意识", "推进中华民族共同体建设", "推动实现中华民族伟大复兴"], some "根据宪法、《中华人民共和国民族团结进步促进法》和有关法律", some "结合本省实际"⟩
theorem rule_a981f432ac65_1 (e : Review) :
    linked check_a981f432ac65_1 e = true ↔ e.sameVersion = true ∧ check_a981f432ac65_1.goals ≠ [] ∧
      (∀ g ∈ check_a981f432ac65_1.goals, e.supported g = true) ∧
      (∀ s, check_a981f432ac65_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a981f432ac65_1.background = some s → e.identified s = true) :=
  linked_iff check_a981f432ac65_1 e
set_option maxRecDepth 4096 in
example : tests check_a981f432ac65_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第一条（节选）　为了保护气象设施和气象探测环境，确保气象探测信息的代表性、准确性、连续性和可比较性，为防灾减灾、应对气候变化提供科学依据，根据《中华人民共和国气象法》、国务院《气象设施和气象探测环境保护条例》等有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0821c50c221d_1 : Rule :=
  ⟨["保护气象设施和气象探测环境", "确保气象探测信息的代表性、准确性、连续性和可比较性", "为防灾减灾、应对气候变化提供科学依据"], some "根据《中华人民共和国气象法》、国务院《气象设施和气象探测环境保护条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_0821c50c221d_1 (e : Review) :
    linked check_0821c50c221d_1 e = true ↔ e.sameVersion = true ∧ check_0821c50c221d_1.goals ≠ [] ∧
      (∀ g ∈ check_0821c50c221d_1.goals, e.supported g = true) ∧
      (∀ s, check_0821c50c221d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0821c50c221d_1.background = some s → e.identified s = true) :=
  linked_iff check_0821c50c221d_1 e
set_option maxRecDepth 4096 in
example : tests check_0821c50c221d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第一条（节选）　为发挥我省各级科学技术协会（以下简称科协）在促进科学技术进步和实施科教兴省战略中的重要作用，保障科协在政治、经济和社会生活中的地位，确定科协的权利和义务，规范科协的行为，根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_574836463789_1 : Rule :=
  ⟨["发挥我省各级科学技术协会（以下简称科协）在促进科学技术进步和实施科教兴省战略中的重要作用", "保障科协在政治、经济和社会生活中的地位", "确定科协的权利和义务", "规范科协的行为"], some "根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_574836463789_1 (e : Review) :
    linked check_574836463789_1 e = true ↔ e.sameVersion = true ∧ check_574836463789_1.goals ≠ [] ∧
      (∀ g ∈ check_574836463789_1.goals, e.supported g = true) ∧
      (∀ s, check_574836463789_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_574836463789_1.background = some s → e.identified s = true) :=
  linked_iff check_574836463789_1 e
set_option maxRecDepth 4096 in
example : tests check_574836463789_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第一条（节选）　为了防止和纠正违法或者不当的具体行政行为，保护公民、法人和其他组织的合法权益，保障和监督行政机关依法行使职权，根据《中华人民共和国行政复议法》（以下简称行政复议法）和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f7e7571aa064_1 : Rule :=
  ⟨["防止和纠正违法或者不当的具体行政行为", "保护公民、法人和其他组织的合法权益", "保障和监督行政机关依法行使职权"], some "根据《中华人民共和国行政复议法》（以下简称行政复议法）和有关法律、法规", some "结合本省实际"⟩
theorem rule_f7e7571aa064_1 (e : Review) :
    linked check_f7e7571aa064_1 e = true ↔ e.sameVersion = true ∧ check_f7e7571aa064_1.goals ≠ [] ∧
      (∀ g ∈ check_f7e7571aa064_1.goals, e.supported g = true) ∧
      (∀ s, check_f7e7571aa064_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f7e7571aa064_1.background = some s → e.identified s = true) :=
  linked_iff check_f7e7571aa064_1 e
set_option maxRecDepth 4096 in
example : tests check_f7e7571aa064_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第一条（节选）　为了加强饮用天然矿泉水（以下简称矿泉水）资源的开发、保护和管理，根据《中华人民共和国矿产资源法》及其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c29aecaf7aab_1 : Rule :=
  ⟨["加强饮用天然矿泉水（以下简称矿泉水）资源的开发、保护和管理"], some "根据《中华人民共和国矿产资源法》及其他有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_c29aecaf7aab_1 (e : Review) :
    linked check_c29aecaf7aab_1 e = true ↔ e.sameVersion = true ∧ check_c29aecaf7aab_1.goals ≠ [] ∧
      (∀ g ∈ check_c29aecaf7aab_1.goals, e.supported g = true) ∧
      (∀ s, check_c29aecaf7aab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c29aecaf7aab_1.background = some s → e.identified s = true) :=
  linked_iff check_c29aecaf7aab_1 e
set_option maxRecDepth 4096 in
example : tests check_c29aecaf7aab_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第一条（节选）　为了加强吉林长白山国家级自然保护区（以下简称保护区）自然环境和自然资源的保护和管理，推进生态文明建设,防范生态环境风险，实现保护区及周边区域的统筹规划、保护和管理，筑牢生态安全屏障，根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等有关法律法规，结合本省及保护区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9c86af92abd7_1 : Rule :=
  ⟨["加强吉林长白山国家级自然保护区（以下简称保护区）自然环境和自然资源的保护和管理", "推进生态文明建设", "防范生态环境风险", "实现保护区及周边区域的统筹规划、保护和管理", "筑牢生态安全屏障"], some "根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等有关法律法规", some "结合本省及保护区实际"⟩
theorem rule_9c86af92abd7_1 (e : Review) :
    linked check_9c86af92abd7_1 e = true ↔ e.sameVersion = true ∧ check_9c86af92abd7_1.goals ≠ [] ∧
      (∀ g ∈ check_9c86af92abd7_1.goals, e.supported g = true) ∧
      (∀ s, check_9c86af92abd7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9c86af92abd7_1.background = some s → e.identified s = true) :=
  linked_iff check_9c86af92abd7_1 e
set_option maxRecDepth 4096 in
example : tests check_9c86af92abd7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
