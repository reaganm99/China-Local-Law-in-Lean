import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十四条（节选）　下列政务信息应当向社会公开：（一）城市总体规划、专项规划、控制性详细规划；（二）重大项目规划及其有关重要事项；
列举前两项分别核对
-/
def check_ff2f8f34ec24_14 : Rule :=
  ⟨"下列政务信息应当向社会公开", .must, "城市总体规划、专项规划、控制性详细规划", "重大项目规划及其有关重要事项"⟩
theorem rule_ff2f8f34ec24_14 (e : Evidence) (i : Position) :
    review check_ff2f8f34ec24_14 e i = .fulfilled ↔
    e.applies check_ff2f8f34ec24_14 i (words check_ff2f8f34ec24_14 i) = .yes ∧
    e.fact check_ff2f8f34ec24_14 i (words check_ff2f8f34ec24_14 i) = .yes :=
  positive_iff check_ff2f8f34ec24_14 e i
example : tests check_ff2f8f34ec24_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十六条（节选）　住宅小区公共收益属于全体业主所有，包括：（一）利用配建用房、电梯轿厢、车位、车库等共用部位、共用设施设备经营产生的收入，在扣除合理成本之后所得收益；（二）共用部位被依法征收的补偿费；
列举前两项归类核对
-/
def check_acefd529c497_36 : Rule :=
  ⟨"住宅小区公共收益属于全体业主所有，包括", .member, "利用配建用房、电梯轿厢、车位、车库等共用部位、共用设施设备经营产生的收入，在扣除合理成本之后所得收益", "共用部位被依法征收的补偿费"⟩
theorem rule_acefd529c497_36 (e : Evidence) (i : Position) :
    review check_acefd529c497_36 e i = .listed ↔
    e.applies check_acefd529c497_36 i (words check_acefd529c497_36 i) = .yes ∧
    e.fact check_acefd529c497_36 i (words check_acefd529c497_36 i) = .yes :=
  positive_iff check_acefd529c497_36 e i
example : tests check_acefd529c497_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十五条（节选）　招用人员简章包括下列内容：（一）用人单位基本情况；（二）招用人员数量、工种和录用条件；
列举前两项归类核对
-/
def check_6b6e6808be09_15 : Rule :=
  ⟨"招用人员简章包括下列内容", .member, "用人单位基本情况", "招用人员数量、工种和录用条件"⟩
theorem rule_6b6e6808be09_15 (e : Evidence) (i : Position) :
    review check_6b6e6808be09_15 e i = .listed ↔
    e.applies check_6b6e6808be09_15 i (words check_6b6e6808be09_15 i) = .yes ∧
    e.fact check_6b6e6808be09_15 i (words check_6b6e6808be09_15 i) = .yes :=
  positive_iff check_6b6e6808be09_15 e i
example : tests check_6b6e6808be09_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十二条（节选）　控制性详细规划应当包括：（一）土地使用性质及其兼容性等用地功能控制要求；（二）容积率、建筑高度、建筑密度、绿地率等用地指标；
列举前两项分别核对
-/
def check_17f0adbb0342_12 : Rule :=
  ⟨"控制性详细规划应当包括", .must, "土地使用性质及其兼容性等用地功能控制要求", "容积率、建筑高度、建筑密度、绿地率等用地指标"⟩
theorem rule_17f0adbb0342_12 (e : Evidence) (i : Position) :
    review check_17f0adbb0342_12 e i = .fulfilled ↔
    e.applies check_17f0adbb0342_12 i (words check_17f0adbb0342_12 i) = .yes ∧
    e.fact check_17f0adbb0342_12 i (words check_17f0adbb0342_12 i) = .yes :=
  positive_iff check_17f0adbb0342_12 e i
example : tests check_17f0adbb0342_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第三十九条（节选）　影响保护区包括：（一）地下车站、地下通道、隧道结构外边线外侧五十米以内；（二）高架车站及线路工程水平投影线、地面车站以及线路路堤或者路堑边线外侧三十米以内；
列举前两项归类核对
-/
def check_e1d4b77b5a38_39 : Rule :=
  ⟨"影响保护区包括", .member, "地下车站、地下通道、隧道结构外边线外侧五十米以内", "高架车站及线路工程水平投影线、地面车站以及线路路堤或者路堑边线外侧三十米以内"⟩
theorem rule_e1d4b77b5a38_39 (e : Evidence) (i : Position) :
    review check_e1d4b77b5a38_39 e i = .listed ↔
    e.applies check_e1d4b77b5a38_39 i (words check_e1d4b77b5a38_39 i) = .yes ∧
    e.fact check_e1d4b77b5a38_39 i (words check_e1d4b77b5a38_39 i) = .yes :=
  positive_iff check_e1d4b77b5a38_39 e i
example : tests check_e1d4b77b5a38_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十三条（节选）　本市应当设立志愿服务基金会，其资金来源包括：（一）社会捐赠；（二）财政支持；
列举前两项归类核对
-/
def check_badc40058ed6_23 : Rule :=
  ⟨"本市应当设立志愿服务基金会，其资金来源包括", .member, "社会捐赠", "财政支持"⟩
theorem rule_badc40058ed6_23 (e : Evidence) (i : Position) :
    review check_badc40058ed6_23 e i = .listed ↔
    e.applies check_badc40058ed6_23 i (words check_badc40058ed6_23 i) = .yes ∧
    e.fact check_badc40058ed6_23 i (words check_badc40058ed6_23 i) = .yes :=
  positive_iff check_badc40058ed6_23 e i
