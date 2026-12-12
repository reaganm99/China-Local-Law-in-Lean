import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第四条（节选）　市、县级住房城乡建设、发展改革、公安、自然资源、生态环境、交通运输、水利、市场监督管理、林业等部门在各自的职责范围内，做好建筑垃圾有关管理工作。
职责分工事项
-/
def check_7f7b2673f39b_4 : Rule := ⟨.allocated, "市、县级住房城乡建设、发展改革、公安、自然资源、生态环境、交通运输、水利、市场监督管理、林业等部门", "做好建筑垃圾有关管理工作"⟩
theorem rule_7f7b2673f39b_4 (x : Record) :
    assess check_7f7b2673f39b_4 x = .missing ↔
      x.inScope check_7f7b2673f39b_4.office check_7f7b2673f39b_4.matter = .yes ∧
      allocation check_7f7b2673f39b_4 x = .yes ∧ x.performed check_7f7b2673f39b_4.office check_7f7b2673f39b_4.matter = .no :=
  missing_iff _ _
example : tests check_7f7b2673f39b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第六条（节选）　市、县级人民政府文化和旅游主管部门负责壮族天琴艺术传承发展工作。
直接负责事项
-/
def check_5f4d92354701_6 : Rule := ⟨.direct, "市、县级人民政府文化和旅游主管部门", "壮族天琴艺术传承发展工作"⟩
theorem rule_5f4d92354701_6 (x : Record) :
    assess check_5f4d92354701_6 x = .missing ↔
      x.inScope check_5f4d92354701_6.office check_5f4d92354701_6.matter = .yes ∧
      allocation check_5f4d92354701_6 x = .yes ∧ x.performed check_5f4d92354701_6.office check_5f4d92354701_6.matter = .no :=
  missing_iff _ _
example : tests check_5f4d92354701_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第五十九条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编工作。
直接负责事项
-/
def check_95b01c94bf01_59 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编工作"⟩
theorem rule_95b01c94bf01_59 (x : Record) :
    assess check_95b01c94bf01_59 x = .missing ↔
      x.inScope check_95b01c94bf01_59.office check_95b01c94bf01_59.matter = .yes ∧
      allocation check_95b01c94bf01_59 x = .yes ∧ x.performed check_95b01c94bf01_59.office check_95b01c94bf01_59.matter = .no :=
  missing_iff _ _
example : tests check_95b01c94bf01_59 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文节选
第三条（节选）　生态环境、市场监督管理、公安、自然资源、住房城乡建设等部门应当在各自的职责范围内负责与露天烧烤经营活动有关的监督管理工作。
职责分工事项
-/
def check_f55dc3b3a093_3 : Rule := ⟨.allocated, "生态环境、市场监督管理、公安、自然资源、住房城乡建设等部门", "负责与露天烧烤经营活动有关的监督管理工作"⟩
theorem rule_f55dc3b3a093_3 (x : Record) :
    assess check_f55dc3b3a093_3 x = .missing ↔
      x.inScope check_f55dc3b3a093_3.office check_f55dc3b3a093_3.matter = .yes ∧
      allocation check_f55dc3b3a093_3 x = .yes ∧ x.performed check_f55dc3b3a093_3.office check_f55dc3b3a093_3.matter = .no :=
  missing_iff _ _
example : tests check_f55dc3b3a093_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第五条（节选）　市公安、民政、自然资源、生态环境、应急、城乡执法等部门按照各自职责，做好龙峡山保护工作。
职责分工事项
-/
def check_775a4520fdea_5 : Rule := ⟨.allocated, "市公安、民政、自然资源、生态环境、应急、城乡执法等部门", "做好龙峡山保护工作"⟩
theorem rule_775a4520fdea_5 (x : Record) :
    assess check_775a4520fdea_5 x = .missing ↔
      x.inScope check_775a4520fdea_5.office check_775a4520fdea_5.matter = .yes ∧
      allocation check_775a4520fdea_5 x = .yes ∧ x.performed check_775a4520fdea_5.office check_775a4520fdea_5.matter = .no :=
  missing_iff _ _
example : tests check_775a4520fdea_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
