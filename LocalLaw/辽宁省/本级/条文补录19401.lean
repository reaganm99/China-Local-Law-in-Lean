import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三条（节选）　本条例所称司法鉴定机构（以下简称鉴定机构）和司法鉴定人（以下简称鉴定人），是指经省司法行政部门审核登记、备案登记，从事前款活动的机构和人员。
条内完整释义与用语一致性
-/
def check_bd4bf52e716e_3 : Rule :=
  ⟨"司法鉴定机构（以下简称鉴定机构）和司法鉴定人（以下简称鉴定人）", "经省司法行政部门审核登记、备案登记，从事前款活动的机构和人员"⟩
theorem rule_bd4bf52e716e_3 (e : Review) :
    assess check_bd4bf52e716e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bd4bf52e716e_3.term = .yes ∧
      ((e.description check_bd4bf52e716e_3.meaning = .yes ∧ e.usage check_bd4bf52e716e_3.term = .no) ∨
       (e.description check_bd4bf52e716e_3.meaning = .no ∧ e.usage check_bd4bf52e716e_3.term = .yes)) :=
  conflict_iff check_bd4bf52e716e_3 e
example : tests check_bd4bf52e716e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二条（节选）　本办法所称城乡规划，包括城镇体系规划、城市规划、镇规划、乡规划和村庄规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_13dc0411ae5a_2 : Rule := ⟨"城乡规划", "城镇体系规划、城市规划、镇规划、乡规划和村庄规划"⟩
def included_13dc0411ae5a_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_13dc0411ae5a_2.term = .yes ∧
  r.description check_13dc0411ae5a_2.meaning = .yes
theorem rule_13dc0411ae5a_2 (r : Review) (h : included_13dc0411ae5a_2 r) :
    assess check_13dc0411ae5a_2 r = .conflict ↔ r.usage check_13dc0411ae5a_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_13dc0411ae5a_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_13dc0411ae5a_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二条（节选）　本办法规定保护的野生动物，是指国家和省重点保护的珍贵、濒危的陆生、水生野生动物以及其他有益的或者有重要经济、科学研究价值的陆生野生动物。
条内完整释义与用语一致性
-/
def check_031e4642103b_2 : Rule :=
  ⟨"本办法规定保护的野生动物", "国家和省重点保护的珍贵、濒危的陆生、水生野生动物以及其他有益的或者有重要经济、科学研究价值的陆生野生动物"⟩
theorem rule_031e4642103b_2 (e : Review) :
    assess check_031e4642103b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_031e4642103b_2.term = .yes ∧
      ((e.description check_031e4642103b_2.meaning = .yes ∧ e.usage check_031e4642103b_2.term = .no) ∨
       (e.description check_031e4642103b_2.meaning = .no ∧ e.usage check_031e4642103b_2.term = .yes)) :=
  conflict_iff check_031e4642103b_2 e
example : tests check_031e4642103b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第四十条（节选）　本办法所称指导价格，是指省野生动物主管部门会同省物价行政部门制定的野生动物价格。
条内完整释义与用语一致性
-/
def check_031e4642103b_40 : Rule :=
  ⟨"指导价格", "省野生动物主管部门会同省物价行政部门制定的野生动物价格"⟩
theorem rule_031e4642103b_40 (e : Review) :
    assess check_031e4642103b_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_031e4642103b_40.term = .yes ∧
      ((e.description check_031e4642103b_40.meaning = .yes ∧ e.usage check_031e4642103b_40.term = .no) ∨
       (e.description check_031e4642103b_40.meaning = .no ∧ e.usage check_031e4642103b_40.term = .yes)) :=
  conflict_iff check_031e4642103b_40 e
example : tests check_031e4642103b_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第七条（节选）　技术贸易服务包括技术信息服务、技术贸易经纪服务、技术贸易咨询服务、技术作价评估服务等技术中介服务。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7edd109c8392_7 : Rule := ⟨"技术贸易服务", "技术信息服务、技术贸易经纪服务、技术贸易咨询服务、技术作价评估服务等技术中介服务"⟩
def included_7edd109c8392_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7edd109c8392_7.term = .yes ∧
  r.description check_7edd109c8392_7.meaning = .yes
theorem rule_7edd109c8392_7 (r : Review) (h : included_7edd109c8392_7 r) :
    assess check_7edd109c8392_7 r = .conflict ↔ r.usage check_7edd109c8392_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7edd109c8392_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7edd109c8392_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十四条（节选）　电能计量设施包括电能计量设备的电能表、互感器、计量箱、二次回路、计量信息采集装置及其配套设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_28c7987d7db7_14 : Rule := ⟨"电能计量设施", "电能计量设备的电能表、互感器、计量箱、二次回路、计量信息采集装置及其配套设施"⟩
