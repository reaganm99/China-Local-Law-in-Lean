import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第二条（节选）　专门委员会是市人民代表大会的常设机构，受市人民代表大会领导；
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_67e45eb19923_2 : Rule := ⟨"市人民代表大会的常设机构", "专门委员会"⟩
def included_67e45eb19923_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_67e45eb19923_2.term = .yes ∧
  r.description check_67e45eb19923_2.meaning = .yes
theorem rule_67e45eb19923_2 (r : Review) (h : included_67e45eb19923_2 r) :
    assess check_67e45eb19923_2 r = .conflict ↔ r.usage check_67e45eb19923_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_67e45eb19923_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_67e45eb19923_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第三条（节选）　本规定所称的从事电子商务的企业，包括在互联网上建立电子商务应用服务平台（以下简称电子商务平台）的企业、在电子商务平台内从事经营活动的企业、在互联网上建立网站销售商品或者提供服务的企业以及其他通过互联网从事经营活动的企业。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_22cbefb63cac_3 : Rule := ⟨"本规定所称的从事电子商务的企业", "在互联网上建立电子商务应用服务平台（以下简称电子商务平台）的企业、在电子商务平台内从事经营活动的企业、在互联网上建立网站销售商品或者提供服务的企业以及其他通过互联网从事经营活动的企业"⟩
def included_22cbefb63cac_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_22cbefb63cac_3.term = .yes ∧
  r.description check_22cbefb63cac_3.meaning = .yes
theorem rule_22cbefb63cac_3 (r : Review) (h : included_22cbefb63cac_3 r) :
    assess check_22cbefb63cac_3 r = .conflict ↔ r.usage check_22cbefb63cac_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_22cbefb63cac_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_22cbefb63cac_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十八条（节选）　北向拓展带包括虹桥---长宁---嘉定---昆山---太仓---相城---苏州工业园区；
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_303415c401bf_68 : Rule := ⟨"北向拓展带", "虹桥---长宁---嘉定---昆山---太仓---相城---苏州工业园区"⟩
def included_303415c401bf_68 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_303415c401bf_68.term = .yes ∧
  r.description check_303415c401bf_68.meaning = .yes
theorem rule_303415c401bf_68 (r : Review) (h : included_303415c401bf_68 r) :
    assess check_303415c401bf_68 r = .conflict ↔ r.usage check_303415c401bf_68.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_303415c401bf_68 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_303415c401bf_68 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第二条（节选）　城市道路分为快速路、主干路、次干路和支路。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_228b198d9dc6_2 : Rule := ⟨"城市道路", "快速路、主干路、次干路和支路"⟩
def included_228b198d9dc6_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_228b198d9dc6_2.term = .yes ∧
  r.description check_228b198d9dc6_2.meaning = .yes
theorem rule_228b198d9dc6_2 (r : Review) (h : included_228b198d9dc6_2 r) :
    assess check_228b198d9dc6_2 r = .conflict ↔ r.usage check_228b198d9dc6_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_228b198d9dc6_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_228b198d9dc6_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三条（节选）　居民委员会是居民自我管理、自我教育、自我服务、自我监督的基层群众性自治组织，依法组织居民开展自治活动，依法协助政府及其派出机关开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_142b5a1330fc_3 : Rule := ⟨"居民自我管理、自我教育、自我服务、自我监督的基层群众性自治组织", "居民委员会"⟩
def included_142b5a1330fc_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_142b5a1330fc_3.term = .yes ∧
  r.description check_142b5a1330fc_3.meaning = .yes
theorem rule_142b5a1330fc_3 (r : Review) (h : included_142b5a1330fc_3 r) :
    assess check_142b5a1330fc_3 r = .conflict ↔ r.usage check_142b5a1330fc_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_142b5a1330fc_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_142b5a1330fc_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三条（节选）　工会是在中国共产党领导下职工自愿结合的工人阶级的群众组织，是党联系职工群众的桥梁和纽带，是国家政权的重要社会支柱，是职工合法权益的代表者和维护者。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_104aa92e6ec7_3 : Rule := ⟨"在中国共产党领导下职工自愿结合的工人阶级的群众组织", "工会"⟩