example : tests check_badc40058ed6_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第六条（节选）　市、县（市）文物行政主管部门应当在职责范围内做好下列工作：（一）编制保护发展规划，制定保护名录和保护措施，开展文物普查活动，建立文物资源总目录和数据资源库，并将相关文物信息告知同级发展改革、规划、城乡建设、国土资源等部门；（二）会同规划、国土资源、城乡建设、水务等部门，根据历史资料、考古调查结果，对可能集中埋藏文物的区域，分别划定地下文物丰富区或者水下文物保护区，报同级人民政府批准后向社会公布；
列举前两项分别核对
-/
def check_c88ce677dfa7_6 : Rule :=
  ⟨"市、县（市）文物行政主管部门应当在职责范围内做好下列工作", .must, "编制保护发展规划，制定保护名录和保护措施，开展文物普查活动，建立文物资源总目录和数据资源库，并将相关文物信息告知同级发展改革、规划、城乡建设、国土资源等部门", "会同规划、国土资源、城乡建设、水务等部门，根据历史资料、考古调查结果，对可能集中埋藏文物的区域，分别划定地下文物丰富区或者水下文物保护区，报同级人民政府批准后向社会公布"⟩
theorem rule_c88ce677dfa7_6 (e : Evidence) (i : Position) :
    review check_c88ce677dfa7_6 e i = .fulfilled ↔
    e.applies check_c88ce677dfa7_6 i (words check_c88ce677dfa7_6 i) = .yes ∧
    e.fact check_c88ce677dfa7_6 i (words check_c88ce677dfa7_6 i) = .yes :=
  positive_iff check_c88ce677dfa7_6 e i
example : tests check_c88ce677dfa7_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十二条（节选）　其主要职责是：（一）巡查河道的保护和管理工作；（二）监督河道治理计划和方案的落实；
列举前两项归类核对
-/
def check_9dc5c5065217_12 : Rule :=
  ⟨"其主要职责是", .member, "巡查河道的保护和管理工作", "监督河道治理计划和方案的落实"⟩
theorem rule_9dc5c5065217_12 (e : Evidence) (i : Position) :
    review check_9dc5c5065217_12 e i = .listed ↔
    e.applies check_9dc5c5065217_12 i (words check_9dc5c5065217_12 i) = .yes ∧
    e.fact check_9dc5c5065217_12 i (words check_9dc5c5065217_12 i) = .yes :=
  positive_iff check_9dc5c5065217_12 e i
example : tests check_9dc5c5065217_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第二十四条（节选）　统计执法检查事项包括：（一）有无侵犯统计机构和统计人员独立行使统计调查、统计报告、统计监督职权的行为；（二）是否存在违反统计制度和法定程序修改统计数据的行为；
列举前两项归类核对
-/
def check_5a98621ecafb_24 : Rule :=
  ⟨"统计执法检查事项包括", .member, "有无侵犯统计机构和统计人员独立行使统计调查、统计报告、统计监督职权的行为", "是否存在违反统计制度和法定程序修改统计数据的行为"⟩
theorem rule_5a98621ecafb_24 (e : Evidence) (i : Position) :
    review check_5a98621ecafb_24 e i = .listed ↔
    e.applies check_5a98621ecafb_24 i (words check_5a98621ecafb_24 i) = .yes ∧
    e.fact check_5a98621ecafb_24 i (words check_5a98621ecafb_24 i) = .yes :=
  positive_iff check_5a98621ecafb_24 e i
example : tests check_5a98621ecafb_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十八条（节选）　市、县（区）人大常委会对本级预算执行进行监督的主要内容：（一）执行人民代表大会决议、决定的情况；（二）预算收支的平衡情况；
列举前两项归类核对
-/
def check_b0a200cd1d0b_18 : Rule :=
  ⟨"市、县（区）人大常委会对本级预算执行进行监督的主要内容", .member, "执行人民代表大会决议、决定的情况", "预算收支的平衡情况"⟩
theorem rule_b0a200cd1d0b_18 (e : Evidence) (i : Position) :
    review check_b0a200cd1d0b_18 e i = .listed ↔
    e.applies check_b0a200cd1d0b_18 i (words check_b0a200cd1d0b_18 i) = .yes ∧
    e.fact check_b0a200cd1d0b_18 i (words check_b0a200cd1d0b_18 i) = .yes :=
  positive_iff check_b0a200cd1d0b_18 e i
example : tests check_b0a200cd1d0b_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十七条（节选）　决算草案审查的主要内容是：（一）遵守预算法和其他有关法律、法规的情况；（二）预算年度内预算收支完成情况；
列举前两项归类核对
-/
def check_b0a200cd1d0b_27 : Rule :=
  ⟨"决算草案审查的主要内容是", .member, "遵守预算法和其他有关法律、法规的情况", "预算年度内预算收支完成情况"⟩
theorem rule_b0a200cd1d0b_27 (e : Evidence) (i : Position) :
    review check_b0a200cd1d0b_27 e i = .listed ↔
    e.applies check_b0a200cd1d0b_27 i (words check_b0a200cd1d0b_27 i) = .yes ∧
    e.fact check_b0a200cd1d0b_27 i (words check_b0a200cd1d0b_27 i) = .yes :=
  positive_iff check_b0a200cd1d0b_27 e i
example : tests check_b0a200cd1d0b_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
