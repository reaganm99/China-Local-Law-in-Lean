import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十一条（节选）　乡（镇）人民政府建立宅基地统一管理机制，统筹协调宅基地用地审查、乡村建设规划许可、农房建设监管等职责，公布办事指南、办理流程、申报材料清单，免费提供申请表单，为农村村民提供便捷高效的服务。
指定主体实际经办的核对
-/
def check_0cca74435909_51 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "建立宅基地统一管理机制，统筹协调宅基地用地审查、乡村建设规划许可、农房建设监管等职责，公布办事指南、办理流程、申报材料清单，免费提供申请表单，为农村村民提供便捷高效的服务", .routine⟩
theorem rule_0cca74435909_51 (e : Evidence) :
    completed check_0cca74435909_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cca74435909_51.scope = .yes ∧
    e.identity check_0cca74435909_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cca74435909_51.office check_0cca74435909_51.task = .yes ∧
    e.recorded check_0cca74435909_51.office check_0cca74435909_51.task = .yes ∧ routeCheck check_0cca74435909_51.route e = .yes :=
  completed_iff check_0cca74435909_51 e
example : tests check_0cca74435909_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第七条（节选）　自治区、设区的市人民政府生态环境主管部门对本行政区域内土壤污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_47c7ed41ecfb_7 : Rule :=
  ⟨"自治区、设区的市人民政府生态环境主管部门", "自治区、设区的市人民政府生态环境主管部门", "对本行政区域内土壤污染防治工作实施统一监督管理", .routine⟩
theorem rule_47c7ed41ecfb_7 (e : Evidence) :
    completed check_47c7ed41ecfb_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_47c7ed41ecfb_7.scope = .yes ∧
    e.identity check_47c7ed41ecfb_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_47c7ed41ecfb_7.office check_47c7ed41ecfb_7.task = .yes ∧
    e.recorded check_47c7ed41ecfb_7.office check_47c7ed41ecfb_7.task = .yes ∧ routeCheck check_47c7ed41ecfb_7.route e = .yes :=
  completed_iff check_47c7ed41ecfb_7 e
example : tests check_47c7ed41ecfb_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十五条（节选）　对废弃矿山已被破坏的地质环境，由当地人民政府组织开展治理工作，并按照谁投资谁受益的原则鼓励单位和个人投资治理。
指定主体实际经办的核对
-/
def check_092116ffa523_15 : Rule :=
  ⟨"对废弃矿山已被破坏的地质环境，由", "当地人民政府", "组织开展治理工作，并按照谁投资谁受益的原则鼓励单位和个人投资治理", .routine⟩
theorem rule_092116ffa523_15 (e : Evidence) :
    completed check_092116ffa523_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_092116ffa523_15.scope = .yes ∧
    e.identity check_092116ffa523_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_092116ffa523_15.office check_092116ffa523_15.task = .yes ∧
    e.recorded check_092116ffa523_15.office check_092116ffa523_15.task = .yes ∧ routeCheck check_092116ffa523_15.route e = .yes :=
  completed_iff check_092116ffa523_15 e
example : tests check_092116ffa523_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十四条（节选）　非法向开发企业收费的，由价格部门、财政部门按照《广西壮族自治区行政事业性收费管理条例》的有关规定处理。
指定主体实际经办的核对
-/
def check_9dd09d1d19e5_34 : Rule :=
  ⟨"非法向开发企业收费的，由", "价格部门、财政部门", "按照《广西壮族自治区行政事业性收费管理条例》的有关规定处理", .routine⟩
theorem rule_9dd09d1d19e5_34 (e : Evidence) :
    completed check_9dd09d1d19e5_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_9dd09d1d19e5_34.scope = .yes ∧
    e.identity check_9dd09d1d19e5_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9dd09d1d19e5_34.office check_9dd09d1d19e5_34.task = .yes ∧
    e.recorded check_9dd09d1d19e5_34.office check_9dd09d1d19e5_34.task = .yes ∧ routeCheck check_9dd09d1d19e5_34.route e = .yes :=
  completed_iff check_9dd09d1d19e5_34 e
example : tests check_9dd09d1d19e5_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十七条（节选）　管辖权发生争议的，由共同的上一级城市管理综合执法部门指定管辖。
指定主体实际经办的核对
-/
def check_168518b7c9d2_37 : Rule :=
  ⟨"管辖权发生争议的，由", "共同的上一级城市管理综合执法部门", "指定管辖", .routine⟩
theorem rule_168518b7c9d2_37 (e : Evidence) :
    completed check_168518b7c9d2_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_168518b7c9d2_37.scope = .yes ∧
    e.identity check_168518b7c9d2_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_168518b7c9d2_37.office check_168518b7c9d2_37.task = .yes ∧
    e.recorded check_168518b7c9d2_37.office check_168518b7c9d2_37.task = .yes ∧ routeCheck check_168518b7c9d2_37.route e = .yes :=
  completed_iff check_168518b7c9d2_37 e
example : tests check_168518b7c9d2_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十一条（节选）　设区的市人民政府城市管理综合执法部门根据全区考核评价制度，结合本行政区域实际情况，建立本市考核评价制度。
指定主体实际经办的核对
-/
def check_168518b7c9d2_41 : Rule :=
  ⟨"设区的市人民政府城市管理综合执法部门", "设区的市人民政府城市管理综合执法部门", "根据全区考核评价制度，结合本行政区域实际情况，建立本市考核评价制度", .routine⟩
theorem rule_168518b7c9d2_41 (e : Evidence) :
    completed check_168518b7c9d2_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_168518b7c9d2_41.scope = .yes ∧
    e.identity check_168518b7c9d2_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_168518b7c9d2_41.office check_168518b7c9d2_41.task = .yes ∧
    e.recorded check_168518b7c9d2_41.office check_168518b7c9d2_41.task = .yes ∧ routeCheck check_168518b7c9d2_41.route e = .yes :=
  completed_iff check_168518b7c9d2_41 e
example : tests check_168518b7c9d2_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十一条（节选）　外商投资企业工会按照《中国工会章程》的规定，民主选举产生的主席、副主席报上一级工会批准。
指定主体实际经办的核对
-/
def check_56290dbb403d_11 : Rule :=
  ⟨"外商投资企业工会", "外商投资企业工会", "按照《中国工会章程》的规定，民主选举产生的主席、副主席报上一级工会批准", .routine⟩
theorem rule_56290dbb403d_11 (e : Evidence) :
    completed check_56290dbb403d_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_56290dbb403d_11.scope = .yes ∧
    e.identity check_56290dbb403d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56290dbb403d_11.office check_56290dbb403d_11.task = .yes ∧
    e.recorded check_56290dbb403d_11.office check_56290dbb403d_11.task = .yes ∧ routeCheck check_56290dbb403d_11.route e = .yes :=
  completed_iff check_56290dbb403d_11 e
example : tests check_56290dbb403d_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十五条（节选）　外商投资企业工会对本企业执行国家和地方颁布的劳动管理、职工奖惩、工资福利、劳动保护、劳动保险、环境保护等法律、法规和规章的情况进行监督，通过联席会议等形式提出意见和建议。
指定主体实际经办的核对
-/
def check_56290dbb403d_15 : Rule :=
  ⟨"外商投资企业工会", "外商投资企业工会", "对本企业执行国家和地方颁布的劳动管理、职工奖惩、工资福利、劳动保护、劳动保险、环境保护等法律、法规和规章的情况进行监督，通过联席会议等形式提出意见和建议", .routine⟩
theorem rule_56290dbb403d_15 (e : Evidence) :
    completed check_56290dbb403d_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_56290dbb403d_15.scope = .yes ∧
    e.identity check_56290dbb403d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56290dbb403d_15.office check_56290dbb403d_15.task = .yes ∧
    e.recorded check_56290dbb403d_15.office check_56290dbb403d_15.task = .yes ∧ routeCheck check_56290dbb403d_15.route e = .yes :=
  completed_iff check_56290dbb403d_15 e
example : tests check_56290dbb403d_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十三条（节选）　外商投资企业工会依法维护女职工的合法权益和特殊利益，保障女职工的劳动权利和生产过程中的安全与健康。
指定主体实际经办的核对
-/
def check_56290dbb403d_23 : Rule :=
  ⟨"外商投资企业工会", "外商投资企业工会", "依法维护女职工的合法权益和特殊利益，保障女职工的劳动权利和生产过程中的安全与健康", .routine⟩
theorem rule_56290dbb403d_23 (e : Evidence) :
    completed check_56290dbb403d_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_56290dbb403d_23.scope = .yes ∧
    e.identity check_56290dbb403d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56290dbb403d_23.office check_56290dbb403d_23.task = .yes ∧
    e.recorded check_56290dbb403d_23.office check_56290dbb403d_23.task = .yes ∧ routeCheck check_56290dbb403d_23.route e = .yes :=
  completed_iff check_56290dbb403d_23 e
example : tests check_56290dbb403d_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十条（节选）　工会经费由本企业工会按照中华全国总工会制定的有关工会经费管理办法使用，并接受上一级工会的指导和监督。
指定主体实际经办的核对
-/
def check_56290dbb403d_30 : Rule :=
  ⟨"工会经费由", "本企业工会", "按照中华全国总工会制定的有关工会经费管理办法使用，并接受上一级工会的指导和监督", .routine⟩
theorem rule_56290dbb403d_30 (e : Evidence) :
    completed check_56290dbb403d_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_56290dbb403d_30.scope = .yes ∧
    e.identity check_56290dbb403d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56290dbb403d_30.office check_56290dbb403d_30.task = .yes ∧
    e.recorded check_56290dbb403d_30.office check_56290dbb403d_30.task = .yes ∧ routeCheck check_56290dbb403d_30.route e = .yes :=
  completed_iff check_56290dbb403d_30 e
example : tests check_56290dbb403d_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十三条（节选）　加入外商投资企业工会中的外籍职工离开本企业时，需交回工会会员证，如本人需要，由所在地方工会发给参加过中国工会的证明。
指定主体实际经办的核对
-/
def check_56290dbb403d_33 : Rule :=
  ⟨"加入外商投资企业工会中的外籍职工离开本企业时，需交回工会会员证，如本人需要，由", "所在地方工会", "发给参加过中国工会的证明", .routine⟩
theorem rule_56290dbb403d_33 (e : Evidence) :
    completed check_56290dbb403d_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_56290dbb403d_33.scope = .yes ∧
    e.identity check_56290dbb403d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56290dbb403d_33.office check_56290dbb403d_33.task = .yes ∧
    e.recorded check_56290dbb403d_33.office check_56290dbb403d_33.task = .yes ∧ routeCheck check_56290dbb403d_33.route e = .yes :=
  completed_iff check_56290dbb403d_33 e
example : tests check_56290dbb403d_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十五条（节选）　本条例由自治区、市、县总工会和政府有关部门监督实施。
指定主体实际经办的核对
-/
def check_56290dbb403d_35 : Rule :=
  ⟨"本条例由", "自治区、市、县总工会和政府有关部门", "监督实施", .routine⟩
theorem rule_56290dbb403d_35 (e : Evidence) :
    completed check_56290dbb403d_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_56290dbb403d_35.scope = .yes ∧
    e.identity check_56290dbb403d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56290dbb403d_35.office check_56290dbb403d_35.task = .yes ∧
    e.recorded check_56290dbb403d_35.office check_56290dbb403d_35.task = .yes ∧ routeCheck check_56290dbb403d_35.route e = .yes :=
  completed_iff check_56290dbb403d_35 e
