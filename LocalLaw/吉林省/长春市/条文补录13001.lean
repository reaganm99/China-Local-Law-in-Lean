import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十条（节选）　村务监督委员会主任一般由党员担任，可以由非村民委员会成员的村党组织班子成员兼任，村民委员会成员、村民代表中党员应当占一定比例。
同句分段核对可选行为与义务
-/
def check_d99aee4c0f45_40 : Rule :=
  ⟨⟨"村务监督委员会主任一般由党员担任，", .option, "由非村民委员会成员的村党组织班子成员兼任"⟩, ⟨"村民委员会成员、村民代表中党员", .duty, "占一定比例"⟩⟩
theorem rule_d99aee4c0f45_40 (a b : Evidence) :
    review check_d99aee4c0f45_40 a b =
      (interpret check_d99aee4c0f45_40.first.mode .yes, interpret check_d99aee4c0f45_40.second.mode .yes) ↔
      (a.applies check_d99aee4c0f45_40.first = .yes ∧ a.occurrence check_d99aee4c0f45_40.first = .yes) ∧
      (b.applies check_d99aee4c0f45_40.second = .yes ∧ b.occurrence check_d99aee4c0f45_40.second = .yes) :=
  review_iff check_d99aee4c0f45_40 a b
example : tests check_d99aee4c0f45_40 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第二十五条（节选）　任何单位和个人不得非法阻挠或者干扰供水设施建设以及维修，不得破坏、擅自占用农村供水设施。
同句分段核对禁止与禁止
-/
def check_6c3174938729_25 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法阻挠或者干扰供水设施建设以及维修"⟩, ⟨"", .ban, "破坏、擅自占用农村供水设施"⟩⟩
theorem rule_6c3174938729_25 (a b : Evidence) :
    review check_6c3174938729_25 a b =
      (interpret check_6c3174938729_25.first.mode .yes, interpret check_6c3174938729_25.second.mode .yes) ↔
      (a.applies check_6c3174938729_25.first = .yes ∧ a.occurrence check_6c3174938729_25.first = .yes) ∧
      (b.applies check_6c3174938729_25.second = .yes ∧ b.occurrence check_6c3174938729_25.second = .yes) :=
  review_iff check_6c3174938729_25 a b
example : tests check_6c3174938729_25 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十九条（节选）　绿化工程应当和建设工程的主体工程同时规划、设计，完成绿化的时间不得迟于主体工程投入使用后的下一个绿化季节。
同句分段核对义务与禁止
-/
def check_6bf7c35e6774_19 : Rule :=
  ⟨⟨"绿化工程", .duty, "和建设工程的主体工程同时规划、设计"⟩, ⟨"完成绿化的时间", .ban, "迟于主体工程投入使用后的下一个绿化季节"⟩⟩
theorem rule_6bf7c35e6774_19 (a b : Evidence) :
    review check_6bf7c35e6774_19 a b =
      (interpret check_6bf7c35e6774_19.first.mode .yes, interpret check_6bf7c35e6774_19.second.mode .yes) ↔
      (a.applies check_6bf7c35e6774_19.first = .yes ∧ a.occurrence check_6bf7c35e6774_19.first = .yes) ∧
      (b.applies check_6bf7c35e6774_19.second = .yes ∧ b.occurrence check_6bf7c35e6774_19.second = .yes) :=
  review_iff check_6bf7c35e6774_19 a b
example : tests check_6bf7c35e6774_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十二条（节选）　交通运输主管部门应当建设和完善政府监管平台，出租汽车信息数据应当接入监管平台。
同句分段核对义务与义务
-/
def check_b03e8c085231_42 : Rule :=
  ⟨⟨"交通运输主管部门", .duty, "建设和完善政府监管平台"⟩, ⟨"出租汽车信息数据", .duty, "接入监管平台"⟩⟩
theorem rule_b03e8c085231_42 (a b : Evidence) :
    review check_b03e8c085231_42 a b =
      (interpret check_b03e8c085231_42.first.mode .yes, interpret check_b03e8c085231_42.second.mode .yes) ↔
      (a.applies check_b03e8c085231_42.first = .yes ∧ a.occurrence check_b03e8c085231_42.first = .yes) ∧
      (b.applies check_b03e8c085231_42.second = .yes ∧ b.occurrence check_b03e8c085231_42.second = .yes) :=
  review_iff check_b03e8c085231_42 a b
example : tests check_b03e8c085231_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十一条（节选）　库房内的温度应当控制在14-24℃，相对湿度应当控制在45-60%。
同句分段核对义务与义务
-/
def check_9ee2f44c6a15_21 : Rule :=
  ⟨⟨"库房内的温度", .duty, "控制在14-24℃"⟩, ⟨"相对湿度", .duty, "控制在45-60%"⟩⟩
theorem rule_9ee2f44c6a15_21 (a b : Evidence) :
    review check_9ee2f44c6a15_21 a b =
      (interpret check_9ee2f44c6a15_21.first.mode .yes, interpret check_9ee2f44c6a15_21.second.mode .yes) ↔
      (a.applies check_9ee2f44c6a15_21.first = .yes ∧ a.occurrence check_9ee2f44c6a15_21.first = .yes) ∧
      (b.applies check_9ee2f44c6a15_21.second = .yes ∧ b.occurrence check_9ee2f44c6a15_21.second = .yes) :=
  review_iff check_9ee2f44c6a15_21 a b
example : tests check_9ee2f44c6a15_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
