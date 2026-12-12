import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十条（节选）　市人民代表大会会议举行前，代表应当积极参加统一组织的视察、专题调研等活动，
办理程度核对
-/
def check_7790d977aa8b_10 : Rule := ⟨"市人民代表大会会议举行前，代表", .quality, "积极", "参加统一组织的视察、专题调研等活动"⟩
theorem rule_7790d977aa8b_10 (e : Evidence) :
    review check_7790d977aa8b_10 e = .met ↔ fulfilled check_7790d977aa8b_10 e :=
  met_iff check_7790d977aa8b_10 e
example : tests check_7790d977aa8b_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十六条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_7790d977aa8b_26 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_7790d977aa8b_26 (e : Evidence) :
    review check_7790d977aa8b_26 e = .met ↔ fulfilled check_7790d977aa8b_26 e :=
  met_iff check_7790d977aa8b_26 e
example : tests check_7790d977aa8b_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第二十条（节选）　股东代表参加股东会（股东大会）会议，应当按照委派单位的要求提出提案、发表意见、行使表决权，
行动与明示依据核对
-/
def check_7eb19cb50f17_20 : Rule := ⟨"股东代表参加股东会（股东大会）会议，", .reference, "按照委派单位的要求", "提出提案、发表意见、行使表决权"⟩
theorem rule_7eb19cb50f17_20 (e : Evidence) :
    review check_7eb19cb50f17_20 e = .met ↔ fulfilled check_7eb19cb50f17_20 e :=
  met_iff check_7eb19cb50f17_20 e
example : tests check_7eb19cb50f17_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五十四条（节选）　审计、财政行政部门应当依法对技术转移活动中的财政补贴、奖励资金的管理和使用情况进行绩效监督、检查。
行动合法性核对
-/
def check_69fd8b4c0f87_54 : Rule := ⟨"审计、财政行政部门", .lawful, "依法", "对技术转移活动中的财政补贴、奖励资金的管理和使用情况进行绩效监督、检查"⟩
theorem rule_69fd8b4c0f87_54 (e : Evidence) :
    review check_69fd8b4c0f87_54 e = .met ↔ fulfilled check_69fd8b4c0f87_54 e :=
  met_iff check_69fd8b4c0f87_54 e
example : tests check_69fd8b4c0f87_54 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第七条（节选）　市、区人民政府和江北新区管理机构应当充分调动社会力量参与养老服务，
办理程度核对
-/
def check_bec7f38206cb_7 : Rule := ⟨"市、区人民政府和江北新区管理机构", .quality, "充分", "调动社会力量参与养老服务"⟩
theorem rule_bec7f38206cb_7 (e : Evidence) :
    review check_bec7f38206cb_7 e = .met ↔ fulfilled check_bec7f38206cb_7 e :=
  met_iff check_bec7f38206cb_7 e
example : tests check_bec7f38206cb_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十二条（节选）　市人民政府应当根据国家和省相关规定统筹安排资金，
行动与明示依据核对
-/
def check_a7603b28a18e_22 : Rule := ⟨"市人民政府", .reference, "根据国家和省相关规定", "统筹安排资金"⟩
theorem rule_a7603b28a18e_22 (e : Evidence) :
    review check_a7603b28a18e_22 e = .met ↔ fulfilled check_a7603b28a18e_22 e :=
  met_iff check_a7603b28a18e_22 e
example : tests check_a7603b28a18e_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十条（节选）　占用集体土地的，大中型农田水利工程应当依法办理建设用地手续；
行动合法性核对
-/
def check_48671c1c494c_10 : Rule := ⟨"占用集体土地的，大中型农田水利工程", .lawful, "依法", "办理建设用地手续"⟩
theorem rule_48671c1c494c_10 (e : Evidence) :
    review check_48671c1c494c_10 e = .met ↔ fulfilled check_48671c1c494c_10 e :=
  met_iff check_48671c1c494c_10 e
example : tests check_48671c1c494c_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十三条（节选）　编制立法规划、立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_6e31a4b6b7a9_13 : Rule := ⟨"编制立法规划、立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_6e31a4b6b7a9_13 (e : Evidence) :
    review check_6e31a4b6b7a9_13 e = .met ↔ fulfilled check_6e31a4b6b7a9_13 e :=
  met_iff check_6e31a4b6b7a9_13 e