example : tests check_56290dbb403d_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六条（节选）　自治区人民政府大数据主管部门负责本行政区域内大数据发展工作的统筹推进、指导协调和监督管理，推进数据资源体系建设并组织实施，培育数据市场。
指定主体实际经办的核对
-/
def check_78b8edc354ce_6 : Rule :=
  ⟨"自治区人民政府大数据主管部门", "自治区人民政府大数据主管部门", "负责本行政区域内大数据发展工作的统筹推进、指导协调和监督管理，推进数据资源体系建设并组织实施，培育数据市场", .routine⟩
theorem rule_78b8edc354ce_6 (e : Evidence) :
    completed check_78b8edc354ce_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_78b8edc354ce_6.scope = .yes ∧
    e.identity check_78b8edc354ce_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78b8edc354ce_6.office check_78b8edc354ce_6.task = .yes ∧
    e.recorded check_78b8edc354ce_6.office check_78b8edc354ce_6.task = .yes ∧ routeCheck check_78b8edc354ce_6.route e = .yes :=
  completed_iff check_78b8edc354ce_6 e
example : tests check_78b8edc354ce_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十八条（节选）　自治区人民政府组织建立自治区统一的公共数据运营平台。
指定主体实际经办的核对
-/
def check_78b8edc354ce_48 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "组织建立自治区统一的公共数据运营平台", .routine⟩
theorem rule_78b8edc354ce_48 (e : Evidence) :
    completed check_78b8edc354ce_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_78b8edc354ce_48.scope = .yes ∧
    e.identity check_78b8edc354ce_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78b8edc354ce_48.office check_78b8edc354ce_48.task = .yes ∧
    e.recorded check_78b8edc354ce_48.office check_78b8edc354ce_48.task = .yes ∧ routeCheck check_78b8edc354ce_48.route e = .yes :=
  completed_iff check_78b8edc354ce_48 e
example : tests check_78b8edc354ce_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十二条（节选）　自治区人民政府大数据主管部门会同有关部门依法制定数据交易规则，建立数据来源可确认、使用范围可界定、全流程可追溯、安全风险可防控的数据流通体系。
指定主体共同办理的核对
-/
def check_78b8edc354ce_52 : Rule :=
  ⟨"自治区人民政府大数据主管部门", "自治区人民政府大数据主管部门", "会同有关部门依法制定数据交易规则，建立数据来源可确认、使用范围可界定、全流程可追溯、安全风险可防控的数据流通体系", .coordination⟩
theorem rule_78b8edc354ce_52 (e : Evidence) :
    completed check_78b8edc354ce_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_78b8edc354ce_52.scope = .yes ∧
    e.identity check_78b8edc354ce_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78b8edc354ce_52.office check_78b8edc354ce_52.task = .yes ∧
    e.recorded check_78b8edc354ce_52.office check_78b8edc354ce_52.task = .yes ∧ routeCheck check_78b8edc354ce_52.route e = .yes :=
  completed_iff check_78b8edc354ce_52 e
example : tests check_78b8edc354ce_52 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十二条（节选）　鼓励自然人、法人和非法人组织在公共服务领域开发数据应用产品和场景，提供个性化、特色化服务，丰富服务产品供给，促进消费升级。
指定主体实际经办的核对
-/
def check_78b8edc354ce_62 : Rule :=
  ⟨"鼓励自然人、法人和非法人组织", "鼓励自然人、法人和非法人组织", "在公共服务领域开发数据应用产品和场景，提供个性化、特色化服务，丰富服务产品供给，促进消费升级", .routine⟩
theorem rule_78b8edc354ce_62 (e : Evidence) :
    completed check_78b8edc354ce_62 e = true ↔ e.sameMatter = true ∧ e.conditions check_78b8edc354ce_62.scope = .yes ∧
    e.identity check_78b8edc354ce_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78b8edc354ce_62.office check_78b8edc354ce_62.task = .yes ∧
    e.recorded check_78b8edc354ce_62.office check_78b8edc354ce_62.task = .yes ∧ routeCheck check_78b8edc354ce_62.route e = .yes :=
  completed_iff check_78b8edc354ce_62 e
example : tests check_78b8edc354ce_62 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十三条（节选）　鼓励生产经营单位根据需要制定并执行严于国家标准、行业标准或者地方标准的安全生产企业标准，参与制定国家标准、行业标准、地方标准，创建国际标准，推动标准和规则互认。
指定主体实际经办的核对
-/
def check_5a84430c13b4_23 : Rule :=
  ⟨"鼓励生产经营单位", "鼓励生产经营单位", "根据需要制定并执行严于国家标准、行业标准或者地方标准的安全生产企业标准，参与制定国家标准、行业标准、地方标准，创建国际标准，推动标准和规则互认", .routine⟩
theorem rule_5a84430c13b4_23 (e : Evidence) :
    completed check_5a84430c13b4_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a84430c13b4_23.scope = .yes ∧
    e.identity check_5a84430c13b4_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a84430c13b4_23.office check_5a84430c13b4_23.task = .yes ∧
    e.recorded check_5a84430c13b4_23.office check_5a84430c13b4_23.task = .yes ∧ routeCheck check_5a84430c13b4_23.route e = .yes :=
  completed_iff check_5a84430c13b4_23 e
example : tests check_5a84430c13b4_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十六条（节选）　鼓励生产经营单位按照负有安全生产监督管理职责的部门明确的检查事项及其具体检查内容和标准开展自检，并将自检结果及证明材料报送负有安全生产监督管理职责的部门。
指定主体实际经办的核对
-/
def check_5a84430c13b4_46 : Rule :=
  ⟨"鼓励生产经营单位", "鼓励生产经营单位", "按照负有安全生产监督管理职责的部门明确的检查事项及其具体检查内容和标准开展自检，并将自检结果及证明材料报送负有安全生产监督管理职责的部门", .routine⟩
theorem rule_5a84430c13b4_46 (e : Evidence) :
    completed check_5a84430c13b4_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a84430c13b4_46.scope = .yes ∧
    e.identity check_5a84430c13b4_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a84430c13b4_46.office check_5a84430c13b4_46.task = .yes ∧
    e.recorded check_5a84430c13b4_46.office check_5a84430c13b4_46.task = .yes ∧ routeCheck check_5a84430c13b4_46.route e = .yes :=
  completed_iff check_5a84430c13b4_46 e
example : tests check_5a84430c13b4_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十九条（节选）　壮文试点学校开展壮汉双语教学。
指定主体实际经办的核对
-/
def check_ef1d1c65a24d_19 : Rule :=
  ⟨"壮文试点学校", "壮文试点学校", "开展壮汉双语教学", .routine⟩
theorem rule_ef1d1c65a24d_19 (e : Evidence) :
    completed check_ef1d1c65a24d_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef1d1c65a24d_19.scope = .yes ∧
    e.identity check_ef1d1c65a24d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef1d1c65a24d_19.office check_ef1d1c65a24d_19.task = .yes ∧
    e.recorded check_ef1d1c65a24d_19.office check_ef1d1c65a24d_19.task = .yes ∧ routeCheck check_ef1d1c65a24d_19.route e = .yes :=
  completed_iff check_ef1d1c65a24d_19 e
example : tests check_ef1d1c65a24d_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十条（节选）　自治区人民政府教育行政部门负责审核推荐义务教育学校教材。
指定主体实际经办的核对
-/
def check_ef1d1c65a24d_20 : Rule :=
  ⟨"自治区人民政府教育行政部门", "自治区人民政府教育行政部门", "负责审核推荐义务教育学校教材", .routine⟩
theorem rule_ef1d1c65a24d_20 (e : Evidence) :
    completed check_ef1d1c65a24d_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef1d1c65a24d_20.scope = .yes ∧
    e.identity check_ef1d1c65a24d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef1d1c65a24d_20.office check_ef1d1c65a24d_20.task = .yes ∧
    e.recorded check_ef1d1c65a24d_20.office check_ef1d1c65a24d_20.task = .yes ∧ routeCheck check_ef1d1c65a24d_20.route e = .yes :=
  completed_iff check_ef1d1c65a24d_20 e
example : tests check_ef1d1c65a24d_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十二条（节选）　县级义务教育经费预算以县级人民政府教育行政部门为基本编制单位，由县级人民政府教育行政部门组织辖区内义务教育阶段学校按照规定要求和程序编制学校预算，并统一纳入教育行政部门预算。
指定主体实际经办的核对
-/
def check_ef1d1c65a24d_22 : Rule :=
  ⟨"县级义务教育经费预算以县级人民政府教育行政部门为基本编制单位，由", "县级人民政府教育行政部门", "组织辖区内义务教育阶段学校按照规定要求和程序编制学校预算，并统一纳入教育行政部门预算", .routine⟩
theorem rule_ef1d1c65a24d_22 (e : Evidence) :
    completed check_ef1d1c65a24d_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef1d1c65a24d_22.scope = .yes ∧
    e.identity check_ef1d1c65a24d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef1d1c65a24d_22.office check_ef1d1c65a24d_22.task = .yes ∧
    e.recorded check_ef1d1c65a24d_22.office check_ef1d1c65a24d_22.task = .yes ∧ routeCheck check_ef1d1c65a24d_22.route e = .yes :=
  completed_iff check_ef1d1c65a24d_22 e
example : tests check_ef1d1c65a24d_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十五条（节选）　公办义务教育阶段学校教职工工资由县级人民政府集中管理，并实行财政统一发放，保证教师工资按月按时足额发放。
指定主体实际经办的核对
-/
def check_ef1d1c65a24d_25 : Rule :=
  ⟨"公办义务教育阶段学校教职工工资由", "县级人民政府", "集中管理，并实行财政统一发放，保证教师工资按月按时足额发放", .routine⟩
theorem rule_ef1d1c65a24d_25 (e : Evidence) :
    completed check_ef1d1c65a24d_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef1d1c65a24d_25.scope = .yes ∧
    e.identity check_ef1d1c65a24d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef1d1c65a24d_25.office check_ef1d1c65a24d_25.task = .yes ∧
    e.recorded check_ef1d1c65a24d_25.office check_ef1d1c65a24d_25.task = .yes ∧ routeCheck check_ef1d1c65a24d_25.route e = .yes :=
  completed_iff check_ef1d1c65a24d_25 e
example : tests check_ef1d1c65a24d_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第三十五条（节选）　迁移和重新安装的费用由申请拆迁单位负担。
指定主体实际经办的核对
-/
def check_46bc5766f329_35 : Rule :=
  ⟨"迁移和重新安装的费用由", "申请拆迁单位", "负担", .routine⟩
theorem rule_46bc5766f329_35 (e : Evidence) :
    completed check_46bc5766f329_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_46bc5766f329_35.scope = .yes ∧
    e.identity check_46bc5766f329_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_46bc5766f329_35.office check_46bc5766f329_35.task = .yes ∧
    e.recorded check_46bc5766f329_35.office check_46bc5766f329_35.task = .yes ∧ routeCheck check_46bc5766f329_35.route e = .yes :=
  completed_iff check_46bc5766f329_35 e
