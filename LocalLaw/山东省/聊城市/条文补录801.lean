import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第四条（节选）　公安、人民银行、银保监、地方金融监管等部门按照各自职责，做好预付卡监督管理相关工作。
职责分工事项
-/
def check_e7de2534f5a9_4 : Rule := ⟨.allocated, "公安、人民银行、银保监、地方金融监管等部门", "做好预付卡监督管理相关工作"⟩
theorem rule_e7de2534f5a9_4 (x : Record) :
    assess check_e7de2534f5a9_4 x = .missing ↔
      x.inScope check_e7de2534f5a9_4.office check_e7de2534f5a9_4.matter = .yes ∧
      allocation check_e7de2534f5a9_4 x = .yes ∧ x.performed check_e7de2534f5a9_4.office check_e7de2534f5a9_4.matter = .no :=
  missing_iff _ _
example : tests check_e7de2534f5a9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第四条（节选）　城市绿化主管部门负责城镇开发边界以内古树名木以及古树后备资源的保护管理。
直接负责事项
-/
def check_2933b2590f2b_4 : Rule := ⟨.direct, "城市绿化主管部门", "城镇开发边界以内古树名木以及古树后备资源的保护管理"⟩
theorem rule_2933b2590f2b_4 (x : Record) :
    assess check_2933b2590f2b_4 x = .missing ↔
      x.inScope check_2933b2590f2b_4.office check_2933b2590f2b_4.matter = .yes ∧
      allocation check_2933b2590f2b_4 x = .yes ∧ x.performed check_2933b2590f2b_4.office check_2933b2590f2b_4.matter = .no :=
  missing_iff _ _
example : tests check_2933b2590f2b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第四条（节选）　市、县（市、区）网格化服务管理机构负责组织、指导、监督、协调本辖区的网格化服务管理工作。
直接负责事项
-/
def check_2e5a840703cc_4 : Rule := ⟨.direct, "市、县（市、区）网格化服务管理机构", "组织、指导、监督、协调本辖区的网格化服务管理工作"⟩
theorem rule_2e5a840703cc_4 (x : Record) :
    assess check_2e5a840703cc_4 x = .missing ↔
      x.inScope check_2e5a840703cc_4.office check_2e5a840703cc_4.matter = .yes ∧
      allocation check_2e5a840703cc_4 x = .yes ∧ x.performed check_2e5a840703cc_4.office check_2e5a840703cc_4.matter = .no :=
  missing_iff _ _
example : tests check_2e5a840703cc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十九条（节选）　各有关部门应当根据各自职责，依法落实禁燃区内高污染燃料生产、运输、销售、燃用等环节的监管工作。
职责分工事项
-/
def check_f51297b3b9c9_19 : Rule := ⟨.allocated, "各有关部门", "依法落实禁燃区内高污染燃料生产、运输、销售、燃用等环节的监管工作"⟩
theorem rule_f51297b3b9c9_19 (x : Record) :
    assess check_f51297b3b9c9_19 x = .missing ↔
      x.inScope check_f51297b3b9c9_19.office check_f51297b3b9c9_19.matter = .yes ∧
      allocation check_f51297b3b9c9_19 x = .yes ∧ x.performed check_f51297b3b9c9_19.office check_f51297b3b9c9_19.matter = .no :=
  missing_iff _ _
example : tests check_f51297b3b9c9_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第五条（节选）　文化和旅游主管部门负责本行政区域内大运河文化遗产保护传承利用的统筹协调、组织实施和监督管理。
直接负责事项
-/
def check_3f97e241c666_5 : Rule := ⟨.direct, "文化和旅游主管部门", "本行政区域内大运河文化遗产保护传承利用的统筹协调、组织实施和监督管理"⟩
theorem rule_3f97e241c666_5 (x : Record) :
    assess check_3f97e241c666_5 x = .missing ↔
      x.inScope check_3f97e241c666_5.office check_3f97e241c666_5.matter = .yes ∧
      allocation check_3f97e241c666_5 x = .yes ∧ x.performed check_3f97e241c666_5.office check_3f97e241c666_5.matter = .no :=
  missing_iff _ _
