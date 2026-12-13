import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十一条（节选）　外商投资企业设立、变更及合同、章程实行备案管理，
制度运行与推行核对
-/
def check_15853e7aa7af_21 : Rule :=
  ⟨"外商投资企业设立、变更及合同、章程", .stated, "", .operate, none, "备案管理"⟩
theorem rule_15853e7aa7af_21 (e : Evidence) :
    review check_15853e7aa7af_21 e = .matched ↔ confirmed check_15853e7aa7af_21 e :=
  matched_iff check_15853e7aa7af_21 e
example : tests check_15853e7aa7af_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第八条（节选）　县级以上人民政府人力资源社会保障部门会同工会和企业方面代表建立协调劳动关系三方机制。
制度建设动作核对
-/
def check_ee848b5b04cf_8 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门会同工会和企业方面代表", .stated, "", .establish, none, "协调劳动关系三方机制"⟩
theorem rule_ee848b5b04cf_8 (e : Evidence) :
    review check_ee848b5b04cf_8 e = .matched ↔ confirmed check_ee848b5b04cf_8 e :=
  matched_iff check_ee848b5b04cf_8 e
example : tests check_ee848b5b04cf_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十四条（节选）　行政机关应当依法实施行政管理，
制度运行与推行核对
-/
def check_ee848b5b04cf_14 : Rule :=
  ⟨"行政机关", .duty, "依法", .implement, none, "行政管理"⟩
theorem rule_ee848b5b04cf_14 (e : Evidence) :
    review check_ee848b5b04cf_14 e = .matched ↔ confirmed check_ee848b5b04cf_14 e :=
  matched_iff check_ee848b5b04cf_14 e
example : tests check_ee848b5b04cf_14 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .missing, .matched] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第六十九条（节选）　县级以上人民政府应急管理行政主管部门依法对养老服务安全生产实施综合监督管理，
制度运行与推行核对
-/
def check_5097f06455cc_69 : Rule :=
  ⟨"县级以上人民政府应急管理行政主管部门依法对养老服务安全生产", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_5097f06455cc_69 (e : Evidence) :
    review check_5097f06455cc_69 e = .matched ↔ confirmed check_5097f06455cc_69 e :=
  matched_iff check_5097f06455cc_69 e
example : tests check_5097f06455cc_69 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第七条（节选）　司法鉴定管理实行行政管理和行业自律管理相结合的管理制度。
制度运行与推行核对
-/
def check_30a0141263f9_7 : Rule :=
  ⟨"司法鉴定管理", .stated, "", .operate, none, "行政管理和行业自律管理相结合的管理制度"⟩
theorem rule_30a0141263f9_7 (e : Evidence) :
    review check_30a0141263f9_7 e = .matched ↔ confirmed check_30a0141263f9_7 e :=
  matched_iff check_30a0141263f9_7 e
example : tests check_30a0141263f9_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第六条（节选）　本省建立健全妇女发展状况统计调查制度，
制度建立和完善分项核对
-/
def check_085a7ebd5578_6 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "妇女发展状况统计调查制度"⟩
theorem rule_085a7ebd5578_6 (e : Evidence) :
    review check_085a7ebd5578_6 e = .matched ↔ confirmed check_085a7ebd5578_6 e :=
  matched_iff check_085a7ebd5578_6 e
example : tests check_085a7ebd5578_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第二十七条（节选）　村民代表应当实行联系户制度，
制度运行与推行核对
-/
def check_232e4e643036_27 : Rule :=
  ⟨"村民代表", .duty, "", .operate, none, "联系户制度"⟩
theorem rule_232e4e643036_27 (e : Evidence) :
    review check_232e4e643036_27 e = .matched ↔ confirmed check_232e4e643036_27 e :=
  matched_iff check_232e4e643036_27 e
example : tests check_232e4e643036_27 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第五条（节选）　建设工程勘察、设计应当推行责任保险制度。
制度运行与推行核对
-/
def check_7dc95508f848_5 : Rule :=
  ⟨"建设工程勘察、设计", .duty, "", .promote, none, "责任保险制度"⟩
theorem rule_7dc95508f848_5 (e : Evidence) :
    review check_7dc95508f848_5 e = .matched ↔ confirmed check_7dc95508f848_5 e :=
  matched_iff check_7dc95508f848_5 e
example : tests check_7dc95508f848_5 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .missing] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十八条（节选）　建设工程实行质量保修制度。
制度运行与推行核对
-/
def check_fd2496bc8ea2_28 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_fd2496bc8ea2_28 (e : Evidence) :
    review check_fd2496bc8ea2_28 e = .matched ↔ confirmed check_fd2496bc8ea2_28 e :=
  matched_iff check_fd2496bc8ea2_28 e
example : tests check_fd2496bc8ea2_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第八条（节选）　开发资质实行年审制度。
制度运行与推行核对
-/
def check_b412aa7e86aa_8 : Rule :=
  ⟨"开发资质", .stated, "", .operate, none, "年审制度"⟩