example : tests check_46bc5766f329_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第八条（节选）　改划为城市道路的，由当地人民政府住房城乡建设主管部门负责管理。
指定主体实际经办的核对
-/
def check_88f858509487_8 : Rule :=
  ⟨"改划为城市道路的，由", "当地人民政府住房城乡建设主管部门", "负责管理", .routine⟩
theorem rule_88f858509487_8 (e : Evidence) :
    completed check_88f858509487_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_88f858509487_8.scope = .yes ∧
    e.identity check_88f858509487_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_88f858509487_8.office check_88f858509487_8.task = .yes ∧
    e.recorded check_88f858509487_8.office check_88f858509487_8.task = .yes ∧ routeCheck check_88f858509487_8.route e = .yes :=
  completed_iff check_88f858509487_8 e
example : tests check_88f858509487_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第五条（节选）　同级人民政府科学技术行政部门对农业技术推广工作进行指导。
指定主体实际经办的核对
-/
def check_6397d64f1279_5 : Rule :=
  ⟨"同级人民政府科学技术行政部门", "同级人民政府科学技术行政部门", "对农业技术推广工作进行指导", .routine⟩
theorem rule_6397d64f1279_5 (e : Evidence) :
    completed check_6397d64f1279_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6397d64f1279_5.scope = .yes ∧
    e.identity check_6397d64f1279_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6397d64f1279_5.office check_6397d64f1279_5.task = .yes ∧
    e.recorded check_6397d64f1279_5.office check_6397d64f1279_5.task = .yes ∧ routeCheck check_6397d64f1279_5.route e = .yes :=
  completed_iff check_6397d64f1279_5 e
example : tests check_6397d64f1279_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十八条（节选）　本办法具体应用中的问题由自治区人民政府解释。
指定主体实际经办的核对
-/
def check_60290c8d1d1c_28 : Rule :=
  ⟨"本办法具体应用中的问题由", "自治区人民政府", "解释", .routine⟩
theorem rule_60290c8d1d1c_28 (e : Evidence) :
    completed check_60290c8d1d1c_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_60290c8d1d1c_28.scope = .yes ∧
    e.identity check_60290c8d1d1c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60290c8d1d1c_28.office check_60290c8d1d1c_28.task = .yes ∧
    e.recorded check_60290c8d1d1c_28.office check_60290c8d1d1c_28.task = .yes ∧ routeCheck check_60290c8d1d1c_28.route e = .yes :=
  completed_iff check_60290c8d1d1c_28 e
example : tests check_60290c8d1d1c_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十三条（节选）　城乡规划主管部门组织编制的修建性详细规划报本级人民政府审定，镇、乡人民政府组织编制的修建性详细规划报上一级人民政府审定。
指定主体实际经办的核对
-/
def check_eb01f3285929_13 : Rule :=
  ⟨"城乡规划主管部门", "城乡规划主管部门", "组织编制的修建性详细规划报本级人民政府审定，镇、乡人民政府组织编制的修建性详细规划报上一级人民政府审定", .routine⟩
theorem rule_eb01f3285929_13 (e : Evidence) :
    completed check_eb01f3285929_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb01f3285929_13.scope = .yes ∧
    e.identity check_eb01f3285929_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb01f3285929_13.office check_eb01f3285929_13.task = .yes ∧
    e.recorded check_eb01f3285929_13.office check_eb01f3285929_13.task = .yes ∧ routeCheck check_eb01f3285929_13.route e = .yes :=
  completed_iff check_eb01f3285929_13 e
example : tests check_eb01f3285929_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十六条（节选）　城乡规划许可有关证件，在设区城市规划区内的，由设区城市人民政府城乡规划主管部门核发。
指定主体实际经办的核对
-/
def check_eb01f3285929_26 : Rule :=
  ⟨"城乡规划许可有关证件，在设区城市规划区内的，由", "设区城市人民政府城乡规划主管部门", "核发", .routine⟩
theorem rule_eb01f3285929_26 (e : Evidence) :
    completed check_eb01f3285929_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb01f3285929_26.scope = .yes ∧
    e.identity check_eb01f3285929_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb01f3285929_26.office check_eb01f3285929_26.task = .yes ∧
    e.recorded check_eb01f3285929_26.office check_eb01f3285929_26.task = .yes ∧ routeCheck check_eb01f3285929_26.route e = .yes :=
  completed_iff check_eb01f3285929_26 e
example : tests check_eb01f3285929_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十条（节选）　本办法第五十八条、第五十九条规定的建设工程造价，由设区城市人民政府住房和城乡建设行政主管部门公布，每半年公布一次。
指定主体实际经办的核对
-/
def check_eb01f3285929_60 : Rule :=
  ⟨"本办法第五十八条、第五十九条规定的建设工程造价，由", "设区城市人民政府住房和城乡建设行政主管部门", "公布，每半年公布一次", .routine⟩
theorem rule_eb01f3285929_60 (e : Evidence) :
    completed check_eb01f3285929_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb01f3285929_60.scope = .yes ∧
    e.identity check_eb01f3285929_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb01f3285929_60.office check_eb01f3285929_60.task = .yes ∧
    e.recorded check_eb01f3285929_60.office check_eb01f3285929_60.task = .yes ∧ routeCheck check_eb01f3285929_60.route e = .yes :=
  completed_iff check_eb01f3285929_60 e
example : tests check_eb01f3285929_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二条（节选）　居民委员会在不设区的市、市辖区的人民政府和街道办事处的指导、支持和帮助下开展工作。
指定主体实际经办的核对
-/
def check_f322ead241b9_2 : Rule :=
  ⟨"居民委员会", "居民委员会", "在不设区的市、市辖区的人民政府和街道办事处的指导、支持和帮助下开展工作", .routine⟩
theorem rule_f322ead241b9_2 (e : Evidence) :
    completed check_f322ead241b9_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_f322ead241b9_2.scope = .yes ∧
    e.identity check_f322ead241b9_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f322ead241b9_2.office check_f322ead241b9_2.task = .yes ∧
    e.recorded check_f322ead241b9_2.office check_f322ead241b9_2.task = .yes ∧ routeCheck check_f322ead241b9_2.route e = .yes :=
  completed_iff check_f322ead241b9_2 e
example : tests check_f322ead241b9_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第四条（节选）　居民委员会依照《中华人民共和国城市居民委员会组织法》的相关规定，履行其职责。
指定主体实际经办的核对
-/
def check_f322ead241b9_4 : Rule :=
  ⟨"居民委员会", "居民委员会", "依照《中华人民共和国城市居民委员会组织法》的相关规定，履行其职责", .routine⟩
theorem rule_f322ead241b9_4 (e : Evidence) :
    completed check_f322ead241b9_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f322ead241b9_4.scope = .yes ∧
    e.identity check_f322ead241b9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f322ead241b9_4.office check_f322ead241b9_4.task = .yes ∧
    e.recorded check_f322ead241b9_4.office check_f322ead241b9_4.task = .yes ∧ routeCheck check_f322ead241b9_4.route e = .yes :=
  completed_iff check_f322ead241b9_4 e
example : tests check_f322ead241b9_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第八条（节选）　具体名额由所在地的人民政府根据居民委员会规模大小、工作任务和经济条件，以及多数居民的意见确定。
指定主体实际经办的核对
-/
def check_f322ead241b9_8 : Rule :=
  ⟨"具体名额由", "所在地的人民政府", "根据居民委员会规模大小、工作任务和经济条件，以及多数居民的意见确定", .routine⟩
theorem rule_f322ead241b9_8 (e : Evidence) :
    completed check_f322ead241b9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_f322ead241b9_8.scope = .yes ∧
    e.identity check_f322ead241b9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f322ead241b9_8.office check_f322ead241b9_8.task = .yes ∧
    e.recorded check_f322ead241b9_8.office check_f322ead241b9_8.task = .yes ∧ routeCheck check_f322ead241b9_8.route e = .yes :=
  completed_iff check_f322ead241b9_8 e
example : tests check_f322ead241b9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十条（节选）　居民委员会的选举，由居民选举委员会主持。
指定主体实际经办的核对
-/
def check_f322ead241b9_10 : Rule :=
  ⟨"居民委员会的选举，由", "居民选举委员会", "主持", .routine⟩
theorem rule_f322ead241b9_10 (e : Evidence) :
    completed check_f322ead241b9_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_f322ead241b9_10.scope = .yes ∧
    e.identity check_f322ead241b9_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f322ead241b9_10.office check_f322ead241b9_10.task = .yes ∧
    e.recorded check_f322ead241b9_10.office check_f322ead241b9_10.task = .yes ∧ routeCheck check_f322ead241b9_10.route e = .yes :=
  completed_iff check_f322ead241b9_10 e
example : tests check_f322ead241b9_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十五条（节选）　居民委员会日常运转经费、成员报酬及其标准，由不设区的市、市辖区的人民政府或者上级人民政府规定并拨付。
指定主体实际经办的核对
-/
def check_f322ead241b9_25 : Rule :=
  ⟨"居民委员会日常运转经费、成员报酬及其标准，由", "不设区的市、市辖区的人民政府或者上级人民政府", "规定并拨付", .routine⟩
theorem rule_f322ead241b9_25 (e : Evidence) :
    completed check_f322ead241b9_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_f322ead241b9_25.scope = .yes ∧
    e.identity check_f322ead241b9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f322ead241b9_25.office check_f322ead241b9_25.task = .yes ∧
    e.recorded check_f322ead241b9_25.office check_f322ead241b9_25.task = .yes ∧ routeCheck check_f322ead241b9_25.route e = .yes :=
  completed_iff check_f322ead241b9_25 e
example : tests check_f322ead241b9_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十六条（节选）　具体办法由居民委员会所在的市人民政府制定。
指定主体实际经办的核对
-/
def check_f322ead241b9_26 : Rule :=
  ⟨"具体办法由", "居民委员会所在的市人民政府", "制定", .routine⟩
theorem rule_f322ead241b9_26 (e : Evidence) :
    completed check_f322ead241b9_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_f322ead241b9_26.scope = .yes ∧
    e.identity check_f322ead241b9_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f322ead241b9_26.office check_f322ead241b9_26.task = .yes ∧
    e.recorded check_f322ead241b9_26.office check_f322ead241b9_26.task = .yes ∧ routeCheck check_f322ead241b9_26.route e = .yes :=
  completed_iff check_f322ead241b9_26 e
example : tests check_f322ead241b9_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十四条（节选）　评标由招标人依法组建的评标委员会负责。
指定主体实际经办的核对
-/
def check_a840c81e489b_24 : Rule :=
  ⟨"评标由", "招标人依法组建的评标委员会", "负责", .routine⟩
theorem rule_a840c81e489b_24 (e : Evidence) :
    completed check_a840c81e489b_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_a840c81e489b_24.scope = .yes ∧
    e.identity check_a840c81e489b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a840c81e489b_24.office check_a840c81e489b_24.task = .yes ∧
    e.recorded check_a840c81e489b_24.office check_a840c81e489b_24.task = .yes ∧ routeCheck check_a840c81e489b_24.route e = .yes :=
  completed_iff check_a840c81e489b_24 e
example : tests check_a840c81e489b_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十五条（节选）　进入招标投标集中交易平台招标投标的项目实行目录管理，集中交易目录由自治区和设区的市人民政府制定并公布。
指定主体实际经办的核对
-/
def check_a840c81e489b_35 : Rule :=
  ⟨"进入招标投标集中交易平台招标投标的项目实行目录管理，集中交易目录由", "自治区和设区的市人民政府", "制定并公布", .routine⟩
