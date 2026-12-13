import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三条（节选）　本条例所称公路包括国道、省道、县道、乡道和村道。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7a7bb120f123_3 : Rule := ⟨"公路", "国道、省道、县道、乡道和村道"⟩
def included_7a7bb120f123_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7a7bb120f123_3.term = .yes ∧
  r.description check_7a7bb120f123_3.meaning = .yes
theorem rule_7a7bb120f123_3 (r : Review) (h : included_7a7bb120f123_3 r) :
    assess check_7a7bb120f123_3 r = .conflict ↔ r.usage check_7a7bb120f123_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7a7bb120f123_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7a7bb120f123_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二条（节选）　本条例所称农村水利，系指农田、牧区的抗旱、灌溉、排涝和农村饮水安全及农村节水。
条内完整释义与用语一致性
-/
def check_0499cfb75e65_2 : Rule :=
  ⟨"农村水利", "农田、牧区的抗旱、灌溉、排涝和农村饮水安全及农村节水"⟩
theorem rule_0499cfb75e65_2 (e : Review) :
    assess check_0499cfb75e65_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0499cfb75e65_2.term = .yes ∧
      ((e.description check_0499cfb75e65_2.meaning = .yes ∧ e.usage check_0499cfb75e65_2.term = .no) ∨
       (e.description check_0499cfb75e65_2.meaning = .no ∧ e.usage check_0499cfb75e65_2.term = .yes)) :=
  conflict_iff check_0499cfb75e65_2 e
example : tests check_0499cfb75e65_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十八条（节选）　窃电设备包括窃电使用的全部电气设备。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_43d2f3050348_28 : Rule := ⟨"窃电设备", "窃电使用的全部电气设备"⟩
def included_43d2f3050348_28 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_43d2f3050348_28.term = .yes ∧
  r.description check_43d2f3050348_28.meaning = .yes
theorem rule_43d2f3050348_28 (r : Review) (h : included_43d2f3050348_28 r) :
    assess check_43d2f3050348_28 r = .conflict ↔ r.usage check_43d2f3050348_28.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_43d2f3050348_28 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_43d2f3050348_28 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二条（节选）　本办法所称民族自治地方包括延边朝鲜族自治州、伊通满族自治县、长白朝鲜族自治县、前郭尔罗斯蒙古族自治县。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a412bed22c86_2 : Rule := ⟨"民族自治地方", "延边朝鲜族自治州、伊通满族自治县、长白朝鲜族自治县、前郭尔罗斯蒙古族自治县"⟩
def included_a412bed22c86_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a412bed22c86_2.term = .yes ∧
  r.description check_a412bed22c86_2.meaning = .yes
theorem rule_a412bed22c86_2 (r : Review) (h : included_a412bed22c86_2 r) :
    assess check_a412bed22c86_2 r = .conflict ↔ r.usage check_a412bed22c86_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a412bed22c86_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a412bed22c86_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第四十二条（节选）　本条例所称施工管理人员包括项目经理、技术负责人和施工管理负责人。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_251b2e9bf458_42 : Rule := ⟨"施工管理人员", "项目经理、技术负责人和施工管理负责人"⟩
def included_251b2e9bf458_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_251b2e9bf458_42.term = .yes ∧
  r.description check_251b2e9bf458_42.meaning = .yes
theorem rule_251b2e9bf458_42 (r : Review) (h : included_251b2e9bf458_42 r) :
    assess check_251b2e9bf458_42 r = .conflict ↔ r.usage check_251b2e9bf458_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_251b2e9bf458_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_251b2e9bf458_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二条（节选）　本条例所称松花江三湖保护区（以下简称保护区），系指松花江的松花湖、红石湖、白山湖和连接三湖的松花江段水域以及沿湖沿江周边划定的陆地范围。
条内完整释义与用语一致性
-/
def check_bed2be018281_2 : Rule :=
  ⟨"松花江三湖保护区（以下简称保护区）", "松花江的松花湖、红石湖、白山湖和连接三湖的松花江段水域以及沿湖沿江周边划定的陆地范围"⟩
theorem rule_bed2be018281_2 (e : Review) :
    assess check_bed2be018281_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bed2be018281_2.term = .yes ∧
      ((e.description check_bed2be018281_2.meaning = .yes ∧ e.usage check_bed2be018281_2.term = .no) ∨
       (e.description check_bed2be018281_2.meaning = .no ∧ e.usage check_bed2be018281_2.term = .yes)) :=
  conflict_iff check_bed2be018281_2 e
