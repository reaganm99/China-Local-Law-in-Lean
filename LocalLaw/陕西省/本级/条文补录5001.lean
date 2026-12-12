import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二条（节选）　本省行政区域内乡村规划的编制实施和村民住宅的建设管理适用本条例。
地域与主事项核对
-/
def check_8cf4d2f42fa4_2 : Rule := ⟨"本省行政区域内", "乡村规划的编制实施和村民住宅的建设管理", none⟩
theorem rule_8cf4d2f42fa4_2 (e : Evidence) :
    matched (review check_8cf4d2f42fa4_2 e) ↔ (e check_8cf4d2f42fa4_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8cf4d2f42fa4_2).excluded = .no ∧
      ((e check_8cf4d2f42fa4_2).primary "乡村规划的编制实施和村民住宅的建设管理" = .yes ∨ extensionFact check_8cf4d2f42fa4_2 (e check_8cf4d2f42fa4_2) = .yes) :=
  review_iff check_8cf4d2f42fa4_2 e
example : tests check_8cf4d2f42fa4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二条（节选）　本省行政区域内企业工资集体协商及其相关活动适用本条例。
地域与主事项核对
-/
def check_99a20e2e8c05_2 : Rule := ⟨"本省行政区域内", "企业工资集体协商及其相关活动", none⟩
theorem rule_99a20e2e8c05_2 (e : Evidence) :
    matched (review check_99a20e2e8c05_2 e) ↔ (e check_99a20e2e8c05_2).withinArea "本省行政区域内" = .yes ∧
      (e check_99a20e2e8c05_2).excluded = .no ∧
      ((e check_99a20e2e8c05_2).primary "企业工资集体协商及其相关活动" = .yes ∨ extensionFact check_99a20e2e8c05_2 (e check_99a20e2e8c05_2) = .yes) :=
  review_iff check_99a20e2e8c05_2 e
example : tests check_99a20e2e8c05_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二条（节选）　本省行政区域内企业与企业职工一方进行集体协商、签订集体合同适用本条例。
地域与主事项核对
-/
def check_2ad3164c83ee_2 : Rule := ⟨"本省行政区域内", "企业与企业职工一方进行集体协商、签订集体合同", none⟩
theorem rule_2ad3164c83ee_2 (e : Evidence) :
    matched (review check_2ad3164c83ee_2 e) ↔ (e check_2ad3164c83ee_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2ad3164c83ee_2).excluded = .no ∧
      ((e check_2ad3164c83ee_2).primary "企业与企业职工一方进行集体协商、签订集体合同" = .yes ∨ extensionFact check_2ad3164c83ee_2 (e check_2ad3164c83ee_2) = .yes) :=
  review_iff check_2ad3164c83ee_2 e
example : tests check_2ad3164c83ee_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第二条（节选）　本省行政区域内体育场馆的规划、建设、保护和使用适用本条例。
地域与主事项核对
-/
def check_cbecf423e4da_2 : Rule := ⟨"本省行政区域内", "体育场馆的规划、建设、保护和使用", none⟩
theorem rule_cbecf423e4da_2 (e : Evidence) :
    matched (review check_cbecf423e4da_2 e) ↔ (e check_cbecf423e4da_2).withinArea "本省行政区域内" = .yes ∧
      (e check_cbecf423e4da_2).excluded = .no ∧
      ((e check_cbecf423e4da_2).primary "体育场馆的规划、建设、保护和使用" = .yes ∨ extensionFact check_cbecf423e4da_2 (e check_cbecf423e4da_2) = .yes) :=
  review_iff check_cbecf423e4da_2 e
example : tests check_cbecf423e4da_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二条（节选）　本省行政区域内历史文化名城、名镇、名村的保护利用与管理，适用本条例。
地域与主事项核对
-/
def check_d3e0ed22b841_2 : Rule := ⟨"本省行政区域内", "历史文化名城、名镇、名村的保护利用与管理", none⟩
theorem rule_d3e0ed22b841_2 (e : Evidence) :
    matched (review check_d3e0ed22b841_2 e) ↔ (e check_d3e0ed22b841_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d3e0ed22b841_2).excluded = .no ∧
      ((e check_d3e0ed22b841_2).primary "历史文化名城、名镇、名村的保护利用与管理" = .yes ∨ extensionFact check_d3e0ed22b841_2 (e check_d3e0ed22b841_2) = .yes) :=
  review_iff check_d3e0ed22b841_2 e
