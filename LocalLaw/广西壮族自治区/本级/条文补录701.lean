import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、破坏平陆运河保护标志和安全设施。
普遍禁止
-/
def check_f953ef1d4022_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、破坏平陆运河保护标志和安全设施", true⟩
theorem rule_f953ef1d4022_14 (xs : List Entry) :
    review check_f953ef1d4022_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f953ef1d4022_14 x :=
  witness _ _
example : tests check_f953ef1d4022_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四条（节选）　县级以上人民政府应当将水环境保护工作纳入国民经济和社会发展规划，完善政策体系，加大对水污染防治的投入。
县级以上职责
-/
def check_3d2ad24e5d8b_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将水环境保护工作纳入国民经济和社会发展规划，完善政策体系，加大对水污染防治的投入", false⟩
theorem rule_3d2ad24e5d8b_4 (xs : List Entry) :
    review check_3d2ad24e5d8b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d2ad24e5d8b_4 x :=
  witness _ _
example : tests check_3d2ad24e5d8b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六条（节选）　县级以上人民政府应当对水环境保护目标完成情况进行考核，考核结果向社会公布，并作为对各级人民政府领导班子和领导干部综合考核评价的重要依据。
县级以上职责
-/
def check_3d2ad24e5d8b_6 : Rule := ⟨.countyUp, "县级以上人民政府", "对水环境保护目标完成情况进行考核，考核结果向社会公布，并作为对各级人民政府领导班子和领导干部综合考核评价的重要依据", false⟩
theorem rule_3d2ad24e5d8b_6 (xs : List Entry) :
    review check_3d2ad24e5d8b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d2ad24e5d8b_6 x :=
  witness _ _
example : tests check_3d2ad24e5d8b_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六条（节选）　各级人民政府应当建立健全生态文明建设公众参与制度，畅通公众参与渠道，保障公众享有知情权、参与权、表达权和监督权。
各级职责
-/
def check_d8d4949f1a9a_6 : Rule := ⟨.localLevels, "各级人民政府", "建立健全生态文明建设公众参与制度，畅通公众参与渠道，保障公众享有知情权、参与权、表达权和监督权", false⟩
theorem rule_d8d4949f1a9a_6 (xs : List Entry) :
    review check_d8d4949f1a9a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8d4949f1a9a_6 x :=
  witness _ _
example : tests check_d8d4949f1a9a_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第二十四条（节选）　县级以上人民政府应当严格保护自然生态空间，稳定现有森林、湿地、草原、海洋、土壤、岩溶等固碳作用，巩固生态系统碳汇能力，提升生态系统碳汇增量。
县级以上职责
-/
def check_d8d4949f1a9a_24 : Rule := ⟨.countyUp, "县级以上人民政府", "严格保护自然生态空间，稳定现有森林、湿地、草原、海洋、土壤、岩溶等固碳作用，巩固生态系统碳汇能力，提升生态系统碳汇增量", false⟩
theorem rule_d8d4949f1a9a_24 (xs : List Entry) :
    review check_d8d4949f1a9a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8d4949f1a9a_24 x :=
  witness _ _
example : tests check_d8d4949f1a9a_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第二十七条（节选）　县级以上人民政府应当组织实施绿色制造工程，推行绿色设计，构建绿色低碳制造体系。
县级以上职责
-/
def check_d8d4949f1a9a_27 : Rule := ⟨.countyUp, "县级以上人民政府", "组织实施绿色制造工程，推行绿色设计，构建绿色低碳制造体系", false⟩
theorem rule_d8d4949f1a9a_27 (xs : List Entry) :
    review check_d8d4949f1a9a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8d4949f1a9a_27 x :=
  witness _ _
example : tests check_d8d4949f1a9a_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第三十三条（节选）　县级以上人民政府应当加强再生资源回收管理，促进再生资源回收利用行业规范化、规模化、产业化发展。
县级以上职责
-/
def check_d8d4949f1a9a_33 : Rule := ⟨.countyUp, "县级以上人民政府", "加强再生资源回收管理，促进再生资源回收利用行业规范化、规模化、产业化发展", false⟩
theorem rule_d8d4949f1a9a_33 (xs : List Entry) :
    review check_d8d4949f1a9a_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8d4949f1a9a_33 x :=
  witness _ _
