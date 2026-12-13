import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十六条（节选）　同一机关制定的地方性法规、自治条例和单行条例，特别规定与一般规定不一致的，适用特别规定；新的规定与旧的规定不一致的，适用新的规定。
两处明示条件及对应事项核对
-/
def check_98337048664b_66 : Rule :=
  ⟨"同一机关制定的地方性法规、自治条例和单行条例，特别规定与一般规定不一致的", "适用特别规定", "新的规定与旧的规定不一致的", "适用新的规定", .independent⟩
theorem rule_98337048664b_66 (e : Evidence) :
    ((review check_98337048664b_66 e).1 = .refer check_98337048664b_66.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_98337048664b_66.first = .yes) ∧
    ((review check_98337048664b_66 e).2 = .refer check_98337048664b_66.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_98337048664b_66.second = .yes ∧ additional check_98337048664b_66 e = .yes) :=
  review_iff check_98337048664b_66 e
set_option maxRecDepth 4096 in
example : tests check_98337048664b_66 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十六条（节选）　违反本条例规定，发生影响企业正常经营的重大事件，国有独资企业、国有独资公司，以及国有资本控股公司、国有资本参股公司的股东代表未及时报告的，由国有资产监督管理机构予以通报批评；情节严重的，对直接负责的企业管理者和其他直接责任人依法给予处分。
程度条件与前段情形分开核对
-/
def check_67cfe99e8bb9_36 : Rule :=
  ⟨"违反本条例规定，发生影响企业正常经营的重大事件，国有独资企业、国有独资公司，以及国有资本控股公司、国有资本参股公司的股东代表未及时报告的", "由国有资产监督管理机构予以通报批评", "情节严重的", "对直接负责的企业管理者和其他直接责任人依法给予处分", .degree⟩
theorem rule_67cfe99e8bb9_36 (e : Evidence) :
    ((review check_67cfe99e8bb9_36 e).1 = .refer check_67cfe99e8bb9_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67cfe99e8bb9_36.first = .yes) ∧
    ((review check_67cfe99e8bb9_36 e).2 = .refer check_67cfe99e8bb9_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67cfe99e8bb9_36.second = .yes ∧ additional check_67cfe99e8bb9_36 e = .yes) :=
  review_iff check_67cfe99e8bb9_36 e
set_option maxRecDepth 4096 in
example : tests check_67cfe99e8bb9_36 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第三十五条（节选）　违反本条例规定，行政机关和法律、法规授权的具有管理公共事务职能的组织制定涉及市场主体经济活动的政策措施，未进行公平竞争审查或者违反审查标准出台政策措施的，上级机关应当责令其改正；拒不改正或者不及时改正的，对直接负责的主管人员和其他责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_88c94f584724_35 : Rule :=
  ⟨"违反本条例规定，行政机关和法律、法规授权的具有管理公共事务职能的组织制定涉及市场主体经济活动的政策措施，未进行公平竞争审查或者违反审查标准出台政策措施的", "上级机关应当责令其改正", "拒不改正或者不及时改正的", "对直接负责的主管人员和其他责任人员依法给予处分", .later⟩
theorem rule_88c94f584724_35 (e : Evidence) :
    ((review check_88c94f584724_35 e).1 = .refer check_88c94f584724_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_88c94f584724_35.first = .yes) ∧
    ((review check_88c94f584724_35 e).2 = .refer check_88c94f584724_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_88c94f584724_35.second = .yes ∧ additional check_88c94f584724_35 e = .yes) :=
  review_iff check_88c94f584724_35 e
set_option maxRecDepth 4096 in
example : tests check_88c94f584724_35 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第四十一条（节选）　社会体育指导员违反本条例规定，给全民健身工作造成不良影响的，由所在单位、有关体育类社团组织对其予以批评教育，责令改正；情节严重的，由其所在单位、有关体育类社团组织提请有管理权限的体育行政部门撤销其称号。
程度条件与前段情形分开核对
-/
def check_8524f5f043c9_41 : Rule :=
  ⟨"社会体育指导员违反本条例规定，给全民健身工作造成不良影响的", "由所在单位、有关体育类社团组织对其予以批评教育，责令改正", "情节严重的", "由其所在单位、有关体育类社团组织提请有管理权限的体育行政部门撤销其称号", .degree⟩
theorem rule_8524f5f043c9_41 (e : Evidence) :
    ((review check_8524f5f043c9_41 e).1 = .refer check_8524f5f043c9_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8524f5f043c9_41.first = .yes) ∧
    ((review check_8524f5f043c9_41 e).2 = .refer check_8524f5f043c9_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8524f5f043c9_41.second = .yes ∧ additional check_8524f5f043c9_41 e = .yes) :=
  review_iff check_8524f5f043c9_41 e
