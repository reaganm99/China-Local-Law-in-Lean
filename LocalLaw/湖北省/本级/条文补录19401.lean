import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十一条（节选）　公共法律服务平台包括县级以上人民政府设置的公共法律服务中心，乡镇人民政府、街道办事处设置的公共法律服务工作站，村（居）民委员会设置的公共法律服务工作室等实体平台和公共法律服务热线平台以及网络平台。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bd33d7233293_11 : Rule := ⟨"公共法律服务平台", "县级以上人民政府设置的公共法律服务中心，乡镇人民政府、街道办事处设置的公共法律服务工作站，村（居）民委员会设置的公共法律服务工作室等实体平台和公共法律服务热线平台以及网络平台"⟩
def included_bd33d7233293_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bd33d7233293_11.term = .yes ∧
  r.description check_bd33d7233293_11.meaning = .yes
theorem rule_bd33d7233293_11 (r : Review) (h : included_bd33d7233293_11 r) :
    assess check_bd33d7233293_11 r = .conflict ↔ r.usage check_bd33d7233293_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bd33d7233293_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bd33d7233293_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第二条（节选）　农民专业合作社是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
条内完整释义与用语一致性
-/
def check_a62a4bae143c_2 : Rule :=
  ⟨"农民专业合作社", "在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织"⟩
theorem rule_a62a4bae143c_2 (e : Review) :
    assess check_a62a4bae143c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a62a4bae143c_2.term = .yes ∧
      ((e.description check_a62a4bae143c_2.meaning = .yes ∧ e.usage check_a62a4bae143c_2.term = .no) ∨
       (e.description check_a62a4bae143c_2.meaning = .no ∧ e.usage check_a62a4bae143c_2.term = .yes)) :=
  conflict_iff check_a62a4bae143c_2 e
example : tests check_a62a4bae143c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二条（节选）　本办法规定保护的野生动物，是指珍贵、濒危的陆生、水生野生动物和有重要生态、科学、社会价值的陆生野生动物。
条内完整释义与用语一致性
-/
def check_5354f9d80627_2 : Rule :=
  ⟨"本办法规定保护的野生动物", "珍贵、濒危的陆生、水生野生动物和有重要生态、科学、社会价值的陆生野生动物"⟩
theorem rule_5354f9d80627_2 (e : Review) :
    assess check_5354f9d80627_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5354f9d80627_2.term = .yes ∧
      ((e.description check_5354f9d80627_2.meaning = .yes ∧ e.usage check_5354f9d80627_2.term = .no) ∨
       (e.description check_5354f9d80627_2.meaning = .no ∧ e.usage check_5354f9d80627_2.term = .yes)) :=
  conflict_iff check_5354f9d80627_2 e
example : tests check_5354f9d80627_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十八条（节选）　本条例所称基层工会，包括乡镇（街道）工会、开发区（产业园区）工会、村（社区）工会，区域性、行业性工会联合会和用人单位工会等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_72726385ed4a_38 : Rule := ⟨"基层工会", "乡镇（街道）工会、开发区（产业园区）工会、村（社区）工会，区域性、行业性工会联合会和用人单位工会等"⟩
def included_72726385ed4a_38 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_72726385ed4a_38.term = .yes ∧
  r.description check_72726385ed4a_38.meaning = .yes
theorem rule_72726385ed4a_38 (r : Review) (h : included_72726385ed4a_38 r) :
    assess check_72726385ed4a_38 r = .conflict ↔ r.usage check_72726385ed4a_38.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_72726385ed4a_38 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_72726385ed4a_38 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十三条（节选）　慈善服务包括以扶老、助残、恤病、济困、救灾等形式对困难群体和个人的帮助，以及对教育、科学、文化、卫生、体育、环境保护等事业发展的促进等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_43035e93b678_23 : Rule := ⟨"慈善服务", "以扶老、助残、恤病、济困、救灾等形式对困难群体和个人的帮助，以及对教育、科学、文化、卫生、体育、环境保护等事业发展的促进等"⟩
def included_43035e93b678_23 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_43035e93b678_23.term = .yes ∧
  r.description check_43035e93b678_23.meaning = .yes
theorem rule_43035e93b678_23 (r : Review) (h : included_43035e93b678_23 r) :
    assess check_43035e93b678_23 r = .conflict ↔ r.usage check_43035e93b678_23.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_43035e93b678_23 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_43035e93b678_23 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二条（节选）　本条例所称林地，包括郁闭度零点二以上的乔木林地以及竹林地、灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地和县级以上人民政府规划的宜林地。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c5379a1fe1a7_2 : Rule := ⟨"林地", "郁闭度零点二以上的乔木林地以及竹林地、灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地和县级以上人民政府规划的宜林地"⟩
def included_c5379a1fe1a7_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c5379a1fe1a7_2.term = .yes ∧
  r.description check_c5379a1fe1a7_2.meaning = .yes
theorem rule_c5379a1fe1a7_2 (r : Review) (h : included_c5379a1fe1a7_2 r) :
    assess check_c5379a1fe1a7_2 r = .conflict ↔ r.usage check_c5379a1fe1a7_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c5379a1fe1a7_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c5379a1fe1a7_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第三十一条（节选）　系留气球，是指系留于地面物体上、直径大于1.8米或者体积容量大于3.2立方米、轻于空气的充气物体。
条内完整释义与用语一致性
-/
def check_d4fdb04e05a8_31 : Rule :=
  ⟨"系留气球", "系留于地面物体上、直径大于1.8米或者体积容量大于3.2立方米、轻于空气的充气物体"⟩
theorem rule_d4fdb04e05a8_31 (e : Review) :
    assess check_d4fdb04e05a8_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4fdb04e05a8_31.term = .yes ∧
      ((e.description check_d4fdb04e05a8_31.meaning = .yes ∧ e.usage check_d4fdb04e05a8_31.term = .no) ∨
       (e.description check_d4fdb04e05a8_31.meaning = .no ∧ e.usage check_d4fdb04e05a8_31.term = .yes)) :=
  conflict_iff check_d4fdb04e05a8_31 e
example : tests check_d4fdb04e05a8_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第四十六条（节选）　本条例所称采砂机具，包括挖掘机械、吊杆机械、分离机械等与采运砂石相关的机械和工具。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4eae8bf072a2_46 : Rule := ⟨"采砂机具", "挖掘机械、吊杆机械、分离机械等与采运砂石相关的机械和工具"⟩
def included_4eae8bf072a2_46 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4eae8bf072a2_46.term = .yes ∧
  r.description check_4eae8bf072a2_46.meaning = .yes
theorem rule_4eae8bf072a2_46 (r : Review) (h : included_4eae8bf072a2_46 r) :
    assess check_4eae8bf072a2_46 r = .conflict ↔ r.usage check_4eae8bf072a2_46.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4eae8bf072a2_46 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4eae8bf072a2_46 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