example : tests check_bed2be018281_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三条（节选）　本条例所称林地，包括郁闭度0.2以上的乔木林地以及灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地、林业生产附属用地、县级以上人民政府规划的宜林地。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ab302f4a14e9_3 : Rule := ⟨"林地", "郁闭度0.2以上的乔木林地以及灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地、林业生产附属用地、县级以上人民政府规划的宜林地"⟩
def included_ab302f4a14e9_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ab302f4a14e9_3.term = .yes ∧
  r.description check_ab302f4a14e9_3.meaning = .yes
theorem rule_ab302f4a14e9_3 (r : Review) (h : included_ab302f4a14e9_3 r) :
    assess check_ab302f4a14e9_3 r = .conflict ↔ r.usage check_ab302f4a14e9_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ab302f4a14e9_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ab302f4a14e9_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第三条（节选）　本条例所称气象信息服务包括利用气象信息为社会公众提供的公众气象信息服务、为党政机关提供的决策性气象信息服务等公益性气象信息服务，以及为社会用户提供的其他专业专项气象信息服务。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_948b9a0cbd3d_3 : Rule := ⟨"气象信息服务", "利用气象信息为社会公众提供的公众气象信息服务、为党政机关提供的决策性气象信息服务等公益性气象信息服务，以及为社会用户提供的其他专业专项气象信息服务"⟩
def included_948b9a0cbd3d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_948b9a0cbd3d_3.term = .yes ∧
  r.description check_948b9a0cbd3d_3.meaning = .yes
theorem rule_948b9a0cbd3d_3 (r : Review) (h : included_948b9a0cbd3d_3 r) :
    assess check_948b9a0cbd3d_3 r = .conflict ↔ r.usage check_948b9a0cbd3d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_948b9a0cbd3d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_948b9a0cbd3d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第六十四条（节选）　水土流失，是指各种自然因素和人为活动造成的水土资源和土地生产能力的破坏和损失。
条内完整释义与用语一致性
-/
def check_090c60e210c8_64 : Rule :=
  ⟨"水土流失", "各种自然因素和人为活动造成的水土资源和土地生产能力的破坏和损失"⟩
theorem rule_090c60e210c8_64 (e : Review) :
    assess check_090c60e210c8_64 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_090c60e210c8_64.term = .yes ∧
      ((e.description check_090c60e210c8_64.meaning = .yes ∧ e.usage check_090c60e210c8_64.term = .no) ∨
       (e.description check_090c60e210c8_64.meaning = .no ∧ e.usage check_090c60e210c8_64.term = .yes)) :=
  conflict_iff check_090c60e210c8_64 e
example : tests check_090c60e210c8_64 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第七十条（节选）　本条例所称公安派出所，包括行使公安派出所职能的城市公安分局。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_25a3e998ed82_70 : Rule := ⟨"公安派出所", "行使公安派出所职能的城市公安分局"⟩
def included_25a3e998ed82_70 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_25a3e998ed82_70.term = .yes ∧
  r.description check_25a3e998ed82_70.meaning = .yes
theorem rule_25a3e998ed82_70 (r : Review) (h : included_25a3e998ed82_70 r) :
    assess check_25a3e998ed82_70 r = .conflict ↔ r.usage check_25a3e998ed82_70.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_25a3e998ed82_70 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_25a3e998ed82_70 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十八条（节选）　粮食收购，是指向种粮农民、其他粮食生产者或者粮食经纪人、农民专业合作社等批量购买粮食的活动。
条内完整释义与用语一致性
-/
def check_48e77c1b2f4f_48 : Rule :=
  ⟨"粮食收购", "向种粮农民、其他粮食生产者或者粮食经纪人、农民专业合作社等批量购买粮食的活动"⟩
theorem rule_48e77c1b2f4f_48 (e : Review) :
    assess check_48e77c1b2f4f_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_48e77c1b2f4f_48.term = .yes ∧
      ((e.description check_48e77c1b2f4f_48.meaning = .yes ∧ e.usage check_48e77c1b2f4f_48.term = .no) ∨
       (e.description check_48e77c1b2f4f_48.meaning = .no ∧ e.usage check_48e77c1b2f4f_48.term = .yes)) :=
  conflict_iff check_48e77c1b2f4f_48 e
