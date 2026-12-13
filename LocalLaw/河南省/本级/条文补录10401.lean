import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十九条（节选）　自贸试验区应当培育国际多式联运承运人，支持物流企业拓展国际货运航线，推动快递企业建设国际航空快递枢纽，引进国内外知名物流企业在区内设立总部、区域性总部、运营中心，建设多式联运国际性物流中心。
工作措施与目标分列核对
-/
def check_47349151b751_39 : Rule :=
  ⟨"自贸试验区应当", ["培育"], "国际多式联运承运人，支持物流企业拓展国际货运航线，推动快递企业建设国际航空快递枢纽，引进国内外知名物流企业在区内设立总部、区域性总部、运营中心，建设多式联运国际性物流中心"⟩
theorem rule_47349151b751_39 (e : Evidence) (f : String → Fact) :
    ((review check_47349151b751_39 e).1 = .recorded ↔
      check_47349151b751_39.verbs ≠ [] ∧ e.scope check_47349151b751_39.context = .yes ∧
      e.sameSubject check_47349151b751_39.subject = .yes ∧
      ∀ v ∈ check_47349151b751_39.verbs, e.measure v check_47349151b751_39.subject = .yes) ∧
    review check_47349151b751_39 {e with outcome := f} = ((review check_47349151b751_39 e).1, f check_47349151b751_39.subject) :=
  ⟨recorded_iff check_47349151b751_39 e, outcome_independent check_47349151b751_39 e f⟩
example : tests check_47349151b751_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十五条（节选）　自贸试验区应当不断优化法治环境、政务环境、市场环境、社会环境，深化行政管理体制改革和提高行政管理效能，构建市场化、法治化、国际化营商环境。
工作措施与目标分列核对
-/
def check_47349151b751_45 : Rule :=
  ⟨"自贸试验区应当不断", ["优化"], "法治环境、政务环境、市场环境、社会环境，深化行政管理体制改革和提高行政管理效能，构建市场化、法治化、国际化营商环境"⟩
theorem rule_47349151b751_45 (e : Evidence) (f : String → Fact) :
    ((review check_47349151b751_45 e).1 = .recorded ↔
      check_47349151b751_45.verbs ≠ [] ∧ e.scope check_47349151b751_45.context = .yes ∧
      e.sameSubject check_47349151b751_45.subject = .yes ∧
      ∀ v ∈ check_47349151b751_45.verbs, e.measure v check_47349151b751_45.subject = .yes) ∧
    review check_47349151b751_45 {e with outcome := f} = ((review check_47349151b751_45 e).1, f check_47349151b751_45.subject) :=
  ⟨recorded_iff check_47349151b751_45 e, outcome_independent check_47349151b751_45 e f⟩
example : tests check_47349151b751_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十七条（节选）　自贸试验区应当培育和发展专业化、国际化的律师、仲裁、调解、公证、鉴定等法律服务机构。
两项措施逐项核对
-/
def check_47349151b751_57 : Rule :=
  ⟨"自贸试验区应当", ["培育", "发展"], "专业化、国际化的律师、仲裁、调解、公证、鉴定等法律服务机构"⟩
theorem rule_47349151b751_57 (e : Evidence) (f : String → Fact) :
    ((review check_47349151b751_57 e).1 = .recorded ↔
      check_47349151b751_57.verbs ≠ [] ∧ e.scope check_47349151b751_57.context = .yes ∧
      e.sameSubject check_47349151b751_57.subject = .yes ∧
      ∀ v ∈ check_47349151b751_57.verbs, e.measure v check_47349151b751_57.subject = .yes) ∧
    review check_47349151b751_57 {e with outcome := f} = ((review check_47349151b751_57 e).1, f check_47349151b751_57.subject) :=
  ⟨recorded_iff check_47349151b751_57 e, outcome_independent check_47349151b751_57 e f⟩
example : tests check_47349151b751_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十二条（节选）　支持入驻中原农谷种业企业承担国家级科研项目，推动设立政企联合科技研发基金，引导、带动更多社会资源投入到种业创新领域，形成多方参与的种业创新机制。
工作措施与目标分列核对
-/
def check_1fe9cc259ca2_22 : Rule :=
  ⟨"", ["支持"], "入驻中原农谷种业企业承担国家级科研项目，推动设立政企联合科技研发基金，引导、带动更多社会资源投入到种业创新领域，形成多方参与的种业创新机制"⟩