theorem rule_a840c81e489b_35 (e : Evidence) :
    completed check_a840c81e489b_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_a840c81e489b_35.scope = .yes ∧
    e.identity check_a840c81e489b_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a840c81e489b_35.office check_a840c81e489b_35.task = .yes ∧
    e.recorded check_a840c81e489b_35.office check_a840c81e489b_35.task = .yes ∧ routeCheck check_a840c81e489b_35.route e = .yes :=
  completed_iff check_a840c81e489b_35 e
example : tests check_a840c81e489b_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第六条（节选）　学校和其他教育机构根据国家有关规定，自主进行教师管理工作。
指定主体实际经办的核对
-/
def check_dc5ccb12a94a_6 : Rule :=
  ⟨"学校和其他教育机构", "学校和其他教育机构", "根据国家有关规定，自主进行教师管理工作", .routine⟩
theorem rule_dc5ccb12a94a_6 (e : Evidence) :
    completed check_dc5ccb12a94a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc5ccb12a94a_6.scope = .yes ∧
    e.identity check_dc5ccb12a94a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc5ccb12a94a_6.office check_dc5ccb12a94a_6.task = .yes ∧
    e.recorded check_dc5ccb12a94a_6.office check_dc5ccb12a94a_6.task = .yes ∧ routeCheck check_dc5ccb12a94a_6.route e = .yes :=
  completed_iff check_dc5ccb12a94a_6 e
example : tests check_dc5ccb12a94a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三条（节选）　乡镇人民政府、街道办事处负责本辖区未成年人保护的具体工作，并确定专职或者兼职人员，协助未成年人保护委员会开展工作。
指定主体实际经办的核对
-/
def check_8874921c0d76_3 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "负责本辖区未成年人保护的具体工作，并确定专职或者兼职人员，协助未成年人保护委员会开展工作", .routine⟩
theorem rule_8874921c0d76_3 (e : Evidence) :
    completed check_8874921c0d76_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_8874921c0d76_3.scope = .yes ∧
    e.identity check_8874921c0d76_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8874921c0d76_3.office check_8874921c0d76_3.task = .yes ∧
    e.recorded check_8874921c0d76_3.office check_8874921c0d76_3.task = .yes ∧ routeCheck check_8874921c0d76_3.route e = .yes :=
  completed_iff check_8874921c0d76_3 e
example : tests check_8874921c0d76_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十三条（节选）　托管机构或者培训机构的具体管理办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_8874921c0d76_33 : Rule :=
  ⟨"托管机构或者培训机构的具体管理办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_8874921c0d76_33 (e : Evidence) :
    completed check_8874921c0d76_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_8874921c0d76_33.scope = .yes ∧
    e.identity check_8874921c0d76_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8874921c0d76_33.office check_8874921c0d76_33.task = .yes ∧
    e.recorded check_8874921c0d76_33.office check_8874921c0d76_33.task = .yes ∧ routeCheck check_8874921c0d76_33.route e = .yes :=
  completed_iff check_8874921c0d76_33 e
example : tests check_8874921c0d76_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二条（节选）　村民委员会向村民会议、村民代表会议负责并报告工作。
指定主体实际经办的核对
-/
def check_3eb5c590b56d_2 : Rule :=
  ⟨"村民委员会", "村民委员会", "向村民会议、村民代表会议负责并报告工作", .routine⟩
theorem rule_3eb5c590b56d_2 (e : Evidence) :
    completed check_3eb5c590b56d_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_3eb5c590b56d_2.scope = .yes ∧
    e.identity check_3eb5c590b56d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3eb5c590b56d_2.office check_3eb5c590b56d_2.task = .yes ∧
    e.recorded check_3eb5c590b56d_2.office check_3eb5c590b56d_2.task = .yes ∧ routeCheck check_3eb5c590b56d_2.route e = .yes :=
  completed_iff check_3eb5c590b56d_2 e
example : tests check_3eb5c590b56d_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第五条（节选）　村民委员会根据村民居住状况、人口多少，按照便于村民自治，有利于经济发展和基层治理的原则设立。
指定主体实际经办的核对
-/
def check_3eb5c590b56d_5 : Rule :=
  ⟨"村民委员会", "村民委员会", "根据村民居住状况、人口多少，按照便于村民自治，有利于经济发展和基层治理的原则设立", .routine⟩
theorem rule_3eb5c590b56d_5 (e : Evidence) :
    completed check_3eb5c590b56d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3eb5c590b56d_5.scope = .yes ∧
    e.identity check_3eb5c590b56d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3eb5c590b56d_5.office check_3eb5c590b56d_5.task = .yes ∧
    e.recorded check_3eb5c590b56d_5.office check_3eb5c590b56d_5.task = .yes ∧ routeCheck check_3eb5c590b56d_5.route e = .yes :=
  completed_iff check_3eb5c590b56d_5 e
example : tests check_3eb5c590b56d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第九条（节选）　村民委员会依照《中华人民共和国村民委员会组织法》的相关规定，履行其职责。
指定主体实际经办的核对
-/
def check_3eb5c590b56d_9 : Rule :=
  ⟨"村民委员会", "村民委员会", "依照《中华人民共和国村民委员会组织法》的相关规定，履行其职责", .routine⟩
theorem rule_3eb5c590b56d_9 (e : Evidence) :
    completed check_3eb5c590b56d_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_3eb5c590b56d_9.scope = .yes ∧
    e.identity check_3eb5c590b56d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3eb5c590b56d_9.office check_3eb5c590b56d_9.task = .yes ∧
    e.recorded check_3eb5c590b56d_9.office check_3eb5c590b56d_9.task = .yes ∧ routeCheck check_3eb5c590b56d_9.route e = .yes :=
  completed_iff check_3eb5c590b56d_9 e
example : tests check_3eb5c590b56d_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十四条（节选）　组长、副组长由村民委员会召集该村民小组会议推选产生。
指定主体实际经办的核对
-/
def check_3eb5c590b56d_14 : Rule :=
  ⟨"组长、副组长由", "村民委员会", "召集该村民小组会议推选产生", .routine⟩
theorem rule_3eb5c590b56d_14 (e : Evidence) :
    completed check_3eb5c590b56d_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_3eb5c590b56d_14.scope = .yes ∧
    e.identity check_3eb5c590b56d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3eb5c590b56d_14.office check_3eb5c590b56d_14.task = .yes ∧
    e.recorded check_3eb5c590b56d_14.office check_3eb5c590b56d_14.task = .yes ∧ routeCheck check_3eb5c590b56d_14.route e = .yes :=
  completed_iff check_3eb5c590b56d_14 e
example : tests check_3eb5c590b56d_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十条（节选）　村务监督委员会成员因职务终止或者其他原因出缺的，由村民委员会召集村民会议或者村民代表会议在村民中补选。
指定主体实际经办的核对
-/
def check_3eb5c590b56d_30 : Rule :=
  ⟨"村务监督委员会成员因职务终止或者其他原因出缺的，由", "村民委员会", "召集村民会议或者村民代表会议在村民中补选", .routine⟩
theorem rule_3eb5c590b56d_30 (e : Evidence) :
    completed check_3eb5c590b56d_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_3eb5c590b56d_30.scope = .yes ∧
    e.identity check_3eb5c590b56d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3eb5c590b56d_30.office check_3eb5c590b56d_30.task = .yes ∧
    e.recorded check_3eb5c590b56d_30.office check_3eb5c590b56d_30.task = .yes ∧ routeCheck check_3eb5c590b56d_30.route e = .yes :=
  completed_iff check_3eb5c590b56d_30 e
example : tests check_3eb5c590b56d_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十二条（节选）　民主评议每年至少进行一次，由村务监督委员会主持。
指定主体实际经办的核对
-/
def check_3eb5c590b56d_32 : Rule :=
  ⟨"民主评议每年至少进行一次，由", "村务监督委员会", "主持", .routine⟩
theorem rule_3eb5c590b56d_32 (e : Evidence) :
    completed check_3eb5c590b56d_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_3eb5c590b56d_32.scope = .yes ∧
    e.identity check_3eb5c590b56d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3eb5c590b56d_32.office check_3eb5c590b56d_32.task = .yes ∧
    e.recorded check_3eb5c590b56d_32.office check_3eb5c590b56d_32.task = .yes ∧ routeCheck check_3eb5c590b56d_32.route e = .yes :=
  completed_iff check_3eb5c590b56d_32 e
example : tests check_3eb5c590b56d_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十八条（节选）　具体办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_62b6d113b4d1_18 : Rule :=
  ⟨"具体办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_62b6d113b4d1_18 (e : Evidence) :
    completed check_62b6d113b4d1_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_62b6d113b4d1_18.scope = .yes ∧
    e.identity check_62b6d113b4d1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_62b6d113b4d1_18.office check_62b6d113b4d1_18.task = .yes ∧
    e.recorded check_62b6d113b4d1_18.office check_62b6d113b4d1_18.task = .yes ∧ routeCheck check_62b6d113b4d1_18.route e = .yes :=
  completed_iff check_62b6d113b4d1_18 e
example : tests check_62b6d113b4d1_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十六条（节选）　封山面积、界限、时间和方式由乡、镇或者县级人民政府确定。
指定主体实际经办的核对
-/
def check_62b6d113b4d1_26 : Rule :=
  ⟨"封山面积、界限、时间和方式由", "乡、镇或者县级人民政府", "确定", .routine⟩
theorem rule_62b6d113b4d1_26 (e : Evidence) :
    completed check_62b6d113b4d1_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_62b6d113b4d1_26.scope = .yes ∧
    e.identity check_62b6d113b4d1_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_62b6d113b4d1_26.office check_62b6d113b4d1_26.task = .yes ∧
    e.recorded check_62b6d113b4d1_26.office check_62b6d113b4d1_26.task = .yes ∧ routeCheck check_62b6d113b4d1_26.route e = .yes :=
  completed_iff check_62b6d113b4d1_26 e
example : tests check_62b6d113b4d1_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十九条（节选）　农村重度残疾人、享受农村或者城市最低生活保障家庭的残疾人参加社会保险的，个人缴纳部分由人民政府负担。
指定主体实际经办的核对
-/
def check_aabcd80cb4c1_29 : Rule :=
  ⟨"农村重度残疾人、享受农村或者城市最低生活保障家庭的残疾人参加社会保险的，个人缴纳部分由", "人民政府", "负担", .routine⟩
theorem rule_aabcd80cb4c1_29 (e : Evidence) :
    completed check_aabcd80cb4c1_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_aabcd80cb4c1_29.scope = .yes ∧
    e.identity check_aabcd80cb4c1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aabcd80cb4c1_29.office check_aabcd80cb4c1_29.task = .yes ∧
    e.recorded check_aabcd80cb4c1_29.office check_aabcd80cb4c1_29.task = .yes ∧ routeCheck check_aabcd80cb4c1_29.route e = .yes :=
  completed_iff check_aabcd80cb4c1_29 e
