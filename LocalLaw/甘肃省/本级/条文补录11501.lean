import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十条（节选）　提案人提请省人民代表大会或者其常务委员会初次审议的法规案，除特殊情况外，应当在会议举行的三十日前提交法规草案、说明及有关资料。
义务分支的明文例外
-/
def check_32091514bb1a_40 : Rule :=
  ⟨"提案人提请省人民代表大会或者其常务委员会初次审议的法规案，除特殊情况外，应当在会议举行的三十日前提交法规草案、说明及有关资料。", "应当在会议举行的三十日前提交法规草案、说明及有关资料", "特殊情况", .duty⟩
theorem rule_32091514bb1a_40 (e : Evidence) :
    (review check_32091514bb1a_40 e = .setAside ↔ e.generalCase check_32091514bb1a_40.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_32091514bb1a_40.exception = .yes) ∧
    (e.generalCase check_32091514bb1a_40.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_32091514bb1a_40.exception = .no → review check_32091514bb1a_40 e = active check_32091514bb1a_40 e) :=
  ⟨exception_iff check_32091514bb1a_40 e, ordinary check_32091514bb1a_40 e⟩
example : tests check_32091514bb1a_40 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十九条（节选）　除有特殊要求的建筑材料、专用设备和工艺生产线等外，设计单位不得指定生产厂、供应商。
禁止分支的明文例外
-/
def check_87475d177329_19 : Rule :=
  ⟨"除有特殊要求的建筑材料、专用设备和工艺生产线等外，设计单位不得指定生产厂、供应商。", "设计单位不得指定生产厂、供应商", "有特殊要求的建筑材料、专用设备和工艺生产线等", .ban⟩
theorem rule_87475d177329_19 (e : Evidence) :
    (review check_87475d177329_19 e = .setAside ↔ e.generalCase check_87475d177329_19.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_87475d177329_19.exception = .yes) ∧
    (e.generalCase check_87475d177329_19.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_87475d177329_19.exception = .no → review check_87475d177329_19 e = active check_87475d177329_19 e) :=
  ⟨exception_iff check_87475d177329_19 e, ordinary check_87475d177329_19 e⟩
example : tests check_87475d177329_19 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十八条（节选）　受指派的律师事务所、基层法律服务所等法律服务机构或者其他社会组织应当与委托人签订委托代理协议，明确双方权利义务，但人民法院指定辩护的除外。
义务分支的明文例外
-/
def check_a6b504e9dcdb_18 : Rule :=
  ⟨"受指派的律师事务所、基层法律服务所等法律服务机构或者其他社会组织应当与委托人签订委托代理协议，明确双方权利义务，但人民法院指定辩护的除外。", "受指派的律师事务所、基层法律服务所等法律服务机构或者其他社会组织应当与委托人签订委托代理协议，明确双方权利义务", "人民法院指定辩护的", .duty⟩
theorem rule_a6b504e9dcdb_18 (e : Evidence) :
    (review check_a6b504e9dcdb_18 e = .setAside ↔ e.generalCase check_a6b504e9dcdb_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a6b504e9dcdb_18.exception = .yes) ∧
    (e.generalCase check_a6b504e9dcdb_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a6b504e9dcdb_18.exception = .no → review check_a6b504e9dcdb_18 e = active check_a6b504e9dcdb_18 e) :=
  ⟨exception_iff check_a6b504e9dcdb_18 e, ordinary check_a6b504e9dcdb_18 e⟩
example : tests check_a6b504e9dcdb_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十三条（节选）　除法律、法规另有规定外，相关单位不得因输配电线路跨（穿）越上述设施收取费用。
禁止分支的明文例外
-/
def check_24a561237054_23 : Rule :=
  ⟨"除法律、法规另有规定外，相关单位不得因输配电线路跨（穿）越上述设施收取费用。", "相关单位不得因输配电线路跨（穿）越上述设施收取费用", "法律、法规另有规定", .ban⟩
theorem rule_24a561237054_23 (e : Evidence) :
    (review check_24a561237054_23 e = .setAside ↔ e.generalCase check_24a561237054_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_24a561237054_23.exception = .yes) ∧
    (e.generalCase check_24a561237054_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_24a561237054_23.exception = .no → review check_24a561237054_23 e = active check_24a561237054_23 e) :=
  ⟨exception_iff check_24a561237054_23 e, ordinary check_24a561237054_23 e⟩
example : tests check_24a561237054_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
