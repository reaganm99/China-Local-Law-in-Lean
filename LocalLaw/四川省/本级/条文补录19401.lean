import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第八条（节选）　农村扶贫开发范围包括贫困户、贫困村、贫困县、连片特困地区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e3cbfb10407a_8 : Rule := ⟨"农村扶贫开发范围", "贫困户、贫困村、贫困县、连片特困地区"⟩
def included_e3cbfb10407a_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e3cbfb10407a_8.term = .yes ∧
  r.description check_e3cbfb10407a_8.meaning = .yes
theorem rule_e3cbfb10407a_8 (r : Review) (h : included_e3cbfb10407a_8 r) :
    assess check_e3cbfb10407a_8 r = .conflict ↔ r.usage check_e3cbfb10407a_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e3cbfb10407a_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e3cbfb10407a_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十三条（节选）　农村扶贫开发资金包括财政资金、信贷资金、社会捐赠资金和其他用于农村扶贫开发的资金。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e3cbfb10407a_43 : Rule := ⟨"农村扶贫开发资金", "财政资金、信贷资金、社会捐赠资金和其他用于农村扶贫开发的资金"⟩
def included_e3cbfb10407a_43 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e3cbfb10407a_43.term = .yes ∧
  r.description check_e3cbfb10407a_43.meaning = .yes
theorem rule_e3cbfb10407a_43 (r : Review) (h : included_e3cbfb10407a_43 r) :
    assess check_e3cbfb10407a_43 r = .conflict ↔ r.usage check_e3cbfb10407a_43.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e3cbfb10407a_43 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e3cbfb10407a_43 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三条（节选）　本条例所称的地质灾害，包括因自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8e7ec063d542_3 : Rule := ⟨"地质灾害", "因自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害"⟩
def included_8e7ec063d542_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8e7ec063d542_3.term = .yes ∧
  r.description check_8e7ec063d542_3.meaning = .yes
theorem rule_8e7ec063d542_3 (r : Review) (h : included_8e7ec063d542_3 r) :
    assess check_8e7ec063d542_3 r = .conflict ↔ r.usage check_8e7ec063d542_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8e7ec063d542_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8e7ec063d542_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十七条（节选）　移民资金包括建设征地补偿和移民安置资金、后期扶持资金和财政补助资金。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_eec87d4dc73c_47 : Rule := ⟨"移民资金", "建设征地补偿和移民安置资金、后期扶持资金和财政补助资金"⟩
def included_eec87d4dc73c_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_eec87d4dc73c_47.term = .yes ∧
  r.description check_eec87d4dc73c_47.meaning = .yes
theorem rule_eec87d4dc73c_47 (r : Review) (h : included_eec87d4dc73c_47 r) :
    assess check_eec87d4dc73c_47 r = .conflict ↔ r.usage check_eec87d4dc73c_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_eec87d4dc73c_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_eec87d4dc73c_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第三条（节选）　本条例所称射钉器材包括射钉器、射钉弹。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2ec83db58aa3_3 : Rule := ⟨"射钉器材", "射钉器、射钉弹"⟩
def included_2ec83db58aa3_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2ec83db58aa3_3.term = .yes ∧
  r.description check_2ec83db58aa3_3.meaning = .yes
theorem rule_2ec83db58aa3_3 (r : Review) (h : included_2ec83db58aa3_3 r) :
    assess check_2ec83db58aa3_3 r = .conflict ↔ r.usage check_2ec83db58aa3_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2ec83db58aa3_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2ec83db58aa3_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第三条（节选）　本条例所称技术交易，包括技术开发、技术转让、专利许可、技术咨询、技术服务、技术入股、技术承包等活动。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fa9f1e9728de_3 : Rule := ⟨"技术交易", "技术开发、技术转让、专利许可、技术咨询、技术服务、技术入股、技术承包等活动"⟩
def included_fa9f1e9728de_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fa9f1e9728de_3.term = .yes ∧
  r.description check_fa9f1e9728de_3.meaning = .yes
theorem rule_fa9f1e9728de_3 (r : Review) (h : included_fa9f1e9728de_3 r) :
    assess check_fa9f1e9728de_3 r = .conflict ↔ r.usage check_fa9f1e9728de_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fa9f1e9728de_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fa9f1e9728de_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第九条（节选）　督学是受教育督导机构指派实施教育督导工作的人员，包括专职督学和兼职督学。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_caffaa55116a_9 : Rule := ⟨"督学是受教育督导机构指派实施教育督导工作的人员", "专职督学和兼职督学"⟩
def included_caffaa55116a_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_caffaa55116a_9.term = .yes ∧
  r.description check_caffaa55116a_9.meaning = .yes
theorem rule_caffaa55116a_9 (r : Review) (h : included_caffaa55116a_9 r) :
    assess check_caffaa55116a_9 r = .conflict ↔ r.usage check_caffaa55116a_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_caffaa55116a_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_caffaa55116a_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第八条（节选）　电力设施包括发电设施、变电设施、电力线路设施和电力交易设施及其有关辅助设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3d0f2a230e2c_8 : Rule := ⟨"电力设施", "发电设施、变电设施、电力线路设施和电力交易设施及其有关辅助设施"⟩
def included_3d0f2a230e2c_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3d0f2a230e2c_8.term = .yes ∧
  r.description check_3d0f2a230e2c_8.meaning = .yes
theorem rule_3d0f2a230e2c_8 (r : Review) (h : included_3d0f2a230e2c_8 r) :
    assess check_3d0f2a230e2c_8 r = .conflict ↔ r.usage check_3d0f2a230e2c_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3d0f2a230e2c_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3d0f2a230e2c_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第四十五条（节选）　通用航空业是指以通用航空飞行活动为核心，涵盖通用航空器研发制造、市场运营、综合保障以及延伸服务等全产业链的新兴产业体系。
