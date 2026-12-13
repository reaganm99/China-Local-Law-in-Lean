import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十四条（节选）　居住小区、公共设施、商业设施等具有室外公共空间的建设项目，在修建性详细规划审定后，应当委托具有相应资质的设计单位编制景观规划设计，经城乡规划行政主管部门审定后实施。
事项发生阶段核对
-/
def check_50564963874a_14 : Rule :=
  ⟨"居住小区、公共设施、商业设施等具有室外公共空间的建设项目，在修建性详细规划审定", .after, "", .duty, "委托具有相应资质的设计单位编制景观规划设计，经城乡规划行政主管部门审定后实施"⟩
theorem rule_50564963874a_14 (e : Evidence) :
    (review check_50564963874a_14 e = .missing ∨ review check_50564963874a_14 e = .prohibited) ↔
    conflict check_50564963874a_14 e := conflict_iff check_50564963874a_14 e
example : tests check_50564963874a_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四十九条（节选）　县（市）城乡规划行政主管部门违反《中华人民共和国城乡规划法》及本条例作出行政许可的，市城乡规划行政主管部门有权责令其撤销或者直接撤销该行政许可。
条件与规范方向核对
-/
def check_50564963874a_49 : Rule :=
  ⟨"县（市）城乡规划行政主管部门违反《中华人民共和国城乡规划法》及本条例作出行政许可", .condition, "市城乡规划行政主管部门", .right, "责令其撤销或者直接撤销该行政许可"⟩
theorem rule_50564963874a_49 (e : Evidence) :
    (review check_50564963874a_49 e = .missing ∨ review check_50564963874a_49 e = .prohibited) ↔
    conflict check_50564963874a_49 e := conflict_iff check_50564963874a_49 e
example : tests check_50564963874a_49 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第二十条（节选）　因建设需要拆除环境卫生设施的，建设单位应当事先提出拆迁方案，经县（市）、区市容环境卫生行政主管部门批准后实施。
条件与规范方向核对
-/
def check_6677b34f8a8a_20 : Rule :=
  ⟨"因建设需要拆除环境卫生设施", .condition, "建设单位", .duty, "事先提出拆迁方案，经县（市）、区市容环境卫生行政主管部门批准后实施"⟩
theorem rule_6677b34f8a8a_20 (e : Evidence) :
    (review check_6677b34f8a8a_20 e = .missing ∨ review check_6677b34f8a8a_20 e = .prohibited) ↔
    conflict check_6677b34f8a8a_20 e := conflict_iff check_6677b34f8a8a_20 e
example : tests check_6677b34f8a8a_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十条（节选）　因特殊情况，需将遗体运往异地火化的，应当由死亡者居所地县级以上民政部门批准后办理运送手续。
条件与规范方向核对
-/
def check_4c6156388635_10 : Rule :=
  ⟨"因特殊情况，需将遗体运往异地火化", .condition, "", .duty, "由死亡者居所地县级以上民政部门批准后办理运送手续"⟩
theorem rule_4c6156388635_10 (e : Evidence) :
    (review check_4c6156388635_10 e = .missing ∨ review check_4c6156388635_10 e = .prohibited) ↔
    conflict check_4c6156388635_10 e := conflict_iff check_4c6156388635_10 e
example : tests check_4c6156388635_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
