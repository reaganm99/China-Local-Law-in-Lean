import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第七条（节选）　在噪声敏感建筑物集中区域内，不得从事金属切割、石材和木材加工等易产生噪声污染的商业经营活动。
直接禁止行为
-/
def check_f9203c805ef7_7 : Rule := ⟨.direct, "在噪声敏感建筑物集中区域内，", "", "从事金属切割、石材和木材加工等易产生噪声污染的商业经营活动"⟩
theorem rule_f9203c805ef7_7 (e : Evidence) :
    review check_f9203c805ef7_7 e = .conflict ↔ conflictFacts check_f9203c805ef7_7 e :=
  conflict_iff check_f9203c805ef7_7 e
example : tests check_f9203c805ef7_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十一条（节选）　在通风廊道上不得建设不符合规划控制高度的建筑群及其他影响大气扩散条件的建设项目。
直接禁止行为
-/
def check_ded606e038a1_11 : Rule := ⟨.direct, "在通风廊道上", "", "建设不符合规划控制高度的建筑群及其他影响大气扩散条件的建设项目"⟩
theorem rule_ded606e038a1_11 (e : Evidence) :
    review check_ded606e038a1_11 e = .conflict ↔ conflictFacts check_ded606e038a1_11 e :=
  conflict_iff check_ded606e038a1_11 e
example : tests check_ded606e038a1_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十六条（节选）　大气环境质量监测站（点）周边单位和居民不得妨碍和干扰大气环境质量监测站（点）的设置、建设和运行。
直接禁止行为
-/
def check_ded606e038a1_16 : Rule := ⟨.direct, "大气环境质量监测站（点）周边单位和居民", "", "妨碍和干扰大气环境质量监测站（点）的设置、建设和运行"⟩
theorem rule_ded606e038a1_16 (e : Evidence) :
    review check_ded606e038a1_16 e = .conflict ↔ conflictFacts check_ded606e038a1_16 e :=
  conflict_iff check_ded606e038a1_16 e
example : tests check_ded606e038a1_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四十九条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_ded606e038a1_49 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_ded606e038a1_49 (e : Evidence) :
    review check_ded606e038a1_49 e = .conflict ↔ conflictFacts check_ded606e038a1_49 e :=
  conflict_iff check_ded606e038a1_49 e
example : tests check_ded606e038a1_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第十四条（节选）　禁止冒用他人名义或者雇佣他人献血。
直接禁止行为
-/
def check_cffd34ff9a46_14 : Rule := ⟨.direct, "", "", "冒用他人名义或者雇佣他人献血"⟩
theorem rule_cffd34ff9a46_14 (e : Evidence) :
    review check_cffd34ff9a46_14 e = .conflict ↔ conflictFacts check_cffd34ff9a46_14 e :=
  conflict_iff check_cffd34ff9a46_14 e
example : tests check_cffd34ff9a46_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第八条（节选）　电动车销售者不得向消费者作虚假宣传。
直接禁止行为
-/
def check_c4522fdc9e03_8 : Rule := ⟨.direct, "电动车销售者", "", "向消费者作虚假宣传"⟩
theorem rule_c4522fdc9e03_8 (e : Evidence) :
    review check_c4522fdc9e03_8 e = .conflict ↔ conflictFacts check_c4522fdc9e03_8 e :=
  conflict_iff check_c4522fdc9e03_8 e
example : tests check_c4522fdc9e03_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第六条（节选）　任何单位、组织和个人不得损害防沙治沙者的合法权益。
直接禁止行为
-/
def check_39c0eee88c4c_6 : Rule := ⟨.direct, "任何单位、组织和个人", "", "损害防沙治沙者的合法权益"⟩
theorem rule_39c0eee88c4c_6 (e : Evidence) :
    review check_39c0eee88c4c_6 e = .conflict ↔ conflictFacts check_39c0eee88c4c_6 e :=
  conflict_iff check_39c0eee88c4c_6 e
example : tests check_39c0eee88c4c_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