example : tests check_6e31a4b6b7a9_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十九条（节选）　专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作，
行动时效性核对
-/
def check_6e31a4b6b7a9_19 : Rule := ⟨"专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_6e31a4b6b7a9_19 (e : Evidence) :
    review check_6e31a4b6b7a9_19 e = .met ↔ fulfilled check_6e31a4b6b7a9_19 e :=
  met_iff check_6e31a4b6b7a9_19 e
example : tests check_6e31a4b6b7a9_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第十一条（节选）　实施强制免疫注射应当严格执行免疫操作规范。
办理程度核对
-/
def check_7d869faea8dd_11 : Rule := ⟨"实施强制免疫注射", .quality, "严格", "执行免疫操作规范"⟩
theorem rule_7d869faea8dd_11 (e : Evidence) :
    review check_7d869faea8dd_11 e = .met ↔ fulfilled check_7d869faea8dd_11 e :=
  met_iff check_7d869faea8dd_11 e
example : tests check_7d869faea8dd_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十三条（节选）　华侨依法自建、购买、继承、接受赠与的房屋，相关登记机构应当按照规定办理登记。
行动与明示依据核对
-/
def check_1e1b99f27bb0_13 : Rule := ⟨"华侨依法自建、购买、继承、接受赠与的房屋，相关登记机构", .reference, "按照规定", "办理登记"⟩
theorem rule_1e1b99f27bb0_13 (e : Evidence) :
    review check_1e1b99f27bb0_13 e = .met ↔ fulfilled check_1e1b99f27bb0_13 e :=
  met_iff check_1e1b99f27bb0_13 e
example : tests check_1e1b99f27bb0_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第十九条（节选）　人民法院、人民检察院以及司法行政、仲裁等部门和机构应当积极推进数字技术的创新应用，
办理程度核对
-/
def check_b209d5eb9e30_19 : Rule := ⟨"人民法院、人民检察院以及司法行政、仲裁等部门和机构", .quality, "积极", "推进数字技术的创新应用"⟩
theorem rule_b209d5eb9e30_19 (e : Evidence) :
    review check_b209d5eb9e30_19 e = .met ↔ fulfilled check_b209d5eb9e30_19 e :=
  met_iff check_b209d5eb9e30_19 e
example : tests check_b209d5eb9e30_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十八条（节选）　地下空间开发利用应当优先发展地下交通、垃圾处理、电力设施等城市基础设施和市政服务设施，
行动优先性核对
-/
def check_d8a6dd6de064_38 : Rule := ⟨"地下空间开发利用", .priority, "优先", "发展地下交通、垃圾处理、电力设施等城市基础设施和市政服务设施"⟩
theorem rule_d8a6dd6de064_38 (e : Evidence) :
    review check_d8a6dd6de064_38 e = .met ↔ fulfilled check_d8a6dd6de064_38 e :=
  met_iff check_d8a6dd6de064_38 e
example : tests check_d8a6dd6de064_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第五条（节选）　市、区人民政府及其绿化行政主管部门应当严格保护绿化成果，
办理程度核对
-/
def check_6b6011b9f5ed_5 : Rule := ⟨"市、区人民政府及其绿化行政主管部门", .quality, "严格", "保护绿化成果"⟩
theorem rule_6b6011b9f5ed_5 (e : Evidence) :
    review check_6b6011b9f5ed_5 e = .met ↔ fulfilled check_6b6011b9f5ed_5 e :=
  met_iff check_6b6011b9f5ed_5 e
example : tests check_6b6011b9f5ed_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第四条（节选）　新建、改建、扩建城市道路设施应当严格执行建设程序和质量标准，
办理程度核对
-/
def check_bb4c8abab332_4 : Rule := ⟨"新建、改建、扩建城市道路设施", .quality, "严格", "执行建设程序和质量标准"⟩
theorem rule_bb4c8abab332_4 (e : Evidence) :
    review check_bb4c8abab332_4 e = .met ↔ fulfilled check_bb4c8abab332_4 e :=
  met_iff check_bb4c8abab332_4 e