theorem rule_1fe9cc259ca2_22 (e : Evidence) (f : String → Fact) :
    ((review check_1fe9cc259ca2_22 e).1 = .recorded ↔
      check_1fe9cc259ca2_22.verbs ≠ [] ∧ e.scope check_1fe9cc259ca2_22.context = .yes ∧
      e.sameSubject check_1fe9cc259ca2_22.subject = .yes ∧
      ∀ v ∈ check_1fe9cc259ca2_22.verbs, e.measure v check_1fe9cc259ca2_22.subject = .yes) ∧
    review check_1fe9cc259ca2_22 {e with outcome := f} = ((review check_1fe9cc259ca2_22 e).1, f check_1fe9cc259ca2_22.subject) :=
  ⟨recorded_iff check_1fe9cc259ca2_22 e, outcome_independent check_1fe9cc259ca2_22 e f⟩
example : tests check_1fe9cc259ca2_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第五条（节选）　专门委员会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_5030e1fb82bc_5 : Rule :=
  ⟨"专门委员会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_5030e1fb82bc_5 (e : Evidence) (f : String → Fact) :
    ((review check_5030e1fb82bc_5 e).1 = .recorded ↔
      check_5030e1fb82bc_5.verbs ≠ [] ∧ e.scope check_5030e1fb82bc_5.context = .yes ∧
      e.sameSubject check_5030e1fb82bc_5.subject = .yes ∧
      ∀ v ∈ check_5030e1fb82bc_5.verbs, e.measure v check_5030e1fb82bc_5.subject = .yes) ∧
    review check_5030e1fb82bc_5 {e with outcome := f} = ((review check_5030e1fb82bc_5 e).1, f check_5030e1fb82bc_5.subject) :=
  ⟨recorded_iff check_5030e1fb82bc_5 e, outcome_independent check_5030e1fb82bc_5 e f⟩
example : tests check_5030e1fb82bc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第九条（节选）　省人大常委会采取多种方式，宣传代表依法履职、发挥作用的典型事迹，展现代表践行全过程人民民主的生动实践。
工作措施与目标分列核对
-/
def check_8d91c0076f87_9 : Rule :=
  ⟨"省人大常委会", ["采取"], "多种方式，宣传代表依法履职、发挥作用的典型事迹，展现代表践行全过程人民民主的生动实践"⟩
theorem rule_8d91c0076f87_9 (e : Evidence) (f : String → Fact) :
    ((review check_8d91c0076f87_9 e).1 = .recorded ↔
      check_8d91c0076f87_9.verbs ≠ [] ∧ e.scope check_8d91c0076f87_9.context = .yes ∧
      e.sameSubject check_8d91c0076f87_9.subject = .yes ∧
      ∀ v ∈ check_8d91c0076f87_9.verbs, e.measure v check_8d91c0076f87_9.subject = .yes) ∧
    review check_8d91c0076f87_9 {e with outcome := f} = ((review check_8d91c0076f87_9 e).1, f check_8d91c0076f87_9.subject) :=
  ⟨recorded_iff check_8d91c0076f87_9 e, outcome_independent check_8d91c0076f87_9 e f⟩
example : tests check_8d91c0076f87_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第六条（节选）　企业工会组织职工参与本单位的民主管理。
工作措施与目标分列核对
-/
def check_f0fc8ef0cdff_6 : Rule :=
  ⟨"企业工会", ["组织"], "职工参与本单位的民主管理"⟩
theorem rule_f0fc8ef0cdff_6 (e : Evidence) (f : String → Fact) :
    ((review check_f0fc8ef0cdff_6 e).1 = .recorded ↔
      check_f0fc8ef0cdff_6.verbs ≠ [] ∧ e.scope check_f0fc8ef0cdff_6.context = .yes ∧
      e.sameSubject check_f0fc8ef0cdff_6.subject = .yes ∧
      ∀ v ∈ check_f0fc8ef0cdff_6.verbs, e.measure v check_f0fc8ef0cdff_6.subject = .yes) ∧
    review check_f0fc8ef0cdff_6 {e with outcome := f} = ((review check_f0fc8ef0cdff_6 e).1, f check_f0fc8ef0cdff_6.subject) :=
  ⟨recorded_iff check_f0fc8ef0cdff_6 e, outcome_independent check_f0fc8ef0cdff_6 e f⟩
example : tests check_f0fc8ef0cdff_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十六条（节选）　鼓励乡镇企业开展经济技术合作与交流，支持乡镇企业引进资金、技术、设备、人才，合资、合作创办企业。
工作措施与目标分列核对
-/
def check_40d2b33f9872_26 : Rule :=
  ⟨"", ["鼓励"], "乡镇企业开展经济技术合作与交流，支持乡镇企业引进资金、技术、设备、人才，合资、合作创办企业"⟩
