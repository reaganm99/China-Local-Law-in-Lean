import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_ae10cae5e257_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_ae10cae5e257_5 (e : Evidence) :
    review check_ae10cae5e257_5 e = .fulfilled ∨ review check_ae10cae5e257_5 e = .exercised ∨
      review check_ae10cae5e257_5 e = .prohibited ↔ occurred check_ae10cae5e257_5 e :=
  event_iff check_ae10cae5e257_5 e
example : tests check_ae10cae5e257_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_ae10cae5e257_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_ae10cae5e257_7 (e : Evidence) :
    review check_ae10cae5e257_7 e = .fulfilled ∨ review check_ae10cae5e257_7 e = .exercised ∨
      review check_ae10cae5e257_7 e = .prohibited ↔ occurred check_ae10cae5e257_7 e :=
  event_iff check_ae10cae5e257_7 e
example : tests check_ae10cae5e257_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十五条（节选）　施工现场应当设置水冲式或者移动式厕所，
正向行为及其限定核对
-/
def check_873902405857_35 : Rule :=
  ⟨"施工现场", .duty, none, "设置", "水冲式或者移动式厕所"⟩
theorem rule_873902405857_35 (e : Evidence) :
    review check_873902405857_35 e = .fulfilled ∨ review check_873902405857_35 e = .exercised ∨
      review check_873902405857_35 e = .prohibited ↔ occurred check_873902405857_35 e :=
  event_iff check_873902405857_35 e
example : tests check_873902405857_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十六条（节选）　施工现场设置职工食堂的，应当依法取得食品经营许可，
正向行为及其限定核对
-/
def check_873902405857_36 : Rule :=
  ⟨"施工现场设置职工食堂的，", .duty, (some "依法"), "取得", "食品经营许可"⟩
theorem rule_873902405857_36 (e : Evidence) :
    review check_873902405857_36 e = .fulfilled ∨ review check_873902405857_36 e = .exercised ∨
      review check_873902405857_36 e = .prohibited ↔ occurred check_873902405857_36 e :=
  event_iff check_873902405857_36 e
example : tests check_873902405857_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十条（节选）　临时停放车辆，不得妨碍其他车辆和行人正常通行；
禁止行为与对象同案核对
-/
def check_268e43b731d9_10 : Rule :=
  ⟨"临时停放车辆，", .ban, none, "妨碍", "其他车辆和行人正常通行"⟩
theorem rule_268e43b731d9_10 (e : Evidence) :
    review check_268e43b731d9_10 e = .fulfilled ∨ review check_268e43b731d9_10 e = .exercised ∨
      review check_268e43b731d9_10 e = .prohibited ↔ occurred check_268e43b731d9_10 e :=
  event_iff check_268e43b731d9_10 e
example : tests check_268e43b731d9_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十六条（节选）　政府投资建设的机动车公共停车场应当确定经营管理者，
正向行为及其限定核对
-/
def check_dea53478dd04_16 : Rule :=
  ⟨"政府投资建设的机动车公共停车场", .duty, none, "确定", "经营管理者"⟩
theorem rule_dea53478dd04_16 (e : Evidence) :
    review check_dea53478dd04_16 e = .fulfilled ∨ review check_dea53478dd04_16 e = .exercised ∨
      review check_dea53478dd04_16 e = .prohibited ↔ occurred check_dea53478dd04_16 e :=
  event_iff check_dea53478dd04_16 e
example : tests check_dea53478dd04_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十五条（节选）　市、县级人民政府及其有关部门和乡镇人民政府、街道办事处应当加强政策扶持，
正向行为及其限定核对
-/
def check_a80637c54d00_15 : Rule :=
  ⟨"市、县级人民政府及其有关部门和乡镇人民政府、街道办事处", .duty, none, "加强", "政策扶持"⟩
theorem rule_a80637c54d00_15 (e : Evidence) :
    review check_a80637c54d00_15 e = .fulfilled ∨ review check_a80637c54d00_15 e = .exercised ∨
      review check_a80637c54d00_15 e = .prohibited ↔ occurred check_a80637c54d00_15 e :=
  event_iff check_a80637c54d00_15 e
example : tests check_a80637c54d00_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第十六条（节选）　管理单位应当保障集中式饮用水水源地内工程设施的正常运行和完好，
正向行为及其限定核对
-/
def check_82603b88909e_16 : Rule :=
  ⟨"管理单位", .duty, none, "保障", "集中式饮用水水源地内工程设施的正常运行和完好"⟩
theorem rule_82603b88909e_16 (e : Evidence) :
    review check_82603b88909e_16 e = .fulfilled ∨ review check_82603b88909e_16 e = .exercised ∨
      review check_82603b88909e_16 e = .prohibited ↔ occurred check_82603b88909e_16 e :=
  event_iff check_82603b88909e_16 e
example : tests check_82603b88909e_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
