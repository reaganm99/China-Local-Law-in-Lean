import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二条（节选）　本市行政区域内的人民调解及相关指导活动适用本条例。
地域与主事项核对
-/
def check_d7c2c61d3d90_2 : Rule := ⟨"本市行政区域内", "的人民调解及相关指导活动", none⟩
theorem rule_d7c2c61d3d90_2 (e : Evidence) :
    matched (review check_d7c2c61d3d90_2 e) ↔ (e check_d7c2c61d3d90_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d7c2c61d3d90_2).excluded = .no ∧
      ((e check_d7c2c61d3d90_2).primary "的人民调解及相关指导活动" = .yes ∨ extensionFact check_d7c2c61d3d90_2 (e check_d7c2c61d3d90_2) = .yes) :=
  review_iff check_d7c2c61d3d90_2 e
example : tests check_d7c2c61d3d90_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二条（节选）　本市行政区域内优化营商环境工作适用本条例。
地域与主事项核对
-/
def check_f5a18c8da102_2 : Rule := ⟨"本市行政区域内", "优化营商环境工作", none⟩
theorem rule_f5a18c8da102_2 (e : Evidence) :
    matched (review check_f5a18c8da102_2 e) ↔ (e check_f5a18c8da102_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f5a18c8da102_2).excluded = .no ∧
      ((e check_f5a18c8da102_2).primary "优化营商环境工作" = .yes ∨ extensionFact check_f5a18c8da102_2 (e check_f5a18c8da102_2) = .yes) :=
  review_iff check_f5a18c8da102_2 e
example : tests check_f5a18c8da102_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二条（节选）　本市行政区域内的电网规划和建设、供用电设施管理、电力供应与使用以及相关活动适用本条例。
地域与主事项核对
-/
def check_9b38fdc929af_2 : Rule := ⟨"本市行政区域内", "的电网规划和建设、供用电设施管理、电力供应与使用以及相关活动", none⟩
theorem rule_9b38fdc929af_2 (e : Evidence) :
    matched (review check_9b38fdc929af_2 e) ↔ (e check_9b38fdc929af_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9b38fdc929af_2).excluded = .no ∧
      ((e check_9b38fdc929af_2).primary "的电网规划和建设、供用电设施管理、电力供应与使用以及相关活动" = .yes ∨ extensionFact check_9b38fdc929af_2 (e check_9b38fdc929af_2) = .yes) :=
  review_iff check_9b38fdc929af_2 e
example : tests check_9b38fdc929af_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第二条（节选）　本市行政区域内公共场所的控制吸烟工作适用本条例。
地域与主事项核对
-/
def check_7f803890da3c_2 : Rule := ⟨"本市行政区域内", "公共场所的控制吸烟工作", none⟩
theorem rule_7f803890da3c_2 (e : Evidence) :
    matched (review check_7f803890da3c_2 e) ↔ (e check_7f803890da3c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7f803890da3c_2).excluded = .no ∧
      ((e check_7f803890da3c_2).primary "公共场所的控制吸烟工作" = .yes ∨ extensionFact check_7f803890da3c_2 (e check_7f803890da3c_2) = .yes) :=
  review_iff check_7f803890da3c_2 e
example : tests check_7f803890da3c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第三条（节选）　本市行政区域内公园的规划、建设和管理适用本条例。
地域和管理活动扩展核对
-/
def check_52d3e02b61e6_3 : Rule := ⟨"本市行政区域内", "公园的规划、建设", (some "和管理")⟩
theorem rule_52d3e02b61e6_3 (e : Evidence) :
    matched (review check_52d3e02b61e6_3 e) ↔ (e check_52d3e02b61e6_3).withinArea "本市行政区域内" = .yes ∧
      (e check_52d3e02b61e6_3).excluded = .no ∧
      ((e check_52d3e02b61e6_3).primary "公园的规划、建设" = .yes ∨ extensionFact check_52d3e02b61e6_3 (e check_52d3e02b61e6_3) = .yes) :=
  review_iff check_52d3e02b61e6_3 e
