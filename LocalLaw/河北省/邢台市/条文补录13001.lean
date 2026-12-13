import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十八条（节选）　住宅小区内高层住宅建筑的电缆井、管道井等竖向管井和电缆桥架应当在每层楼板处进行防火封堵，管井检查门应当采用防火门。
同句分段核对义务与义务
-/
def check_7ea45063f623_18 : Rule :=
  ⟨⟨"住宅小区内高层住宅建筑的电缆井、管道井等竖向管井和电缆桥架", .duty, "在每层楼板处进行防火封堵"⟩, ⟨"管井检查门", .duty, "采用防火门"⟩⟩
theorem rule_7ea45063f623_18 (a b : Evidence) :
    review check_7ea45063f623_18 a b =
      (interpret check_7ea45063f623_18.first.mode .yes, interpret check_7ea45063f623_18.second.mode .yes) ↔
      (a.applies check_7ea45063f623_18.first = .yes ∧ a.occurrence check_7ea45063f623_18.first = .yes) ∧
      (b.applies check_7ea45063f623_18.second = .yes ∧ b.occurrence check_7ea45063f623_18.second = .yes) :=
  review_iff check_7ea45063f623_18 a b
example : tests check_7ea45063f623_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十二条（节选）　有害垃圾应当由具有相应资质的单位按照国家有关规定集中处理，其他任何单位或者个人不得处理。
同句分段核对义务与禁止
-/
def check_46c7c08395e7_12 : Rule :=
  ⟨⟨"有害垃圾", .duty, "由具有相应资质的单位按照国家有关规定集中处理"⟩, ⟨"其他任何单位或者个人", .ban, "处理"⟩⟩
theorem rule_46c7c08395e7_12 (a b : Evidence) :
    review check_46c7c08395e7_12 a b =
      (interpret check_46c7c08395e7_12.first.mode .yes, interpret check_46c7c08395e7_12.second.mode .yes) ↔
      (a.applies check_46c7c08395e7_12.first = .yes ∧ a.occurrence check_46c7c08395e7_12.first = .yes) ∧
      (b.applies check_46c7c08395e7_12.second = .yes ∧ b.occurrence check_46c7c08395e7_12.second = .yes) :=
  review_iff check_46c7c08395e7_12 a b
example : tests check_46c7c08395e7_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