example : tests check_d3e0ed22b841_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第二条（节选）　本办法适用于本省行政区域内促进中小企业发展的活动。
地域与主事项核对
-/
def check_4bdb5d66fb2b_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_4bdb5d66fb2b_2 (e : Evidence) :
    matched (review check_4bdb5d66fb2b_2 e) ↔ (e check_4bdb5d66fb2b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4bdb5d66fb2b_2).excluded = .no ∧
      ((e check_4bdb5d66fb2b_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_4bdb5d66fb2b_2 (e check_4bdb5d66fb2b_2) = .yes) :=
  review_iff check_4bdb5d66fb2b_2 e
example : tests check_4bdb5d66fb2b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二条（节选）　本省行政区域内农民专业合作社的设立、运行、规范以及相关的指导、扶持、服务等活动适用本办法。
地域与主事项核对
-/
def check_b9076149f48b_2 : Rule := ⟨"本省行政区域内", "农民专业合作社的设立、运行、规范以及相关的指导、扶持、服务等活动", none⟩
theorem rule_b9076149f48b_2 (e : Evidence) :
    matched (review check_b9076149f48b_2 e) ↔ (e check_b9076149f48b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b9076149f48b_2).excluded = .no ∧
      ((e check_b9076149f48b_2).primary "农民专业合作社的设立、运行、规范以及相关的指导、扶持、服务等活动" = .yes ∨ extensionFact check_b9076149f48b_2 (e check_b9076149f48b_2) = .yes) :=
  review_iff check_b9076149f48b_2 e
example : tests check_b9076149f48b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二条（节选）　本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_1882bff3fd14_2 : Rule := ⟨"本省行政区域内", "土地的保护、开发、利用", (some "及相关监督管理活动")⟩
theorem rule_1882bff3fd14_2 (e : Evidence) :
    matched (review check_1882bff3fd14_2 e) ↔ (e check_1882bff3fd14_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1882bff3fd14_2).excluded = .no ∧
      ((e check_1882bff3fd14_2).primary "土地的保护、开发、利用" = .yes ∨ extensionFact check_1882bff3fd14_2 (e check_1882bff3fd14_2) = .yes) :=
  review_iff check_1882bff3fd14_2 e
example : tests check_1882bff3fd14_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二条（节选）　在本省行政区域内的职业教育及其相关管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_732fcf0854bd_2 : Rule := ⟨"本省行政区域内", "的职业教育", (some "及其相关管理活动")⟩
theorem rule_732fcf0854bd_2 (e : Evidence) :
    matched (review check_732fcf0854bd_2 e) ↔ (e check_732fcf0854bd_2).withinArea "本省行政区域内" = .yes ∧
      (e check_732fcf0854bd_2).excluded = .no ∧
      ((e check_732fcf0854bd_2).primary "的职业教育" = .yes ∨ extensionFact check_732fcf0854bd_2 (e check_732fcf0854bd_2) = .yes) :=
  review_iff check_732fcf0854bd_2 e
example : tests check_732fcf0854bd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第二条（节选）　本省行政区域内的封山禁牧及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_75cde207c4a6_2 : Rule := ⟨"本省行政区域内", "的封山禁牧", (some "及相关管理活动")⟩
theorem rule_75cde207c4a6_2 (e : Evidence) :
    matched (review check_75cde207c4a6_2 e) ↔ (e check_75cde207c4a6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_75cde207c4a6_2).excluded = .no ∧
      ((e check_75cde207c4a6_2).primary "的封山禁牧" = .yes ∨ extensionFact check_75cde207c4a6_2 (e check_75cde207c4a6_2) = .yes) :=
  review_iff check_75cde207c4a6_2 e
example : tests check_75cde207c4a6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第二条（节选）　本省行政区域内的工会劳动法律监督适用本条例。
地域与主事项核对
-/
def check_30978083a6d0_2 : Rule := ⟨"本省行政区域内", "的工会劳动法律监督", none⟩
theorem rule_30978083a6d0_2 (e : Evidence) :
    matched (review check_30978083a6d0_2 e) ↔ (e check_30978083a6d0_2).withinArea "本省行政区域内" = .yes ∧
      (e check_30978083a6d0_2).excluded = .no ∧
      ((e check_30978083a6d0_2).primary "的工会劳动法律监督" = .yes ∨ extensionFact check_30978083a6d0_2 (e check_30978083a6d0_2) = .yes) :=
  review_iff check_30978083a6d0_2 e
example : tests check_30978083a6d0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二条（节选）　本条例适用于本省行政区域内建筑保护工作及相关活动。
地域与主事项核对
-/
def check_08393770acca_2 : Rule := ⟨"本省行政区域内", "建筑保护工作及相关活动", none⟩
theorem rule_08393770acca_2 (e : Evidence) :
    matched (review check_08393770acca_2 e) ↔ (e check_08393770acca_2).withinArea "本省行政区域内" = .yes ∧
      (e check_08393770acca_2).excluded = .no ∧
      ((e check_08393770acca_2).primary "建筑保护工作及相关活动" = .yes ∨ extensionFact check_08393770acca_2 (e check_08393770acca_2) = .yes) :=
  review_iff check_08393770acca_2 e
example : tests check_08393770acca_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第二条（节选）　本条例适用于本省行政区域内新型墙体材料的研发、生产、推广应用和监督管理活动。
地域和管理活动扩展核对
-/
def check_0dc05f45e9b9_2 : Rule := ⟨"本省行政区域内", "新型墙体材料的研发、生产、推广应用", (some "和监督管理活动")⟩
theorem rule_0dc05f45e9b9_2 (e : Evidence) :
    matched (review check_0dc05f45e9b9_2 e) ↔ (e check_0dc05f45e9b9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0dc05f45e9b9_2).excluded = .no ∧
      ((e check_0dc05f45e9b9_2).primary "新型墙体材料的研发、生产、推广应用" = .yes ∨ extensionFact check_0dc05f45e9b9_2 (e check_0dc05f45e9b9_2) = .yes) :=
  review_iff check_0dc05f45e9b9_2 e
example : tests check_0dc05f45e9b9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第二条（节选）　在本省行政区域内的和在本省内组织的到省外、境外游览、度假、休闲等形式的旅游活动，以及进行旅游规划、开发、建设、经营、服务、管理等活动，适用本条例。
地域与主事项核对
-/
def check_115f71d614de_2 : Rule := ⟨"本省行政区域内", "的和在本省内组织的到省外、境外游览、度假、休闲等形式的旅游活动，以及进行旅游规划、开发、建设、经营、服务、管理等活动", none⟩
theorem rule_115f71d614de_2 (e : Evidence) :
    matched (review check_115f71d614de_2 e) ↔ (e check_115f71d614de_2).withinArea "本省行政区域内" = .yes ∧
      (e check_115f71d614de_2).excluded = .no ∧
      ((e check_115f71d614de_2).primary "的和在本省内组织的到省外、境外游览、度假、休闲等形式的旅游活动，以及进行旅游规划、开发、建设、经营、服务、管理等活动" = .yes ∨ extensionFact check_115f71d614de_2 (e check_115f71d614de_2) = .yes) :=
  review_iff check_115f71d614de_2 e
example : tests check_115f71d614de_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第二条（节选）　本条例适用于本省行政区域内兴建的防洪、排涝、灌溉、水电、供水等工程及其附属设施。
地域与主事项核对
-/
def check_7b5cea3799a4_2 : Rule := ⟨"本省行政区域内", "兴建的防洪、排涝、灌溉、水电、供水等工程及其附属设施", none⟩
theorem rule_7b5cea3799a4_2 (e : Evidence) :
    matched (review check_7b5cea3799a4_2 e) ↔ (e check_7b5cea3799a4_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7b5cea3799a4_2).excluded = .no ∧
      ((e check_7b5cea3799a4_2).primary "兴建的防洪、排涝、灌溉、水电、供水等工程及其附属设施" = .yes ∨ extensionFact check_7b5cea3799a4_2 (e check_7b5cea3799a4_2) = .yes) :=
  review_iff check_7b5cea3799a4_2 e
example : tests check_7b5cea3799a4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二条（节选）　本省行政区域内水文站网规划与建设、水文水资源监测调查评价、水文情报预报、资料汇交保管与使用和水文监测环境及设施保护等活动，适用本条例。
地域与主事项核对
-/
def check_8b6c80f213af_2 : Rule := ⟨"本省行政区域内", "水文站网规划与建设、水文水资源监测调查评价、水文情报预报、资料汇交保管与使用和水文监测环境及设施保护等活动", none⟩
theorem rule_8b6c80f213af_2 (e : Evidence) :
    matched (review check_8b6c80f213af_2 e) ↔ (e check_8b6c80f213af_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8b6c80f213af_2).excluded = .no ∧
      ((e check_8b6c80f213af_2).primary "水文站网规划与建设、水文水资源监测调查评价、水文情报预报、资料汇交保管与使用和水文监测环境及设施保护等活动" = .yes ∨ extensionFact check_8b6c80f213af_2 (e check_8b6c80f213af_2) = .yes) :=
  review_iff check_8b6c80f213af_2 e
example : tests check_8b6c80f213af_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二条（节选）　本条例适用于本省行政区域内河道（包括湖泊、人工水道、行洪区、蓄滞洪区）的整治、利用、保护及其相关的管理活动。
地域与主事项核对
-/
def check_5ad3c0fecc48_2 : Rule := ⟨"本省行政区域内", "河道（包括湖泊、人工水道、行洪区、蓄滞洪区）的整治、利用、保护及其相关的管理活动", none⟩
theorem rule_5ad3c0fecc48_2 (e : Evidence) :
    matched (review check_5ad3c0fecc48_2 e) ↔ (e check_5ad3c0fecc48_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5ad3c0fecc48_2).excluded = .no ∧
      ((e check_5ad3c0fecc48_2).primary "河道（包括湖泊、人工水道、行洪区、蓄滞洪区）的整治、利用、保护及其相关的管理活动" = .yes ∨ extensionFact check_5ad3c0fecc48_2 (e check_5ad3c0fecc48_2) = .yes) :=
  review_iff check_5ad3c0fecc48_2 e
example : tests check_5ad3c0fecc48_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二条（节选）　本省行政区域内的测绘及其相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_e5abfe534a05_2 : Rule := ⟨"本省行政区域内", "的测绘", (some "及其相关管理活动")⟩
theorem rule_e5abfe534a05_2 (e : Evidence) :
    matched (review check_e5abfe534a05_2 e) ↔ (e check_e5abfe534a05_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e5abfe534a05_2).excluded = .no ∧
      ((e check_e5abfe534a05_2).primary "的测绘" = .yes ∨ extensionFact check_e5abfe534a05_2 (e check_e5abfe534a05_2) = .yes) :=
  review_iff check_e5abfe534a05_2 e
example : tests check_e5abfe534a05_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第三条（节选）　本条例适用于本省行政区域内清真食品生产经营及其监督管理活动。
地域和管理活动扩展核对
-/
def check_20aa1fb37fbd_3 : Rule := ⟨"本省行政区域内", "清真食品生产经营", (some "及其监督管理活动")⟩
theorem rule_20aa1fb37fbd_3 (e : Evidence) :
    matched (review check_20aa1fb37fbd_3 e) ↔ (e check_20aa1fb37fbd_3).withinArea "本省行政区域内" = .yes ∧
      (e check_20aa1fb37fbd_3).excluded = .no ∧
      ((e check_20aa1fb37fbd_3).primary "清真食品生产经营" = .yes ∨ extensionFact check_20aa1fb37fbd_3 (e check_20aa1fb37fbd_3) = .yes) :=
  review_iff check_20aa1fb37fbd_3 e
example : tests check_20aa1fb37fbd_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第二条（节选）　本条例适用于本省行政区域内渭河流域的生态保护修复、水资源节约集约利用、防洪、水污染防治以及高质量发展和文化保护传承弘扬等相关活动及其监督管理。
地域和管理活动扩展核对
-/
def check_872bf1468634_2 : Rule := ⟨"本省行政区域内", "渭河流域的生态保护修复、水资源节约集约利用、防洪、水污染防治以及高质量发展和文化保护传承弘扬等相关活动", (some "及其监督管理")⟩
theorem rule_872bf1468634_2 (e : Evidence) :
    matched (review check_872bf1468634_2 e) ↔ (e check_872bf1468634_2).withinArea "本省行政区域内" = .yes ∧
      (e check_872bf1468634_2).excluded = .no ∧
      ((e check_872bf1468634_2).primary "渭河流域的生态保护修复、水资源节约集约利用、防洪、水污染防治以及高质量发展和文化保护传承弘扬等相关活动" = .yes ∨ extensionFact check_872bf1468634_2 (e check_872bf1468634_2) = .yes) :=
  review_iff check_872bf1468634_2 e
example : tests check_872bf1468634_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二条（节选）　本条例适用于本省行政区域内生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其监督管理。
地域和管理活动扩展核对
-/
def check_8c4495325ef9_2 : Rule := ⟨"本省行政区域内", "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用", (some "及其监督管理")⟩
theorem rule_8c4495325ef9_2 (e : Evidence) :
    matched (review check_8c4495325ef9_2 e) ↔ (e check_8c4495325ef9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8c4495325ef9_2).excluded = .no ∧
      ((e check_8c4495325ef9_2).primary "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用" = .yes ∨ extensionFact check_8c4495325ef9_2 (e check_8c4495325ef9_2) = .yes) :=
  review_iff check_8c4495325ef9_2 e
example : tests check_8c4495325ef9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二条（节选）　本省行政区域内的电力设施和电能的保护及相关活动适用本条例。
地域与主事项核对
-/
def check_4fd6db380f87_2 : Rule := ⟨"本省行政区域内", "的电力设施和电能的保护及相关活动", none⟩
theorem rule_4fd6db380f87_2 (e : Evidence) :
    matched (review check_4fd6db380f87_2 e) ↔ (e check_4fd6db380f87_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4fd6db380f87_2).excluded = .no ∧
      ((e check_4fd6db380f87_2).primary "的电力设施和电能的保护及相关活动" = .yes ∨ extensionFact check_4fd6db380f87_2 (e check_4fd6db380f87_2) = .yes) :=
  review_iff check_4fd6db380f87_2 e
example : tests check_4fd6db380f87_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二条（节选）　本省行政区域内秦腔艺术的保护传承、创新发展、传播交流等适用本条例。
地域与主事项核对
-/
def check_e4bf013a2fbe_2 : Rule := ⟨"本省行政区域内", "秦腔艺术的保护传承、创新发展、传播交流等", none⟩
theorem rule_e4bf013a2fbe_2 (e : Evidence) :
    matched (review check_e4bf013a2fbe_2 e) ↔ (e check_e4bf013a2fbe_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e4bf013a2fbe_2).excluded = .no ∧
      ((e check_e4bf013a2fbe_2).primary "秦腔艺术的保护传承、创新发展、传播交流等" = .yes ∨ extensionFact check_e4bf013a2fbe_2 (e check_e4bf013a2fbe_2) = .yes) :=
  review_iff check_e4bf013a2fbe_2 e
example : tests check_e4bf013a2fbe_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二条（节选）　本省行政区域内非物质文化遗产的保护、保存和管理适用本条例。
地域和管理活动扩展核对
-/
def check_cd97ca87bbe7_2 : Rule := ⟨"本省行政区域内", "非物质文化遗产的保护、保存", (some "和管理")⟩
theorem rule_cd97ca87bbe7_2 (e : Evidence) :
    matched (review check_cd97ca87bbe7_2 e) ↔ (e check_cd97ca87bbe7_2).withinArea "本省行政区域内" = .yes ∧
      (e check_cd97ca87bbe7_2).excluded = .no ∧
      ((e check_cd97ca87bbe7_2).primary "非物质文化遗产的保护、保存" = .yes ∨ extensionFact check_cd97ca87bbe7_2 (e check_cd97ca87bbe7_2) = .yes) :=
  review_iff check_cd97ca87bbe7_2 e
example : tests check_cd97ca87bbe7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