example : tests check_bb4c8abab332_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十八条（节选）　垃圾焚烧设施的运营单位，应当按照国家规定实现达标排放。
行动与明示依据核对
-/
def check_7be9f2a3a457_48 : Rule := ⟨"垃圾焚烧设施的运营单位，", .reference, "按照国家规定", "实现达标排放"⟩
theorem rule_7be9f2a3a457_48 (e : Evidence) :
    review check_7be9f2a3a457_48 e = .met ↔ fulfilled check_7be9f2a3a457_48 e :=
  met_iff check_7be9f2a3a457_48 e
example : tests check_7be9f2a3a457_48 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第九条（节选）　编制风景名胜区总体规划，应当依法征求专家和公众意见，
行动合法性核对
-/
def check_76c6519fcf02_9 : Rule := ⟨"编制风景名胜区总体规划，", .lawful, "依法", "征求专家和公众意见"⟩
theorem rule_76c6519fcf02_9 (e : Evidence) :
    review check_76c6519fcf02_9 e = .met ↔ fulfilled check_76c6519fcf02_9 e :=
  met_iff check_76c6519fcf02_9 e
example : tests check_76c6519fcf02_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第二十四条（节选）　城乡建设、水务等行政主管部门和风景名胜区管理机构应当按照各自职责完善风景名胜区雨污分流、污水截流等管网设施，
行动与明示依据核对
-/
def check_76c6519fcf02_24 : Rule := ⟨"城乡建设、水务等行政主管部门和风景名胜区管理机构", .reference, "按照各自职责", "完善风景名胜区雨污分流、污水截流等管网设施"⟩
theorem rule_76c6519fcf02_24 (e : Evidence) :
    review check_76c6519fcf02_24 e = .met ↔ fulfilled check_76c6519fcf02_24 e :=
  met_iff check_76c6519fcf02_24 e
example : tests check_76c6519fcf02_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第二十七条（节选）　风景名胜区内列入国家、省、市非物质文化遗产名录的项目，文化和旅游行政主管部门应当依法组织认定保护单位、代表性传承人，
行动合法性核对
-/
def check_76c6519fcf02_27 : Rule := ⟨"风景名胜区内列入国家、省、市非物质文化遗产名录的项目，文化和旅游行政主管部门", .lawful, "依法", "组织认定保护单位、代表性传承人"⟩
theorem rule_76c6519fcf02_27 (e : Evidence) :
    review check_76c6519fcf02_27 e = .met ↔ fulfilled check_76c6519fcf02_27 e :=
  met_iff check_76c6519fcf02_27 e
example : tests check_76c6519fcf02_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第四条（节选）　生产经营单位的从业人员依法享有获得安全生产保障的权利，并应当依法履行安全生产方面的义务。
行动合法性核对
-/
def check_6ccc1caf355f_4 : Rule := ⟨"生产经营单位的从业人员依法享有获得安全生产保障的权利，并", .lawful, "依法", "履行安全生产方面的义务"⟩
theorem rule_6ccc1caf355f_4 (e : Evidence) :
    review check_6ccc1caf355f_4 e = .met ↔ fulfilled check_6ccc1caf355f_4 e :=
  met_iff check_6ccc1caf355f_4 e
example : tests check_6ccc1caf355f_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十七条（节选）　被派遣劳动者、灵活用工人员依法享有从业人员的权利，并应当依法履行从业人员的义务。
行动合法性核对
-/
def check_6ccc1caf355f_37 : Rule := ⟨"被派遣劳动者、灵活用工人员依法享有从业人员的权利，并", .lawful, "依法", "履行从业人员的义务"⟩
theorem rule_6ccc1caf355f_37 (e : Evidence) :
    review check_6ccc1caf355f_37 e = .met ↔ fulfilled check_6ccc1caf355f_37 e :=
  met_iff check_6ccc1caf355f_37 e
example : tests check_6ccc1caf355f_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十六条（节选）　律师应当积极宣传宪法和法律、法规，
办理程度核对
-/
def check_b837f99564d0_16 : Rule := ⟨"律师", .quality, "积极", "宣传宪法和法律、法规"⟩
theorem rule_b837f99564d0_16 (e : Evidence) :
    review check_b837f99564d0_16 e = .met ↔ fulfilled check_b837f99564d0_16 e :=
  met_iff check_b837f99564d0_16 e