example : tests check_48e77c1b2f4f_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三条（节选）　节约用水是指采取经济、技术、行政等综合措施，调整用水结构，降低消耗、减少损失和污废水排放，制止浪费，以实现水资源的高效利用。
条内完整释义与用语一致性
-/
def check_79cf5b887d7a_3 : Rule :=
  ⟨"节约用水", "采取经济、技术、行政等综合措施，调整用水结构，降低消耗、减少损失和污废水排放，制止浪费，以实现水资源的高效利用"⟩
theorem rule_79cf5b887d7a_3 (e : Review) :
    assess check_79cf5b887d7a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_79cf5b887d7a_3.term = .yes ∧
      ((e.description check_79cf5b887d7a_3.meaning = .yes ∧ e.usage check_79cf5b887d7a_3.term = .no) ∨
       (e.description check_79cf5b887d7a_3.meaning = .no ∧ e.usage check_79cf5b887d7a_3.term = .yes)) :=
  conflict_iff check_79cf5b887d7a_3 e
example : tests check_79cf5b887d7a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十七条（节选）　本条例所称各单位，包括国家机关、企业事业单位和其他组织。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1dc403572e10_27 : Rule := ⟨"各单位", "国家机关、企业事业单位和其他组织"⟩
def included_1dc403572e10_27 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1dc403572e10_27.term = .yes ∧
  r.description check_1dc403572e10_27.meaning = .yes
theorem rule_1dc403572e10_27 (r : Review) (h : included_1dc403572e10_27 r) :
    assess check_1dc403572e10_27 r = .conflict ↔ r.usage check_1dc403572e10_27.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1dc403572e10_27 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1dc403572e10_27 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十五条（节选）　本条例所称边境地区系指沿国界的县级行政区域以及延吉市、敦化市、汪清县。
条内完整释义与用语一致性
-/
def check_002ece5ef011_35 : Rule :=
  ⟨"边境地区", "沿国界的县级行政区域以及延吉市、敦化市、汪清县"⟩
theorem rule_002ece5ef011_35 (e : Review) :
    assess check_002ece5ef011_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_002ece5ef011_35.term = .yes ∧
      ((e.description check_002ece5ef011_35.meaning = .yes ∧ e.usage check_002ece5ef011_35.term = .no) ∨
       (e.description check_002ece5ef011_35.meaning = .no ∧ e.usage check_002ece5ef011_35.term = .yes)) :=
  conflict_iff check_002ece5ef011_35 e
example : tests check_002ece5ef011_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十六条（节选）　本条例中移民管理机构是指出入境边防检查总站、出入境边防检查站、边境管理支队、边境管理大队、边境派出所、边境检查站。
条内完整释义与用语一致性
-/
def check_002ece5ef011_36 : Rule :=
  ⟨"本条例中移民管理机构", "出入境边防检查总站、出入境边防检查站、边境管理支队、边境管理大队、边境派出所、边境检查站"⟩
theorem rule_002ece5ef011_36 (e : Review) :
    assess check_002ece5ef011_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_002ece5ef011_36.term = .yes ∧
      ((e.description check_002ece5ef011_36.meaning = .yes ∧ e.usage check_002ece5ef011_36.term = .no) ∨
       (e.description check_002ece5ef011_36.meaning = .no ∧ e.usage check_002ece5ef011_36.term = .yes)) :=
  conflict_iff check_002ece5ef011_36 e
example : tests check_002ece5ef011_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十一条（节选）　预算草案的初步方案包括一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算的收入预算表、支出预算表和收支平衡表，并分别说明编制原则、收入来源、支出重点和政策依据，同时提供政府债务、转移支付等相关资料。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_18f635aab24a_11 : Rule := ⟨"预算草案的初步方案", "一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算的收入预算表、支出预算表和收支平衡表，并分别说明编制原则、收入来源、支出重点和政策依据，同时提供政府债务、转移支付等相关资料"⟩
def included_18f635aab24a_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_18f635aab24a_11.term = .yes ∧
  r.description check_18f635aab24a_11.meaning = .yes
theorem rule_18f635aab24a_11 (r : Review) (h : included_18f635aab24a_11 r) :
    assess check_18f635aab24a_11 r = .conflict ↔ r.usage check_18f635aab24a_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_18f635aab24a_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_18f635aab24a_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
