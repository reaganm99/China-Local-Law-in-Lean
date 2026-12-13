import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第四条（节选）　省人民代表大会常务委员会办公厅根据省人民代表大会常务委员会主任会议的决定，具体组织公民旁听。
转引依据与办理记录
-/
def check_709ceb54c78c_4 : Rule :=
  ⟨"省人民代表大会常务委员会办公厅", "省人民代表大会常务委员会主任会议的决定", "具体组织公民旁听", .direct⟩
theorem rule_709ceb54c78c_4 (e : Evidence) :
    documented check_709ceb54c78c_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_709ceb54c78c_4.matter = .yes ∧
      e.identified check_709ceb54c78c_4.basis = .yes ∧ e.fits check_709ceb54c78c_4.matter check_709ceb54c78c_4.basis = .yes ∧
      condition check_709ceb54c78c_4.mode e = true ∧ e.performed check_709ceb54c78c_4.basis check_709ceb54c78c_4.action = .yes :=
  documented_iff check_709ceb54c78c_4 e
example : tests check_709ceb54c78c_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第七条（节选）　县级以上人民政府按照有关规定，对在科技成果转化活动中做出突出贡献的单位和个人给予表彰和奖励。
转引依据与办理记录
-/
def check_e048484a5eee_7 : Rule :=
  ⟨"县级以上人民政府", "有关规定", "对在科技成果转化活动中做出突出贡献的单位和个人给予表彰和奖励", .direct⟩
theorem rule_e048484a5eee_7 (e : Evidence) :
    documented check_e048484a5eee_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_e048484a5eee_7.matter = .yes ∧
      e.identified check_e048484a5eee_7.basis = .yes ∧ e.fits check_e048484a5eee_7.matter check_e048484a5eee_7.basis = .yes ∧
      condition check_e048484a5eee_7.mode e = true ∧ e.performed check_e048484a5eee_7.basis check_e048484a5eee_7.action = .yes :=
  documented_iff check_e048484a5eee_7 e
example : tests check_e048484a5eee_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十九条（节选）　县（区）以上集体所有制企业、事业单位职工的探亲待遇，经济条件允许的，可参照本实施细则执行。
参照依据与可比性记录
-/
def check_fab5dfd5c1aa_19 : Rule :=
  ⟨"县（区）以上集体所有制企业、事业单位职工的探亲待遇，经济条件允许的，可", "本实施细则", "执行", .reference⟩
theorem rule_fab5dfd5c1aa_19 (e : Evidence) :
    documented check_fab5dfd5c1aa_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_fab5dfd5c1aa_19.matter = .yes ∧
      e.identified check_fab5dfd5c1aa_19.basis = .yes ∧ e.fits check_fab5dfd5c1aa_19.matter check_fab5dfd5c1aa_19.basis = .yes ∧
      condition check_fab5dfd5c1aa_19.mode e = true ∧ e.performed check_fab5dfd5c1aa_19.basis check_fab5dfd5c1aa_19.action = .yes :=
  documented_iff check_fab5dfd5c1aa_19 e
example : tests check_fab5dfd5c1aa_19 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十条（节选）　司法鉴定机构从事司法鉴定业务实行统一收费，收费标准按照国家和省有关规定执行。
转引依据与办理记录
-/
def check_980f8451f170_20 : Rule :=
  ⟨"司法鉴定机构从事司法鉴定业务实行统一收费，收费标准", "国家和省有关规定", "执行", .direct⟩
theorem rule_980f8451f170_20 (e : Evidence) :
    documented check_980f8451f170_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_980f8451f170_20.matter = .yes ∧
      e.identified check_980f8451f170_20.basis = .yes ∧ e.fits check_980f8451f170_20.matter check_980f8451f170_20.basis = .yes ∧
      condition check_980f8451f170_20.mode e = true ∧ e.performed check_980f8451f170_20.basis check_980f8451f170_20.action = .yes :=
  documented_iff check_980f8451f170_20 e
example : tests check_980f8451f170_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十八条（节选）　举报事项经核查属实的，按照国家和省有关规定对有功的举报人员给予奖励。
转引依据与办理记录
-/
def check_f2944509df6c_48 : Rule :=
  ⟨"举报事项经核查属实的，", "国家和省有关规定", "对有功的举报人员给予奖励", .direct⟩
theorem rule_f2944509df6c_48 (e : Evidence) :
    documented check_f2944509df6c_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_f2944509df6c_48.matter = .yes ∧
      e.identified check_f2944509df6c_48.basis = .yes ∧ e.fits check_f2944509df6c_48.matter check_f2944509df6c_48.basis = .yes ∧
      condition check_f2944509df6c_48.mode e = true ∧ e.performed check_f2944509df6c_48.basis check_f2944509df6c_48.action = .yes :=
  documented_iff check_f2944509df6c_48 e
example : tests check_f2944509df6c_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第三十七条（节选）　地理信息涉及知识产权保护和管理的，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_c01ec17fe3ce_37 : Rule :=
  ⟨"地理信息涉及知识产权保护和管理的，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_c01ec17fe3ce_37 (e : Evidence) :
    documented check_c01ec17fe3ce_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_c01ec17fe3ce_37.matter = .yes ∧
      e.identified check_c01ec17fe3ce_37.basis = .yes ∧ e.fits check_c01ec17fe3ce_37.matter check_c01ec17fe3ce_37.basis = .yes ∧
      condition check_c01ec17fe3ce_37.mode e = true ∧ e.performed check_c01ec17fe3ce_37.basis check_c01ec17fe3ce_37.action = .yes :=
  documented_iff check_c01ec17fe3ce_37 e