theorem rule_b412aa7e86aa_8 (e : Evidence) :
    review check_b412aa7e86aa_8 e = .matched ↔ confirmed check_b412aa7e86aa_8 e :=
  matched_iff check_b412aa7e86aa_8 e
example : tests check_b412aa7e86aa_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十六条（节选）　公益林实行分级分类管理。
制度运行与推行核对
-/
def check_3dc273cf44ae_36 : Rule :=
  ⟨"公益林", .stated, "", .operate, none, "分级分类管理"⟩
theorem rule_3dc273cf44ae_36 (e : Evidence) :
    review check_3dc273cf44ae_36 e = .matched ↔ confirmed check_3dc273cf44ae_36 e :=
  matched_iff check_3dc273cf44ae_36 e
example : tests check_3dc273cf44ae_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第三条（节选）　省气象主管机构对有关部门的气象工作实施行业管理。
制度运行与推行核对
-/
def check_0a929c6257c0_3 : Rule :=
  ⟨"省气象主管机构对有关部门的气象工作", .stated, "", .implement, none, "行业管理"⟩
theorem rule_0a929c6257c0_3 (e : Evidence) :
    review check_0a929c6257c0_3 e = .matched ↔ confirmed check_0a929c6257c0_3 e :=
  matched_iff check_0a929c6257c0_3 e
example : tests check_0a929c6257c0_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的水污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_fa0ffd2b5a0f_5 : Rule :=
  ⟨"生态环境主管部门对本行政区域内的水污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_fa0ffd2b5a0f_5 (e : Evidence) :
    review check_fa0ffd2b5a0f_5 e = .matched ↔ confirmed check_fa0ffd2b5a0f_5 e :=
  matched_iff check_fa0ffd2b5a0f_5 e
example : tests check_fa0ffd2b5a0f_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第六条（节选）　本省建立省、市、县、镇、村五级河湖长体系，
制度建设动作核对
-/
def check_fa0ffd2b5a0f_6 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "省、市、县、镇、村五级河湖长体系"⟩
theorem rule_fa0ffd2b5a0f_6 (e : Evidence) :
    review check_fa0ffd2b5a0f_6 e = .matched ↔ confirmed check_fa0ffd2b5a0f_6 e :=
  matched_iff check_fa0ffd2b5a0f_6 e
example : tests check_fa0ffd2b5a0f_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十七条（节选）　本省实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_fa0ffd2b5a0f_17 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_fa0ffd2b5a0f_17 (e : Evidence) :
    review check_fa0ffd2b5a0f_17 e = .matched ↔ confirmed check_fa0ffd2b5a0f_17 e :=
  matched_iff check_fa0ffd2b5a0f_17 e
example : tests check_fa0ffd2b5a0f_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第五条（节选）　县级以上人民政府水行政主管部门对本行政区域内的河口滩涂实行统一管理，
制度运行与推行核对
-/
def check_1097b28602ee_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门对本行政区域内的河口滩涂", .stated, "", .operate, none, "统一管理"⟩
theorem rule_1097b28602ee_5 (e : Evidence) :
    review check_1097b28602ee_5 e = .matched ↔ confirmed check_1097b28602ee_5 e :=
  matched_iff check_1097b28602ee_5 e
example : tests check_1097b28602ee_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第四条（节选）　流动人口服务管理实行居住登记和居住证制度。
制度运行与推行核对
-/
def check_a6d1dc385501_4 : Rule :=
  ⟨"流动人口服务管理", .stated, "", .operate, none, "居住登记和居住证制度"⟩
theorem rule_a6d1dc385501_4 (e : Evidence) :
    review check_a6d1dc385501_4 e = .matched ↔ confirmed check_a6d1dc385501_4 e :=
  matched_iff check_a6d1dc385501_4 e
example : tests check_a6d1dc385501_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第十七条（节选）　燃气经营实行经营许可制度，
制度运行与推行核对
-/
def check_73217265eb57_17 : Rule :=
  ⟨"燃气经营", .stated, "", .operate, none, "经营许可制度"⟩
theorem rule_73217265eb57_17 (e : Evidence) :
    review check_73217265eb57_17 e = .matched ↔ confirmed check_73217265eb57_17 e :=
  matched_iff check_73217265eb57_17 e
example : tests check_73217265eb57_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十五条（节选）　食盐批发、零售实行许可证制度。
制度运行与推行核对
-/
def check_c7a0b5ac66f3_25 : Rule :=
  ⟨"食盐批发、零售", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_c7a0b5ac66f3_25 (e : Evidence) :
    review check_c7a0b5ac66f3_25 e = .matched ↔ confirmed check_c7a0b5ac66f3_25 e :=
  matched_iff check_c7a0b5ac66f3_25 e
example : tests check_c7a0b5ac66f3_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十八条（节选）　社会保险经办机构实行公开办事制度，
制度运行与推行核对
-/
def check_dbc68c29efae_28 : Rule :=
  ⟨"社会保险经办机构", .stated, "", .operate, none, "公开办事制度"⟩