theorem rule_40d2b33f9872_26 (e : Evidence) (f : String → Fact) :
    ((review check_40d2b33f9872_26 e).1 = .recorded ↔
      check_40d2b33f9872_26.verbs ≠ [] ∧ e.scope check_40d2b33f9872_26.context = .yes ∧
      e.sameSubject check_40d2b33f9872_26.subject = .yes ∧
      ∀ v ∈ check_40d2b33f9872_26.verbs, e.measure v check_40d2b33f9872_26.subject = .yes) ∧
    review check_40d2b33f9872_26 {e with outcome := f} = ((review check_40d2b33f9872_26 e).1, f check_40d2b33f9872_26.subject) :=
  ⟨recorded_iff check_40d2b33f9872_26 e, outcome_independent check_40d2b33f9872_26 e f⟩
example : tests check_40d2b33f9872_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十一条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_f1c7849e8b92_21 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_f1c7849e8b92_21 (e : Evidence) (f : String → Fact) :
    ((review check_f1c7849e8b92_21 e).1 = .recorded ↔
      check_f1c7849e8b92_21.verbs ≠ [] ∧ e.scope check_f1c7849e8b92_21.context = .yes ∧
      e.sameSubject check_f1c7849e8b92_21.subject = .yes ∧
      ∀ v ∈ check_f1c7849e8b92_21.verbs, e.measure v check_f1c7849e8b92_21.subject = .yes) ∧
    review check_f1c7849e8b92_21 {e with outcome := f} = ((review check_f1c7849e8b92_21 e).1, f check_f1c7849e8b92_21.subject) :=
  ⟨recorded_iff check_f1c7849e8b92_21 e, outcome_independent check_f1c7849e8b92_21 e f⟩
example : tests check_f1c7849e8b92_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十四条（节选）　县人民政府组织编制县域村镇体系规划，用于指导镇总体规划、乡规划和村庄规划的编制。
工作措施与目标分列核对
-/
def check_dfa23be1148e_14 : Rule :=
  ⟨"县人民政府", ["组织"], "编制县域村镇体系规划，用于指导镇总体规划、乡规划和村庄规划的编制"⟩
theorem rule_dfa23be1148e_14 (e : Evidence) (f : String → Fact) :
    ((review check_dfa23be1148e_14 e).1 = .recorded ↔
      check_dfa23be1148e_14.verbs ≠ [] ∧ e.scope check_dfa23be1148e_14.context = .yes ∧
      e.sameSubject check_dfa23be1148e_14.subject = .yes ∧
      ∀ v ∈ check_dfa23be1148e_14.verbs, e.measure v check_dfa23be1148e_14.subject = .yes) ∧
    review check_dfa23be1148e_14 {e with outcome := f} = ((review check_dfa23be1148e_14 e).1, f check_dfa23be1148e_14.subject) :=
  ⟨recorded_iff check_dfa23be1148e_14 e, outcome_independent check_dfa23be1148e_14 e f⟩
example : tests check_dfa23be1148e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十九条（节选）　提倡和鼓励社会团体、企业事业单位和个人建立教师奖励基金，或向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。
两项措施逐项核对
-/
def check_4b1068a9293d_29 : Rule :=
  ⟨"", ["提倡", "鼓励"], "社会团体、企业事业单位和个人建立教师奖励基金，或向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励"⟩
theorem rule_4b1068a9293d_29 (e : Evidence) (f : String → Fact) :
    ((review check_4b1068a9293d_29 e).1 = .recorded ↔
      check_4b1068a9293d_29.verbs ≠ [] ∧ e.scope check_4b1068a9293d_29.context = .yes ∧
      e.sameSubject check_4b1068a9293d_29.subject = .yes ∧
      ∀ v ∈ check_4b1068a9293d_29.verbs, e.measure v check_4b1068a9293d_29.subject = .yes) ∧
    review check_4b1068a9293d_29 {e with outcome := f} = ((review check_4b1068a9293d_29 e).1, f check_4b1068a9293d_29.subject) :=
  ⟨recorded_iff check_4b1068a9293d_29 e, outcome_independent check_4b1068a9293d_29 e f⟩
example : tests check_4b1068a9293d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四十一条（节选）　鼓励残疾人个人参加社会保险。
工作措施与目标分列核对
-/
def check_69a281abd2c7_41 : Rule :=
  ⟨"", ["鼓励"], "残疾人个人参加社会保险"⟩