example : tests check_b837f99564d0_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十五条（节选）　有关部门和单位应当依法保障申请律师执业人员实习期间的权利，
行动合法性核对
-/
def check_b837f99564d0_25 : Rule := ⟨"有关部门和单位", .lawful, "依法", "保障申请律师执业人员实习期间的权利"⟩
theorem rule_b837f99564d0_25 (e : Evidence) :
    review check_b837f99564d0_25 e = .met ↔ fulfilled check_b837f99564d0_25 e :=
  met_iff check_b837f99564d0_25 e
example : tests check_b837f99564d0_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十一条（节选）　志愿者协会应当依法开展活动，
行动合法性核对
-/
def check_da3237635d9a_11 : Rule := ⟨"志愿者协会", .lawful, "依法", "开展活动"⟩
theorem rule_da3237635d9a_11 (e : Evidence) :
    review check_da3237635d9a_11 e = .met ↔ fulfilled check_da3237635d9a_11 e :=
  met_iff check_da3237635d9a_11 e
example : tests check_da3237635d9a_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十六条（节选）　志愿者组织应当积极开展志愿服务活动；
办理程度核对
-/
def check_da3237635d9a_16 : Rule := ⟨"志愿者组织", .quality, "积极", "开展志愿服务活动"⟩
theorem rule_da3237635d9a_16 (e : Evidence) :
    review check_da3237635d9a_16 e = .met ↔ fulfilled check_da3237635d9a_16 e :=
  met_iff check_da3237635d9a_16 e
example : tests check_da3237635d9a_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第六条（节选）　被审计单位应当依法接受审计监督，
行动合法性核对
-/
def check_b57331b048d5_6 : Rule := ⟨"被审计单位", .lawful, "依法", "接受审计监督"⟩
theorem rule_b57331b048d5_6 (e : Evidence) :
    review check_b57331b048d5_6 e = .met ↔ fulfilled check_b57331b048d5_6 e :=
  met_iff check_b57331b048d5_6 e
example : tests check_b57331b048d5_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第五条（节选）　有关行政主管部门应当按照职责分工做好文明行为促进工作。
行动与明示依据核对
-/
def check_df0d94c62513_5 : Rule := ⟨"有关行政主管部门", .reference, "按照职责分工", "做好文明行为促进工作"⟩
theorem rule_df0d94c62513_5 (e : Evidence) :
    review check_df0d94c62513_5 e = .met ↔ fulfilled check_df0d94c62513_5 e :=
  met_iff check_df0d94c62513_5 e
example : tests check_df0d94c62513_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第五十四条（节选）　旅游者在权益遭受损害时应当依法维护权益，
行动合法性核对
-/
def check_f4392cc579cb_54 : Rule := ⟨"旅游者在权益遭受损害时", .lawful, "依法", "维护权益"⟩
theorem rule_f4392cc579cb_54 (e : Evidence) :
    review check_f4392cc579cb_54 e = .met ↔ fulfilled check_f4392cc579cb_54 e :=
  met_iff check_f4392cc579cb_54 e
example : tests check_f4392cc579cb_54 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第三条（节选）　任何单位和个人在处理涉及未成年人事务时，应当充分保护未成年人的合法权益，
办理程度核对
-/
def check_5e2eff7eb2ce_3 : Rule := ⟨"任何单位和个人在处理涉及未成年人事务时，", .quality, "充分", "保护未成年人的合法权益"⟩
theorem rule_5e2eff7eb2ce_3 (e : Evidence) :
    review check_5e2eff7eb2ce_3 e = .met ↔ fulfilled check_5e2eff7eb2ce_3 e :=
  met_iff check_5e2eff7eb2ce_3 e
example : tests check_5e2eff7eb2ce_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第七条（节选）　残疾人的赡养人、抚养人、扶养人、监护人应当依法履行对残疾人的赡养、抚养、扶养义务和监护职责。
行动合法性核对
-/
def check_b6dd69a2af10_7 : Rule := ⟨"残疾人的赡养人、抚养人、扶养人、监护人", .lawful, "依法", "履行对残疾人的赡养、抚养、扶养义务和监护职责"⟩
theorem rule_b6dd69a2af10_7 (e : Evidence) :
    review check_b6dd69a2af10_7 e = .met ↔ fulfilled check_b6dd69a2af10_7 e :=
  met_iff check_b6dd69a2af10_7 e