example : tests check_d8d4949f1a9a_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第五十三条（节选）　县级以上人民政府应当综合运用政府和社会资本合作、产业投资基金、担保费补贴等方式，吸引社会资本和专业力量参与生态文明建设。
县级以上职责
-/
def check_d8d4949f1a9a_53 : Rule := ⟨.countyUp, "县级以上人民政府", "综合运用政府和社会资本合作、产业投资基金、担保费补贴等方式，吸引社会资本和专业力量参与生态文明建设", false⟩
theorem rule_d8d4949f1a9a_53 (xs : List Entry) :
    review check_d8d4949f1a9a_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8d4949f1a9a_53 x :=
  witness _ _
example : tests check_d8d4949f1a9a_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第八条（节选）　县级以上人民政府应当根据粮食和重要农产品保供目标任务，加强耕地种植用途管控，落实耕地利用优先序，调整优化种植结构。
县级以上职责
-/
def check_81ffe1dcd294_8 : Rule := ⟨.countyUp, "县级以上人民政府", "根据粮食和重要农产品保供目标任务，加强耕地种植用途管控，落实耕地利用优先序，调整优化种植结构", false⟩
theorem rule_81ffe1dcd294_8 (xs : List Entry) :
    review check_81ffe1dcd294_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81ffe1dcd294_8 x :=
  witness _ _
example : tests check_81ffe1dcd294_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第二十五条（节选）　县级以上人民政府应当加强对粮食风险基金的监督管理，防止骗取、挤占、挪用、截留等，确保专款专用。
县级以上职责
-/
def check_81ffe1dcd294_25 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对粮食风险基金的监督管理，防止骗取、挤占、挪用、截留等，确保专款专用", false⟩
theorem rule_81ffe1dcd294_25 (xs : List Entry) :
    review check_81ffe1dcd294_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81ffe1dcd294_25 x :=
  witness _ _
example : tests check_81ffe1dcd294_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第三十三条（节选）　县级以上人民政府应当定期对本行政区域内耕地保护和粮食安全责任落实情况开展监督检查，将耕地保护和粮食安全责任落实情况纳入对本级人民政府有关部门负责人、下级人民政府及其负责人的考核评价内容，建立激励和责任追究机制。
县级以上职责
-/
def check_81ffe1dcd294_33 : Rule := ⟨.countyUp, "县级以上人民政府", "定期对本行政区域内耕地保护和粮食安全责任落实情况开展监督检查，将耕地保护和粮食安全责任落实情况纳入对本级人民政府有关部门负责人、下级人民政府及其负责人的考核评价内容，建立激励和责任追究机制", false⟩
theorem rule_81ffe1dcd294_33 (xs : List Entry) :
    review check_81ffe1dcd294_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81ffe1dcd294_33 x :=
  witness _ _
example : tests check_81ffe1dcd294_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第三十四条（节选）　县级以上人民政府粮食和储备主管部门应当加强粮食安全信息化建设，积极应用人工智能等现代信息技术对政府粮食储备实行动态监管、粮情在线监控，识别、预警、处置粮食安全风险。
县级以上职责
-/
def check_81ffe1dcd294_34 : Rule := ⟨.countyUp, "县级以上人民政府粮食和储备主管部门", "加强粮食安全信息化建设，积极应用人工智能等现代信息技术对政府粮食储备实行动态监管、粮情在线监控，识别、预警、处置粮食安全风险", false⟩
theorem rule_81ffe1dcd294_34 (xs : List Entry) :
    review check_81ffe1dcd294_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81ffe1dcd294_34 x :=
  witness _ _
