import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第五条（节选）　州、县（市）农业农村主管部门应当健全完善投诉和举报制度，公开受理投诉和举报的方式，对受理的投诉和举报应当及时调查处理。
同句分段核对义务与义务
-/
def check_4bed2e30dbb4_5 : Rule :=
  ⟨⟨"州、县（市）农业农村主管部门", .duty, "健全完善投诉和举报制度，公开受理投诉和举报的方式"⟩, ⟨"对受理的投诉和举报", .duty, "及时调查处理"⟩⟩
theorem rule_4bed2e30dbb4_5 (a b : Evidence) :
    review check_4bed2e30dbb4_5 a b =
      (interpret check_4bed2e30dbb4_5.first.mode .yes, interpret check_4bed2e30dbb4_5.second.mode .yes) ↔
      (a.applies check_4bed2e30dbb4_5.first = .yes ∧ a.occurrence check_4bed2e30dbb4_5.first = .yes) ∧
      (b.applies check_4bed2e30dbb4_5.second = .yes ∧ b.occurrence check_4bed2e30dbb4_5.second = .yes) :=
  review_iff check_4bed2e30dbb4_5 a b
example : tests check_4bed2e30dbb4_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十九条（节选）　州、县（市）生态环境、水行政等部门应当加强地下水饮用水水源地的监管，农业用水井不得与农村饮用水水源井混用。
同句分段核对义务与禁止
-/
def check_775e4a0c3ed5_19 : Rule :=
  ⟨⟨"州、县（市）生态环境、水行政等部门", .duty, "加强地下水饮用水水源地的监管"⟩, ⟨"农业用水井", .ban, "与农村饮用水水源井混用"⟩⟩
theorem rule_775e4a0c3ed5_19 (a b : Evidence) :
    review check_775e4a0c3ed5_19 a b =
      (interpret check_775e4a0c3ed5_19.first.mode .yes, interpret check_775e4a0c3ed5_19.second.mode .yes) ↔
      (a.applies check_775e4a0c3ed5_19.first = .yes ∧ a.occurrence check_775e4a0c3ed5_19.first = .yes) ∧
      (b.applies check_775e4a0c3ed5_19.second = .yes ∧ b.occurrence check_775e4a0c3ed5_19.second = .yes) :=
  review_iff check_775e4a0c3ed5_19 a b
example : tests check_775e4a0c3ed5_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十七条（节选）　城镇住宅小区应当保持环境整洁，任何单位和个人不得乱扔垃圾、占用公共区域堆放物品。
同句分段核对义务与禁止
-/
def check_9c2b5acbd204_17 : Rule :=
  ⟨⟨"城镇住宅小区", .duty, "保持环境整洁"⟩, ⟨"任何单位和个人", .ban, "乱扔垃圾、占用公共区域堆放物品"⟩⟩
theorem rule_9c2b5acbd204_17 (a b : Evidence) :
    review check_9c2b5acbd204_17 a b =
      (interpret check_9c2b5acbd204_17.first.mode .yes, interpret check_9c2b5acbd204_17.second.mode .yes) ↔
      (a.applies check_9c2b5acbd204_17.first = .yes ∧ a.occurrence check_9c2b5acbd204_17.first = .yes) ∧
      (b.applies check_9c2b5acbd204_17.second = .yes ∧ b.occurrence check_9c2b5acbd204_17.second = .yes) :=
  review_iff check_9c2b5acbd204_17 a b
example : tests check_9c2b5acbd204_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十九条（节选）　村（居）民生活垃圾应当倾倒在垃圾容器内或者投放至集中收集点，不得随意抛撒、堆放或者焚烧。
同句分段核对义务与禁止
-/
def check_9c2b5acbd204_29 : Rule :=
  ⟨⟨"村（居）民生活垃圾", .duty, "倾倒在垃圾容器内或者投放至集中收集点"⟩, ⟨"", .ban, "随意抛撒、堆放或者焚烧"⟩⟩
theorem rule_9c2b5acbd204_29 (a b : Evidence) :
    review check_9c2b5acbd204_29 a b =
      (interpret check_9c2b5acbd204_29.first.mode .yes, interpret check_9c2b5acbd204_29.second.mode .yes) ↔
      (a.applies check_9c2b5acbd204_29.first = .yes ∧ a.occurrence check_9c2b5acbd204_29.first = .yes) ∧
      (b.applies check_9c2b5acbd204_29.second = .yes ∧ b.occurrence check_9c2b5acbd204_29.second = .yes) :=
  review_iff check_9c2b5acbd204_29 a b
example : tests check_9c2b5acbd204_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第八条（节选）　重大决策事项直接关系人民群众利益且对社会稳定、公共安全等可能造成较大影响的，决策机关应当开展社会稳定风险评估，可以自行或者委托第三方对决策合法性、合理性、可行性、可控性进行风险评估并听取公众意见。
同句分段核对义务与可选行为
-/
def check_81200a7c2e1b_8 : Rule :=
  ⟨⟨"重大决策事项直接关系人民群众利益且对社会稳定、公共安全等可能造成较大影响的，决策机关", .duty, "开展社会稳定风险评估"⟩, ⟨"", .option, "自行或者委托第三方对决策合法性、合理性、可行性、可控性进行风险评估并听取公众意见"⟩⟩
theorem rule_81200a7c2e1b_8 (a b : Evidence) :
    review check_81200a7c2e1b_8 a b =
      (interpret check_81200a7c2e1b_8.first.mode .yes, interpret check_81200a7c2e1b_8.second.mode .yes) ↔
      (a.applies check_81200a7c2e1b_8.first = .yes ∧ a.occurrence check_81200a7c2e1b_8.first = .yes) ∧
      (b.applies check_81200a7c2e1b_8.second = .yes ∧ b.occurrence check_81200a7c2e1b_8.second = .yes) :=
  review_iff check_81200a7c2e1b_8 a b
example : tests check_81200a7c2e1b_8 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
