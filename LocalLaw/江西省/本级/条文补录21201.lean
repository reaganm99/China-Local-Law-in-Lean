import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第四条（节选）　三清山风景名胜区管理委员会（以下简称三清山管委会）是上饶市人民政府的派出机构，依照本条例的规定负责三清山风景名胜区的保护、利用和统一管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ecad950d4b36_4 : Rule := ⟨"上饶市人民政府的派出机构", "三清山风景名胜区管理委员会（以下简称三清山管委会）"⟩
def included_ecad950d4b36_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ecad950d4b36_4.term = .yes ∧
  r.description check_ecad950d4b36_4.meaning = .yes
theorem rule_ecad950d4b36_4 (r : Review) (h : included_ecad950d4b36_4 r) :
    assess check_ecad950d4b36_4 r = .conflict ↔ r.usage check_ecad950d4b36_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ecad950d4b36_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ecad950d4b36_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第七条（节选）　井冈山风景名胜区规划分为总体规划和详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_764ab554921e_7 : Rule := ⟨"井冈山风景名胜区规", "总体规划和详细规划"⟩
def included_764ab554921e_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_764ab554921e_7.term = .yes ∧
  r.description check_764ab554921e_7.meaning = .yes
theorem rule_764ab554921e_7 (r : Review) (h : included_764ab554921e_7 r) :
    assess check_764ab554921e_7 r = .conflict ↔ r.usage check_764ab554921e_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_764ab554921e_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_764ab554921e_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第二条（节选）　本守则所称常委会组成人员，是指省人大常委会主任、副主任、秘书长和委员。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5ba45952ac7b_2 : Rule := ⟨"本守则所称常委会组成人员", "省人大常委会主任、副主任、秘书长和委员"⟩
def included_5ba45952ac7b_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5ba45952ac7b_2.term = .yes ∧
  r.description check_5ba45952ac7b_2.meaning = .yes
theorem rule_5ba45952ac7b_2 (r : Review) (h : included_5ba45952ac7b_2 r) :
    assess check_5ba45952ac7b_2 r = .conflict ↔ r.usage check_5ba45952ac7b_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5ba45952ac7b_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5ba45952ac7b_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十六条（节选）　企业工会委员会是会员（代表）大会的常设机构，对其负责并接受会员监督，在会员（代表）大会闭会期间负责日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_12f2dd1ceadb_16 : Rule := ⟨"会员（代表）大会的常设机构", "企业工会委员会"⟩
def included_12f2dd1ceadb_16 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_12f2dd1ceadb_16.term = .yes ∧
  r.description check_12f2dd1ceadb_16.meaning = .yes
theorem rule_12f2dd1ceadb_16 (r : Review) (h : included_12f2dd1ceadb_16 r) :
    assess check_12f2dd1ceadb_16 r = .conflict ↔ r.usage check_12f2dd1ceadb_16.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_12f2dd1ceadb_16 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_12f2dd1ceadb_16 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第九条（节选）　工会主席是依法取得社会团体法人资格的工会组织的法定代表人。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3d0fd4af6e80_9 : Rule := ⟨"依法取得社会团体法人资格的工会组织的法定代表人", "工会主席"⟩
def included_3d0fd4af6e80_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3d0fd4af6e80_9.term = .yes ∧
  r.description check_3d0fd4af6e80_9.meaning = .yes
theorem rule_3d0fd4af6e80_9 (r : Review) (h : included_3d0fd4af6e80_9 r) :
    assess check_3d0fd4af6e80_9 r = .conflict ↔ r.usage check_3d0fd4af6e80_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3d0fd4af6e80_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3d0fd4af6e80_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第六条（节选）　红十字会会员分为个人会员和团体会员。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_161d08e058a3_6 : Rule := ⟨"红十字会会员", "个人会员和团体会员"⟩
def included_161d08e058a3_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_161d08e058a3_6.term = .yes ∧
  r.description check_161d08e058a3_6.meaning = .yes