example : tests check_aabcd80cb4c1_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第四条（节选）　自治区人民政府水行政主管部门负责本自治区水资源的统一管理和监督工作。
指定主体实际经办的核对
-/
def check_1082d7ebd9a5_4 : Rule :=
  ⟨"自治区人民政府水行政主管部门", "自治区人民政府水行政主管部门", "负责本自治区水资源的统一管理和监督工作", .routine⟩
theorem rule_1082d7ebd9a5_4 (e : Evidence) :
    completed check_1082d7ebd9a5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_1082d7ebd9a5_4.scope = .yes ∧
    e.identity check_1082d7ebd9a5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1082d7ebd9a5_4.office check_1082d7ebd9a5_4.task = .yes ∧
    e.recorded check_1082d7ebd9a5_4.office check_1082d7ebd9a5_4.task = .yes ∧ routeCheck check_1082d7ebd9a5_4.route e = .yes :=
  completed_iff check_1082d7ebd9a5_4 e
example : tests check_1082d7ebd9a5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十一条（节选）　兴建水工程需要移民的，由建设单位会同当地人民政府编制移民安置规划，与工程设计书同时送有关主管部门依法审批。
指定主体共同办理的核对
-/
def check_1082d7ebd9a5_11 : Rule :=
  ⟨"兴建水工程需要移民的，由", "建设单位", "会同当地人民政府编制移民安置规划，与工程设计书同时送有关主管部门依法审批", .coordination⟩
theorem rule_1082d7ebd9a5_11 (e : Evidence) :
    completed check_1082d7ebd9a5_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_1082d7ebd9a5_11.scope = .yes ∧
    e.identity check_1082d7ebd9a5_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1082d7ebd9a5_11.office check_1082d7ebd9a5_11.task = .yes ∧
    e.recorded check_1082d7ebd9a5_11.office check_1082d7ebd9a5_11.task = .yes ∧ routeCheck check_1082d7ebd9a5_11.route e = .yes :=
  completed_iff check_1082d7ebd9a5_11 e
example : tests check_1082d7ebd9a5_11 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十二条（节选）　自治区人民政府发展改革部门和水行政主管部门负责本自治区水资源的宏观调配。
指定主体实际经办的核对
-/
def check_1082d7ebd9a5_22 : Rule :=
  ⟨"自治区人民政府发展改革部门和水行政主管部门", "自治区人民政府发展改革部门和水行政主管部门", "负责本自治区水资源的宏观调配", .routine⟩
theorem rule_1082d7ebd9a5_22 (e : Evidence) :
    completed check_1082d7ebd9a5_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_1082d7ebd9a5_22.scope = .yes ∧
    e.identity check_1082d7ebd9a5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1082d7ebd9a5_22.office check_1082d7ebd9a5_22.task = .yes ∧
    e.recorded check_1082d7ebd9a5_22.office check_1082d7ebd9a5_22.task = .yes ∧ routeCheck check_1082d7ebd9a5_22.route e = .yes :=
  completed_iff check_1082d7ebd9a5_22 e
example : tests check_1082d7ebd9a5_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十一条（节选）　（二）主机功率大于441千瓦（600马力）的海洋大型拖网、围网捕捞作业的捕捞许可证以及自治区外的单位和个人进入本自治区管辖的水域从事捕捞作业的捕捞许可证，由自治区人民政府渔业行政主管部门按照国家下达的船网工具控制指标批准发放。
指定主体实际经办的核对
-/
def check_c58b2087891c_21 : Rule :=
  ⟨"（二）主机功率大于441千瓦（600马力）的海洋大型拖网、围网捕捞作业的捕捞许可证以及自治区外的单位和个人进入本自治区管辖的水域从事捕捞作业的捕捞许可证，由", "自治区人民政府渔业行政主管部门", "按照国家下达的船网工具控制指标批准发放", .routine⟩
theorem rule_c58b2087891c_21 (e : Evidence) :
    completed check_c58b2087891c_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_c58b2087891c_21.scope = .yes ∧
    e.identity check_c58b2087891c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c58b2087891c_21.office check_c58b2087891c_21.task = .yes ∧
    e.recorded check_c58b2087891c_21.office check_c58b2087891c_21.task = .yes ∧ routeCheck check_c58b2087891c_21.route e = .yes :=
  completed_iff check_c58b2087891c_21 e
example : tests check_c58b2087891c_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十二条（节选）　各级人民政府对在节能管理、节能科学技术研究、节能产品与技术推广应用中有显著成绩以及举报严重浪费能源行为的单位和个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_42a2ead5104d_32 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对在节能管理、节能科学技术研究、节能产品与技术推广应用中有显著成绩以及举报严重浪费能源行为的单位和个人，给予表彰和奖励", .routine⟩
theorem rule_42a2ead5104d_32 (e : Evidence) :
    completed check_42a2ead5104d_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_42a2ead5104d_32.scope = .yes ∧
    e.identity check_42a2ead5104d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_42a2ead5104d_32.office check_42a2ead5104d_32.task = .yes ∧
    e.recorded check_42a2ead5104d_32.office check_42a2ead5104d_32.task = .yes ∧ routeCheck check_42a2ead5104d_32.route e = .yes :=
  completed_iff check_42a2ead5104d_32 e
example : tests check_42a2ead5104d_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第九条（节选）　宣誓仪式由任命机关组织。
指定主体实际经办的核对
-/
def check_4bc314b5ed1b_9 : Rule :=
  ⟨"宣誓仪式由", "任命机关", "组织", .routine⟩
theorem rule_4bc314b5ed1b_9 (e : Evidence) :
    completed check_4bc314b5ed1b_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_4bc314b5ed1b_9.scope = .yes ∧
    e.identity check_4bc314b5ed1b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4bc314b5ed1b_9.office check_4bc314b5ed1b_9.task = .yes ∧
    e.recorded check_4bc314b5ed1b_9.office check_4bc314b5ed1b_9.task = .yes ∧ routeCheck check_4bc314b5ed1b_9.route e = .yes :=
  completed_iff check_4bc314b5ed1b_9 e
example : tests check_4bc314b5ed1b_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第八条（节选）　自治区人民政府建立巴马盘阳河流域生态环境保护协调机制，统筹协调、解决巴马盘阳河流域生态环境保护政策、资金投入、项目建设等重大问题。
指定主体实际经办的核对
-/
def check_43f787d9297f_8 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立巴马盘阳河流域生态环境保护协调机制，统筹协调、解决巴马盘阳河流域生态环境保护政策、资金投入、项目建设等重大问题", .routine⟩
theorem rule_43f787d9297f_8 (e : Evidence) :
    completed check_43f787d9297f_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_43f787d9297f_8.scope = .yes ∧
    e.identity check_43f787d9297f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43f787d9297f_8.office check_43f787d9297f_8.task = .yes ∧
    e.recorded check_43f787d9297f_8.office check_43f787d9297f_8.task = .yes ∧ routeCheck check_43f787d9297f_8.route e = .yes :=
  completed_iff check_43f787d9297f_8 e
example : tests check_43f787d9297f_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第五条（节选）　工商、物价、审计、财政、金融等部门按照各自职责，配合建设行政主管部门做好建筑市场的监督管理工作。
指定主体实际经办的核对
-/
def check_6dcfe50c32d3_5 : Rule :=
  ⟨"工商、物价、审计、财政、金融等部门", "工商、物价、审计、财政、金融等部门", "按照各自职责，配合建设行政主管部门做好建筑市场的监督管理工作", .routine⟩
theorem rule_6dcfe50c32d3_5 (e : Evidence) :
    completed check_6dcfe50c32d3_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6dcfe50c32d3_5.scope = .yes ∧
    e.identity check_6dcfe50c32d3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6dcfe50c32d3_5.office check_6dcfe50c32d3_5.task = .yes ∧
    e.recorded check_6dcfe50c32d3_5.office check_6dcfe50c32d3_5.task = .yes ∧ routeCheck check_6dcfe50c32d3_5.route e = .yes :=
  completed_iff check_6dcfe50c32d3_5 e
example : tests check_6dcfe50c32d3_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第五条（节选）　业主、勘察单位、设计单位、施工单位、工程监理单位依法对建设工程质量负责。
指定主体实际经办的核对
-/
def check_e8d6f1c2289c_5 : Rule :=
  ⟨"业主、勘察单位、设计单位、施工单位、工程监理单位", "业主、勘察单位、设计单位、施工单位、工程监理单位", "依法对建设工程质量负责", .routine⟩
theorem rule_e8d6f1c2289c_5 (e : Evidence) :
    completed check_e8d6f1c2289c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e8d6f1c2289c_5.scope = .yes ∧
    e.identity check_e8d6f1c2289c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e8d6f1c2289c_5.office check_e8d6f1c2289c_5.task = .yes ∧
    e.recorded check_e8d6f1c2289c_5.office check_e8d6f1c2289c_5.task = .yes ∧ routeCheck check_e8d6f1c2289c_5.route e = .yes :=
  completed_iff check_e8d6f1c2289c_5 e
example : tests check_e8d6f1c2289c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十二条（节选）　鼓励政府依法和社会资本合作进行开发区公共服务、基础设施项目建设。
指定主体实际经办的核对
-/
def check_be749c895b3d_12 : Rule :=
  ⟨"鼓励政府", "鼓励政府", "依法和社会资本合作进行开发区公共服务、基础设施项目建设", .routine⟩
theorem rule_be749c895b3d_12 (e : Evidence) :
    completed check_be749c895b3d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_be749c895b3d_12.scope = .yes ∧
    e.identity check_be749c895b3d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be749c895b3d_12.office check_be749c895b3d_12.task = .yes ∧
    e.recorded check_be749c895b3d_12.office check_be749c895b3d_12.task = .yes ∧ routeCheck check_be749c895b3d_12.route e = .yes :=
  completed_iff check_be749c895b3d_12 e
example : tests check_be749c895b3d_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十五条（节选）　设立国家级开发区或者自治区级开发区升级为国家级开发区，由设区的市人民政府向自治区人民政府提出申请，交自治区人民政府开发区主管部门按照职责分工会同有关部门共同研究，提出审核意见报自治区人民政府转报国务院审批。
指定主体实际经办的核对
-/
def check_be749c895b3d_15 : Rule :=
  ⟨"设立国家级开发区或者自治区级开发区升级为国家级开发区，由", "设区的市人民政府", "向自治区人民政府提出申请，交自治区人民政府开发区主管部门按照职责分工会同有关部门共同研究，提出审核意见报自治区人民政府转报国务院审批", .routine⟩
theorem rule_be749c895b3d_15 (e : Evidence) :
    completed check_be749c895b3d_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_be749c895b3d_15.scope = .yes ∧
    e.identity check_be749c895b3d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be749c895b3d_15.office check_be749c895b3d_15.task = .yes ∧
    e.recorded check_be749c895b3d_15.office check_be749c895b3d_15.task = .yes ∧ routeCheck check_be749c895b3d_15.route e = .yes :=
  completed_iff check_be749c895b3d_15 e
example : tests check_be749c895b3d_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十七条（节选）　鼓励有条件的开发区与其他国家（地区）、跨国公司开展国际合作，支持各类国际合作开发区建设，促进融入国际产业链、供应链。
指定主体实际经办的核对
-/
def check_be749c895b3d_17 : Rule :=
  ⟨"鼓励有条件的开发区与其他国家（地区）、跨国公司", "鼓励有条件的开发区与其他国家（地区）、跨国公司", "开展国际合作，支持各类国际合作开发区建设，促进融入国际产业链、供应链", .routine⟩