example : tests check_81ffe1dcd294_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五条（节选）　村（居）民委员会应当协助食品安全监督管理部门开展食品安全监督检查，发现食品安全隐患或者违法行为及时向有关部门报告。
村居委员会职责
-/
def check_17b6ffb4d880_5 : Rule := ⟨.committees, "村（居）民委员会", "协助食品安全监督管理部门开展食品安全监督检查，发现食品安全隐患或者违法行为及时向有关部门报告", false⟩
theorem rule_17b6ffb4d880_5 (xs : List Entry) :
    review check_17b6ffb4d880_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17b6ffb4d880_5 x :=
  witness _ _
example : tests check_17b6ffb4d880_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十九条（节选）　县级以上人民政府食品安全监督管理部门应当建立食品生产经营者、食用农产品销售者和集中交易市场开办者、网络食品交易第三方平台提供者的食品安全信用档案，如实记录并实时更新许可颁发、日常监督检查结果、违法行为查处等情况，依法向社会公布，将食品安全信用档案信息作为日常监管、行政许可和政府扶持的重要参考。
县级以上职责
-/
def check_17b6ffb4d880_59 : Rule := ⟨.countyUp, "县级以上人民政府食品安全监督管理部门", "建立食品生产经营者、食用农产品销售者和集中交易市场开办者、网络食品交易第三方平台提供者的食品安全信用档案，如实记录并实时更新许可颁发、日常监督检查结果、违法行为查处等情况，依法向社会公布，将食品安全信用档案信息作为日常监管、行政许可和政府扶持的重要参考", false⟩
theorem rule_17b6ffb4d880_59 (xs : List Entry) :
    review check_17b6ffb4d880_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17b6ffb4d880_59 x :=
  witness _ _
example : tests check_17b6ffb4d880_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第六十四条（节选）　县级以上人民政府食品安全监督管理、教育、城市管理等部门应当加强对中小学校、托幼机构周边食品安全的监督管理，依法查处食品安全违法行为，保障未成年人身体健康和生命安全。
县级以上职责
-/
def check_17b6ffb4d880_64 : Rule := ⟨.countyUp, "县级以上人民政府食品安全监督管理、教育、城市管理等部门", "加强对中小学校、托幼机构周边食品安全的监督管理，依法查处食品安全违法行为，保障未成年人身体健康和生命安全", false⟩
theorem rule_17b6ffb4d880_64 (xs : List Entry) :
    review check_17b6ffb4d880_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17b6ffb4d880_64 x :=
  witness _ _
example : tests check_17b6ffb4d880_64 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第五条（节选）　县级以上人民政府应当对本行政区域内的饮用水水源保护负责，建立健全饮用水水源保护部门的联动和重大事项会商机制，将饮用水水源保护工作纳入政府环境保护责任考核范围和领导干部政绩考核评价体系。
县级以上职责
-/
def check_7196138b4e4e_5 : Rule := ⟨.countyUp, "县级以上人民政府", "对本行政区域内的饮用水水源保护负责，建立健全饮用水水源保护部门的联动和重大事项会商机制，将饮用水水源保护工作纳入政府环境保护责任考核范围和领导干部政绩考核评价体系", false⟩
theorem rule_7196138b4e4e_5 (xs : List Entry) :
    review check_7196138b4e4e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7196138b4e4e_5 x :=
  witness _ _
example : tests check_7196138b4e4e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当依法做好本行政区域内饮用水水源保护的相关工作。
乡镇和街道职责
-/
def check_7196138b4e4e_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本行政区域内饮用水水源保护的相关工作", false⟩
theorem rule_7196138b4e4e_7 (xs : List Entry) :
    review check_7196138b4e4e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7196138b4e4e_7 x :=
  witness _ _
example : tests check_7196138b4e4e_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处应当组织和指导村民委员会、居民委员会开展饮用水水源保护巡查工作。
乡镇和街道职责
-/
def check_7196138b4e4e_46 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织和指导村民委员会、居民委员会开展饮用水水源保护巡查工作", false⟩
theorem rule_7196138b4e4e_46 (xs : List Entry) :
    review check_7196138b4e4e_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7196138b4e4e_46 x :=
  witness _ _
example : tests check_7196138b4e4e_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
