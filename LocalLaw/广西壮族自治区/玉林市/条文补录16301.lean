import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十二条（节选）　本条例所保护的传统村落包括以下三种类型：（一）经国家或者自治区人民政府认定的传统村落、历史文化名村。（二）市人民政府认定的玉林市特色岭南文化（历史文化）名村。
按引导语核对前两项的归属
-/
def check_654e8fc2e62e_12 : Rule :=
  ⟨"本条例所保护的传统村落包括以下三种类型", .member, "经国家或者自治区人民政府认定的传统村落、历史文化名村", "市人民政府认定的玉林市特色岭南文化（历史文化）名村"⟩
theorem rule_654e8fc2e62e_12 (e : Evidence) (i : Position) :
    review check_654e8fc2e62e_12 e i = .listed ↔
    e.applies check_654e8fc2e62e_12 i (words check_654e8fc2e62e_12 i) = .yes ∧
    e.fact check_654e8fc2e62e_12 i (words check_654e8fc2e62e_12 i) = .yes :=
  positive_iff check_654e8fc2e62e_12 e i
example : tests check_654e8fc2e62e_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第二十二条（节选）　传统村落保护范围内禁止以下行为：（一）擅自围填池塘、堵截河道；（二）在历史建筑上刻划、涂污；
按引导语核对前两项禁止事项
-/
def check_654e8fc2e62e_22 : Rule :=
  ⟨"传统村落保护范围内禁止以下行为", .ban, "擅自围填池塘、堵截河道", "在历史建筑上刻划、涂污"⟩
theorem rule_654e8fc2e62e_22 (e : Evidence) (i : Position) :
    review check_654e8fc2e62e_22 e i = .prohibited ↔
    e.applies check_654e8fc2e62e_22 i (words check_654e8fc2e62e_22 i) = .yes ∧
    e.fact check_654e8fc2e62e_22 i (words check_654e8fc2e62e_22 i) = .yes :=
  positive_iff check_654e8fc2e62e_22 e i
example : tests check_654e8fc2e62e_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第十九条（节选）　绿化养护管理责任人应当按照有关城市绿化养护标准和技术规范，履行下列养护管理职责：（一）建立日常巡查制度，开展巡查，劝阻、制止损害城市绿化的行为，劝阻、制止无效的，应当向城市绿化行政主管部门报告；（二）补植或者修复受损、死亡、缺株的树木花草；
按引导语核对前两项义务
-/
def check_0b0dd09056fd_19 : Rule :=
  ⟨"绿化养护管理责任人应当按照有关城市绿化养护标准和技术规范，履行下列养护管理职责", .must, "建立日常巡查制度，开展巡查，劝阻、制止损害城市绿化的行为，劝阻、制止无效的，应当向城市绿化行政主管部门报告", "补植或者修复受损、死亡、缺株的树木花草"⟩
theorem rule_0b0dd09056fd_19 (e : Evidence) (i : Position) :
    review check_0b0dd09056fd_19 e i = .fulfilled ↔
    e.applies check_0b0dd09056fd_19 i (words check_0b0dd09056fd_19 i) = .yes ∧
    e.fact check_0b0dd09056fd_19 i (words check_0b0dd09056fd_19 i) = .yes :=
  positive_iff check_0b0dd09056fd_19 e i
example : tests check_0b0dd09056fd_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