theorem rule_be749c895b3d_17 (e : Evidence) :
    completed check_be749c895b3d_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_be749c895b3d_17.scope = .yes ∧
    e.identity check_be749c895b3d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be749c895b3d_17.office check_be749c895b3d_17.task = .yes ∧
    e.recorded check_be749c895b3d_17.office check_be749c895b3d_17.task = .yes ∧ routeCheck check_be749c895b3d_17.route e = .yes :=
  completed_iff check_be749c895b3d_17 e
example : tests check_be749c895b3d_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十八条（节选）　开发区动态管理办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_be749c895b3d_18 : Rule :=
  ⟨"开发区动态管理办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_be749c895b3d_18 (e : Evidence) :
    completed check_be749c895b3d_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_be749c895b3d_18.scope = .yes ∧
    e.identity check_be749c895b3d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be749c895b3d_18.office check_be749c895b3d_18.task = .yes ∧
    e.recorded check_be749c895b3d_18.office check_be749c895b3d_18.task = .yes ∧ routeCheck check_be749c895b3d_18.route e = .yes :=
  completed_iff check_be749c895b3d_18 e
example : tests check_be749c895b3d_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十条（节选）　支持开发区内相关企业承担国家和自治区科技计划项目，支持重大创新成果在开发区落地转化并实现产品化、产业化。
指定主体实际经办的核对
-/
def check_be749c895b3d_50 : Rule :=
  ⟨"支持开发区内相关企业", "支持开发区内相关企业", "承担国家和自治区科技计划项目，支持重大创新成果在开发区落地转化并实现产品化、产业化", .routine⟩
theorem rule_be749c895b3d_50 (e : Evidence) :
    completed check_be749c895b3d_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_be749c895b3d_50.scope = .yes ∧
    e.identity check_be749c895b3d_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be749c895b3d_50.office check_be749c895b3d_50.task = .yes ∧
    e.recorded check_be749c895b3d_50.office check_be749c895b3d_50.task = .yes ∧ routeCheck check_be749c895b3d_50.route e = .yes :=
  completed_iff check_be749c895b3d_50 e
example : tests check_be749c895b3d_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十二条（节选）　参加征兵工作的人员，其工资、奖金和其他补贴，由其所在单位按照原标准发放。
指定主体实际经办的核对
-/
def check_e77a4d17dba5_22 : Rule :=
  ⟨"参加征兵工作的人员，其工资、奖金和其他补贴，由", "其所在单位", "按照原标准发放", .routine⟩
theorem rule_e77a4d17dba5_22 (e : Evidence) :
    completed check_e77a4d17dba5_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_e77a4d17dba5_22.scope = .yes ∧
    e.identity check_e77a4d17dba5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e77a4d17dba5_22.office check_e77a4d17dba5_22.task = .yes ∧
    e.recorded check_e77a4d17dba5_22.office check_e77a4d17dba5_22.task = .yes ∧ routeCheck check_e77a4d17dba5_22.route e = .yes :=
  completed_iff check_e77a4d17dba5_22 e
example : tests check_e77a4d17dba5_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十五条（节选）　鼓励企业、社会组织和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
指定主体实际经办的核对
-/
def check_36cb7aec25a5_35 : Rule :=
  ⟨"鼓励企业、社会组织和其他组织", "鼓励企业、社会组织和其他组织", "在同等条件下优先招用有良好志愿服务记录的志愿者", .routine⟩
theorem rule_36cb7aec25a5_35 (e : Evidence) :
    completed check_36cb7aec25a5_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_36cb7aec25a5_35.scope = .yes ∧
    e.identity check_36cb7aec25a5_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36cb7aec25a5_35.office check_36cb7aec25a5_35.task = .yes ∧
    e.recorded check_36cb7aec25a5_35.office check_36cb7aec25a5_35.task = .yes ∧ routeCheck check_36cb7aec25a5_35.route e = .yes :=
  completed_iff check_36cb7aec25a5_35 e
example : tests check_36cb7aec25a5_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十七条（节选）　技术合同的价款、报酬或者使用费，由当事人根据技术成果的经济效益和社会效益、研究开发技术的成本、技术成果工业化开发程度、智力劳动的强度以及当事人享有的权益和承担的责任等，协商议定。
指定主体实际经办的核对
-/
def check_c787f8783220_27 : Rule :=
  ⟨"技术合同的价款、报酬或者使用费，由", "当事人", "根据技术成果的经济效益和社会效益、研究开发技术的成本、技术成果工业化开发程度、智力劳动的强度以及当事人享有的权益和承担的责任等，协商议定", .routine⟩
theorem rule_c787f8783220_27 (e : Evidence) :
    completed check_c787f8783220_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_c787f8783220_27.scope = .yes ∧
    e.identity check_c787f8783220_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c787f8783220_27.office check_c787f8783220_27.task = .yes ∧
    e.recorded check_c787f8783220_27.office check_c787f8783220_27.task = .yes ∧ routeCheck check_c787f8783220_27.route e = .yes :=
  completed_iff check_c787f8783220_27 e
example : tests check_c787f8783220_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十四条（节选）　技术市场的培育和建设、各级技术市场管理所需的经费由各级人民政府列入财政预算。
指定主体实际经办的核对
-/
def check_c787f8783220_34 : Rule :=
  ⟨"技术市场的培育和建设、各级技术市场管理所需的经费由", "各级人民政府", "列入财政预算", .routine⟩
theorem rule_c787f8783220_34 (e : Evidence) :
    completed check_c787f8783220_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_c787f8783220_34.scope = .yes ∧
    e.identity check_c787f8783220_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c787f8783220_34.office check_c787f8783220_34.task = .yes ∧
    e.recorded check_c787f8783220_34.office check_c787f8783220_34.task = .yes ∧ routeCheck check_c787f8783220_34.route e = .yes :=
  completed_iff check_c787f8783220_34 e
example : tests check_c787f8783220_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第五条（节选）　设区的市、县级人民政府根据需要建立投资促进协调机制。
指定主体实际经办的核对
-/
def check_589507efeda6_5 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "根据需要建立投资促进协调机制", .routine⟩
theorem rule_589507efeda6_5 (e : Evidence) :
    completed check_589507efeda6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_589507efeda6_5.scope = .yes ∧
    e.identity check_589507efeda6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_589507efeda6_5.office check_589507efeda6_5.task = .yes ∧
    e.recorded check_589507efeda6_5.office check_589507efeda6_5.task = .yes ∧ routeCheck check_589507efeda6_5.route e = .yes :=
  completed_iff check_589507efeda6_5 e
example : tests check_589507efeda6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十一条（节选）　乡镇人民政府、街道办事处在职责范围内，做好地下水水源保护的相关工作。
指定主体实际经办的核对
-/
def check_3c0ff846b905_11 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "在职责范围内，做好地下水水源保护的相关工作", .routine⟩
theorem rule_3c0ff846b905_11 (e : Evidence) :
    completed check_3c0ff846b905_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c0ff846b905_11.scope = .yes ∧
    e.identity check_3c0ff846b905_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c0ff846b905_11.office check_3c0ff846b905_11.task = .yes ∧
    e.recorded check_3c0ff846b905_11.office check_3c0ff846b905_11.task = .yes ∧ routeCheck check_3c0ff846b905_11.route e = .yes :=
  completed_iff check_3c0ff846b905_11 e
example : tests check_3c0ff846b905_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十五条（节选）　使用财政资金购置的抗旱物资、设施、设备，由政府抗旱服务组织保管、使用和维护。
指定主体实际经办的核对
-/
def check_3c0ff846b905_25 : Rule :=
  ⟨"使用财政资金购置的抗旱物资、设施、设备，由", "政府抗旱服务组织", "保管、使用和维护", .routine⟩
theorem rule_3c0ff846b905_25 (e : Evidence) :
    completed check_3c0ff846b905_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c0ff846b905_25.scope = .yes ∧
    e.identity check_3c0ff846b905_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c0ff846b905_25.office check_3c0ff846b905_25.task = .yes ∧
    e.recorded check_3c0ff846b905_25.office check_3c0ff846b905_25.task = .yes ∧ routeCheck check_3c0ff846b905_25.route e = .yes :=
  completed_iff check_3c0ff846b905_25 e
example : tests check_3c0ff846b905_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十七条（节选）　鼓励商业保险机构开展保障干旱灾害的相关保险业务。
指定主体实际经办的核对
-/
def check_3c0ff846b905_27 : Rule :=
  ⟨"鼓励商业保险机构", "鼓励商业保险机构", "开展保障干旱灾害的相关保险业务", .routine⟩
theorem rule_3c0ff846b905_27 (e : Evidence) :
    completed check_3c0ff846b905_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c0ff846b905_27.scope = .yes ∧
    e.identity check_3c0ff846b905_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c0ff846b905_27.office check_3c0ff846b905_27.task = .yes ∧
    e.recorded check_3c0ff846b905_27.office check_3c0ff846b905_27.task = .yes ∧ routeCheck check_3c0ff846b905_27.route e = .yes :=
  completed_iff check_3c0ff846b905_27 e
example : tests check_3c0ff846b905_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第五条（节选）　收据由自治区财政主管部门统一印制。
指定主体实际经办的核对
-/
def check_a4b86dedb239_5 : Rule :=
  ⟨"收据由", "自治区财政主管部门", "统一印制", .routine⟩
theorem rule_a4b86dedb239_5 (e : Evidence) :
    completed check_a4b86dedb239_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4b86dedb239_5.scope = .yes ∧
    e.identity check_a4b86dedb239_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4b86dedb239_5.office check_a4b86dedb239_5.task = .yes ∧
    e.recorded check_a4b86dedb239_5.office check_a4b86dedb239_5.task = .yes ∧ routeCheck check_a4b86dedb239_5.route e = .yes :=
  completed_iff check_a4b86dedb239_5 e
example : tests check_a4b86dedb239_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第六条（节选）　收据专用章和监制章的形状、规格、内容、印色由自治区财政部门统一规定。
指定主体实际经办的核对
-/
def check_a4b86dedb239_6 : Rule :=
  ⟨"收据专用章和监制章的形状、规格、内容、印色由", "自治区财政部门", "统一规定", .routine⟩
theorem rule_a4b86dedb239_6 (e : Evidence) :
    completed check_a4b86dedb239_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4b86dedb239_6.scope = .yes ∧
    e.identity check_a4b86dedb239_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4b86dedb239_6.office check_a4b86dedb239_6.task = .yes ∧
    e.recorded check_a4b86dedb239_6.office check_a4b86dedb239_6.task = .yes ∧ routeCheck check_a4b86dedb239_6.route e = .yes :=
  completed_iff check_a4b86dedb239_6 e
example : tests check_a4b86dedb239_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第七条（节选）　自治区直属单位使用的收据，由自治区直属单位持自治区财政部门核发的《收据领购证》直接向自治区财政部门领购。
指定主体实际经办的核对
-/
def check_a4b86dedb239_7 : Rule :=
  ⟨"自治区直属单位使用的收据，由", "自治区直属单位持自治区财政部门", "核发的《收据领购证》直接向自治区财政部门领购", .routine⟩