条内完整释义与用语一致性
-/
def check_1cce285f864f_45 : Rule :=
  ⟨"通用航空业", "以通用航空飞行活动为核心，涵盖通用航空器研发制造、市场运营、综合保障以及延伸服务等全产业链的新兴产业体系"⟩
theorem rule_1cce285f864f_45 (e : Review) :
    assess check_1cce285f864f_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1cce285f864f_45.term = .yes ∧
      ((e.description check_1cce285f864f_45.meaning = .yes ∧ e.usage check_1cce285f864f_45.term = .no) ∨
       (e.description check_1cce285f864f_45.meaning = .no ∧ e.usage check_1cce285f864f_45.term = .yes)) :=
  conflict_iff check_1cce285f864f_45 e
example : tests check_1cce285f864f_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第三条（节选）　本条例所保护的野生植物，是指原生地天然生长的珍贵植物和原生地天然生长并具有重要经济、科学、文化价值的濒危、稀有植物。
条内完整释义与用语一致性
-/
def check_8672e15a2269_3 : Rule :=
  ⟨"本条例所保护的野生植物", "原生地天然生长的珍贵植物和原生地天然生长并具有重要经济、科学、文化价值的濒危、稀有植物"⟩
theorem rule_8672e15a2269_3 (e : Review) :
    assess check_8672e15a2269_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8672e15a2269_3.term = .yes ∧
      ((e.description check_8672e15a2269_3.meaning = .yes ∧ e.usage check_8672e15a2269_3.term = .no) ∨
       (e.description check_8672e15a2269_3.meaning = .no ∧ e.usage check_8672e15a2269_3.term = .yes)) :=
  conflict_iff check_8672e15a2269_3 e
example : tests check_8672e15a2269_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第三条（节选）　建设控制区是指嘉陵江阆中古城段以北、张飞南路以西、新村路以南核心保护区以外的区域，以及东起南津关嘉陵江大桥和梁子山脚、北至嘉陵江阆中古城段、西至锦屏山脚、南至黄花山北侧山脚和阆南桥所围合的陆地区域。
条内完整释义与用语一致性
-/
def check_0ee331bcb530_3 : Rule :=
  ⟨"建设控制区", "嘉陵江阆中古城段以北、张飞南路以西、新村路以南核心保护区以外的区域，以及东起南津关嘉陵江大桥和梁子山脚、北至嘉陵江阆中古城段、西至锦屏山脚、南至黄花山北侧山脚和阆南桥所围合的陆地区域"⟩
theorem rule_0ee331bcb530_3 (e : Review) :
    assess check_0ee331bcb530_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ee331bcb530_3.term = .yes ∧
      ((e.description check_0ee331bcb530_3.meaning = .yes ∧ e.usage check_0ee331bcb530_3.term = .no) ∨
       (e.description check_0ee331bcb530_3.meaning = .no ∧ e.usage check_0ee331bcb530_3.term = .yes)) :=
  conflict_iff check_0ee331bcb530_3 e
example : tests check_0ee331bcb530_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第三条（节选）　保存是指对非物质文化遗产采取的认定、记录、建档等措施。
条内完整释义与用语一致性
-/
def check_250e377c926c_3 : Rule :=
  ⟨"保存", "对非物质文化遗产采取的认定、记录、建档等措施"⟩
theorem rule_250e377c926c_3 (e : Review) :
    assess check_250e377c926c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_250e377c926c_3.term = .yes ∧
      ((e.description check_250e377c926c_3.meaning = .yes ∧ e.usage check_250e377c926c_3.term = .no) ∨
       (e.description check_250e377c926c_3.meaning = .no ∧ e.usage check_250e377c926c_3.term = .yes)) :=
  conflict_iff check_250e377c926c_3 e
example : tests check_250e377c926c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十九条（节选）　风景名胜区内项目经营，是指公民、法人或者其他组织按照本条例和其他有关法律法规的规定，有偿取得从事风景名胜区内整体或者单个项目投资、经营权利的活动。
条内完整释义与用语一致性
-/
def check_176ca4b79cef_39 : Rule :=
  ⟨"风景名胜区内项目经营", "公民、法人或者其他组织按照本条例和其他有关法律法规的规定，有偿取得从事风景名胜区内整体或者单个项目投资、经营权利的活动"⟩
theorem rule_176ca4b79cef_39 (e : Review) :
    assess check_176ca4b79cef_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_176ca4b79cef_39.term = .yes ∧
      ((e.description check_176ca4b79cef_39.meaning = .yes ∧ e.usage check_176ca4b79cef_39.term = .no) ∨
       (e.description check_176ca4b79cef_39.meaning = .no ∧ e.usage check_176ca4b79cef_39.term = .yes)) :=
  conflict_iff check_176ca4b79cef_39 e
example : tests check_176ca4b79cef_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第一百零九条（节选）　食品小作坊，是指有固定生产经营场所，生产经营规模小的个体食品生产加工者。
条内完整释义与用语一致性
-/
def check_d040942681ff_109 : Rule :=
  ⟨"食品小作坊", "有固定生产经营场所，生产经营规模小的个体食品生产加工者"⟩
theorem rule_d040942681ff_109 (e : Review) :
    assess check_d040942681ff_109 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d040942681ff_109.term = .yes ∧
      ((e.description check_d040942681ff_109.meaning = .yes ∧ e.usage check_d040942681ff_109.term = .no) ∨
       (e.description check_d040942681ff_109.meaning = .no ∧ e.usage check_d040942681ff_109.term = .yes)) :=
  conflict_iff check_d040942681ff_109 e
example : tests check_d040942681ff_109 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
