import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十一条（节选）　尚未划定为历史文化街区的旧广场、旧厂区、旧车站、旧校园、古驿道、历史景观等地区，能够真实体现某一特定历史时期传统风貌和民族、地方特色，具有重要历史文化价值，具备一定规模物质载体的，市人民政府可以按照国家和省的有关规定划定为历史地段。
条件与规范方向核对
-/
def check_c36883064121_21 : Rule :=
  ⟨"尚未划定为历史文化街区的旧广场、旧厂区、旧车站、旧校园、古驿道、历史景观等地区，能够真实体现某一特定历史时期传统风貌和民族、地方特色，具有重要历史文化价值，具备一定规模物质载体", .condition, "市人民政府", .option, "按照国家和省的有关规定划定为历史地段"⟩
theorem rule_c36883064121_21 (e : Evidence) :
    (review check_c36883064121_21 e = .missing ∨ review check_c36883064121_21 e = .prohibited) ↔
    conflict check_c36883064121_21 e := conflict_iff check_c36883064121_21 e
example : tests check_c36883064121_21 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十三条（节选）　其它省、市工艺美术人才在本市创办企业或者建立个人工作室的，政府有关部门应当为其提供方便，做好服务工作。
条件与规范方向核对
-/
def check_bf899bf67042_13 : Rule :=
  ⟨"其它省、市工艺美术人才在本市创办企业或者建立个人工作室", .condition, "政府有关部门", .duty, "为其提供方便，做好服务工作"⟩
theorem rule_bf899bf67042_13 (e : Evidence) :
    (review check_bf899bf67042_13 e = .missing ∨ review check_bf899bf67042_13 e = .prohibited) ↔
    conflict check_bf899bf67042_13 e := conflict_iff check_bf899bf67042_13 e
example : tests check_bf899bf67042_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