theorem rule_69a281abd2c7_41 (e : Evidence) (f : String → Fact) :
    ((review check_69a281abd2c7_41 e).1 = .recorded ↔
      check_69a281abd2c7_41.verbs ≠ [] ∧ e.scope check_69a281abd2c7_41.context = .yes ∧
      e.sameSubject check_69a281abd2c7_41.subject = .yes ∧
      ∀ v ∈ check_69a281abd2c7_41.verbs, e.measure v check_69a281abd2c7_41.subject = .yes) ∧
    review check_69a281abd2c7_41 {e with outcome := f} = ((review check_69a281abd2c7_41 e).1, f check_69a281abd2c7_41.subject) :=
  ⟨recorded_iff check_69a281abd2c7_41 e, outcome_independent check_69a281abd2c7_41 e f⟩
example : tests check_69a281abd2c7_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十六条（节选）　工会推动企业依法建立劳动争议调解组织，推进劳动争议调解、仲裁、诉讼相衔接，协同有关方面，做好劳动争议多元化解。
工作措施与目标分列核对
-/
def check_7ed7c9915be5_26 : Rule :=
  ⟨"工会", ["推动"], "企业依法建立劳动争议调解组织，推进劳动争议调解、仲裁、诉讼相衔接，协同有关方面，做好劳动争议多元化解"⟩
theorem rule_7ed7c9915be5_26 (e : Evidence) (f : String → Fact) :
    ((review check_7ed7c9915be5_26 e).1 = .recorded ↔
      check_7ed7c9915be5_26.verbs ≠ [] ∧ e.scope check_7ed7c9915be5_26.context = .yes ∧
      e.sameSubject check_7ed7c9915be5_26.subject = .yes ∧
      ∀ v ∈ check_7ed7c9915be5_26.verbs, e.measure v check_7ed7c9915be5_26.subject = .yes) ∧
    review check_7ed7c9915be5_26 {e with outcome := f} = ((review check_7ed7c9915be5_26 e).1, f check_7ed7c9915be5_26.subject) :=
  ⟨recorded_iff check_7ed7c9915be5_26 e, outcome_independent check_7ed7c9915be5_26 e f⟩
example : tests check_7ed7c9915be5_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十七条（节选）　鼓励自然人、法人和其他组织对志愿服务组织和志愿服务活动进行捐赠，捐赠人依法享受税收等优惠政策。
工作措施与目标分列核对
-/
def check_e57ef731a3a7_37 : Rule :=
  ⟨"", ["鼓励"], "自然人、法人和其他组织对志愿服务组织和志愿服务活动进行捐赠，捐赠人依法享受税收等优惠政策"⟩
theorem rule_e57ef731a3a7_37 (e : Evidence) (f : String → Fact) :
    ((review check_e57ef731a3a7_37 e).1 = .recorded ↔
      check_e57ef731a3a7_37.verbs ≠ [] ∧ e.scope check_e57ef731a3a7_37.context = .yes ∧
      e.sameSubject check_e57ef731a3a7_37.subject = .yes ∧
      ∀ v ∈ check_e57ef731a3a7_37.verbs, e.measure v check_e57ef731a3a7_37.subject = .yes) ∧
    review check_e57ef731a3a7_37 {e with outcome := f} = ((review check_e57ef731a3a7_37 e).1, f check_e57ef731a3a7_37.subject) :=
  ⟨recorded_iff check_e57ef731a3a7_37 e, outcome_independent check_e57ef731a3a7_37 e f⟩
example : tests check_e57ef731a3a7_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第二十八条（节选）　县级以上人民政府建立健全与扶贫政策相衔接的城乡居民基本养老保险、最低生活保障、特困人员供养、困难残疾人生活补贴和重度残疾人护理补贴、孤儿和困境儿童集中养护等社会保障制度，发挥兜底保障作用。
工作措施与目标分列核对
-/
def check_67d22869f36d_28 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "健全与扶贫政策相衔接的城乡居民基本养老保险、最低生活保障、特困人员供养、困难残疾人生活补贴和重度残疾人护理补贴、孤儿和困境儿童集中养护等社会保障制度，发挥兜底保障作用"⟩
theorem rule_67d22869f36d_28 (e : Evidence) (f : String → Fact) :
    ((review check_67d22869f36d_28 e).1 = .recorded ↔
      check_67d22869f36d_28.verbs ≠ [] ∧ e.scope check_67d22869f36d_28.context = .yes ∧
      e.sameSubject check_67d22869f36d_28.subject = .yes ∧
      ∀ v ∈ check_67d22869f36d_28.verbs, e.measure v check_67d22869f36d_28.subject = .yes) ∧
    review check_67d22869f36d_28 {e with outcome := f} = ((review check_67d22869f36d_28 e).1, f check_67d22869f36d_28.subject) :=
  ⟨recorded_iff check_67d22869f36d_28 e, outcome_independent check_67d22869f36d_28 e f⟩