example : tests check_3f97e241c666_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十一条（节选）　市、县（市、区）人民政府水行政主管部门负责对地下水实施监测。
直接负责事项
-/
def check_c05b328b2e02_41 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "对地下水实施监测"⟩
theorem rule_c05b328b2e02_41 (x : Record) :
    assess check_c05b328b2e02_41 x = .missing ↔
      x.inScope check_c05b328b2e02_41.office check_c05b328b2e02_41.matter = .yes ∧
      allocation check_c05b328b2e02_41 x = .yes ∧ x.performed check_c05b328b2e02_41.office check_c05b328b2e02_41.matter = .no :=
  missing_iff _ _
example : tests check_c05b328b2e02_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十六条（节选）　业主委员会负责催交专项维修资金。
直接负责事项
-/
def check_1d5ed61d42c6_56 : Rule := ⟨.direct, "业主委员会", "催交专项维修资金"⟩
theorem rule_1d5ed61d42c6_56 (x : Record) :
    assess check_1d5ed61d42c6_56 x = .missing ↔
      x.inScope check_1d5ed61d42c6_56.office check_1d5ed61d42c6_56.matter = .yes ∧
      allocation check_1d5ed61d42c6_56 x = .yes ∧ x.performed check_1d5ed61d42c6_56.office check_1d5ed61d42c6_56.matter = .no :=
  missing_iff _ _
example : tests check_1d5ed61d42c6_56 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市献血办法》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
原文节选
第三条（节选）　市、县(市、区)卫生健康行政部门负责本行政区域内献血工作的监督管理。
直接负责事项
-/
def check_420836ea8bfc_3 : Rule := ⟨.direct, "市、县(市、区)卫生健康行政部门", "本行政区域内献血工作的监督管理"⟩
theorem rule_420836ea8bfc_3 (x : Record) :
    assess check_420836ea8bfc_3 x = .missing ↔
      x.inScope check_420836ea8bfc_3.office check_420836ea8bfc_3.matter = .yes ∧
      allocation check_420836ea8bfc_3 x = .yes ∧ x.performed check_420836ea8bfc_3.office check_420836ea8bfc_3.matter = .no :=
  missing_iff _ _
example : tests check_420836ea8bfc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文节选
第四条（节选）　安全生产监督管理部门负责烟花爆竹生产、经营的安全生产监督管理工作。
直接负责事项
-/
def check_b47d31019182_4 : Rule := ⟨.direct, "安全生产监督管理部门", "烟花爆竹生产、经营的安全生产监督管理工作"⟩
theorem rule_b47d31019182_4 (x : Record) :
    assess check_b47d31019182_4 x = .missing ↔
      x.inScope check_b47d31019182_4.office check_b47d31019182_4.matter = .yes ∧
      allocation check_b47d31019182_4 x = .yes ∧ x.performed check_b47d31019182_4.office check_b47d31019182_4.matter = .no :=
  missing_iff _ _
example : tests check_b47d31019182_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六条（节选）　公安机关交通管理部门负责本行政区域内的道路交通安全管理工作和三轮车、四轮车非法客运经营的查处。
直接负责事项
-/
def check_c558358b5288_6 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内的道路交通安全管理工作和三轮车、四轮车非法客运经营的查处"⟩
theorem rule_c558358b5288_6 (x : Record) :
    assess check_c558358b5288_6 x = .missing ↔
      x.inScope check_c558358b5288_6.office check_c558358b5288_6.matter = .yes ∧
      allocation check_c558358b5288_6 x = .yes ∧ x.performed check_c558358b5288_6.office check_c558358b5288_6.matter = .no :=
  missing_iff _ _
example : tests check_c558358b5288_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
