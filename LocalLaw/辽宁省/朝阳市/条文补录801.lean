import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第五条（节选）　市、县人民政府农业农村主管部门负责协调、指导、监督、检查乡村清洁工作。
直接负责事项
-/
def check_2d3b9e49639d_5 : Rule := ⟨.direct, "市、县人民政府农业农村主管部门", "协调、指导、监督、检查乡村清洁工作"⟩
theorem rule_2d3b9e49639d_5 (x : Record) :
    assess check_2d3b9e49639d_5 x = .missing ↔
      x.inScope check_2d3b9e49639d_5.office check_2d3b9e49639d_5.matter = .yes ∧
      allocation check_2d3b9e49639d_5 x = .yes ∧ x.performed check_2d3b9e49639d_5.office check_2d3b9e49639d_5.matter = .no :=
  missing_iff _ _
example : tests check_2d3b9e49639d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第四条（节选）　市、县（市）区供热主管部门负责本行政区域内的供热监督管理工作。
直接负责事项
-/
def check_61d3247671f5_4 : Rule := ⟨.direct, "市、县（市）区供热主管部门", "本行政区域内的供热监督管理工作"⟩
theorem rule_61d3247671f5_4 (x : Record) :
    assess check_61d3247671f5_4 x = .missing ↔
      x.inScope check_61d3247671f5_4.office check_61d3247671f5_4.matter = .yes ∧
      allocation check_61d3247671f5_4 x = .yes ∧ x.performed check_61d3247671f5_4.office check_61d3247671f5_4.matter = .no :=
  missing_iff _ _
example : tests check_61d3247671f5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第三条（节选）　市住房和城乡建设行政主管部门负责全市房地产开发经营管理工作。
直接负责事项
-/
def check_40da93d32d88_3 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "全市房地产开发经营管理工作"⟩
theorem rule_40da93d32d88_3 (x : Record) :
    assess check_40da93d32d88_3 x = .missing ↔
      x.inScope check_40da93d32d88_3.office check_40da93d32d88_3.matter = .yes ∧
      allocation check_40da93d32d88_3 x = .yes ∧ x.performed check_40da93d32d88_3.office check_40da93d32d88_3.matter = .no :=
  missing_iff _ _
example : tests check_40da93d32d88_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第四条（节选）　市公安机关交通管理部门负责市人民政府所在地城市建成区内停车设施的日常监管和机动车停车秩序管理工作。
直接负责事项
-/
def check_5464e99e9e12_4 : Rule := ⟨.direct, "市公安机关交通管理部门", "市人民政府所在地城市建成区内停车设施的日常监管和机动车停车秩序管理工作"⟩
theorem rule_5464e99e9e12_4 (x : Record) :
    assess check_5464e99e9e12_4 x = .missing ↔
      x.inScope check_5464e99e9e12_4.office check_5464e99e9e12_4.matter = .yes ∧
      allocation check_5464e99e9e12_4 x = .yes ∧ x.performed check_5464e99e9e12_4.office check_5464e99e9e12_4.matter = .no :=
  missing_iff _ _
example : tests check_5464e99e9e12_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第五条（节选）　市行政综合执法部门负责本市中心城区的城市绿化违法查处工作。
直接负责事项
-/
def check_b64c880e607e_5 : Rule := ⟨.direct, "市行政综合执法部门", "本市中心城区的城市绿化违法查处工作"⟩
theorem rule_b64c880e607e_5 (x : Record) :
    assess check_b64c880e607e_5 x = .missing ↔
      x.inScope check_b64c880e607e_5.office check_b64c880e607e_5.matter = .yes ∧
      allocation check_b64c880e607e_5 x = .yes ∧ x.performed check_b64c880e607e_5.office check_b64c880e607e_5.matter = .no :=
  missing_iff _ _
example : tests check_b64c880e607e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第五条（节选）　市城市管理综合行政执法部门负责本市户外广告和招牌设置的日常监督管理工作。
直接负责事项
-/
def check_7f7d1a29a307_5 : Rule := ⟨.direct, "市城市管理综合行政执法部门", "本市户外广告和招牌设置的日常监督管理工作"⟩
theorem rule_7f7d1a29a307_5 (x : Record) :
    assess check_7f7d1a29a307_5 x = .missing ↔
      x.inScope check_7f7d1a29a307_5.office check_7f7d1a29a307_5.matter = .yes ∧
      allocation check_7f7d1a29a307_5 x = .yes ∧ x.performed check_7f7d1a29a307_5.office check_7f7d1a29a307_5.matter = .no :=
  missing_iff _ _
example : tests check_7f7d1a29a307_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第五条（节选）　市、县（市）区气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估以及人工影响天气、气候可行性论证等气象灾害防御的管理、服务和监督工作。
直接负责事项
-/
def check_5f9258328499_5 : Rule := ⟨.direct, "市、县（市）区气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估以及人工影响天气、气候可行性论证等气象灾害防御的管理、服务和监督工作"⟩
theorem rule_5f9258328499_5 (x : Record) :
    assess check_5f9258328499_5 x = .missing ↔
      x.inScope check_5f9258328499_5.office check_5f9258328499_5.matter = .yes ∧
      allocation check_5f9258328499_5 x = .yes ∧ x.performed check_5f9258328499_5.office check_5f9258328499_5.matter = .no :=
  missing_iff _ _
example : tests check_5f9258328499_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十七条（节选）　住房和城乡建设、城市管理行政执法部门应当按照各自职责定期组织检查农村住房安全及城市广告牌匾等防风情况；
职责分工事项
-/
def check_5f9258328499_17 : Rule := ⟨.allocated, "住房和城乡建设、城市管理行政执法部门", "定期组织检查农村住房安全及城市广告牌匾等防风情况"⟩
theorem rule_5f9258328499_17 (x : Record) :
    assess check_5f9258328499_17 x = .missing ↔
      x.inScope check_5f9258328499_17.office check_5f9258328499_17.matter = .yes ∧
      allocation check_5f9258328499_17 x = .yes ∧ x.performed check_5f9258328499_17.office check_5f9258328499_17.matter = .no :=
  missing_iff _ _
example : tests check_5f9258328499_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第五条（节选）　市、县人民政府自然资源主管部门负责对本行政区域内矿山生态修复实施统筹协调和监督管理。
直接负责事项
-/
def check_727bdd820ceb_5 : Rule := ⟨.direct, "市、县人民政府自然资源主管部门", "对本行政区域内矿山生态修复实施统筹协调和监督管理"⟩
theorem rule_727bdd820ceb_5 (x : Record) :
    assess check_727bdd820ceb_5 x = .missing ↔
      x.inScope check_727bdd820ceb_5.office check_727bdd820ceb_5.matter = .yes ∧
      allocation check_727bdd820ceb_5 x = .yes ∧ x.performed check_727bdd820ceb_5.office check_727bdd820ceb_5.matter = .no :=
  missing_iff _ _
example : tests check_727bdd820ceb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