example : tests check_52d3e02b61e6_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二条（节选）　本市行政区域内各类高等学校入学考试、高等教育自学考试、国家教育考试机构主办的非学历教育考试等国家教育考试，适用本条例。
地域与主事项核对
-/
def check_dcc49163d979_2 : Rule := ⟨"本市行政区域内", "各类高等学校入学考试、高等教育自学考试、国家教育考试机构主办的非学历教育考试等国家教育考试", none⟩
theorem rule_dcc49163d979_2 (e : Evidence) :
    matched (review check_dcc49163d979_2 e) ↔ (e check_dcc49163d979_2).withinArea "本市行政区域内" = .yes ∧
      (e check_dcc49163d979_2).excluded = .no ∧
      ((e check_dcc49163d979_2).primary "各类高等学校入学考试、高等教育自学考试、国家教育考试机构主办的非学历教育考试等国家教育考试" = .yes ∨ extensionFact check_dcc49163d979_2 (e check_dcc49163d979_2) = .yes) :=
  review_iff check_dcc49163d979_2 e
example : tests check_dcc49163d979_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二条（节选）　本市行政区域内农村土地承包经营及承包经营合同管理适用本办法。
地域与主事项核对
-/
def check_209bd84f4ce5_2 : Rule := ⟨"本市行政区域内", "农村土地承包经营及承包经营合同管理", none⟩
theorem rule_209bd84f4ce5_2 (e : Evidence) :
    matched (review check_209bd84f4ce5_2 e) ↔ (e check_209bd84f4ce5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_209bd84f4ce5_2).excluded = .no ∧
      ((e check_209bd84f4ce5_2).primary "农村土地承包经营及承包经营合同管理" = .yes ∨ extensionFact check_209bd84f4ce5_2 (e check_209bd84f4ce5_2) = .yes) :=
  review_iff check_209bd84f4ce5_2 e
example : tests check_209bd84f4ce5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二条（节选）　本市行政区域内的文物保护工作适用本办法。
地域与主事项核对
-/
def check_03ddb6e88d9a_2 : Rule := ⟨"本市行政区域内", "的文物保护工作", none⟩
theorem rule_03ddb6e88d9a_2 (e : Evidence) :
    matched (review check_03ddb6e88d9a_2 e) ↔ (e check_03ddb6e88d9a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_03ddb6e88d9a_2).excluded = .no ∧
      ((e check_03ddb6e88d9a_2).primary "的文物保护工作" = .yes ∨ extensionFact check_03ddb6e88d9a_2 (e check_03ddb6e88d9a_2) = .yes) :=
  review_iff check_03ddb6e88d9a_2 e
example : tests check_03ddb6e88d9a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二条（节选）　本市行政区域内居民委员会的选举工作适用本办法。
地域与主事项核对
-/
def check_5dc78122069b_2 : Rule := ⟨"本市行政区域内", "居民委员会的选举工作", none⟩
theorem rule_5dc78122069b_2 (e : Evidence) :
    matched (review check_5dc78122069b_2 e) ↔ (e check_5dc78122069b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5dc78122069b_2).excluded = .no ∧
      ((e check_5dc78122069b_2).primary "居民委员会的选举工作" = .yes ∨ extensionFact check_5dc78122069b_2 (e check_5dc78122069b_2) = .yes) :=
  review_iff check_5dc78122069b_2 e
example : tests check_5dc78122069b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二条（节选）　本市行政区域内的建设工程勘察、设计活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_5bd4a108cdc1_2 : Rule := ⟨"本市行政区域内", "的建设工程勘察、设计活动", (some "及其监督管理")⟩
theorem rule_5bd4a108cdc1_2 (e : Evidence) :
    matched (review check_5bd4a108cdc1_2 e) ↔ (e check_5bd4a108cdc1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5bd4a108cdc1_2).excluded = .no ∧
      ((e check_5bd4a108cdc1_2).primary "的建设工程勘察、设计活动" = .yes ∨ extensionFact check_5bd4a108cdc1_2 (e check_5bd4a108cdc1_2) = .yes) :=
  review_iff check_5bd4a108cdc1_2 e
