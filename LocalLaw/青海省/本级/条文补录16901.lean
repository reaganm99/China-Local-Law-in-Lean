import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十五条（节选）　下列情况、区域和设施，不得设置户外广告：（一）交通安全设施、交通标志；（二）影响市政公共设施、交通安全设施、交通标志使用的；
按共同前提逐项核对前两项归属
-/
def check_0466b24a3275_15 : Rule :=
  ⟨"下列情况、区域和设施，不得设置户外广告", .member, "交通安全设施、交通标志", "影响市政公共设施、交通安全设施、交通标志使用的"⟩
theorem rule_0466b24a3275_15 (e : Evidence) (i : Position) :
    review check_0466b24a3275_15 e i = .listed ↔
    e.applies check_0466b24a3275_15 i (words check_0466b24a3275_15 i) = .yes ∧
    e.fact check_0466b24a3275_15 i (words check_0466b24a3275_15 i) = .yes :=
  positive_iff check_0466b24a3275_15 e i
example : tests check_0466b24a3275_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十三条（节选）　学校、幼儿园应当执行入职报告和准入查询制度，不得聘用、引进有下列情形的人员：（一）受到剥夺政治权利或者因故意犯罪受到有期徒刑以上刑事处罚的；（二）因卖淫、嫖娼、吸毒、赌博等违法行为受到治安管理处罚的；
按共同前提逐项核对前两项归属
-/
def check_d6fcc620bbf9_23 : Rule :=
  ⟨"学校、幼儿园应当执行入职报告和准入查询制度，不得聘用、引进有下列情形的人员", .member, "受到剥夺政治权利或者因故意犯罪受到有期徒刑以上刑事处罚的", "因卖淫、嫖娼、吸毒、赌博等违法行为受到治安管理处罚的"⟩
theorem rule_d6fcc620bbf9_23 (e : Evidence) (i : Position) :
    review check_d6fcc620bbf9_23 e i = .listed ↔
    e.applies check_d6fcc620bbf9_23 i (words check_d6fcc620bbf9_23 i) = .yes ∧
    e.fact check_d6fcc620bbf9_23 i (words check_d6fcc620bbf9_23 i) = .yes :=
  positive_iff check_d6fcc620bbf9_23 e i
example : tests check_d6fcc620bbf9_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第二十八条（节选）　申请划定矿区范围，应当向地质矿产主管部门提交下列资料：（一）申请划定矿区范围的报告，包括：申请理由、矿区地质工作概况、矿产资源开发利用意见、矿山建设投资计划等内容；（二）与矿山建设规模相适应的地质报告；
按共同前提逐项核对前两项归属
-/
def check_06a1ef19c08b_28 : Rule :=
  ⟨"申请划定矿区范围，应当向地质矿产主管部门提交下列资料", .member, "申请划定矿区范围的报告，包括：申请理由、矿区地质工作概况、矿产资源开发利用意见、矿山建设投资计划等内容", "与矿山建设规模相适应的地质报告"⟩
theorem rule_06a1ef19c08b_28 (e : Evidence) (i : Position) :
    review check_06a1ef19c08b_28 e i = .listed ↔
    e.applies check_06a1ef19c08b_28 i (words check_06a1ef19c08b_28 i) = .yes ∧
    e.fact check_06a1ef19c08b_28 i (words check_06a1ef19c08b_28 i) = .yes :=
  positive_iff check_06a1ef19c08b_28 e i
example : tests check_06a1ef19c08b_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