example : tests check_b6dd69a2af10_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第三十二条（节选）　旅游资源开发的单位和个人以及景点景区管理单位，应当按照开发保护方案做好旅游资源的保护工作。
行动与明示依据核对
-/
def check_4e05b612cca1_32 : Rule := ⟨"旅游资源开发的单位和个人以及景点景区管理单位，", .reference, "按照开发保护方案", "做好旅游资源的保护工作"⟩
theorem rule_4e05b612cca1_32 (e : Evidence) :
    review check_4e05b612cca1_32 e = .met ↔ fulfilled check_4e05b612cca1_32 e :=
  met_iff check_4e05b612cca1_32 e
example : tests check_4e05b612cca1_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第二十条（节选）　征用、征收渔业基地和精养鱼池，应当依法办理征用、征收和补偿手续。
行动合法性核对
-/
def check_1e05d82c6c55_20 : Rule := ⟨"征用、征收渔业基地和精养鱼池，", .lawful, "依法", "办理征用、征收和补偿手续"⟩
theorem rule_1e05d82c6c55_20 (e : Evidence) :
    review check_1e05d82c6c55_20 e = .met ↔ fulfilled check_1e05d82c6c55_20 e :=
  met_iff check_1e05d82c6c55_20 e
example : tests check_1e05d82c6c55_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第四十三条（节选）　燃气经营者应当按照规定建立与智慧燃气监管平台相适应的信息化管理系统，
行动与明示依据核对
-/
def check_13a148e8e314_43 : Rule := ⟨"燃气经营者", .reference, "按照规定", "建立与智慧燃气监管平台相适应的信息化管理系统"⟩
theorem rule_13a148e8e314_43 (e : Evidence) :
    review check_13a148e8e314_43 e = .met ↔ fulfilled check_13a148e8e314_43 e :=
  met_iff check_13a148e8e314_43 e
example : tests check_13a148e8e314_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第四十四条（节选）　本市实行燃气经营者信用管理制度，燃气主管部门应当依法对燃气经营者进行信用管理。
行动合法性核对
-/
def check_13a148e8e314_44 : Rule := ⟨"本市实行燃气经营者信用管理制度，燃气主管部门", .lawful, "依法", "对燃气经营者进行信用管理"⟩
theorem rule_13a148e8e314_44 (e : Evidence) :
    review check_13a148e8e314_44 e = .met ↔ fulfilled check_13a148e8e314_44 e :=
  met_iff check_13a148e8e314_44 e
example : tests check_13a148e8e314_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第七条（节选）　产生生活垃圾的个人和单位应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_ed9d801dc2e4_7 : Rule := ⟨"产生生活垃圾的个人和单位", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_ed9d801dc2e4_7 (e : Evidence) :
    review check_ed9d801dc2e4_7 e = .met ↔ fulfilled check_ed9d801dc2e4_7 e :=
  met_iff check_ed9d801dc2e4_7 e
example : tests check_ed9d801dc2e4_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十五条（节选）　本市国土空间规划应当优先支持创新型产业集群发展。
行动优先性核对
-/
def check_3287e27298cb_65 : Rule := ⟨"本市国土空间规划", .priority, "优先", "支持创新型产业集群发展"⟩
theorem rule_3287e27298cb_65 (e : Evidence) :
    review check_3287e27298cb_65 e = .met ↔ fulfilled check_3287e27298cb_65 e :=
  met_iff check_3287e27298cb_65 e
example : tests check_3287e27298cb_65 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十一条（节选）　航道工程建设用地纳入土地利用总体规划，市、区人民政府应当优先安排航道工程建设用地。
行动优先性核对
-/
def check_24d951f38b16_11 : Rule := ⟨"航道工程建设用地纳入土地利用总体规划，市、区人民政府", .priority, "优先", "安排航道工程建设用地"⟩
theorem rule_24d951f38b16_11 (e : Evidence) :
    review check_24d951f38b16_11 e = .met ↔ fulfilled check_24d951f38b16_11 e :=
  met_iff check_24d951f38b16_11 e