theorem rule_dbc68c29efae_28 (e : Evidence) :
    review check_dbc68c29efae_28 e = .matched ↔ confirmed check_dbc68c29efae_28 e :=
  matched_iff check_dbc68c29efae_28 e
example : tests check_dbc68c29efae_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七条（节选）　社会救助资金实行专项管理，
制度运行与推行核对
-/
def check_8df9b92c80c1_7 : Rule :=
  ⟨"社会救助资金", .stated, "", .operate, none, "专项管理"⟩
theorem rule_8df9b92c80c1_7 (e : Evidence) :
    review check_8df9b92c80c1_7 e = .matched ↔ confirmed check_8df9b92c80c1_7 e :=
  matched_iff check_8df9b92c80c1_7 e
example : tests check_8df9b92c80c1_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第三条（节选）　本省健全科技创新领导体制机制，
制度建设动作核对
-/
def check_85cd4dd0c58e_3 : Rule :=
  ⟨"本省", .stated, "", .strengthen, none, "科技创新领导体制机制"⟩
theorem rule_85cd4dd0c58e_3 (e : Evidence) :
    review check_85cd4dd0c58e_3 e = .matched ↔ confirmed check_85cd4dd0c58e_3 e :=
  matched_iff check_85cd4dd0c58e_3 e
example : tests check_85cd4dd0c58e_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第十九条（节选）　本省建立省、市、县三级政府粮食储备体系，
制度建设动作核对
-/
def check_456221371312_19 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "省、市、县三级政府粮食储备体系"⟩
theorem rule_456221371312_19 (e : Evidence) :
    review check_456221371312_19 e = .matched ↔ confirmed check_456221371312_19 e :=
  matched_iff check_456221371312_19 e
example : tests check_456221371312_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第五条（节选）　本省实行节能目标责任制，
制度运行与推行核对
-/
def check_50409fafc431_5 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "节能目标责任制"⟩
theorem rule_50409fafc431_5 (e : Evidence) :
    review check_50409fafc431_5 e = .matched ↔ confirmed check_50409fafc431_5 e :=
  matched_iff check_50409fafc431_5 e
example : tests check_50409fafc431_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第五条（节选）　行政事业性收费实行目录清单管理、收费公示、收费报告和收费评估等制度。
制度运行与推行核对
-/
def check_89d8cbfbea7f_5 : Rule :=
  ⟨"行政事业性收费", .stated, "", .operate, none, "目录清单管理、收费公示、收费报告和收费评估等制度"⟩
theorem rule_89d8cbfbea7f_5 (e : Evidence) :
    review check_89d8cbfbea7f_5 e = .matched ↔ confirmed check_89d8cbfbea7f_5 e :=
  matched_iff check_89d8cbfbea7f_5 e
example : tests check_89d8cbfbea7f_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十九条（节选）　交通运输主管部门依法对道路运输经营者、营运车辆和营运驾驶员实施准入管理，
制度运行与推行核对
-/
def check_853061e5b1f4_49 : Rule :=
  ⟨"交通运输主管部门依法对道路运输经营者、营运车辆和营运驾驶员", .stated, "", .implement, none, "准入管理"⟩
theorem rule_853061e5b1f4_49 (e : Evidence) :
    review check_853061e5b1f4_49 e = .matched ↔ confirmed check_853061e5b1f4_49 e :=
  matched_iff check_853061e5b1f4_49 e
example : tests check_853061e5b1f4_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第五十条（节选）　县级以上人民政府建立特大暴雨、洪水、内涝、干旱、台风、风暴潮等灾害抢险救援资金保障机制，
制度建设动作核对
-/
def check_86217c80e785_50 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "特大暴雨、洪水、内涝、干旱、台风、风暴潮等灾害抢险救援资金保障机制"⟩
theorem rule_86217c80e785_50 (e : Evidence) :
    review check_86217c80e785_50 e = .matched ↔ confirmed check_86217c80e785_50 e :=
  matched_iff check_86217c80e785_50 e
example : tests check_86217c80e785_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第六条（节选）　县级以上人民政府建立非物质文化遗产保护协调机制，
制度建设动作核对
-/
def check_f545c813c3d9_6 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "非物质文化遗产保护协调机制"⟩
theorem rule_f545c813c3d9_6 (e : Evidence) :
    review check_f545c813c3d9_6 e = .matched ↔ confirmed check_f545c813c3d9_6 e :=
  matched_iff check_f545c813c3d9_6 e
example : tests check_f545c813c3d9_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第十九条（节选）　革命遗址保护实行保护管理人制度。
制度运行与推行核对
-/
def check_7bb08f1a1c01_19 : Rule :=
  ⟨"革命遗址保护", .stated, "", .operate, none, "保护管理人制度"⟩
theorem rule_7bb08f1a1c01_19 (e : Evidence) :
    review check_7bb08f1a1c01_19 e = .matched ↔ confirmed check_7bb08f1a1c01_19 e :=
  matched_iff check_7bb08f1a1c01_19 e
example : tests check_7bb08f1a1c01_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