set_option maxRecDepth 4096 in
example : tests check_8524f5f043c9_41 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第三十二条（节选）　畜牧兽医行政主管部门发现畜禽定点屠宰厂、点已经不具备本条例和国家有关规定条件的，应当责令其限期整改；拒不整改或者经整改仍达不到本条例和国家有关规定条件的，由市人民政府取消其畜禽定点屠宰厂、点资格。
后续条件和初始情形分开核对
-/
def check_c7178334f4ab_32 : Rule :=
  ⟨"畜牧兽医行政主管部门发现畜禽定点屠宰厂、点已经不具备本条例和国家有关规定条件的", "应当责令其限期整改", "拒不整改或者经整改仍达不到本条例和国家有关规定条件的", "由市人民政府取消其畜禽定点屠宰厂、点资格", .later⟩
theorem rule_c7178334f4ab_32 (e : Evidence) :
    ((review check_c7178334f4ab_32 e).1 = .refer check_c7178334f4ab_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c7178334f4ab_32.first = .yes) ∧
    ((review check_c7178334f4ab_32 e).2 = .refer check_c7178334f4ab_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c7178334f4ab_32.second = .yes ∧ additional check_c7178334f4ab_32 e = .yes) :=
  review_iff check_c7178334f4ab_32 e
set_option maxRecDepth 4096 in
example : tests check_c7178334f4ab_32 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第十条（节选）　国家出资勘查的，国家委托的地质勘查单位为探矿权申请人；合资、合作勘查的，探矿权申请人由合同约定。
两处明示条件及对应事项核对
-/
def check_4d35f96b8c0c_10 : Rule :=
  ⟨"国家出资勘查的", "国家委托的地质勘查单位为探矿权申请人", "合资、合作勘查的", "探矿权申请人由合同约定", .independent⟩
theorem rule_4d35f96b8c0c_10 (e : Evidence) :
    ((review check_4d35f96b8c0c_10 e).1 = .refer check_4d35f96b8c0c_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d35f96b8c0c_10.first = .yes) ∧
    ((review check_4d35f96b8c0c_10 e).2 = .refer check_4d35f96b8c0c_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d35f96b8c0c_10.second = .yes ∧ additional check_4d35f96b8c0c_10 e = .yes) :=
  review_iff check_4d35f96b8c0c_10 e
set_option maxRecDepth 4096 in
example : tests check_4d35f96b8c0c_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十条（节选）　对依法列入严重失信主体名单的信用主体的惩戒措施，有明确期限的，至期限届满之日起终止实施；没有明确期限的，至信用主体被移出严重失信主体名单之日起终止实施。
两处明示条件及对应事项核对
-/
def check_3605e77d032a_30 : Rule :=
  ⟨"对依法列入严重失信主体名单的信用主体的惩戒措施，有明确期限的", "至期限届满之日起终止实施", "没有明确期限的", "至信用主体被移出严重失信主体名单之日起终止实施", .independent⟩
theorem rule_3605e77d032a_30 (e : Evidence) :
    ((review check_3605e77d032a_30 e).1 = .refer check_3605e77d032a_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3605e77d032a_30.first = .yes) ∧
    ((review check_3605e77d032a_30 e).2 = .refer check_3605e77d032a_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3605e77d032a_30.second = .yes ∧ additional check_3605e77d032a_30 e = .yes) :=
  review_iff check_3605e77d032a_30 e
set_option maxRecDepth 4096 in
example : tests check_3605e77d032a_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第三十二条（节选）　违反本条例规定，在申报代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的，由文化主管部门给予警告，取消其参评资格；已被评定、认定为代表性项目及其保护单位或者代表性传承人的，予以撤销，并责令其退还政府提供的资助费用。
两处明示条件及对应事项核对
-/
def check_2465e5b3a339_32 : Rule :=
  ⟨"违反本条例规定，在申报代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的", "由文化主管部门给予警告，取消其参评资格", "已被评定、认定为代表性项目及其保护单位或者代表性传承人的", "予以撤销，并责令其退还政府提供的资助费用", .independent⟩
theorem rule_2465e5b3a339_32 (e : Evidence) :
    ((review check_2465e5b3a339_32 e).1 = .refer check_2465e5b3a339_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2465e5b3a339_32.first = .yes) ∧
    ((review check_2465e5b3a339_32 e).2 = .refer check_2465e5b3a339_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2465e5b3a339_32.second = .yes ∧ additional check_2465e5b3a339_32 e = .yes) :=
  review_iff check_2465e5b3a339_32 e
set_option maxRecDepth 4096 in
example : tests check_2465e5b3a339_32 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