def included_28c7987d7db7_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_28c7987d7db7_14.term = .yes ∧
  r.description check_28c7987d7db7_14.meaning = .yes
theorem rule_28c7987d7db7_14 (r : Review) (h : included_28c7987d7db7_14 r) :
    assess check_28c7987d7db7_14 r = .conflict ↔ r.usage check_28c7987d7db7_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_28c7987d7db7_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_28c7987d7db7_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第八条（节选）　基层组织是指在科学技术工作者集中的高等学校、科研院所、医院、企业、园区等单位和有条件的乡镇（街道）、村（社区）建立的科学技术协会等。
条内完整释义与用语一致性
-/
def check_a273af02f0cb_8 : Rule :=
  ⟨"基层组织", "在科学技术工作者集中的高等学校、科研院所、医院、企业、园区等单位和有条件的乡镇（街道）、村（社区）建立的科学技术协会等"⟩
theorem rule_a273af02f0cb_8 (e : Review) :
    assess check_a273af02f0cb_8 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a273af02f0cb_8.term = .yes ∧
      ((e.description check_a273af02f0cb_8.meaning = .yes ∧ e.usage check_a273af02f0cb_8.term = .no) ∨
       (e.description check_a273af02f0cb_8.meaning = .no ∧ e.usage check_a273af02f0cb_8.term = .yes)) :=
  conflict_iff check_a273af02f0cb_8 e
example : tests check_a273af02f0cb_8 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三十六条（节选）　运输服务包括道路客货运输代理、货运信息服务、搬运装卸、货物联运、仓储服务、客运站经营、货运站经营、客货运停车场经营、汽车租赁等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6d5bdf5144eb_36 : Rule := ⟨"运输服务", "道路客货运输代理、货运信息服务、搬运装卸、货物联运、仓储服务、客运站经营、货运站经营、客货运停车场经营、汽车租赁等"⟩
def included_6d5bdf5144eb_36 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6d5bdf5144eb_36.term = .yes ∧
  r.description check_6d5bdf5144eb_36.meaning = .yes
theorem rule_6d5bdf5144eb_36 (r : Review) (h : included_6d5bdf5144eb_36 r) :
    assess check_6d5bdf5144eb_36 r = .conflict ↔ r.usage check_6d5bdf5144eb_36.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6d5bdf5144eb_36 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6d5bdf5144eb_36 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第八十五条（节选）　食品摊贩，是指在有形市场或者固定店铺以外的划定经营区域或者指定经营场所内，从事食品销售活动或者现场制售食品的经营者。
条内完整释义与用语一致性
-/
def check_7eb974fe22eb_85 : Rule :=
  ⟨"食品摊贩", "在有形市场或者固定店铺以外的划定经营区域或者指定经营场所内，从事食品销售活动或者现场制售食品的经营者"⟩
theorem rule_7eb974fe22eb_85 (e : Review) :
    assess check_7eb974fe22eb_85 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7eb974fe22eb_85.term = .yes ∧
      ((e.description check_7eb974fe22eb_85.meaning = .yes ∧ e.usage check_7eb974fe22eb_85.term = .no) ∨
       (e.description check_7eb974fe22eb_85.meaning = .no ∧ e.usage check_7eb974fe22eb_85.term = .yes)) :=
  conflict_iff check_7eb974fe22eb_85 e
example : tests check_7eb974fe22eb_85 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十八条（节选）　“高速公路用地”是指高速公路两侧边沟及边沟以外依法征用的土地。
条内完整释义与用语一致性
-/
def check_8f1a263e830b_38 : Rule :=
  ⟨"“高速公路用地”", "高速公路两侧边沟及边沟以外依法征用的土地"⟩
theorem rule_8f1a263e830b_38 (e : Review) :
    assess check_8f1a263e830b_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8f1a263e830b_38.term = .yes ∧
      ((e.description check_8f1a263e830b_38.meaning = .yes ∧ e.usage check_8f1a263e830b_38.term = .no) ∨
       (e.description check_8f1a263e830b_38.meaning = .no ∧ e.usage check_8f1a263e830b_38.term = .yes)) :=
  conflict_iff check_8f1a263e830b_38 e
example : tests check_8f1a263e830b_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
