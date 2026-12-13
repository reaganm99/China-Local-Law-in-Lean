import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十六条（节选）　禁止招用或者变相招用童工。
禁令中的两个并列分支
-/
def check_7dfbe8463b86_16 : Rule :=
  ⟨"禁止招用或者变相招用童工。", .ban, "招用", "变相招用童工"⟩
theorem rule_7dfbe8463b86_16 (e : Evidence)
    (hs : e.scope check_7dfbe8463b86_16.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_7dfbe8463b86_16 e = .prohibitedAct ↔
      e.branch check_7dfbe8463b86_16.left = .yes ∨ e.branch check_7dfbe8463b86_16.right = .yes :=
  match_iff check_7dfbe8463b86_16 e hs hm ht
example : tests check_7dfbe8463b86_16 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十三条（节选）　专门委员会对于切实可行的代表议案，应当建议列入自治区人民代表大会会议或者常务委员会会议议程。
义务中的两个备选分支
-/
def check_e269e9779c04_23 : Rule :=
  ⟨"专门委员会对于切实可行的代表议案，应当建议列入自治区人民代表大会会议或者常务委员会会议议程。", .duty, "建议列入自治区人民代表大会会议", "常务委员会会议议程"⟩
theorem rule_e269e9779c04_23 (e : Evidence)
    (hs : e.scope check_e269e9779c04_23.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_e269e9779c04_23 e = .dutyBranch ↔
      e.branch check_e269e9779c04_23.left = .yes ∨ e.branch check_e269e9779c04_23.right = .yes :=
  match_iff check_e269e9779c04_23 e hs hm ht
example : tests check_e269e9779c04_23 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十条（节选）　小型企业比较集中、职工人数较少的区域、行业，可以建立区域或者行业职工（代表）大会制度。
可选行为中的两个分支
-/
def check_b25e711425e5_10 : Rule :=
  ⟨"小型企业比较集中、职工人数较少的区域、行业，可以建立区域或者行业职工（代表）大会制度。", .option, "建立区域", "行业职工（代表）大会制度"⟩
theorem rule_b25e711425e5_10 (e : Evidence)
    (hs : e.scope check_b25e711425e5_10.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_b25e711425e5_10 e = .optionUsed ↔
      e.branch check_b25e711425e5_10.left = .yes ∨ e.branch check_b25e711425e5_10.right = .yes :=
  match_iff check_b25e711425e5_10 e hs hm ht
example : tests check_b25e711425e5_10 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十四条（节选）　禁止掺杂掺假、以假充真、以次充好或者以不合格产品冒充合格产品。
禁令中的两个并列分支
-/
def check_8100787380ef_14 : Rule :=
  ⟨"禁止掺杂掺假、以假充真、以次充好或者以不合格产品冒充合格产品。", .ban, "掺杂掺假、以假充真、以次充好", "以不合格产品冒充合格产品"⟩
theorem rule_8100787380ef_14 (e : Evidence)
    (hs : e.scope check_8100787380ef_14.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_8100787380ef_14 e = .prohibitedAct ↔
      e.branch check_8100787380ef_14.left = .yes ∨ e.branch check_8100787380ef_14.right = .yes :=
  match_iff check_8100787380ef_14 e hs hm ht
example : tests check_8100787380ef_14 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十三条（节选）　集中供水工程按照公益性基础设施优先列入建设用地计划,保证项目用地，可以依法采用划拨国有土地或者使用农村集体土地等方式保障项目用地。
可选行为中的两个分支
-/
def check_a762b80d8c52_13 : Rule :=
  ⟨"集中供水工程按照公益性基础设施优先列入建设用地计划,保证项目用地，可以依法采用划拨国有土地或者使用农村集体土地等方式保障项目用地。", .option, "依法采用划拨国有土地", "使用农村集体土地等方式保障项目用地"⟩
theorem rule_a762b80d8c52_13 (e : Evidence)
    (hs : e.scope check_a762b80d8c52_13.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a762b80d8c52_13 e = .optionUsed ↔
      e.branch check_a762b80d8c52_13.left = .yes ∨ e.branch check_a762b80d8c52_13.right = .yes :=
  match_iff check_a762b80d8c52_13 e hs hm ht
example : tests check_a762b80d8c52_13 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十六条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
禁令中的两个并列分支
-/
def check_d618a471594d_36 : Rule :=
  ⟨"公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。", .ban, "直接", "间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_d618a471594d_36 (e : Evidence)
    (hs : e.scope check_d618a471594d_36.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_d618a471594d_36 e = .prohibitedAct ↔
      e.branch check_d618a471594d_36.left = .yes ∨ e.branch check_d618a471594d_36.right = .yes :=
  match_iff check_d618a471594d_36 e hs hm ht
example : tests check_d618a471594d_36 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十条（节选）　台湾同胞投资者投资能源、交通、城市公用事业等基础设施建设的项目，经国家、自治区有关部门批准，可以从事与其配套或者补偿性项目的经营。
可选行为中的两个分支
-/
def check_60290c8d1d1c_10 : Rule :=
  ⟨"台湾同胞投资者投资能源、交通、城市公用事业等基础设施建设的项目，经国家、自治区有关部门批准，可以从事与其配套或者补偿性项目的经营。", .option, "从事与其配套", "补偿性项目的经营"⟩
theorem rule_60290c8d1d1c_10 (e : Evidence)
    (hs : e.scope check_60290c8d1d1c_10.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_60290c8d1d1c_10 e = .optionUsed ↔
      e.branch check_60290c8d1d1c_10.left = .yes ∨ e.branch check_60290c8d1d1c_10.right = .yes :=
  match_iff check_60290c8d1d1c_10 e hs hm ht
example : tests check_60290c8d1d1c_10 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十三条（节选）　台湾同胞投资者所得的合法利润、股息、红利、清算后的资金和其他合法所得，以及受台湾同胞投资企业聘用的台湾同胞及境外人士的工资和其他合法收入，可以依法携带或者汇往台湾和境外。
可选行为中的两个分支
-/
def check_60290c8d1d1c_13 : Rule :=
  ⟨"台湾同胞投资者所得的合法利润、股息、红利、清算后的资金和其他合法所得，以及受台湾同胞投资企业聘用的台湾同胞及境外人士的工资和其他合法收入，可以依法携带或者汇往台湾和境外。", .option, "依法携带", "汇往台湾和境外"⟩
theorem rule_60290c8d1d1c_13 (e : Evidence)
    (hs : e.scope check_60290c8d1d1c_13.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_60290c8d1d1c_13 e = .optionUsed ↔
      e.branch check_60290c8d1d1c_13.left = .yes ∨ e.branch check_60290c8d1d1c_13.right = .yes :=
  match_iff check_60290c8d1d1c_13 e hs hm ht
example : tests check_60290c8d1d1c_13 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十六条（节选）　招标人不得以不合理的条件限制、排斥潜在投标人或者投标人。
禁令中的两个并列分支
-/
def check_a840c81e489b_16 : Rule :=
  ⟨"招标人不得以不合理的条件限制、排斥潜在投标人或者投标人。", .ban, "以不合理的条件限制、排斥潜在投标人", "投标人"⟩
theorem rule_a840c81e489b_16 (e : Evidence)
    (hs : e.scope check_a840c81e489b_16.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a840c81e489b_16 e = .prohibitedAct ↔
      e.branch check_a840c81e489b_16.left = .yes ∨ e.branch check_a840c81e489b_16.right = .yes :=
  match_iff check_a840c81e489b_16 e hs hm ht
example : tests check_a840c81e489b_16 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第七条（节选）　专门设立的临时机构应当在其停止工作前向有关单位（部门）或者同级国家档案馆移交档案。
义务中的两个备选分支
-/
def check_067042761f6a_7 : Rule :=
  ⟨"专门设立的临时机构应当在其停止工作前向有关单位（部门）或者同级国家档案馆移交档案。", .duty, "在其停止工作前向有关单位（部门）", "同级国家档案馆移交档案"⟩
theorem rule_067042761f6a_7 (e : Evidence)
    (hs : e.scope check_067042761f6a_7.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_067042761f6a_7 e = .dutyBranch ↔
      e.branch check_067042761f6a_7.left = .yes ∨ e.branch check_067042761f6a_7.right = .yes :=
  match_iff check_067042761f6a_7 e hs hm ht
example : tests check_067042761f6a_7 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十条（节选）　禁止使用水泥船、农用船舶、渔业船舶或者报废船舶等非载客船舶从事水路旅客运输。
禁令中的两个并列分支
-/
def check_df6a4cf76645_20 : Rule :=
  ⟨"禁止使用水泥船、农用船舶、渔业船舶或者报废船舶等非载客船舶从事水路旅客运输。", .ban, "使用水泥船、农用船舶、渔业船舶", "报废船舶等非载客船舶从事水路旅客运输"⟩
theorem rule_df6a4cf76645_20 (e : Evidence)
    (hs : e.scope check_df6a4cf76645_20.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_df6a4cf76645_20 e = .prohibitedAct ↔
      e.branch check_df6a4cf76645_20.left = .yes ∨ e.branch check_df6a4cf76645_20.right = .yes :=
  match_iff check_df6a4cf76645_20 e hs hm ht
example : tests check_df6a4cf76645_20 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十四条（节选）　运输卷烟纸、滤嘴棒、烟用丝束、烟草专用机械，必须凭国务院烟草专卖行政主管部门或者自治区烟草专卖行政主管部门核发的准运证通行。
义务中的两个备选分支
-/
def check_4d61dcf6cbba_24 : Rule :=
  ⟨"运输卷烟纸、滤嘴棒、烟用丝束、烟草专用机械，必须凭国务院烟草专卖行政主管部门或者自治区烟草专卖行政主管部门核发的准运证通行。", .duty, "凭国务院烟草专卖行政主管部门", "自治区烟草专卖行政主管部门核发的准运证通行"⟩
theorem rule_4d61dcf6cbba_24 (e : Evidence)
    (hs : e.scope check_4d61dcf6cbba_24.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_4d61dcf6cbba_24 e = .dutyBranch ↔
      e.branch check_4d61dcf6cbba_24.left = .yes ∨ e.branch check_4d61dcf6cbba_24.right = .yes :=
  match_iff check_4d61dcf6cbba_24 e hs hm ht
example : tests check_4d61dcf6cbba_24 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十五条（节选）　业主大会会议可以采用集体讨论、书面征求意见或者互联网方式召开。
可选行为中的两个分支
-/
def check_d2c63f5fc350_25 : Rule :=
  ⟨"业主大会会议可以采用集体讨论、书面征求意见或者互联网方式召开。", .option, "采用集体讨论、书面征求意见", "互联网方式召开"⟩
theorem rule_d2c63f5fc350_25 (e : Evidence)
    (hs : e.scope check_d2c63f5fc350_25.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_d2c63f5fc350_25 e = .optionUsed ↔
      e.branch check_d2c63f5fc350_25.left = .yes ∨ e.branch check_d2c63f5fc350_25.right = .yes :=
  match_iff check_d2c63f5fc350_25 e hs hm ht
example : tests check_d2c63f5fc350_25 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十八条（节选）　禁止在城市市区、其他人口集中区域或者环境敏感区域内新建、改建、扩建甲壳素、骨胶、骨（鱼）粉、喷漆、塑料制品及其他产生恶臭污染的生产项目。
禁令中的两个并列分支
-/
def check_bb557d6e4999_38 : Rule :=
  ⟨"禁止在城市市区、其他人口集中区域或者环境敏感区域内新建、改建、扩建甲壳素、骨胶、骨（鱼）粉、喷漆、塑料制品及其他产生恶臭污染的生产项目。", .ban, "在城市市区、其他人口集中区域", "环境敏感区域内新建、改建、扩建甲壳素、骨胶、骨（鱼）粉、喷漆、塑料制品及其他产生恶臭污染的生产项目"⟩
theorem rule_bb557d6e4999_38 (e : Evidence)
    (hs : e.scope check_bb557d6e4999_38.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_bb557d6e4999_38 e = .prohibitedAct ↔
      e.branch check_bb557d6e4999_38.left = .yes ∨ e.branch check_bb557d6e4999_38.right = .yes :=
  match_iff check_bb557d6e4999_38 e hs hm ht
example : tests check_bb557d6e4999_38 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十九条（节选）　购买钟乳石的单位和个人，应当凭钟乳石合法经营者出具的销售发票携带或者运输。
义务中的两个备选分支
-/
def check_411729dea105_19 : Rule :=
  ⟨"购买钟乳石的单位和个人，应当凭钟乳石合法经营者出具的销售发票携带或者运输。", .duty, "凭钟乳石合法经营者出具的销售发票携带", "运输"⟩
theorem rule_411729dea105_19 (e : Evidence)
    (hs : e.scope check_411729dea105_19.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_411729dea105_19 e = .dutyBranch ↔
      e.branch check_411729dea105_19.left = .yes ∨ e.branch check_411729dea105_19.right = .yes :=
  match_iff check_411729dea105_19 e hs hm ht
example : tests check_411729dea105_19 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第九条（节选）　县级以上人民政府对具备设立风景名胜区条件的区域，应当依法申报或者审定划为风景名胜区。
义务中的两个备选分支
-/
def check_ad85c9b891b0_9 : Rule :=
  ⟨"县级以上人民政府对具备设立风景名胜区条件的区域，应当依法申报或者审定划为风景名胜区。", .duty, "依法申报", "审定划为风景名胜区"⟩
theorem rule_ad85c9b891b0_9 (e : Evidence)
    (hs : e.scope check_ad85c9b891b0_9.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_ad85c9b891b0_9 e = .dutyBranch ↔
      e.branch check_ad85c9b891b0_9.left = .yes ∨ e.branch check_ad85c9b891b0_9.right = .yes :=
  match_iff check_ad85c9b891b0_9 e hs hm ht
example : tests check_ad85c9b891b0_9 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十九条（节选）　县级人民政府市场监督管理部门核发小餐饮登记证，不得收取或者变相收取任何费用。
禁令中的两个并列分支
-/
def check_a5651f64cedf_19 : Rule :=
  ⟨"县级人民政府市场监督管理部门核发小餐饮登记证，不得收取或者变相收取任何费用。", .ban, "收取", "变相收取任何费用"⟩
theorem rule_a5651f64cedf_19 (e : Evidence)
    (hs : e.scope check_a5651f64cedf_19.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a5651f64cedf_19 e = .prohibitedAct ↔
      e.branch check_a5651f64cedf_19.left = .yes ∨ e.branch check_a5651f64cedf_19.right = .yes :=
  match_iff check_a5651f64cedf_19 e hs hm ht
example : tests check_a5651f64cedf_19 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
