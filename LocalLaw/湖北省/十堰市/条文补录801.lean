import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五条（节选）　发展改革、公安、民政、自然资源和规划、城乡建设、应急管理、市场监管、城管执法、消防救援等部门应当按照各自职责，做好物业服务监督管理相关工作。
职责分工事项
-/
def check_2c1429b4073b_5 : Rule := ⟨.allocated, "发展改革、公安、民政、自然资源和规划、城乡建设、应急管理、市场监管、城管执法、消防救援等部门", "做好物业服务监督管理相关工作"⟩
theorem rule_2c1429b4073b_5 (x : Record) :
    assess check_2c1429b4073b_5 x = .missing ↔
      x.inScope check_2c1429b4073b_5.office check_2c1429b4073b_5.matter = .yes ∧
      allocation check_2c1429b4073b_5 x = .yes ∧ x.performed check_2c1429b4073b_5.office check_2c1429b4073b_5.matter = .no :=
  missing_iff _ _
example : tests check_2c1429b4073b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第六条（节选）　农业农村主管部门负责农业投入品科学使用、废弃物资源化利用、清洁生产推广等农业面源污染防治工作。
直接负责事项
-/
def check_2fa121d39c19_6 : Rule := ⟨.direct, "农业农村主管部门", "农业投入品科学使用、废弃物资源化利用、清洁生产推广等农业面源污染防治工作"⟩
theorem rule_2fa121d39c19_6 (x : Record) :
    assess check_2fa121d39c19_6 x = .missing ↔
      x.inScope check_2fa121d39c19_6.office check_2fa121d39c19_6.matter = .yes ∧
      allocation check_2fa121d39c19_6 x = .yes ∧ x.performed check_2fa121d39c19_6.office check_2fa121d39c19_6.matter = .no :=
  missing_iff _ _
example : tests check_2fa121d39c19_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第六条（节选）　自然资源主管部门负责恐龙地质遗迹保护的管理和监督检查。
直接负责事项
-/
def check_3641c42cccde_6 : Rule := ⟨.direct, "自然资源主管部门", "恐龙地质遗迹保护的管理和监督检查"⟩
theorem rule_3641c42cccde_6 (x : Record) :
    assess check_3641c42cccde_6 x = .missing ↔
      x.inScope check_3641c42cccde_6.office check_3641c42cccde_6.matter = .yes ∧
      allocation check_3641c42cccde_6 x = .yes ∧ x.performed check_3641c42cccde_6.office check_3641c42cccde_6.matter = .no :=
  missing_iff _ _
example : tests check_3641c42cccde_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第五条（节选）　市场监督管理主管部门负责户外广告和招牌发布内容的监督管理。
直接负责事项
-/
def check_cc817380cd62_5 : Rule := ⟨.direct, "市场监督管理主管部门", "户外广告和招牌发布内容的监督管理"⟩
theorem rule_cc817380cd62_5 (x : Record) :
    assess check_cc817380cd62_5 x = .missing ↔
      x.inScope check_cc817380cd62_5.office check_cc817380cd62_5.matter = .yes ∧
      allocation check_cc817380cd62_5 x = .yes ∧ x.performed check_cc817380cd62_5.office check_cc817380cd62_5.matter = .no :=
  missing_iff _ _
example : tests check_cc817380cd62_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第八条（节选）　自然资源主管部门负责矿产资源开发、矿区生态修复、国有储备土地的扬尘污染防治监督管理工作。
直接负责事项
-/
def check_9ac9a2dbc9d8_8 : Rule := ⟨.direct, "自然资源主管部门", "矿产资源开发、矿区生态修复、国有储备土地的扬尘污染防治监督管理工作"⟩
theorem rule_9ac9a2dbc9d8_8 (x : Record) :
    assess check_9ac9a2dbc9d8_8 x = .missing ↔
      x.inScope check_9ac9a2dbc9d8_8.office check_9ac9a2dbc9d8_8.matter = .yes ∧
      allocation check_9ac9a2dbc9d8_8 x = .yes ∧ x.performed check_9ac9a2dbc9d8_8.office check_9ac9a2dbc9d8_8.matter = .no :=
  missing_iff _ _
example : tests check_9ac9a2dbc9d8_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第五条（节选）　发展和改革、经济和信息化、财政、农业农村、市场监督管理等有关主管部门按照各自职责，共同做好绿松石资源保护、利用与监管工作。
职责分工事项
-/
def check_b0528f446874_5 : Rule := ⟨.allocated, "发展和改革、经济和信息化、财政、农业农村、市场监督管理等有关主管部门", "共同做好绿松石资源保护、利用与监管工作"⟩
theorem rule_b0528f446874_5 (x : Record) :
    assess check_b0528f446874_5 x = .missing ↔
      x.inScope check_b0528f446874_5.office check_b0528f446874_5.matter = .yes ∧
      allocation check_b0528f446874_5 x = .yes ∧ x.performed check_b0528f446874_5.office check_b0528f446874_5.matter = .no :=
  missing_iff _ _
example : tests check_b0528f446874_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
