import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十四条（节选）　物业管理区域内依法属于业主共有的公共收益包括：（一）利用业主共有的建筑物、停车场地、绿地、道路、通道、楼梯、房屋外墙、电梯、照明设施等共有部分从事经营活动产生的收入，在扣除合理成本之后所得收益；（二）因业主的共有部位、设施被侵占或者被依法征收征用所得的赔偿、补偿费用；
列举前两项归类核对
-/
def check_edf1389b5a53_34 : Rule :=
  ⟨"物业管理区域内依法属于业主共有的公共收益包括", .member, "利用业主共有的建筑物、停车场地、绿地、道路、通道、楼梯、房屋外墙、电梯、照明设施等共有部分从事经营活动产生的收入，在扣除合理成本之后所得收益", "因业主的共有部位、设施被侵占或者被依法征收征用所得的赔偿、补偿费用"⟩
theorem rule_edf1389b5a53_34 (e : Evidence) (i : Position) :
    review check_edf1389b5a53_34 e i = .listed ↔
    e.applies check_edf1389b5a53_34 i (words check_edf1389b5a53_34 i) = .yes ∧
    e.fact check_edf1389b5a53_34 i (words check_edf1389b5a53_34 i) = .yes :=
  positive_iff check_edf1389b5a53_34 e i
example : tests check_edf1389b5a53_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十四条（节选）　控制性详细规划包括下列强制性内容：（一）土地使用性质及其兼容性等用地功能控制要求；（二）容积率、建筑高度、建筑密度、绿地率等指标；
列举前两项归类核对
-/
def check_8f1c9dab5d9a_14 : Rule :=
  ⟨"控制性详细规划包括下列强制性内容", .member, "土地使用性质及其兼容性等用地功能控制要求", "容积率、建筑高度、建筑密度、绿地率等指标"⟩
theorem rule_8f1c9dab5d9a_14 (e : Evidence) (i : Position) :
    review check_8f1c9dab5d9a_14 e i = .listed ↔
    e.applies check_8f1c9dab5d9a_14 i (words check_8f1c9dab5d9a_14 i) = .yes ∧
    e.fact check_8f1c9dab5d9a_14 i (words check_8f1c9dab5d9a_14 i) = .yes :=
  positive_iff check_8f1c9dab5d9a_14 e i
example : tests check_8f1c9dab5d9a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第五十五条（节选）　本条例第五十三条所称不能拆除的违法建设包括：（一）拆除违法建设对公共利益造成重大损害的；（二）拆除违法建设损害无过错利害关系人合法权益的；
列举前两项归类核对
-/
def check_8f1c9dab5d9a_55 : Rule :=
  ⟨"本条例第五十三条所称不能拆除的违法建设包括", .member, "拆除违法建设对公共利益造成重大损害的", "拆除违法建设损害无过错利害关系人合法权益的"⟩
theorem rule_8f1c9dab5d9a_55 (e : Evidence) (i : Position) :
    review check_8f1c9dab5d9a_55 e i = .listed ↔
    e.applies check_8f1c9dab5d9a_55 i (words check_8f1c9dab5d9a_55 i) = .yes ∧
    e.fact check_8f1c9dab5d9a_55 i (words check_8f1c9dab5d9a_55 i) = .yes :=
  positive_iff check_8f1c9dab5d9a_55 e i
example : tests check_8f1c9dab5d9a_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第十三条（节选）　驾驶非机动车上道路行驶，应当遵守下列通行规定：（一）在非机动车道内行驶，没有非机动车道的，靠车行道的右侧行驶；（二）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
列举前两项分别核对
-/
def check_b6fb4ffae0f5_13 : Rule :=
  ⟨"驾驶非机动车上道路行驶，应当遵守下列通行规定", .must, "在非机动车道内行驶，没有非机动车道的，靠车行道的右侧行驶", "遵守交通信号灯、交通标志、交通标线，服从交通警察指挥"⟩
theorem rule_b6fb4ffae0f5_13 (e : Evidence) (i : Position) :
    review check_b6fb4ffae0f5_13 e i = .fulfilled ↔
    e.applies check_b6fb4ffae0f5_13 i (words check_b6fb4ffae0f5_13 i) = .yes ∧
    e.fact check_b6fb4ffae0f5_13 i (words check_b6fb4ffae0f5_13 i) = .yes :=
  positive_iff check_b6fb4ffae0f5_13 e i
example : tests check_b6fb4ffae0f5_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