example : tests check_c01ec17fe3ce_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十八条（节选）　举报事项经核查属实的，按照国家和省有关规定对有功的举报人员给予奖励。
转引依据与办理记录
-/
def check_ca9dd422bfcd_68 : Rule :=
  ⟨"举报事项经核查属实的，", "国家和省有关规定", "对有功的举报人员给予奖励", .direct⟩
theorem rule_ca9dd422bfcd_68 (e : Evidence) :
    documented check_ca9dd422bfcd_68 e = true ↔ e.sameVersion = true ∧ e.inScope check_ca9dd422bfcd_68.matter = .yes ∧
      e.identified check_ca9dd422bfcd_68.basis = .yes ∧ e.fits check_ca9dd422bfcd_68.matter check_ca9dd422bfcd_68.basis = .yes ∧
      condition check_ca9dd422bfcd_68.mode e = true ∧ e.performed check_ca9dd422bfcd_68.basis check_ca9dd422bfcd_68.action = .yes :=
  documented_iff check_ca9dd422bfcd_68 e
example : tests check_ca9dd422bfcd_68 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十五条（节选）　申请使用港口深水岸线的，应当按照国家有关规定报经批准。
转引依据与办理记录
-/
def check_4d5da570eeed_15 : Rule :=
  ⟨"申请使用港口深水岸线的，应当", "国家有关规定", "报经批准", .direct⟩
theorem rule_4d5da570eeed_15 (e : Evidence) :
    documented check_4d5da570eeed_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_4d5da570eeed_15.matter = .yes ∧
      e.identified check_4d5da570eeed_15.basis = .yes ∧ e.fits check_4d5da570eeed_15.matter check_4d5da570eeed_15.basis = .yes ∧
      condition check_4d5da570eeed_15.mode e = true ∧ e.performed check_4d5da570eeed_15.basis check_4d5da570eeed_15.action = .yes :=
  documented_iff check_4d5da570eeed_15 e
example : tests check_4d5da570eeed_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十条（节选）　港口建设应当符合港口规划，并按照国家和省有关规定办理审批、核准或者备案手续。
转引依据与办理记录
-/
def check_4d5da570eeed_20 : Rule :=
  ⟨"港口建设应当符合港口规划，并", "国家和省有关规定", "办理审批、核准或者备案手续", .direct⟩
theorem rule_4d5da570eeed_20 (e : Evidence) :
    documented check_4d5da570eeed_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_4d5da570eeed_20.matter = .yes ∧
      e.identified check_4d5da570eeed_20.basis = .yes ∧ e.fits check_4d5da570eeed_20.matter check_4d5da570eeed_20.basis = .yes ∧
      condition check_4d5da570eeed_20.mode e = true ∧ e.performed check_4d5da570eeed_20.basis check_4d5da570eeed_20.action = .yes :=
  documented_iff check_4d5da570eeed_20 e
example : tests check_4d5da570eeed_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十六条（节选）　国家对生活垃圾分类标准作出调整的，按照其规定执行。
转引依据与办理记录
-/
def check_199caf521fb5_16 : Rule :=
  ⟨"国家对生活垃圾分类标准作出调整的，", "其规定", "执行", .direct⟩
theorem rule_199caf521fb5_16 (e : Evidence) :
    documented check_199caf521fb5_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_199caf521fb5_16.matter = .yes ∧
      e.identified check_199caf521fb5_16.basis = .yes ∧ e.fits check_199caf521fb5_16.matter check_199caf521fb5_16.basis = .yes ∧
      condition check_199caf521fb5_16.mode e = true ∧ e.performed check_199caf521fb5_16.basis check_199caf521fb5_16.action = .yes :=
  documented_iff check_199caf521fb5_16 e
example : tests check_199caf521fb5_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第八条（节选）　新建、改建城市住宅区、工矿区和商业区等，开发建设单位应当根据城市规划的要求，将邮政局（所）和邮政设施纳入配套建设范围，统一设计、同步建设。
转引依据与办理记录
-/
def check_e6384622f691_8 : Rule :=
  ⟨"新建、改建城市住宅区、工矿区和商业区等，开发建设单位应当", "城市规划的要求", "将邮政局（所）和邮政设施纳入配套建设范围，统一设计、同步建设", .direct⟩
theorem rule_e6384622f691_8 (e : Evidence) :
    documented check_e6384622f691_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_e6384622f691_8.matter = .yes ∧
      e.identified check_e6384622f691_8.basis = .yes ∧ e.fits check_e6384622f691_8.matter check_e6384622f691_8.basis = .yes ∧
      condition check_e6384622f691_8.mode e = true ∧ e.performed check_e6384622f691_8.basis check_e6384622f691_8.action = .yes :=
  documented_iff check_e6384622f691_8 e
example : tests check_e6384622f691_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十一条（节选）　文化馆、图书馆、博物馆、美术馆、科技馆等公共文化机构和非物质文化遗产学术研究机构、保护机构以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展非物质文化遗产传承、传播活动。
转引依据与办理记录
-/
def check_362e5db5185c_31 : Rule :=
  ⟨"文化馆、图书馆、博物馆、美术馆、科技馆等公共文化机构和非物质文化遗产学术研究机构、保护机构以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当", "各自业务范围", "开展非物质文化遗产传承、传播活动", .direct⟩
theorem rule_362e5db5185c_31 (e : Evidence) :
    documented check_362e5db5185c_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_362e5db5185c_31.matter = .yes ∧
      e.identified check_362e5db5185c_31.basis = .yes ∧ e.fits check_362e5db5185c_31.matter check_362e5db5185c_31.basis = .yes ∧
      condition check_362e5db5185c_31.mode e = true ∧ e.performed check_362e5db5185c_31.basis check_362e5db5185c_31.action = .yes :=
  documented_iff check_362e5db5185c_31 e
example : tests check_362e5db5185c_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
