import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二十四条（节选）　经营性停车场工作人员未佩戴统一服务标识、不按规定出具税务部门监制的发票，或者超过政府价格主管部门核定的标准收取停车费的，机动车驾驶人有权拒付停车费。
条件与规范方向核对
-/
def check_7ffe1730425c_24 : Rule :=
  ⟨"经营性停车场工作人员未佩戴统一服务标识、不按规定出具税务部门监制的发票，或者超过政府价格主管部门核定的标准收取停车费", .condition, "机动车驾驶人", .right, "拒付停车费"⟩
theorem rule_7ffe1730425c_24 (e : Evidence) :
    (review check_7ffe1730425c_24 e = .missing ∨ review check_7ffe1730425c_24 e = .prohibited) ↔
    conflict check_7ffe1730425c_24 e := conflict_iff check_7ffe1730425c_24 e
example : tests check_7ffe1730425c_24 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十五条（节选）　对传统地名已消失但城市道路、街道、桥梁、堤坝、建筑物、构筑物等还存在的，蔚县民政主管部门应当会同县自然资源和规划、文物主管部门，组织专家论证、征求公众意见后按法定程序对传统地名予以变更恢复。
条件与规范方向核对
-/
def check_87f7cfd59687_25 : Rule :=
  ⟨"对传统地名已消失但城市道路、街道、桥梁、堤坝、建筑物、构筑物等还存在", .condition, "蔚县民政主管部门", .duty, "会同县自然资源和规划、文物主管部门，组织专家论证、征求公众意见后按法定程序对传统地名予以变更恢复"⟩
theorem rule_87f7cfd59687_25 (e : Evidence) :
    (review check_87f7cfd59687_25 e = .missing ∨ review check_87f7cfd59687_25 e = .prohibited) ↔
    conflict check_87f7cfd59687_25 e := conflict_iff check_87f7cfd59687_25 e
example : tests check_87f7cfd59687_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