example : tests check_67d22869f36d_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十四条（节选）　倡导见义勇为，依法对见义勇为人员予以表彰奖励。
工作措施与目标分列核对
-/
def check_ac54bbdeaf28_24 : Rule :=
  ⟨"", ["倡导"], "见义勇为，依法对见义勇为人员予以表彰奖励"⟩
theorem rule_ac54bbdeaf28_24 (e : Evidence) (f : String → Fact) :
    ((review check_ac54bbdeaf28_24 e).1 = .recorded ↔
      check_ac54bbdeaf28_24.verbs ≠ [] ∧ e.scope check_ac54bbdeaf28_24.context = .yes ∧
      e.sameSubject check_ac54bbdeaf28_24.subject = .yes ∧
      ∀ v ∈ check_ac54bbdeaf28_24.verbs, e.measure v check_ac54bbdeaf28_24.subject = .yes) ∧
    review check_ac54bbdeaf28_24 {e with outcome := f} = ((review check_ac54bbdeaf28_24 e).1, f check_ac54bbdeaf28_24.subject) :=
  ⟨recorded_iff check_ac54bbdeaf28_24 e, outcome_independent check_ac54bbdeaf28_24 e f⟩
example : tests check_ac54bbdeaf28_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第四条（节选）　本省全面推行林长制，建立省、市、县、乡四级林长体系。
工作措施与目标分列核对
-/
def check_d27e3fa95473_4 : Rule :=
  ⟨"本省全面", ["推行"], "林长制，建立省、市、县、乡四级林长体系"⟩
theorem rule_d27e3fa95473_4 (e : Evidence) (f : String → Fact) :
    ((review check_d27e3fa95473_4 e).1 = .recorded ↔
      check_d27e3fa95473_4.verbs ≠ [] ∧ e.scope check_d27e3fa95473_4.context = .yes ∧
      e.sameSubject check_d27e3fa95473_4.subject = .yes ∧
      ∀ v ∈ check_d27e3fa95473_4.verbs, e.measure v check_d27e3fa95473_4.subject = .yes) ∧
    review check_d27e3fa95473_4 {e with outcome := f} = ((review check_d27e3fa95473_4 e).1, f check_d27e3fa95473_4.subject) :=
  ⟨recorded_iff check_d27e3fa95473_4 e, outcome_independent check_d27e3fa95473_4 e f⟩
example : tests check_d27e3fa95473_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第四十三条（节选）　鼓励社会资本投资测绘地理信息数据开发利用，引导企业加大创新投入，促进北斗导航定位、数字地图、遥感数据等测绘地理信息与实体经济深度融合，推动地理信息产业高质量发展。
工作措施与目标分列核对
-/
def check_8d56befcd458_43 : Rule :=
  ⟨"", ["鼓励"], "社会资本投资测绘地理信息数据开发利用，引导企业加大创新投入，促进北斗导航定位、数字地图、遥感数据等测绘地理信息与实体经济深度融合，推动地理信息产业高质量发展"⟩
theorem rule_8d56befcd458_43 (e : Evidence) (f : String → Fact) :
    ((review check_8d56befcd458_43 e).1 = .recorded ↔
      check_8d56befcd458_43.verbs ≠ [] ∧ e.scope check_8d56befcd458_43.context = .yes ∧
      e.sameSubject check_8d56befcd458_43.subject = .yes ∧
      ∀ v ∈ check_8d56befcd458_43.verbs, e.measure v check_8d56befcd458_43.subject = .yes) ∧
    review check_8d56befcd458_43 {e with outcome := f} = ((review check_8d56befcd458_43 e).1, f check_8d56befcd458_43.subject) :=
  ⟨recorded_iff check_8d56befcd458_43 e, outcome_independent check_8d56befcd458_43 e f⟩
