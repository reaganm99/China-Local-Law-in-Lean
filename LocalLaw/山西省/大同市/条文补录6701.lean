import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十六条（节选）　市人民代表大会常务委员会组成人员和人民代表大会代表进行视察时，被视察的单位应当提供有关材料，
同一记录办理事项核对
-/
def check_d204bd00ac2f_56 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员和人民代表大会代表进行视察时，被视察的单位应当", false, .actSupply, "有关材料"⟩
theorem rule_d204bd00ac2f_56 (e : Evidence) :
    review check_d204bd00ac2f_56 e = .matched ↔ backed check_d204bd00ac2f_56 e :=
  matched_iff check_d204bd00ac2f_56 e
example : tests check_d204bd00ac2f_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第十三条（节选）　需备案的应当履行备案手续。
同一记录办理事项核对
-/
def check_3a216cf20964_13 : Rule :=
  ⟨"需备案的应当", false, .actFulfill, "备案手续"⟩
theorem rule_3a216cf20964_13 (e : Evidence) :
    review check_3a216cf20964_13 e = .matched ↔ backed check_3a216cf20964_13 e :=
  matched_iff check_3a216cf20964_13 e
example : tests check_3a216cf20964_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十七条（节选）　如果提出的问题与原质询的问题无关，应当提出新的质询案。
同一记录办理事项核对
-/
def check_c1021ec9d121_57 : Rule :=
  ⟨"如果提出的问题与原质询的问题无关，应当", false, .actPropose, "新的质询案"⟩
theorem rule_c1021ec9d121_57 (e : Evidence) :
    review check_c1021ec9d121_57 e = .matched ↔ backed check_c1021ec9d121_57 e :=
  matched_iff check_c1021ec9d121_57 e
example : tests check_c1021ec9d121_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第九条（节选）　再生资源回收应当建立以回收站(点)、流动回收为基础，
同一记录办理事项核对
-/
def check_b32ac3500a45_9 : Rule :=
  ⟨"再生资源回收应当", false, .actBuild, "以回收站(点)、流动回收为基础"⟩
theorem rule_b32ac3500a45_9 (e : Evidence) :
    review check_b32ac3500a45_9 e = .matched ↔ backed check_b32ac3500a45_9 e :=
  matched_iff check_b32ac3500a45_9 e
example : tests check_b32ac3500a45_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十条（节选）　农村公路养护资金应当建立专户、专款专用，
同一记录办理事项核对
-/
def check_fdc9dd0261d6_20 : Rule :=
  ⟨"农村公路养护资金应当", false, .actBuild, "专户、专款专用"⟩
theorem rule_fdc9dd0261d6_20 (e : Evidence) :
    review check_fdc9dd0261d6_20 e = .matched ↔ backed check_fdc9dd0261d6_20 e :=
  matched_iff check_fdc9dd0261d6_20 e
example : tests check_fdc9dd0261d6_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十八条（节选）　农村公路应当完善公路交通安全设施，
同一记录办理事项核对
-/
def check_fdc9dd0261d6_28 : Rule :=
  ⟨"农村公路应当", false, .actImprove, "公路交通安全设施"⟩
theorem rule_fdc9dd0261d6_28 (e : Evidence) :
    review check_fdc9dd0261d6_28 e = .matched ↔ backed check_fdc9dd0261d6_28 e :=
  matched_iff check_fdc9dd0261d6_28 e
example : tests check_fdc9dd0261d6_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_96651660d287_30 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_96651660d287_30 (e : Evidence) :
    review check_96651660d287_30 e = .matched ↔ backed check_96651660d287_30 e :=
  matched_iff check_96651660d287_30 e
example : tests check_96651660d287_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十三条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_96651660d287_53 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_96651660d287_53 (e : Evidence) :
    review check_96651660d287_53 e = .matched ↔ backed check_96651660d287_53 e :=
  matched_iff check_96651660d287_53 e
example : tests check_96651660d287_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循《中华人民共和国城乡规划法》确定的各项规划原则，
同一记录办理事项核对
-/
def check_f61218c63b89_3 : Rule :=
  ⟨"制定和实施城乡规划，应当", false, .actFollow, "《中华人民共和国城乡规划法》确定的各项规划原则"⟩