def included_104aa92e6ec7_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_104aa92e6ec7_3.term = .yes ∧
  r.description check_104aa92e6ec7_3.meaning = .yes
theorem rule_104aa92e6ec7_3 (r : Review) (h : included_104aa92e6ec7_3 r) :
    assess check_104aa92e6ec7_3 r = .conflict ↔ r.usage check_104aa92e6ec7_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_104aa92e6ec7_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_104aa92e6ec7_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第十五条（节选）　市人大常委会预算工作委员会是市人大常委会的工作机构，承担市人大常委会预算审查监督的日常工作，并协助市人大财经委员会办理预算初步审查的具体工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ac82bcee2ac5_15 : Rule := ⟨"市人大常委会的工作机构", "市人大常委会预算工作委员会"⟩
def included_ac82bcee2ac5_15 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ac82bcee2ac5_15.term = .yes ∧
  r.description check_ac82bcee2ac5_15.meaning = .yes
theorem rule_ac82bcee2ac5_15 (r : Review) (h : included_ac82bcee2ac5_15 r) :
    assess check_ac82bcee2ac5_15 r = .conflict ↔ r.usage check_ac82bcee2ac5_15.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ac82bcee2ac5_15 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ac82bcee2ac5_15 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十八条（节选）　建设工程的发包分为招标发包和直接发包。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0520e5e1d2ae_18 : Rule := ⟨"建设工程的发包", "招标发包和直接发包"⟩
def included_0520e5e1d2ae_18 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0520e5e1d2ae_18.term = .yes ∧
  r.description check_0520e5e1d2ae_18.meaning = .yes
theorem rule_0520e5e1d2ae_18 (r : Review) (h : included_0520e5e1d2ae_18 r) :
    assess check_0520e5e1d2ae_18 r = .conflict ↔ r.usage check_0520e5e1d2ae_18.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0520e5e1d2ae_18 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0520e5e1d2ae_18 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三条（节选）　本条例所称测绘活动，是指天文测量、大地测量、重力测量、界线测量、工程测量、地形测绘、地籍测绘、地下管线测绘、航道、海洋与滩涂测绘以及卫星测量、摄影与遥感测绘、数字化测绘等；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8babb139263a_3 : Rule := ⟨"本条例所称测绘活动", "天文测量、大地测量、重力测量、界线测量、工程测量、地形测绘、地籍测绘、地下管线测绘、航道、海洋与滩涂测绘以及卫星测量、摄影与遥感测绘、数字化测绘等"⟩
def included_8babb139263a_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8babb139263a_3.term = .yes ∧
  r.description check_8babb139263a_3.meaning = .yes
theorem rule_8babb139263a_3 (r : Review) (h : included_8babb139263a_3 r) :
    assess check_8babb139263a_3 r = .conflict ↔ r.usage check_8babb139263a_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8babb139263a_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8babb139263a_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第六条（节选）　企事业单位的工会是职工代表大会的工作机构，承担职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2e3e8cbd58a1_6 : Rule := ⟨"职工代表大会的工作机构", "企事业单位的工会"⟩
def included_2e3e8cbd58a1_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2e3e8cbd58a1_6.term = .yes ∧
  r.description check_2e3e8cbd58a1_6.meaning = .yes
theorem rule_2e3e8cbd58a1_6 (r : Review) (h : included_2e3e8cbd58a1_6 r) :
    assess check_2e3e8cbd58a1_6 r = .conflict ↔ r.usage check_2e3e8cbd58a1_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2e3e8cbd58a1_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2e3e8cbd58a1_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十条（节选）　理事会是会员（会员代表）大会的执行机构，按照章程的规定和会员（会员代表）大会的决议行使职权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3795c534d58a_20 : Rule := ⟨"会员（会员代表）大会的执行机构", "理事会"⟩
def included_3795c534d58a_20 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3795c534d58a_20.term = .yes ∧
  r.description check_3795c534d58a_20.meaning = .yes
theorem rule_3795c534d58a_20 (r : Review) (h : included_3795c534d58a_20 r) :
    assess check_3795c534d58a_20 r = .conflict ↔ r.usage check_3795c534d58a_20.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3795c534d58a_20 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3795c534d58a_20 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