example : tests check_8d56befcd458_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十一条（节选）　充分发挥村（居）民委员会维护社会稳定、化解矛盾纠纷第一道防线作用，积极开展平安村（居）等创建活动，坚持依靠基层、发动群众开展预防化解矛盾纠纷工作。
工作措施与目标分列核对
-/
def check_2b4ffb3c0643_11 : Rule :=
  ⟨"充分发挥村（居）民委员会", ["维护"], "社会稳定、化解矛盾纠纷第一道防线作用，积极开展平安村（居）等创建活动，坚持依靠基层、发动群众开展预防化解矛盾纠纷工作"⟩
theorem rule_2b4ffb3c0643_11 (e : Evidence) (f : String → Fact) :
    ((review check_2b4ffb3c0643_11 e).1 = .recorded ↔
      check_2b4ffb3c0643_11.verbs ≠ [] ∧ e.scope check_2b4ffb3c0643_11.context = .yes ∧
      e.sameSubject check_2b4ffb3c0643_11.subject = .yes ∧
      ∀ v ∈ check_2b4ffb3c0643_11.verbs, e.measure v check_2b4ffb3c0643_11.subject = .yes) ∧
    review check_2b4ffb3c0643_11 {e with outcome := f} = ((review check_2b4ffb3c0643_11 e).1, f check_2b4ffb3c0643_11.subject) :=
  ⟨recorded_iff check_2b4ffb3c0643_11 e, outcome_independent check_2b4ffb3c0643_11 e f⟩
example : tests check_2b4ffb3c0643_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第六条（节选）　鼓励社会力量参与和支持科学技术协会工作，通过资助或者捐赠等方式，支持科技创新和科学普及，提高全民科学素质。
工作措施与目标分列核对
-/
def check_4fce27b38f0f_6 : Rule :=
  ⟨"", ["鼓励"], "社会力量参与和支持科学技术协会工作，通过资助或者捐赠等方式，支持科技创新和科学普及，提高全民科学素质"⟩
theorem rule_4fce27b38f0f_6 (e : Evidence) (f : String → Fact) :
    ((review check_4fce27b38f0f_6 e).1 = .recorded ↔
      check_4fce27b38f0f_6.verbs ≠ [] ∧ e.scope check_4fce27b38f0f_6.context = .yes ∧
      e.sameSubject check_4fce27b38f0f_6.subject = .yes ∧
      ∀ v ∈ check_4fce27b38f0f_6.verbs, e.measure v check_4fce27b38f0f_6.subject = .yes) ∧
    review check_4fce27b38f0f_6 {e with outcome := f} = ((review check_4fce27b38f0f_6 e).1, f check_4fce27b38f0f_6.subject) :=
  ⟨recorded_iff check_4fce27b38f0f_6 e, outcome_independent check_4fce27b38f0f_6 e f⟩
example : tests check_4fce27b38f0f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第九条（节选）　各级人民政府建立和发展技术市场，扶持技术贸易和中介机构，开展技术转让、咨询、中介、承包、入股多种形式技术贸易活动。
两项措施逐项核对
-/
def check_5f8c0b41b568_9 : Rule :=
  ⟨"各级人民政府", ["建立", "发展"], "技术市场，扶持技术贸易和中介机构，开展技术转让、咨询、中介、承包、入股多种形式技术贸易活动"⟩
theorem rule_5f8c0b41b568_9 (e : Evidence) (f : String → Fact) :
    ((review check_5f8c0b41b568_9 e).1 = .recorded ↔
      check_5f8c0b41b568_9.verbs ≠ [] ∧ e.scope check_5f8c0b41b568_9.context = .yes ∧
      e.sameSubject check_5f8c0b41b568_9.subject = .yes ∧
      ∀ v ∈ check_5f8c0b41b568_9.verbs, e.measure v check_5f8c0b41b568_9.subject = .yes) ∧
    review check_5f8c0b41b568_9 {e with outcome := f} = ((review check_5f8c0b41b568_9 e).1, f check_5f8c0b41b568_9.subject) :=
  ⟨recorded_iff check_5f8c0b41b568_9 e, outcome_independent check_5f8c0b41b568_9 e f⟩
example : tests check_5f8c0b41b568_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十四条（节选）　省人民政府统筹规划全省科学技术研究开发机构，优化结构，形成布局合理的科学技术研究开发体系。
工作措施与目标分列核对
-/
def check_5f8c0b41b568_24 : Rule :=
  ⟨"省人民政府统筹规划全省科学技术研究开发机构，", ["优化"], "结构，形成布局合理的科学技术研究开发体系"⟩