theorem rule_161d08e058a3_6 (r : Review) (h : included_161d08e058a3_6 r) :
    assess check_161d08e058a3_6 r = .conflict ↔ r.usage check_161d08e058a3_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_161d08e058a3_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_161d08e058a3_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二条（节选）　森林，包括乔木林和竹林。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9b197cccc512_2 : Rule := ⟨"森林", "乔木林和竹林"⟩
def included_9b197cccc512_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9b197cccc512_2.term = .yes ∧
  r.description check_9b197cccc512_2.meaning = .yes
theorem rule_9b197cccc512_2 (r : Review) (h : included_9b197cccc512_2 r) :
    assess check_9b197cccc512_2 r = .conflict ↔ r.usage check_9b197cccc512_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9b197cccc512_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9b197cccc512_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第五十五条（节选）　本条例所称一人多杆、一线多钩、多线多钩中的多是指三个或者三个以上。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1aa3b7c3a431_55 : Rule := ⟨"本条例所称一人多杆、一线多钩、多线多钩中的多", "三个或者三个以上"⟩
def included_1aa3b7c3a431_55 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1aa3b7c3a431_55.term = .yes ∧
  r.description check_1aa3b7c3a431_55.meaning = .yes
theorem rule_1aa3b7c3a431_55 (r : Review) (h : included_1aa3b7c3a431_55 r) :
    assess check_1aa3b7c3a431_55 r = .conflict ↔ r.usage check_1aa3b7c3a431_55.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1aa3b7c3a431_55 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1aa3b7c3a431_55 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十九条（节选）　本条例所指渡工包括船员、机驾人员。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d7b5c707d80f_29 : Rule := ⟨"本条例所指渡工", "船员、机驾人员"⟩
def included_d7b5c707d80f_29 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d7b5c707d80f_29.term = .yes ∧
  r.description check_d7b5c707d80f_29.meaning = .yes
theorem rule_d7b5c707d80f_29 (r : Review) (h : included_d7b5c707d80f_29 r) :
    assess check_d7b5c707d80f_29 r = .conflict ↔ r.usage check_d7b5c707d80f_29.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d7b5c707d80f_29 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d7b5c707d80f_29 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第五条（节选）　基层工会委员会是职工代表大会的工作机构，负责职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e4717c4274ad_5 : Rule := ⟨"职工代表大会的工作机构", "基层工会委员会"⟩
def included_e4717c4274ad_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e4717c4274ad_5.term = .yes ∧
  r.description check_e4717c4274ad_5.meaning = .yes
theorem rule_e4717c4274ad_5 (r : Review) (h : included_e4717c4274ad_5 r) :
    assess check_e4717c4274ad_5 r = .conflict ↔ r.usage check_e4717c4274ad_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e4717c4274ad_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e4717c4274ad_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第六条（节选）　县级以上人民政府发展改革主管部门是本级人民政府的资源综合利用主管部门，负责本辖区的资源综合利用监督管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2df9c29578e6_6 : Rule := ⟨"本级人民政府的资源综合利用主管部门", "县级以上人民政府发展改革主管部门"⟩
def included_2df9c29578e6_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2df9c29578e6_6.term = .yes ∧
  r.description check_2df9c29578e6_6.meaning = .yes
theorem rule_2df9c29578e6_6 (r : Review) (h : included_2df9c29578e6_6 r) :
    assess check_2df9c29578e6_6 r = .conflict ↔ r.usage check_2df9c29578e6_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2df9c29578e6_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2df9c29578e6_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三条（节选）　鄱阳湖生态经济区分为湖体核心保护区、滨湖控制开发带和高效集约发展区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ec50cc93b5b7_3 : Rule := ⟨"鄱阳湖生态经济区", "湖体核心保护区、滨湖控制开发带和高效集约发展区"⟩
def included_ec50cc93b5b7_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ec50cc93b5b7_3.term = .yes ∧
  r.description check_ec50cc93b5b7_3.meaning = .yes
theorem rule_ec50cc93b5b7_3 (r : Review) (h : included_ec50cc93b5b7_3 r) :
    assess check_ec50cc93b5b7_3 r = .conflict ↔ r.usage check_ec50cc93b5b7_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ec50cc93b5b7_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ec50cc93b5b7_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