theorem rule_f61218c63b89_3 (e : Evidence) :
    review check_f61218c63b89_3 e = .matched ↔ backed check_f61218c63b89_3 e :=
  matched_iff check_f61218c63b89_3 e
example : tests check_f61218c63b89_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十一条（节选）　城镇体系规划，城市、镇总体规划，乡规划确定需要编制规划的村庄，应当编制村庄规划；
同一记录办理事项核对
-/
def check_f61218c63b89_11 : Rule :=
  ⟨"城镇体系规划，城市、镇总体规划，乡规划确定需要编制规划的村庄，应当", false, .actPrepare, "村庄规划"⟩
theorem rule_f61218c63b89_11 (e : Evidence) :
    review check_f61218c63b89_11 e = .matched ↔ backed check_f61218c63b89_11 e :=
  matched_iff check_f61218c63b89_11 e
example : tests check_f61218c63b89_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十三条（节选）　调整控制性详细规划的，应当提出调整方案，
同一记录办理事项核对
-/
def check_f61218c63b89_63 : Rule :=
  ⟨"调整控制性详细规划的，应当", false, .actPropose, "调整方案"⟩
theorem rule_f61218c63b89_63 (e : Evidence) :
    review check_f61218c63b89_63 e = .matched ↔ backed check_f61218c63b89_63 e :=
  matched_iff check_f61218c63b89_63 e
example : tests check_f61218c63b89_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第五条（节选）　各级人民政府和用水单位，应当开展节水周活动，
同一记录办理事项核对
-/
def check_f0669015943f_5 : Rule :=
  ⟨"各级人民政府和用水单位，应当", false, .actCarryOut, "节水周活动"⟩
theorem rule_f0669015943f_5 (e : Evidence) :
    review check_f0669015943f_5 e = .matched ↔ backed check_f0669015943f_5 e :=
  matched_iff check_f0669015943f_5 e
example : tests check_f0669015943f_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第五条（节选）　市、县（区）教育行政部门对学校安全工作负有直接的领导责任，应当建立完善学校安全管理责任制和学校重大安全事故行政责任追究制。
同一记录办理事项核对
-/
def check_ad8cd816021b_5 : Rule :=
  ⟨"市、县（区）教育行政部门对学校安全工作负有直接的领导责任，应当", false, .actBuild, "完善学校安全管理责任制和学校重大安全事故行政责任追究制"⟩
theorem rule_ad8cd816021b_5 (e : Evidence) :
    review check_ad8cd816021b_5 e = .matched ↔ backed check_ad8cd816021b_5 e :=
  matched_iff check_ad8cd816021b_5 e
example : tests check_ad8cd816021b_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二十四条（节选）　占用城市道路应当缴纳城市道路占用费，
同一记录办理事项核对
-/
def check_945a181b61ed_24 : Rule :=
  ⟨"占用城市道路应当", false, .actPay, "城市道路占用费"⟩
theorem rule_945a181b61ed_24 (e : Evidence) :
    review check_945a181b61ed_24 e = .matched ↔ backed check_945a181b61ed_24 e :=
  matched_iff check_945a181b61ed_24 e
example : tests check_945a181b61ed_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十一条（节选）　市、县（区）人民政府应当安排建筑节能资金，
同一记录办理事项核对
-/
def check_f8c9cf8043e2_31 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actArrange, "建筑节能资金"⟩
theorem rule_f8c9cf8043e2_31 (e : Evidence) :
    review check_f8c9cf8043e2_31 e = .matched ↔ backed check_f8c9cf8043e2_31 e :=
  matched_iff check_f8c9cf8043e2_31 e
example : tests check_f8c9cf8043e2_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十四条（节选）　对农村生产、生活污水应当采取无害化处理，
同一记录办理事项核对
-/
def check_d55b51104188_14 : Rule :=
  ⟨"对农村生产、生活污水应当", false, .actTake, "无害化处理"⟩