theorem rule_5f8c0b41b568_24 (e : Evidence) (f : String → Fact) :
    ((review check_5f8c0b41b568_24 e).1 = .recorded ↔
      check_5f8c0b41b568_24.verbs ≠ [] ∧ e.scope check_5f8c0b41b568_24.context = .yes ∧
      e.sameSubject check_5f8c0b41b568_24.subject = .yes ∧
      ∀ v ∈ check_5f8c0b41b568_24.verbs, e.measure v check_5f8c0b41b568_24.subject = .yes) ∧
    review check_5f8c0b41b568_24 {e with outcome := f} = ((review check_5f8c0b41b568_24 e).1, f check_5f8c0b41b568_24.subject) :=
  ⟨recorded_iff check_5f8c0b41b568_24 e, outcome_independent check_5f8c0b41b568_24 e f⟩
example : tests check_5f8c0b41b568_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十八条（节选）　支持创办各类民营研究开发机构，制定和落实有关扶持政策，依法加强管理和引导，保护其合法权益。
工作措施与目标分列核对
-/
def check_5f8c0b41b568_28 : Rule :=
  ⟨"", ["支持"], "创办各类民营研究开发机构，制定和落实有关扶持政策，依法加强管理和引导，保护其合法权益"⟩
theorem rule_5f8c0b41b568_28 (e : Evidence) (f : String → Fact) :
    ((review check_5f8c0b41b568_28 e).1 = .recorded ↔
      check_5f8c0b41b568_28.verbs ≠ [] ∧ e.scope check_5f8c0b41b568_28.context = .yes ∧
      e.sameSubject check_5f8c0b41b568_28.subject = .yes ∧
      ∀ v ∈ check_5f8c0b41b568_28.verbs, e.measure v check_5f8c0b41b568_28.subject = .yes) ∧
    review check_5f8c0b41b568_28 {e with outcome := f} = ((review check_5f8c0b41b568_28 e).1, f check_5f8c0b41b568_28.subject) :=
  ⟨recorded_iff check_5f8c0b41b568_28 e, outcome_independent check_5f8c0b41b568_28 e f⟩
example : tests check_5f8c0b41b568_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十八条（节选）　鼓励对建筑的外立面、结构层、屋顶和半地下空间进行立体绿化，鼓励新建住宅规划建设空中花园阳台，提升建筑绿色空间和城市生态容量。
工作措施与目标分列核对
-/
def check_9e22f5844bb1_28 : Rule :=
  ⟨"", ["鼓励"], "对建筑的外立面、结构层、屋顶和半地下空间进行立体绿化，鼓励新建住宅规划建设空中花园阳台，提升建筑绿色空间和城市生态容量"⟩
theorem rule_9e22f5844bb1_28 (e : Evidence) (f : String → Fact) :
    ((review check_9e22f5844bb1_28 e).1 = .recorded ↔
      check_9e22f5844bb1_28.verbs ≠ [] ∧ e.scope check_9e22f5844bb1_28.context = .yes ∧
      e.sameSubject check_9e22f5844bb1_28.subject = .yes ∧
      ∀ v ∈ check_9e22f5844bb1_28.verbs, e.measure v check_9e22f5844bb1_28.subject = .yes) ∧
    review check_9e22f5844bb1_28 {e with outcome := f} = ((review check_9e22f5844bb1_28 e).1, f check_9e22f5844bb1_28.subject) :=
  ⟨recorded_iff check_9e22f5844bb1_28 e, outcome_independent check_9e22f5844bb1_28 e f⟩
example : tests check_9e22f5844bb1_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第三条（节选）　本省统筹职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇，优化职业教育类型定位。
工作措施与目标分列核对
-/
def check_c0c90a627d25_3 : Rule :=
  ⟨"本省", ["统筹"], "职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇，优化职业教育类型定位"⟩
theorem rule_c0c90a627d25_3 (e : Evidence) (f : String → Fact) :
    ((review check_c0c90a627d25_3 e).1 = .recorded ↔
      check_c0c90a627d25_3.verbs ≠ [] ∧ e.scope check_c0c90a627d25_3.context = .yes ∧
      e.sameSubject check_c0c90a627d25_3.subject = .yes ∧
      ∀ v ∈ check_c0c90a627d25_3.verbs, e.measure v check_c0c90a627d25_3.subject = .yes) ∧
    review check_c0c90a627d25_3 {e with outcome := f} = ((review check_c0c90a627d25_3 e).1, f check_c0c90a627d25_3.subject) :=
  ⟨recorded_iff check_c0c90a627d25_3 e, outcome_independent check_c0c90a627d25_3 e f⟩