example : tests check_5bd4a108cdc1_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第二条（节选）　在本市行政区域内对法律、法规规定范围的各级各类教育实施教育督导，适用本条例。
地域与主事项核对
-/
def check_c2f43f6bf354_2 : Rule := ⟨"本市行政区域内", "对法律、法规规定范围的各级各类教育实施教育督导", none⟩
theorem rule_c2f43f6bf354_2 (e : Evidence) :
    matched (review check_c2f43f6bf354_2 e) ↔ (e check_c2f43f6bf354_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c2f43f6bf354_2).excluded = .no ∧
      ((e check_c2f43f6bf354_2).primary "对法律、法规规定范围的各级各类教育实施教育督导" = .yes ∨ extensionFact check_c2f43f6bf354_2 (e check_c2f43f6bf354_2) = .yes) :=
  review_iff check_c2f43f6bf354_2 e
example : tests check_c2f43f6bf354_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二条（节选）　本条例适用于本市行政区域内散居的由国家认定的少数民族。
地域与主事项核对
-/
def check_e64bb3ae9cd4_2 : Rule := ⟨"本市行政区域内", "散居的由国家认定的少数民族", none⟩
theorem rule_e64bb3ae9cd4_2 (e : Evidence) :
    matched (review check_e64bb3ae9cd4_2 e) ↔ (e check_e64bb3ae9cd4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e64bb3ae9cd4_2).excluded = .no ∧
      ((e check_e64bb3ae9cd4_2).primary "散居的由国家认定的少数民族" = .yes ∨ extensionFact check_e64bb3ae9cd4_2 (e check_e64bb3ae9cd4_2) = .yes) :=
  review_iff check_e64bb3ae9cd4_2 e
example : tests check_e64bb3ae9cd4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二条（节选）　本市行政区域内村民委员会的选举工作适用本办法。
地域与主事项核对
-/
def check_8932e57a0540_2 : Rule := ⟨"本市行政区域内", "村民委员会的选举工作", none⟩
theorem rule_8932e57a0540_2 (e : Evidence) :
    matched (review check_8932e57a0540_2 e) ↔ (e check_8932e57a0540_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8932e57a0540_2).excluded = .no ∧
      ((e check_8932e57a0540_2).primary "村民委员会的选举工作" = .yes ∨ extensionFact check_8932e57a0540_2 (e check_8932e57a0540_2) = .yes) :=
  review_iff check_8932e57a0540_2 e
example : tests check_8932e57a0540_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二条（节选）　本市行政区域内村镇供水、用水及其相关活动，适用本条例。
地域与主事项核对
-/
def check_c4c5ea623b58_2 : Rule := ⟨"本市行政区域内", "村镇供水、用水及其相关活动", none⟩
theorem rule_c4c5ea623b58_2 (e : Evidence) :
    matched (review check_c4c5ea623b58_2 e) ↔ (e check_c4c5ea623b58_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c4c5ea623b58_2).excluded = .no ∧
      ((e check_c4c5ea623b58_2).primary "村镇供水、用水及其相关活动" = .yes ∨ extensionFact check_c4c5ea623b58_2 (e check_c4c5ea623b58_2) = .yes) :=
  review_iff check_c4c5ea623b58_2 e