theorem rule_d55b51104188_14 (e : Evidence) :
    review check_d55b51104188_14 e = .matched ↔ backed check_d55b51104188_14 e :=
  matched_iff check_d55b51104188_14 e
example : tests check_d55b51104188_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第十五条（节选）　村务公开中形成的各种资料应当建立档案，
同一记录办理事项核对
-/
def check_6b9f14cb7402_15 : Rule :=
  ⟨"村务公开中形成的各种资料应当", false, .actBuild, "档案"⟩
theorem rule_6b9f14cb7402_15 (e : Evidence) :
    review check_6b9f14cb7402_15 e = .matched ↔ backed check_6b9f14cb7402_15 e :=
  matched_iff check_6b9f14cb7402_15 e
example : tests check_6b9f14cb7402_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十三条（节选）　泉域范围内应当采取植树造林、工程补水等措施保持水土、涵养水源。
同一记录办理事项核对
-/
def check_0d75c8bb2881_13 : Rule :=
  ⟨"泉域范围内应当", false, .actTake, "植树造林、工程补水等措施保持水土、涵养水源"⟩
theorem rule_0d75c8bb2881_13 (e : Evidence) :
    review check_0d75c8bb2881_13 e = .matched ↔ backed check_0d75c8bb2881_13 e :=
  matched_iff check_0d75c8bb2881_13 e
example : tests check_0d75c8bb2881_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十七条（节选）　市、县（区）规划和自然资源主管部门和煤矿安监部门、机构依法对无证采矿、越层越界采矿等违法行为实施行政处罚，应当建立档案。
同一记录办理事项核对
-/
def check_a58592d3c24a_37 : Rule :=
  ⟨"市、县（区）规划和自然资源主管部门和煤矿安监部门、机构依法对无证采矿、越层越界采矿等违法行为实施行政处罚，应当", false, .actBuild, "档案"⟩
theorem rule_a58592d3c24a_37 (e : Evidence) :
    review check_a58592d3c24a_37 e = .matched ↔ backed check_a58592d3c24a_37 e :=
  matched_iff check_a58592d3c24a_37 e
example : tests check_a58592d3c24a_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十八条（节选）　存放煤炭、煤矸石、煤渣、煤灰等物料，应当采取防燃和密闭防尘措施。
同一记录办理事项核对
-/
def check_712ad7bfcee8_18 : Rule :=
  ⟨"存放煤炭、煤矸石、煤渣、煤灰等物料，应当", false, .actTake, "防燃和密闭防尘措施"⟩
theorem rule_712ad7bfcee8_18 (e : Evidence) :
    review check_712ad7bfcee8_18 e = .matched ↔ backed check_712ad7bfcee8_18 e :=
  matched_iff check_712ad7bfcee8_18 e
example : tests check_712ad7bfcee8_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十二条（节选）　经营单位应当建立进货检查验收和经营记录制度，
同一记录办理事项核对
-/
def check_939d1fcd30ea_12 : Rule :=
  ⟨"经营单位应当", false, .actBuild, "进货检查验收和经营记录制度"⟩
theorem rule_939d1fcd30ea_12 (e : Evidence) :
    review check_939d1fcd30ea_12 e = .matched ↔ backed check_939d1fcd30ea_12 e :=
  matched_iff check_939d1fcd30ea_12 e
example : tests check_939d1fcd30ea_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十条（节选）　恒山风景名胜区内从事商业、服务、客运等经营活动的单位和个人，应当遵守恒山风景名胜区的管理规定，
同一记录办理事项核对
-/
def check_3c85cd6c83a1_30 : Rule :=
  ⟨"恒山风景名胜区内从事商业、服务、客运等经营活动的单位和个人，应当", false, .actObserve, "恒山风景名胜区的管理规定"⟩
theorem rule_3c85cd6c83a1_30 (e : Evidence) :
    review check_3c85cd6c83a1_30 e = .matched ↔ backed check_3c85cd6c83a1_30 e :=
  matched_iff check_3c85cd6c83a1_30 e
example : tests check_3c85cd6c83a1_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