example : tests check_c0c90a627d25_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第四十五条（节选）　鼓励金融机构通过提供金融服务支持发展职业教育。
工作措施与目标分列核对
-/
def check_c0c90a627d25_45 : Rule :=
  ⟨"", ["鼓励"], "金融机构通过提供金融服务支持发展职业教育"⟩
theorem rule_c0c90a627d25_45 (e : Evidence) (f : String → Fact) :
    ((review check_c0c90a627d25_45 e).1 = .recorded ↔
      check_c0c90a627d25_45.verbs ≠ [] ∧ e.scope check_c0c90a627d25_45.context = .yes ∧
      e.sameSubject check_c0c90a627d25_45.subject = .yes ∧
      ∀ v ∈ check_c0c90a627d25_45.verbs, e.measure v check_c0c90a627d25_45.subject = .yes) ∧
    review check_c0c90a627d25_45 {e with outcome := f} = ((review check_c0c90a627d25_45 e).1, f check_c0c90a627d25_45.subject) :=
  ⟨recorded_iff check_c0c90a627d25_45 e, outcome_independent check_c0c90a627d25_45 e f⟩
example : tests check_c0c90a627d25_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第三条（节选）　野生植物分为国家重点保护野生植物和省重点保护野生植物。
工作措施与目标分列核对
-/
def check_172c9066cf00_3 : Rule :=
  ⟨"野生植物分为国家重点", ["保护"], "野生植物和省重点保护野生植物"⟩
theorem rule_172c9066cf00_3 (e : Evidence) (f : String → Fact) :
    ((review check_172c9066cf00_3 e).1 = .recorded ↔
      check_172c9066cf00_3.verbs ≠ [] ∧ e.scope check_172c9066cf00_3.context = .yes ∧
      e.sameSubject check_172c9066cf00_3.subject = .yes ∧
      ∀ v ∈ check_172c9066cf00_3.verbs, e.measure v check_172c9066cf00_3.subject = .yes) ∧
    review check_172c9066cf00_3 {e with outcome := f} = ((review check_172c9066cf00_3 e).1, f check_172c9066cf00_3.subject) :=
  ⟨recorded_iff check_172c9066cf00_3 e, outcome_independent check_172c9066cf00_3 e f⟩
example : tests check_172c9066cf00_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十九条（节选）　支持保险机构开发科技保险、出口信用保险、专利保险、小额贷款保证保险等产品，为自主创新示范区内的科技企业提供风险保障和融资支持。
工作措施与目标分列核对
-/
def check_031ee4911312_49 : Rule :=
  ⟨"", ["支持"], "保险机构开发科技保险、出口信用保险、专利保险、小额贷款保证保险等产品，为自主创新示范区内的科技企业提供风险保障和融资支持"⟩
theorem rule_031ee4911312_49 (e : Evidence) (f : String → Fact) :
    ((review check_031ee4911312_49 e).1 = .recorded ↔
      check_031ee4911312_49.verbs ≠ [] ∧ e.scope check_031ee4911312_49.context = .yes ∧
      e.sameSubject check_031ee4911312_49.subject = .yes ∧
      ∀ v ∈ check_031ee4911312_49.verbs, e.measure v check_031ee4911312_49.subject = .yes) ∧
    review check_031ee4911312_49 {e with outcome := f} = ((review check_031ee4911312_49 e).1, f check_031ee4911312_49.subject) :=
  ⟨recorded_iff check_031ee4911312_49 e, outcome_independent check_031ee4911312_49 e f⟩
example : tests check_031ee4911312_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十四条（节选）　支持自主创新示范区建立创新容错机制。
工作措施与目标分列核对
-/
def check_031ee4911312_64 : Rule :=
  ⟨"", ["支持"], "自主创新示范区建立创新容错机制"⟩
theorem rule_031ee4911312_64 (e : Evidence) (f : String → Fact) :
    ((review check_031ee4911312_64 e).1 = .recorded ↔
      check_031ee4911312_64.verbs ≠ [] ∧ e.scope check_031ee4911312_64.context = .yes ∧
      e.sameSubject check_031ee4911312_64.subject = .yes ∧
      ∀ v ∈ check_031ee4911312_64.verbs, e.measure v check_031ee4911312_64.subject = .yes) ∧
    review check_031ee4911312_64 {e with outcome := f} = ((review check_031ee4911312_64 e).1, f check_031ee4911312_64.subject) :=
  ⟨recorded_iff check_031ee4911312_64 e, outcome_independent check_031ee4911312_64 e f⟩
example : tests check_031ee4911312_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
