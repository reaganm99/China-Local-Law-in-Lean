import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第二十一条（节选）　市、县（区）人民政府鼓励和支持下列行为：（一）行业协会开展古茶树保护和开发利用的社会化服务和行业协调等方面的工作；（二）投资建设古茶树保护和开发利用的企业、专业合作社、家庭农（林）场等项目；
按引导语核对前两项的归属
-/
def check_c1244ccf90f3_21 : Rule :=
  ⟨"市、县（区）人民政府鼓励和支持下列行为", .member, "行业协会开展古茶树保护和开发利用的社会化服务和行业协调等方面的工作", "投资建设古茶树保护和开发利用的企业、专业合作社、家庭农（林）场等项目"⟩
theorem rule_c1244ccf90f3_21 (e : Evidence) (i : Position) :
    review check_c1244ccf90f3_21 e i = .listed ↔
    e.applies check_c1244ccf90f3_21 i (words check_c1244ccf90f3_21 i) = .yes ∧
    e.fact check_c1244ccf90f3_21 i (words check_c1244ccf90f3_21 i) = .yes :=
  positive_iff check_c1244ccf90f3_21 e i
example : tests check_c1244ccf90f3_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十一条（节选）　在践行绿色发展理念方面，倡导下列文明健康绿色环保的生活方式和行为：（一）节约水、电、气等资源；（二）爱惜粮食，用餐时适量点餐，使用公筷公勺或双筷双勺，做到不剩饭菜、剩食打包；
按引导语核对前两项的归属
-/
def check_16a035487d98_21 : Rule :=
  ⟨"在践行绿色发展理念方面，倡导下列文明健康绿色环保的生活方式和行为", .member, "节约水、电、气等资源", "爱惜粮食，用餐时适量点餐，使用公筷公勺或双筷双勺，做到不剩饭菜、剩食打包"⟩
theorem rule_16a035487d98_21 (e : Evidence) (i : Position) :
    review check_16a035487d98_21 e i = .listed ↔
    e.applies check_16a035487d98_21 i (words check_16a035487d98_21 i) = .yes ∧
    e.fact check_16a035487d98_21 i (words check_16a035487d98_21 i) = .yes :=
  positive_iff check_16a035487d98_21 e i
example : tests check_16a035487d98_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十二条（节选）　在弘扬社会正气方面，支持和鼓励下列文明行为：（一）诚实守信，自觉履行法定和约定义务；（二）参加抢险救灾救人、依法制止违法犯罪等见义勇为行为；
按引导语核对前两项的归属
-/
def check_16a035487d98_22 : Rule :=
  ⟨"在弘扬社会正气方面，支持和鼓励下列文明行为", .member, "诚实守信，自觉履行法定和约定义务", "参加抢险救灾救人、依法制止违法犯罪等见义勇为行为"⟩
theorem rule_16a035487d98_22 (e : Evidence) (i : Position) :
    review check_16a035487d98_22 e i = .listed ↔
    e.applies check_16a035487d98_22 i (words check_16a035487d98_22 i) = .yes ∧
    e.fact check_16a035487d98_22 i (words check_16a035487d98_22 i) = .yes :=
  positive_iff check_16a035487d98_22 e i
example : tests check_16a035487d98_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十九条（节选）　市、县（区）人民政府及有关行政主管部门应当科学规划，合理布局，建设完善下列设施：（一）公交站牌、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
按引导语核对前两项的归属
-/
def check_16a035487d98_29 : Rule :=
  ⟨"市、县（区）人民政府及有关行政主管部门应当科学规划，合理布局，建设完善下列设施", .member, "公交站牌、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施"⟩
theorem rule_16a035487d98_29 (e : Evidence) (i : Position) :
    review check_16a035487d98_29 e i = .listed ↔
    e.applies check_16a035487d98_29 i (words check_16a035487d98_29 i) = .yes ∧
    e.fact check_16a035487d98_29 i (words check_16a035487d98_29 i) = .yes :=
  positive_iff check_16a035487d98_29 e i
example : tests check_16a035487d98_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第七条（节选）　市生物多样性保护研究中心是生物多样性保护研究的专门机构，承担下列工作：（一）开展生物多样性保护科普、宣传等工作；（二）开展生物多样性调查、评估和监测等相关工作；
按引导语核对前两项的归属
-/
def check_6de722df97af_7 : Rule :=
  ⟨"市生物多样性保护研究中心是生物多样性保护研究的专门机构，承担下列工作", .member, "开展生物多样性保护科普、宣传等工作", "开展生物多样性调查、评估和监测等相关工作"⟩
theorem rule_6de722df97af_7 (e : Evidence) (i : Position) :
    review check_6de722df97af_7 e i = .listed ↔
    e.applies check_6de722df97af_7 i (words check_6de722df97af_7 i) = .yes ∧
    e.fact check_6de722df97af_7 i (words check_6de722df97af_7 i) = .yes :=
  positive_iff check_6de722df97af_7 e i
example : tests check_6de722df97af_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第三十四条（节选）　各级人民政府及其负有韩江流域水环境保护职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）因违法决策、未依法履行监管职责等造成重大水环境事件的；（二）违法实施行政许可、行政强制、行政处罚的；
按引导语核对前两项的归属
-/
def check_2c098f55f5e7_34 : Rule :=
  ⟨"各级人民政府及其负有韩江流域水环境保护职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "因违法决策、未依法履行监管职责等造成重大水环境事件的", "违法实施行政许可、行政强制、行政处罚的"⟩
theorem rule_2c098f55f5e7_34 (e : Evidence) (i : Position) :
    review check_2c098f55f5e7_34 e i = .listed ↔
    e.applies check_2c098f55f5e7_34 i (words check_2c098f55f5e7_34 i) = .yes ∧
    e.fact check_2c098f55f5e7_34 i (words check_2c098f55f5e7_34 i) = .yes :=
  positive_iff check_2c098f55f5e7_34 e i
example : tests check_2c098f55f5e7_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
