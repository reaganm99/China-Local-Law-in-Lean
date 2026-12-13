import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十一条（节选）　敦煌莫高窟保护范围分为重点保护区和一般保护区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5c4892e7d977_11 : Rule := ⟨"敦煌莫高窟保护范围", "重点保护区和一般保护区"⟩
def included_5c4892e7d977_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5c4892e7d977_11.term = .yes ∧
  r.description check_5c4892e7d977_11.meaning = .yes
theorem rule_5c4892e7d977_11 (r : Review) (h : included_5c4892e7d977_11 r) :
    assess check_5c4892e7d977_11 r = .conflict ↔ r.usage check_5c4892e7d977_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5c4892e7d977_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5c4892e7d977_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二条（节选）　乡镇人民代表大会是基层国家权力机关，由选民直接选举的乡镇人民代表大会代表组成。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1c91a4cc3275_2 : Rule := ⟨"基层国家权力机关", "乡镇人民代表大会"⟩
def included_1c91a4cc3275_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1c91a4cc3275_2.term = .yes ∧
  r.description check_1c91a4cc3275_2.meaning = .yes
theorem rule_1c91a4cc3275_2 (r : Review) (h : included_1c91a4cc3275_2 r) :
    assess check_1c91a4cc3275_2 r = .conflict ↔ r.usage check_1c91a4cc3275_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1c91a4cc3275_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1c91a4cc3275_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第三条（节选）　省人大常委会代表人事工作委员会是常委会的人事任免工作机构，承办人事任免具体工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ca15c11ff6fa_3 : Rule := ⟨"常委会的人事任免工作机构", "省人大常委会代表人事工作委员会"⟩
def included_ca15c11ff6fa_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ca15c11ff6fa_3.term = .yes ∧
  r.description check_ca15c11ff6fa_3.meaning = .yes
theorem rule_ca15c11ff6fa_3 (r : Review) (h : included_ca15c11ff6fa_3 r) :
    assess check_ca15c11ff6fa_3 r = .conflict ↔ r.usage check_ca15c11ff6fa_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ca15c11ff6fa_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ca15c11ff6fa_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第六条（节选）　兰州、白银国家高新技术产业开发区管理委员会（以下简称兰州、白银高新区管委会）是兰白自创区的管理机关，履行兰白自创区建设职责，行使省人民政府和兰州市、白银市人民政府依法赋予的经济和社会管理权限。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_32685eeb93e6_6 : Rule := ⟨"兰白自创区的管理机关", "兰州、白银国家高新技术产业开发区管理委员会（以下简称兰州、白银高新区管委会）"⟩
def included_32685eeb93e6_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_32685eeb93e6_6.term = .yes ∧
  r.description check_32685eeb93e6_6.meaning = .yes
theorem rule_32685eeb93e6_6 (r : Review) (h : included_32685eeb93e6_6 r) :
    assess check_32685eeb93e6_6 r = .conflict ↔ r.usage check_32685eeb93e6_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_32685eeb93e6_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_32685eeb93e6_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第十四条（节选）　燃气经营包括管道燃气经营、瓶装燃气经营、燃气汽车加气站经营以及其他燃气经营。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_35cd305b4b5f_14 : Rule := ⟨"燃气经营", "管道燃气经营、瓶装燃气经营、燃气汽车加气站经营以及其他燃气经营"⟩
def included_35cd305b4b5f_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_35cd305b4b5f_14.term = .yes ∧
  r.description check_35cd305b4b5f_14.meaning = .yes
theorem rule_35cd305b4b5f_14 (r : Review) (h : included_35cd305b4b5f_14 r) :
    assess check_35cd305b4b5f_14 r = .conflict ↔ r.usage check_35cd305b4b5f_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_35cd305b4b5f_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_35cd305b4b5f_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十一条（节选）　公共信用信息分为基础信息、失信信息和其他信息。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8569de9331d4_11 : Rule := ⟨"公共信用信息", "基础信息、失信信息和其他信息"⟩
def included_8569de9331d4_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8569de9331d4_11.term = .yes ∧
  r.description check_8569de9331d4_11.meaning = .yes
theorem rule_8569de9331d4_11 (r : Review) (h : included_8569de9331d4_11 r) :
    assess check_8569de9331d4_11 r = .conflict ↔ r.usage check_8569de9331d4_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8569de9331d4_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8569de9331d4_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第二条（节选）　科协是科技工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科技工作者的桥梁和纽带，是国家发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_084502eb7457_2 : Rule := ⟨"科技工作者的群众组织", "科协"⟩
def included_084502eb7457_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_084502eb7457_2.term = .yes ∧
  r.description check_084502eb7457_2.meaning = .yes
theorem rule_084502eb7457_2 (r : Review) (h : included_084502eb7457_2 r) :
    assess check_084502eb7457_2 r = .conflict ↔ r.usage check_084502eb7457_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_084502eb7457_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_084502eb7457_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第八条（节选）　农村各类专业技术协会（研究会）、科普协会是科协的基层组织，受科协指导。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_084502eb7457_8 : Rule := ⟨"科协的基层组织", "农村各类专业技术协会（研究会）、科普协会"⟩
def included_084502eb7457_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_084502eb7457_8.term = .yes ∧
  r.description check_084502eb7457_8.meaning = .yes
theorem rule_084502eb7457_8 (r : Review) (h : included_084502eb7457_8 r) :
    assess check_084502eb7457_8 r = .conflict ↔ r.usage check_084502eb7457_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_084502eb7457_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_084502eb7457_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第三条（节选）　县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，依法取得社会团体法人资格，独立自主地开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1fd4b000f950_3 : Rule := ⟨"中国红十字会的地方组织", "县级以上红十字会"⟩
def included_1fd4b000f950_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1fd4b000f950_3.term = .yes ∧
  r.description check_1fd4b000f950_3.meaning = .yes
theorem rule_1fd4b000f950_3 (r : Review) (h : included_1fd4b000f950_3 r) :
    assess check_1fd4b000f950_3 r = .conflict ↔ r.usage check_1fd4b000f950_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1fd4b000f950_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1fd4b000f950_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
