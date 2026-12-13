import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二条（节选）　乡镇人民代表大会是基层地方国家权力机关，由选民依法直接选举的代表组成，对选民负责，接受选民监督。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_337714c0de42_2 : Rule := ⟨"基层地方国家权力机关", "乡镇人民代表大会"⟩
def included_337714c0de42_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_337714c0de42_2.term = .yes ∧
  r.description check_337714c0de42_2.meaning = .yes
theorem rule_337714c0de42_2 (r : Review) (h : included_337714c0de42_2 r) :
    assess check_337714c0de42_2 r = .conflict ↔ r.usage check_337714c0de42_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_337714c0de42_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_337714c0de42_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三条（节选）　人参分为园参和林下参。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2e4d9cf7473b_3 : Rule := ⟨"人参", "园参和林下参"⟩
def included_2e4d9cf7473b_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2e4d9cf7473b_3.term = .yes ∧
  r.description check_2e4d9cf7473b_3.meaning = .yes
theorem rule_2e4d9cf7473b_3 (r : Review) (h : included_2e4d9cf7473b_3 r) :
    assess check_2e4d9cf7473b_3 r = .conflict ↔ r.usage check_2e4d9cf7473b_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2e4d9cf7473b_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2e4d9cf7473b_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第四条（节选）　专门委员会是省人民代表大会的组成部分和常设的专门机构，受省人民代表大会领导；
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3f7a809d3a08_4 : Rule := ⟨"省人民代表大会的组成部分和常设的专门机构", "专门委员会"⟩
def included_3f7a809d3a08_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3f7a809d3a08_4.term = .yes ∧
  r.description check_3f7a809d3a08_4.meaning = .yes
theorem rule_3f7a809d3a08_4 (r : Review) (h : included_3f7a809d3a08_4 r) :
    assess check_3f7a809d3a08_4 r = .conflict ↔ r.usage check_3f7a809d3a08_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3f7a809d3a08_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3f7a809d3a08_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二条（节选）　本条例所称代表建议、批评和意见，是指代表在省人民代表大会会议期间和闭会期间，以书面形式提出的对全省各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_94d34cf9a1e6_2 : Rule := ⟨"本条例所称代表建议、批评和意见", "代表在省人民代表大会会议期间和闭会期间，以书面形式提出的对全省各方面工作的建议、批评和意见"⟩
def included_94d34cf9a1e6_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_94d34cf9a1e6_2.term = .yes ∧
  r.description check_94d34cf9a1e6_2.meaning = .yes
theorem rule_94d34cf9a1e6_2 (r : Review) (h : included_94d34cf9a1e6_2 r) :
    assess check_94d34cf9a1e6_2 r = .conflict ↔ r.usage check_94d34cf9a1e6_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_94d34cf9a1e6_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_94d34cf9a1e6_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四条（节选）　当事人是指与公证事项有法律上的利害关系，并以自己的名义向公证机构提出公证申请的自然人、法人和非法人组织。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_250f28f7f8c9_4 : Rule := ⟨"当事人", "与公证事项有法律上的利害关系，并以自己的名义向公证机构提出公证申请的自然人、法人和非法人组织"⟩
def included_250f28f7f8c9_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_250f28f7f8c9_4.term = .yes ∧
  r.description check_250f28f7f8c9_4.meaning = .yes
theorem rule_250f28f7f8c9_4 (r : Review) (h : included_250f28f7f8c9_4 r) :
    assess check_250f28f7f8c9_4 r = .conflict ↔ r.usage check_250f28f7f8c9_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_250f28f7f8c9_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_250f28f7f8c9_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第七条（节选）　水文事业发展规划主要包括水文事业发展目标、水文站网建设、水文监测和情报预报设施建设、水文信息网络和业务系统建设以及保障措施等内容。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fdf66984b7a3_7 : Rule := ⟨"水文事业发展规划", "水文事业发展目标、水文站网建设、水文监测和情报预报设施建设、水文信息网络和业务系统建设以及保障措施等内容"⟩
def included_fdf66984b7a3_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fdf66984b7a3_7.term = .yes ∧
  r.description check_fdf66984b7a3_7.meaning = .yes
theorem rule_fdf66984b7a3_7 (r : Review) (h : included_fdf66984b7a3_7 r) :
    assess check_fdf66984b7a3_7 r = .conflict ↔ r.usage check_fdf66984b7a3_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fdf66984b7a3_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fdf66984b7a3_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二条（节选）　科协是科学技术工作者的群众组织，是中国共产党领导的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_574836463789_2 : Rule := ⟨"科学技术工作者的群众组织", "科协"⟩
def included_574836463789_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_574836463789_2.term = .yes ∧
  r.description check_574836463789_2.meaning = .yes
theorem rule_574836463789_2 (r : Review) (h : included_574836463789_2 r) :
    assess check_574836463789_2 r = .conflict ↔ r.usage check_574836463789_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_574836463789_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_574836463789_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三条（节选）　县级以上红十字会是中国共产党领导下的群团组织，是从事人道主义工作的社会救助团体，是党和政府在人道领域的助手和联系群众的桥梁纽带。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bdbe34b4f9a2_3 : Rule := ⟨"中国共产党领导下的群团组织", "县级以上红十字会"⟩
def included_bdbe34b4f9a2_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bdbe34b4f9a2_3.term = .yes ∧
  r.description check_bdbe34b4f9a2_3.meaning = .yes
theorem rule_bdbe34b4f9a2_3 (r : Review) (h : included_bdbe34b4f9a2_3 r) :
    assess check_bdbe34b4f9a2_3 r = .conflict ↔ r.usage check_bdbe34b4f9a2_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bdbe34b4f9a2_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bdbe34b4f9a2_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第三十八条（节选）　货运站（场）经营包括运输货物的货运仓储、保管、配载、理货、货运代理、信息服务、搬运装卸等。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_116a26f32e0c_38 : Rule := ⟨"货运站（场）经营", "运输货物的货运仓储、保管、配载、理货、货运代理、信息服务、搬运装卸等"⟩
def included_116a26f32e0c_38 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_116a26f32e0c_38.term = .yes ∧
  r.description check_116a26f32e0c_38.meaning = .yes
theorem rule_116a26f32e0c_38 (r : Review) (h : included_116a26f32e0c_38 r) :
    assess check_116a26f32e0c_38 r = .conflict ↔ r.usage check_116a26f32e0c_38.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_116a26f32e0c_38 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_116a26f32e0c_38 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