example : tests check_24d951f38b16_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十七条（节选）　建设、设置与通航有关的设施，建设单位应当按照航道技术规范设置专设标志并负责维护。
行动与明示依据核对
-/
def check_24d951f38b16_17 : Rule := ⟨"建设、设置与通航有关的设施，建设单位", .reference, "按照航道技术规范", "设置专设标志并负责维护"⟩
theorem rule_24d951f38b16_17 (e : Evidence) :
    review check_24d951f38b16_17 e = .met ↔ fulfilled check_24d951f38b16_17 e :=
  met_iff check_24d951f38b16_17 e
example : tests check_24d951f38b16_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十条（节选）　施工期间，建设单位应当按照要求设置临时航道和必要的助航设施，
行动与明示依据核对
-/
def check_24d951f38b16_30 : Rule := ⟨"施工期间，建设单位", .reference, "按照要求", "设置临时航道和必要的助航设施"⟩
theorem rule_24d951f38b16_30 (e : Evidence) :
    review check_24d951f38b16_30 e = .met ↔ fulfilled check_24d951f38b16_30 e :=
  met_iff check_24d951f38b16_30 e
example : tests check_24d951f38b16_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十八条（节选）　市、沿江各区人民政府和江北新区管理机构应当按照规定实行长江河道综合治理和堤岸加固，
行动与明示依据核对
-/
def check_44474dc3f795_28 : Rule := ⟨"市、沿江各区人民政府和江北新区管理机构", .reference, "按照规定", "实行长江河道综合治理和堤岸加固"⟩
theorem rule_44474dc3f795_28 (e : Evidence) :
    review check_44474dc3f795_28 e = .met ↔ fulfilled check_44474dc3f795_28 e :=
  met_iff check_44474dc3f795_28 e
example : tests check_44474dc3f795_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第五十五条（节选）　因污染长江流域环境、破坏长江流域生态造成他人损害的，侵权人应当依法承担相应的侵权责任。
行动合法性核对
-/
def check_44474dc3f795_55 : Rule := ⟨"因污染长江流域环境、破坏长江流域生态造成他人损害的，侵权人", .lawful, "依法", "承担相应的侵权责任"⟩
theorem rule_44474dc3f795_55 (e : Evidence) :
    review check_44474dc3f795_55 e = .met ↔ fulfilled check_44474dc3f795_55 e :=
  met_iff check_44474dc3f795_55 e
example : tests check_44474dc3f795_55 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十二条（节选）　长江桥梁隧道建设项目应当依法实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度、质量监督制度和责任追究制度，
行动合法性核对
-/
def check_0bd80b8b2bd0_12 : Rule := ⟨"长江桥梁隧道建设项目", .lawful, "依法", "实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度、质量监督制度和责任追究制度"⟩
theorem rule_0bd80b8b2bd0_12 (e : Evidence) :
    review check_0bd80b8b2bd0_12 e = .met ↔ fulfilled check_0bd80b8b2bd0_12 e :=
  met_iff check_0bd80b8b2bd0_12 e
example : tests check_0bd80b8b2bd0_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第五条（节选）　市、区人民政府应当按照统一管理和分级管理相结合的原则加强领导，
行动与明示依据核对
-/
def check_4a06e3ccb353_5 : Rule := ⟨"市、区人民政府", .reference, "按照统一管理和分级管理相结合的原则", "加强领导"⟩
theorem rule_4a06e3ccb353_5 (e : Evidence) :
    review check_4a06e3ccb353_5 e = .met ↔ fulfilled check_4a06e3ccb353_5 e :=
  met_iff check_4a06e3ccb353_5 e
example : tests check_4a06e3ccb353_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第二十一条（节选）　保护单位在保护过程中形成的有保存价值的各种材料，应当依法移交档案机构，
行动合法性核对
-/
def check_d17ffa001aa2_21 : Rule := ⟨"保护单位在保护过程中形成的有保存价值的各种材料，", .lawful, "依法", "移交档案机构"⟩
theorem rule_d17ffa001aa2_21 (e : Evidence) :
    review check_d17ffa001aa2_21 e = .met ↔ fulfilled check_d17ffa001aa2_21 e :=
  met_iff check_d17ffa001aa2_21 e
example : tests check_d17ffa001aa2_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