example : tests check_c4c5ea623b58_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二条（节选）　本市行政区域内森林火灾的预防和扑救适用本条例。
地域与主事项核对
-/
def check_d4537728a74d_2 : Rule := ⟨"本市行政区域内", "森林火灾的预防和扑救", none⟩
theorem rule_d4537728a74d_2 (e : Evidence) :
    matched (review check_d4537728a74d_2 e) ↔ (e check_d4537728a74d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d4537728a74d_2).excluded = .no ∧
      ((e check_d4537728a74d_2).primary "森林火灾的预防和扑救" = .yes ∨ extensionFact check_d4537728a74d_2 (e check_d4537728a74d_2) = .yes) :=
  review_iff check_d4537728a74d_2 e
example : tests check_d4537728a74d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第二条（节选）　本市行政区域内的殡葬活动及管理适用本条例。
地域和管理活动扩展核对
-/
def check_30103694f75a_2 : Rule := ⟨"本市行政区域内", "的殡葬活动", (some "及管理")⟩
theorem rule_30103694f75a_2 (e : Evidence) :
    matched (review check_30103694f75a_2 e) ↔ (e check_30103694f75a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_30103694f75a_2).excluded = .no ∧
      ((e check_30103694f75a_2).primary "的殡葬活动" = .yes ∨ extensionFact check_30103694f75a_2 (e check_30103694f75a_2) = .yes) :=
  review_iff check_30103694f75a_2 e
example : tests check_30103694f75a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二条（节选）　本市行政区域内民用机场的规划、建设、运营、安全环境保护等管理活动，以及民用航空的发展和保障，适用本条例。
地域与主事项核对
-/
def check_aeaff8dfa986_2 : Rule := ⟨"本市行政区域内", "民用机场的规划、建设、运营、安全环境保护等管理活动，以及民用航空的发展和保障", none⟩
theorem rule_aeaff8dfa986_2 (e : Evidence) :
    matched (review check_aeaff8dfa986_2 e) ↔ (e check_aeaff8dfa986_2).withinArea "本市行政区域内" = .yes ∧
      (e check_aeaff8dfa986_2).excluded = .no ∧
      ((e check_aeaff8dfa986_2).primary "民用机场的规划、建设、运营、安全环境保护等管理活动，以及民用航空的发展和保障" = .yes ∨ extensionFact check_aeaff8dfa986_2 (e check_aeaff8dfa986_2) = .yes) :=
  review_iff check_aeaff8dfa986_2 e
example : tests check_aeaff8dfa986_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二条（节选）　本市行政区域内的江河、湖泊、渠道、水库等地表水体和地下水体的污染防治适用本条例。
地域与主事项核对
-/
def check_a2ce1adef102_2 : Rule := ⟨"本市行政区域内", "的江河、湖泊、渠道、水库等地表水体和地下水体的污染防治", none⟩
theorem rule_a2ce1adef102_2 (e : Evidence) :
    matched (review check_a2ce1adef102_2 e) ↔ (e check_a2ce1adef102_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a2ce1adef102_2).excluded = .no ∧
      ((e check_a2ce1adef102_2).primary "的江河、湖泊、渠道、水库等地表水体和地下水体的污染防治" = .yes ∨ extensionFact check_a2ce1adef102_2 (e check_a2ce1adef102_2) = .yes) :=
  review_iff check_a2ce1adef102_2 e
example : tests check_a2ce1adef102_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三条（节选）　在本市行政区域内禁止非法增加企业负担的行为适用本条例。
地域与主事项核对
-/
def check_e2af3ded93f5_3 : Rule := ⟨"本市行政区域内", "禁止非法增加企业负担的行为", none⟩
theorem rule_e2af3ded93f5_3 (e : Evidence) :
    matched (review check_e2af3ded93f5_3 e) ↔ (e check_e2af3ded93f5_3).withinArea "本市行政区域内" = .yes ∧
      (e check_e2af3ded93f5_3).excluded = .no ∧
      ((e check_e2af3ded93f5_3).primary "禁止非法增加企业负担的行为" = .yes ∨ extensionFact check_e2af3ded93f5_3 (e check_e2af3ded93f5_3) = .yes) :=
  review_iff check_e2af3ded93f5_3 e
example : tests check_e2af3ded93f5_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