theorem rule_a4b86dedb239_7 (e : Evidence) :
    completed check_a4b86dedb239_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4b86dedb239_7.scope = .yes ∧
    e.identity check_a4b86dedb239_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4b86dedb239_7.office check_a4b86dedb239_7.task = .yes ∧
    e.recorded check_a4b86dedb239_7.office check_a4b86dedb239_7.task = .yes ∧ routeCheck check_a4b86dedb239_7.route e = .yes :=
  completed_iff check_a4b86dedb239_7 e
example : tests check_a4b86dedb239_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第九条（节选）　具体收缴方式由各级财政部门按照国家和自治区的规定确定。
指定主体实际经办的核对
-/
def check_875437753adb_9 : Rule :=
  ⟨"具体收缴方式由", "各级财政部门", "按照国家和自治区的规定确定", .routine⟩
theorem rule_875437753adb_9 (e : Evidence) :
    completed check_875437753adb_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_875437753adb_9.scope = .yes ∧
    e.identity check_875437753adb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_875437753adb_9.office check_875437753adb_9.task = .yes ∧
    e.recorded check_875437753adb_9.office check_875437753adb_9.task = .yes ∧ routeCheck check_875437753adb_9.route e = .yes :=
  completed_iff check_875437753adb_9 e
example : tests check_875437753adb_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十四条（节选）　自治区与设区的市和县级人民政府分成的政府非税收入，分成比例按照分级财政管理体制由自治区财政部门提出意见报自治区人民政府批准。
指定主体实际经办的核对
-/
def check_875437753adb_14 : Rule :=
  ⟨"自治区与设区的市和县级人民政府分成的政府非税收入，分成比例按照分级财政管理体制由", "自治区财政部门", "提出意见报自治区人民政府批准", .routine⟩
theorem rule_875437753adb_14 (e : Evidence) :
    completed check_875437753adb_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_875437753adb_14.scope = .yes ∧
    e.identity check_875437753adb_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_875437753adb_14.office check_875437753adb_14.task = .yes ∧
    e.recorded check_875437753adb_14.office check_875437753adb_14.task = .yes ∧ routeCheck check_875437753adb_14.route e = .yes :=
  completed_iff check_875437753adb_14 e
example : tests check_875437753adb_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十五条（节选）　政府非税收入票据由自治区财政部门统一管理。
指定主体实际经办的核对
-/
def check_875437753adb_15 : Rule :=
  ⟨"政府非税收入票据由", "自治区财政部门", "统一管理", .routine⟩
theorem rule_875437753adb_15 (e : Evidence) :
    completed check_875437753adb_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_875437753adb_15.scope = .yes ∧
    e.identity check_875437753adb_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_875437753adb_15.office check_875437753adb_15.task = .yes ∧
    e.recorded check_875437753adb_15.office check_875437753adb_15.task = .yes ∧ routeCheck check_875437753adb_15.route e = .yes :=
  completed_iff check_875437753adb_15 e
example : tests check_875437753adb_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十一条（节选）　文物的等级由自治区人民政府文物行政部门组织鉴定。
指定主体实际经办的核对
-/
def check_9a7551d8aa07_21 : Rule :=
  ⟨"文物的等级由", "自治区人民政府文物行政部门", "组织鉴定", .routine⟩
theorem rule_9a7551d8aa07_21 (e : Evidence) :
    completed check_9a7551d8aa07_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a7551d8aa07_21.scope = .yes ∧
    e.identity check_9a7551d8aa07_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a7551d8aa07_21.office check_9a7551d8aa07_21.task = .yes ∧
    e.recorded check_9a7551d8aa07_21.office check_9a7551d8aa07_21.task = .yes ∧ routeCheck check_9a7551d8aa07_21.route e = .yes :=
  completed_iff check_9a7551d8aa07_21 e
example : tests check_9a7551d8aa07_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十八条（节选）　新型墙体材料认定，经企业申请，由设区的市墙体材料改革管理机构进行审查，自治区墙体材料改革管理机构认定，自治区住房城乡建设行政主管部门发证。
指定主体实际经办的核对
-/
def check_e11178799758_18 : Rule :=
  ⟨"新型墙体材料认定，经企业申请，由", "设区的市墙体材料改革管理机构", "进行审查，自治区墙体材料改革管理机构认定，自治区住房城乡建设行政主管部门发证", .routine⟩
theorem rule_e11178799758_18 (e : Evidence) :
    completed check_e11178799758_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_e11178799758_18.scope = .yes ∧
    e.identity check_e11178799758_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e11178799758_18.office check_e11178799758_18.task = .yes ∧
    e.recorded check_e11178799758_18.office check_e11178799758_18.task = .yes ∧ routeCheck check_e11178799758_18.route e = .yes :=
  completed_iff check_e11178799758_18 e
example : tests check_e11178799758_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十七条（节选）　自治区人民政府旅游主管部门会同有关部门建立健全导游人员的管理和评价制度，建立导游人员劳动报酬集体协商制度和指导性标准，加强导游人员执业的劳动保护和职业培训。
指定主体共同办理的核对
-/
def check_568236a136d9_17 : Rule :=
  ⟨"自治区人民政府旅游主管部门", "自治区人民政府旅游主管部门", "会同有关部门建立健全导游人员的管理和评价制度，建立导游人员劳动报酬集体协商制度和指导性标准，加强导游人员执业的劳动保护和职业培训", .coordination⟩
theorem rule_568236a136d9_17 (e : Evidence) :
    completed check_568236a136d9_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_568236a136d9_17.scope = .yes ∧
    e.identity check_568236a136d9_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_568236a136d9_17.office check_568236a136d9_17.task = .yes ∧
    e.recorded check_568236a136d9_17.office check_568236a136d9_17.task = .yes ∧ routeCheck check_568236a136d9_17.route e = .yes :=
  completed_iff check_568236a136d9_17 e
example : tests check_568236a136d9_17 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十一条（节选）　自治区人民政府建立健全本自治区与东盟成员国的旅游合作机制，制定先行先试政策，促进本自治区与东盟成员国的旅游发展。
指定主体实际经办的核对
-/
def check_568236a136d9_31 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立健全本自治区与东盟成员国的旅游合作机制，制定先行先试政策，促进本自治区与东盟成员国的旅游发展", .routine⟩
theorem rule_568236a136d9_31 (e : Evidence) :
    completed check_568236a136d9_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_568236a136d9_31.scope = .yes ∧
    e.identity check_568236a136d9_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_568236a136d9_31.office check_568236a136d9_31.task = .yes ∧
    e.recorded check_568236a136d9_31.office check_568236a136d9_31.task = .yes ∧ routeCheck check_568236a136d9_31.route e = .yes :=
  completed_iff check_568236a136d9_31 e
example : tests check_568236a136d9_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第六条（节选）　各级人民政府组织指导村民委员会选举工作所需经费列入本级财政预算。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_6 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "组织指导村民委员会选举工作所需经费列入本级财政预算", .routine⟩
theorem rule_94fa0fd9c1e6_6 (e : Evidence) :
    completed check_94fa0fd9c1e6_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_6.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_6.office check_94fa0fd9c1e6_6.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_6.office check_94fa0fd9c1e6_6.task = .yes ∧ routeCheck check_94fa0fd9c1e6_6.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_6 e
example : tests check_94fa0fd9c1e6_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第八条（节选）　村民委员会的选举由村民选举委员会主持。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_8 : Rule :=
  ⟨"村民委员会的选举由", "村民选举委员会", "主持", .routine⟩
theorem rule_94fa0fd9c1e6_8 (e : Evidence) :
    completed check_94fa0fd9c1e6_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_8.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_8.office check_94fa0fd9c1e6_8.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_8.office check_94fa0fd9c1e6_8.task = .yes ∧ routeCheck check_94fa0fd9c1e6_8.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_8 e
example : tests check_94fa0fd9c1e6_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十条（节选）　村民选举委员会成员变动的，由村民选举委员会公告，并及时报乡、民族乡、镇、街道村民委员会选举工作指导机构备案。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_10 : Rule :=
  ⟨"村民选举委员会成员变动的，由", "村民选举委员会", "公告，并及时报乡、民族乡、镇、街道村民委员会选举工作指导机构备案", .routine⟩
theorem rule_94fa0fd9c1e6_10 (e : Evidence) :
    completed check_94fa0fd9c1e6_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_10.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_10.office check_94fa0fd9c1e6_10.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_10.office check_94fa0fd9c1e6_10.task = .yes ∧ routeCheck check_94fa0fd9c1e6_10.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_10 e
example : tests check_94fa0fd9c1e6_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十九条（节选）　村民选举委员会根据选民居住状况和便于组织选举的原则，设立若干投票站。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_19 : Rule :=
  ⟨"村民选举委员会", "村民选举委员会", "根据选民居住状况和便于组织选举的原则，设立若干投票站", .routine⟩
theorem rule_94fa0fd9c1e6_19 (e : Evidence) :
    completed check_94fa0fd9c1e6_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_19.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_19.office check_94fa0fd9c1e6_19.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_19.office check_94fa0fd9c1e6_19.task = .yes ∧ routeCheck check_94fa0fd9c1e6_19.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_19 e
example : tests check_94fa0fd9c1e6_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十条（节选）　移交工作由村民选举委员会主持，乡、民族乡、镇人民政府或者街道办事处监督。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_30 : Rule :=
  ⟨"移交工作由", "村民选举委员会", "主持，乡、民族乡、镇人民政府或者街道办事处监督", .routine⟩
theorem rule_94fa0fd9c1e6_30 (e : Evidence) :
    completed check_94fa0fd9c1e6_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_30.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_30.office check_94fa0fd9c1e6_30.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_30.office check_94fa0fd9c1e6_30.task = .yes ∧ routeCheck check_94fa0fd9c1e6_30.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_30 e
example : tests check_94fa0fd9c1e6_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十二条（节选）　村民委员会成员职务终止的，由村民委员会予以公告，并同时报乡、民族乡、镇人民政府或者街道办事处，以及县级基层群众自治指导监督部门备案。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_32 : Rule :=
  ⟨"村民委员会成员职务终止的，由", "村民委员会", "予以公告，并同时报乡、民族乡、镇人民政府或者街道办事处，以及县级基层群众自治指导监督部门备案", .routine⟩
theorem rule_94fa0fd9c1e6_32 (e : Evidence) :
    completed check_94fa0fd9c1e6_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_32.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_32.office check_94fa0fd9c1e6_32.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_32.office check_94fa0fd9c1e6_32.task = .yes ∧ routeCheck check_94fa0fd9c1e6_32.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_32 e
example : tests check_94fa0fd9c1e6_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十五条（节选）　补选结果由村民委员会及时报乡、民族乡、镇人民政府或者街道办事处，以及县级基层群众自治指导监督部门备案。
指定主体实际经办的核对
-/
def check_94fa0fd9c1e6_35 : Rule :=
  ⟨"补选结果由", "村民委员会", "及时报乡、民族乡、镇人民政府或者街道办事处，以及县级基层群众自治指导监督部门备案", .routine⟩
theorem rule_94fa0fd9c1e6_35 (e : Evidence) :
    completed check_94fa0fd9c1e6_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_94fa0fd9c1e6_35.scope = .yes ∧
    e.identity check_94fa0fd9c1e6_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94fa0fd9c1e6_35.office check_94fa0fd9c1e6_35.task = .yes ∧
    e.recorded check_94fa0fd9c1e6_35.office check_94fa0fd9c1e6_35.task = .yes ∧ routeCheck check_94fa0fd9c1e6_35.route e = .yes :=
  completed_iff check_94fa0fd9c1e6_35 e
