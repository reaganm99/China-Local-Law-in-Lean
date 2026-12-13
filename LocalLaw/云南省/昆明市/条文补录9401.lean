import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十条（节选）　全市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_2a43a59234a9_50 : Rule :=
  ⟨"全市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_2a43a59234a9_50 (e : Evidence) :
    review check_2a43a59234a9_50 e = success check_2a43a59234a9_50.mode ↔
    e.scope check_2a43a59234a9_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2a43a59234a9_50.authority = .yes ∧ e.version check_2a43a59234a9_50.authority = .yes ∧
    route check_2a43a59234a9_50 e = .yes ∧ e.performed check_2a43a59234a9_50.act = .yes ∧
    e.conformity check_2a43a59234a9_50.authority check_2a43a59234a9_50.act = .yes :=
  success_iff check_2a43a59234a9_50 e
example : tests check_2a43a59234a9_50 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十四条（节选）　游客进入收费公园应当按照规定购买门票。
按明文援引核对办理
-/
def check_e033b96895f6_14 : Rule :=
  ⟨"游客进入收费公园应当", "按照", "规定", "购买门票", .direct⟩
theorem rule_e033b96895f6_14 (e : Evidence) :
    review check_e033b96895f6_14 e = success check_e033b96895f6_14.mode ↔
    e.scope check_e033b96895f6_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e033b96895f6_14.authority = .yes ∧ e.version check_e033b96895f6_14.authority = .yes ∧
    route check_e033b96895f6_14 e = .yes ∧ e.performed check_e033b96895f6_14.act = .yes ∧
    e.conformity check_e033b96895f6_14.authority check_e033b96895f6_14.act = .yes :=
  success_iff check_e033b96895f6_14 e
example : tests check_e033b96895f6_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十九条（节选）　企业或者其他组织将投资建设的城市道路及其附属设施自愿无偿移交城市道路行政主管部门及附属设施管养单位的，可以参照本条例的规定进行移交。
按参照援引核对办理
-/
def check_683f3652a228_19 : Rule :=
  ⟨"企业或者其他组织将投资建设的城市道路及其附属设施自愿无偿移交城市道路行政主管部门及附属设施管养单位的，可以", "参照", "本条例的规定", "进行移交", .analogous⟩
theorem rule_683f3652a228_19 (e : Evidence) :
    review check_683f3652a228_19 e = success check_683f3652a228_19.mode ↔
    e.scope check_683f3652a228_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_683f3652a228_19.authority = .yes ∧ e.version check_683f3652a228_19.authority = .yes ∧
    route check_683f3652a228_19 e = .yes ∧ e.performed check_683f3652a228_19.act = .yes ∧
    e.conformity check_683f3652a228_19.authority check_683f3652a228_19.act = .yes :=
  success_iff check_683f3652a228_19 e
example : tests check_683f3652a228_19 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第二十五条（节选）　市林业、农业行政主管部门按照水源保护专项规划和本条例第十六条、第十七条的规定，制定具体的实施方案，并负责指导、监督和实施。
按明文援引核对办理
-/
def check_846d07661d62_25 : Rule :=
  ⟨"市林业、农业行政主管部门", "按照", "水源保护专项规划和本条例第十六条、第十七条的规定", "制定具体的实施方案，并负责指导、监督和实施", .direct⟩
theorem rule_846d07661d62_25 (e : Evidence) :
    review check_846d07661d62_25 e = success check_846d07661d62_25.mode ↔
    e.scope check_846d07661d62_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_846d07661d62_25.authority = .yes ∧ e.version check_846d07661d62_25.authority = .yes ∧
    route check_846d07661d62_25 e = .yes ∧ e.performed check_846d07661d62_25.act = .yes ∧
    e.conformity check_846d07661d62_25.authority check_846d07661d62_25.act = .yes :=
  success_iff check_846d07661d62_25 e
example : tests check_846d07661d62_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十一条（节选）　国有企业事业单位所有权性质或者产权发生变动时，档案处置应当按照国家相关规定办理。
按明文援引核对办理
-/
def check_89fe06818301_21 : Rule :=
  ⟨"国有企业事业单位所有权性质或者产权发生变动时，档案处置应当", "按照", "国家相关规定", "办理", .direct⟩
theorem rule_89fe06818301_21 (e : Evidence) :
    review check_89fe06818301_21 e = success check_89fe06818301_21.mode ↔
    e.scope check_89fe06818301_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_89fe06818301_21.authority = .yes ∧ e.version check_89fe06818301_21.authority = .yes ∧
    route check_89fe06818301_21 e = .yes ∧ e.performed check_89fe06818301_21.act = .yes ∧
    e.conformity check_89fe06818301_21.authority check_89fe06818301_21.act = .yes :=
  success_iff check_89fe06818301_21 e
example : tests check_89fe06818301_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十四条（节选）　流动人口居住满6个月，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以按照有关规定在居住地申领《云南省居住证》。
按明文援引核对办理
-/
def check_3ea0235e0099_14 : Rule :=
  ⟨"流动人口居住满6个月，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以", "按照", "有关规定", "在居住地申领《云南省居住证》", .direct⟩
theorem rule_3ea0235e0099_14 (e : Evidence) :
    review check_3ea0235e0099_14 e = success check_3ea0235e0099_14.mode ↔
    e.scope check_3ea0235e0099_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3ea0235e0099_14.authority = .yes ∧ e.version check_3ea0235e0099_14.authority = .yes ∧
    route check_3ea0235e0099_14 e = .yes ∧ e.performed check_3ea0235e0099_14.act = .yes ∧
    e.conformity check_3ea0235e0099_14.authority check_3ea0235e0099_14.act = .yes :=
  success_iff check_3ea0235e0099_14 e
example : tests check_3ea0235e0099_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第三条（节选）　前款所述的营业性歌舞游艺场所按照娱乐场所的有关规定进行管理。
按明文援引核对办理
-/
def check_d2131391aadc_3 : Rule :=
  ⟨"前款所述的营业性歌舞游艺场所", "按照", "娱乐场所的有关规定", "进行管理", .direct⟩
theorem rule_d2131391aadc_3 (e : Evidence) :
    review check_d2131391aadc_3 e = success check_d2131391aadc_3.mode ↔
    e.scope check_d2131391aadc_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d2131391aadc_3.authority = .yes ∧ e.version check_d2131391aadc_3.authority = .yes ∧
    route check_d2131391aadc_3 e = .yes ∧ e.performed check_d2131391aadc_3.act = .yes ∧
    e.conformity check_d2131391aadc_3.authority check_d2131391aadc_3.act = .yes :=
  success_iff check_d2131391aadc_3 e
example : tests check_d2131391aadc_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十一条（节选）　度假区的财政收入，按照规定上缴中央和省财政外，用于度假区的开发、建设和管理。
按明文援引核对办理
-/
def check_673143c14a88_11 : Rule :=
  ⟨"度假区的财政收入，", "按照", "规定", "上缴中央和省财政外，用于度假区的开发、建设和管理", .direct⟩
theorem rule_673143c14a88_11 (e : Evidence) :
    review check_673143c14a88_11 e = success check_673143c14a88_11.mode ↔
    e.scope check_673143c14a88_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_673143c14a88_11.authority = .yes ∧ e.version check_673143c14a88_11.authority = .yes ∧
    route check_673143c14a88_11 e = .yes ∧ e.performed check_673143c14a88_11.act = .yes ∧
    e.conformity check_673143c14a88_11.authority check_673143c14a88_11.act = .yes :=
  success_iff check_673143c14a88_11 e
example : tests check_673143c14a88_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
