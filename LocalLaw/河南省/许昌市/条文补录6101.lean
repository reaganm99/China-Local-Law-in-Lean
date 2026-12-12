import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四十五条（节选）　第四十四条所称尚可采取改正措施消除对规划实施影响的情形包括：（一）未取得建设工程规划许可证进行建设，但符合土地利用规划要求，城乡规划建设委员会已审定其修建性详细规划、建设工程设计方案总平面图的；（二）未按照建设工程规划许可证的规定进行建设，改变建筑物使用性质，但符合规划确定的兼容性和现行法规规定，或者建设单位自愿并且能够恢复原使用性质的；
列举前两项归类核对
-/
def check_751fefcb07a5_45 : Rule :=
  ⟨"第四十四条所称尚可采取改正措施消除对规划实施影响的情形包括", .member, "未取得建设工程规划许可证进行建设，但符合土地利用规划要求，城乡规划建设委员会已审定其修建性详细规划、建设工程设计方案总平面图的", "未按照建设工程规划许可证的规定进行建设，改变建筑物使用性质，但符合规划确定的兼容性和现行法规规定，或者建设单位自愿并且能够恢复原使用性质的"⟩
theorem rule_751fefcb07a5_45 (e : Evidence) (i : Position) :
    review check_751fefcb07a5_45 e i = .listed ↔
    e.applies check_751fefcb07a5_45 i (words check_751fefcb07a5_45 i) = .yes ∧
    e.fact check_751fefcb07a5_45 i (words check_751fefcb07a5_45 i) = .yes :=
  positive_iff check_751fefcb07a5_45 e i
example : tests check_751fefcb07a5_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四十六条（节选）　第四十四条所称无法采取改正措施消除对规划实施影响的情形包括：（一）危害公共卫生、公共安全的；（二）破坏具有重要历史意义、纪念意义、文化艺术和科学价值的建筑物以及文物古迹、风景名胜的；
列举前两项归类核对
-/
def check_751fefcb07a5_46 : Rule :=
  ⟨"第四十四条所称无法采取改正措施消除对规划实施影响的情形包括", .member, "危害公共卫生、公共安全的", "破坏具有重要历史意义、纪念意义、文化艺术和科学价值的建筑物以及文物古迹、风景名胜的"⟩
theorem rule_751fefcb07a5_46 (e : Evidence) (i : Position) :
    review check_751fefcb07a5_46 e i = .listed ↔
    e.applies check_751fefcb07a5_46 i (words check_751fefcb07a5_46 i) = .yes ∧
    e.fact check_751fefcb07a5_46 i (words check_751fefcb07a5_46 i) = .yes :=
  positive_iff check_751fefcb07a5_46 e i
example : tests check_751fefcb07a5_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