example : tests check_94fa0fd9c1e6_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十五条（节选）　自治区人民政府林业主管部门确定的主要林木品种由自治区林木品种审定委员会审定。
指定主体实际经办的核对
-/
def check_a1748d8fa2ae_15 : Rule :=
  ⟨"自治区人民政府林业主管部门确定的主要林木品种由", "自治区林木品种审定委员会", "审定", .routine⟩
theorem rule_a1748d8fa2ae_15 (e : Evidence) :
    completed check_a1748d8fa2ae_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_a1748d8fa2ae_15.scope = .yes ∧
    e.identity check_a1748d8fa2ae_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a1748d8fa2ae_15.office check_a1748d8fa2ae_15.task = .yes ∧
    e.recorded check_a1748d8fa2ae_15.office check_a1748d8fa2ae_15.task = .yes ∧ routeCheck check_a1748d8fa2ae_15.route e = .yes :=
  completed_iff check_a1748d8fa2ae_15 e
example : tests check_a1748d8fa2ae_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十五条（节选）　自治区人民政府建立林木种苗储备制度，主要用于发生灾害时的生产需要及余缺调剂，保障林业生产安全。
指定主体实际经办的核对
-/
def check_a1748d8fa2ae_35 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立林木种苗储备制度，主要用于发生灾害时的生产需要及余缺调剂，保障林业生产安全", .routine⟩
theorem rule_a1748d8fa2ae_35 (e : Evidence) :
    completed check_a1748d8fa2ae_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_a1748d8fa2ae_35.scope = .yes ∧
    e.identity check_a1748d8fa2ae_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a1748d8fa2ae_35.office check_a1748d8fa2ae_35.task = .yes ∧
    e.recorded check_a1748d8fa2ae_35.office check_a1748d8fa2ae_35.task = .yes ∧ routeCheck check_a1748d8fa2ae_35.route e = .yes :=
  completed_iff check_a1748d8fa2ae_35 e
example : tests check_a1748d8fa2ae_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十六条（节选）　鼓励设区的市和县级人民政府建立本级林木良种补助制度。
指定主体实际经办的核对
-/
def check_a1748d8fa2ae_36 : Rule :=
  ⟨"鼓励设区的市和县级人民政府", "鼓励设区的市和县级人民政府", "建立本级林木良种补助制度", .routine⟩
theorem rule_a1748d8fa2ae_36 (e : Evidence) :
    completed check_a1748d8fa2ae_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_a1748d8fa2ae_36.scope = .yes ∧
    e.identity check_a1748d8fa2ae_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a1748d8fa2ae_36.office check_a1748d8fa2ae_36.task = .yes ∧
    e.recorded check_a1748d8fa2ae_36.office check_a1748d8fa2ae_36.task = .yes ∧ routeCheck check_a1748d8fa2ae_36.route e = .yes :=
  completed_iff check_a1748d8fa2ae_36 e
example : tests check_a1748d8fa2ae_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十二条（节选）　鼓励有条件的机关、团体、企业事业单位和其他组织开展数字档案室建设。
指定主体实际经办的核对
-/
def check_067042761f6a_12 : Rule :=
  ⟨"鼓励有条件的机关、团体、企业事业单位和其他组织", "鼓励有条件的机关、团体、企业事业单位和其他组织", "开展数字档案室建设", .routine⟩
theorem rule_067042761f6a_12 (e : Evidence) :
    completed check_067042761f6a_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_067042761f6a_12.scope = .yes ∧
    e.identity check_067042761f6a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_067042761f6a_12.office check_067042761f6a_12.task = .yes ∧
    e.recorded check_067042761f6a_12.office check_067042761f6a_12.task = .yes ∧ routeCheck check_067042761f6a_12.route e = .yes :=
  completed_iff check_067042761f6a_12 e
example : tests check_067042761f6a_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十六条（节选）　鼓励和支持高等学校、职业学校设立档案学等相关专业或者课程。
指定主体实际经办的核对
-/
def check_067042761f6a_16 : Rule :=
  ⟨"鼓励和支持高等学校、职业学校", "鼓励和支持高等学校、职业学校", "设立档案学等相关专业或者课程", .routine⟩
theorem rule_067042761f6a_16 (e : Evidence) :
    completed check_067042761f6a_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_067042761f6a_16.scope = .yes ∧
    e.identity check_067042761f6a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_067042761f6a_16.office check_067042761f6a_16.task = .yes ∧
    e.recorded check_067042761f6a_16.office check_067042761f6a_16.task = .yes ∧ routeCheck check_067042761f6a_16.route e = .yes :=
  completed_iff check_067042761f6a_16 e
example : tests check_067042761f6a_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十五条（节选）　广告牌匾、霓虹灯、泛光照明等外部设施设置的规范标准由梧州市人民政府市政主管部门会同住房和城乡建设主管部门制定。
指定主体共同办理的核对
-/
def check_224adb9e9170_15 : Rule :=
  ⟨"广告牌匾、霓虹灯、泛光照明等外部设施设置的规范标准由", "梧州市人民政府市政主管部门", "会同住房和城乡建设主管部门制定", .coordination⟩
theorem rule_224adb9e9170_15 (e : Evidence) :
    completed check_224adb9e9170_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_224adb9e9170_15.scope = .yes ∧
    e.identity check_224adb9e9170_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_224adb9e9170_15.office check_224adb9e9170_15.task = .yes ∧
    e.recorded check_224adb9e9170_15.office check_224adb9e9170_15.task = .yes ∧ routeCheck check_224adb9e9170_15.route e = .yes :=
  completed_iff check_224adb9e9170_15 e
example : tests check_224adb9e9170_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十四条（节选）　封建迷信丧葬用品的界定，由自治区民政部门会同自治区市场监督管理部门规定。
指定主体共同办理的核对
-/
def check_357a4e09601b_24 : Rule :=
  ⟨"封建迷信丧葬用品的界定，由", "自治区民政部门", "会同自治区市场监督管理部门规定", .coordination⟩
theorem rule_357a4e09601b_24 (e : Evidence) :
    completed check_357a4e09601b_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_357a4e09601b_24.scope = .yes ∧
    e.identity check_357a4e09601b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_357a4e09601b_24.office check_357a4e09601b_24.task = .yes ∧
    e.recorded check_357a4e09601b_24.office check_357a4e09601b_24.task = .yes ∧ routeCheck check_357a4e09601b_24.route e = .yes :=
  completed_iff check_357a4e09601b_24 e
example : tests check_357a4e09601b_24 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十六条（节选）　鼓励房地产开发企业对居住建筑的建筑能效进行测评和标识。
指定主体实际经办的核对
-/
def check_bc71b5b9cbe7_16 : Rule :=
  ⟨"鼓励房地产开发企业", "鼓励房地产开发企业", "对居住建筑的建筑能效进行测评和标识", .routine⟩
theorem rule_bc71b5b9cbe7_16 (e : Evidence) :
    completed check_bc71b5b9cbe7_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc71b5b9cbe7_16.scope = .yes ∧
    e.identity check_bc71b5b9cbe7_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc71b5b9cbe7_16.office check_bc71b5b9cbe7_16.task = .yes ∧
    e.recorded check_bc71b5b9cbe7_16.office check_bc71b5b9cbe7_16.task = .yes ∧ routeCheck check_bc71b5b9cbe7_16.route e = .yes :=
  completed_iff check_bc71b5b9cbe7_16 e
example : tests check_bc71b5b9cbe7_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十九条（节选）　自治区人民政府住房城乡建设主管部门对本行政区域内绿色建筑标识评价工作进行管理。
指定主体实际经办的核对
-/
def check_bc71b5b9cbe7_29 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", "自治区人民政府住房城乡建设主管部门", "对本行政区域内绿色建筑标识评价工作进行管理", .routine⟩
theorem rule_bc71b5b9cbe7_29 (e : Evidence) :
    completed check_bc71b5b9cbe7_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc71b5b9cbe7_29.scope = .yes ∧
    e.identity check_bc71b5b9cbe7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc71b5b9cbe7_29.office check_bc71b5b9cbe7_29.task = .yes ∧
    e.recorded check_bc71b5b9cbe7_29.office check_bc71b5b9cbe7_29.task = .yes ∧ routeCheck check_bc71b5b9cbe7_29.route e = .yes :=
  completed_iff check_bc71b5b9cbe7_29 e
example : tests check_bc71b5b9cbe7_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十条（节选）　经依法批准迁移气象台站的，新址由自治区气象主管机构会同有关部门选定。
指定主体共同办理的核对
-/
def check_9444dac13ef7_10 : Rule :=
  ⟨"经依法批准迁移气象台站的，新址由", "自治区气象主管机构", "会同有关部门选定", .coordination⟩
theorem rule_9444dac13ef7_10 (e : Evidence) :
    completed check_9444dac13ef7_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_9444dac13ef7_10.scope = .yes ∧
    e.identity check_9444dac13ef7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9444dac13ef7_10.office check_9444dac13ef7_10.task = .yes ∧
    e.recorded check_9444dac13ef7_10.office check_9444dac13ef7_10.task = .yes ∧ routeCheck check_9444dac13ef7_10.route e = .yes :=
  completed_iff check_9444dac13ef7_10 e
example : tests check_9444dac13ef7_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十八条（节选）　经营性水利工程的管理、养护、维修以及更新改造经费主要由该工程的所有者、经营者承担。
指定主体实际经办的核对
-/
def check_2a70b631d5a6_18 : Rule :=
  ⟨"经营性水利工程的管理、养护、维修以及更新改造经费主要由", "该工程的所有者、经营者", "承担", .routine⟩
theorem rule_2a70b631d5a6_18 (e : Evidence) :
    completed check_2a70b631d5a6_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_2a70b631d5a6_18.scope = .yes ∧
    e.identity check_2a70b631d5a6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2a70b631d5a6_18.office check_2a70b631d5a6_18.task = .yes ∧
    e.recorded check_2a70b631d5a6_18.office check_2a70b631d5a6_18.task = .yes ∧ routeCheck check_2a70b631d5a6_18.route e = .yes :=
  completed_iff check_2a70b631d5a6_18 e
example : tests check_2a70b631d5a6_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十九条（节选）　水利工程管理单位和水利工程所有者、经营者对管理和经营的水利工程安全运行负直接责任。
指定主体实际经办的核对
-/
def check_2a70b631d5a6_19 : Rule :=
  ⟨"水利工程管理单位和水利工程所有者、经营者", "水利工程管理单位和水利工程所有者、经营者", "对管理和经营的水利工程安全运行负直接责任", .routine⟩
theorem rule_2a70b631d5a6_19 (e : Evidence) :
    completed check_2a70b631d5a6_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_2a70b631d5a6_19.scope = .yes ∧
    e.identity check_2a70b631d5a6_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2a70b631d5a6_19.office check_2a70b631d5a6_19.task = .yes ∧
    e.recorded check_2a70b631d5a6_19.office check_2a70b631d5a6_19.task = .yes ∧ routeCheck check_2a70b631d5a6_19.route e = .yes :=
  completed_iff check_2a70b631d5a6_19 e
example : tests check_2a70b631d5a6_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
