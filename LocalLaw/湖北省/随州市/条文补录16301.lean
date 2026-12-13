import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第九条（节选）　公民应当自觉爱护公共环境卫生，遵守下列行为规范：（一）爱护市容环境，不随地吐痰、便溺，不违规张贴、涂写广告或者随意刻画；（二）按规定分类投放垃圾，不随意弃置、焚烧；
按引导语核对前两项义务
-/
def check_33408a3b4faf_9 : Rule :=
  ⟨"公民应当自觉爱护公共环境卫生，遵守下列行为规范", .must, "爱护市容环境，不随地吐痰、便溺，不违规张贴、涂写广告或者随意刻画", "按规定分类投放垃圾，不随意弃置、焚烧"⟩
theorem rule_33408a3b4faf_9 (e : Evidence) (i : Position) :
    review check_33408a3b4faf_9 e i = .fulfilled ↔
    e.applies check_33408a3b4faf_9 i (words check_33408a3b4faf_9 i) = .yes ∧
    e.fact check_33408a3b4faf_9 i (words check_33408a3b4faf_9 i) = .yes :=
  positive_iff check_33408a3b4faf_9 e i
example : tests check_33408a3b4faf_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十八条（节选）　鼓励公民弘扬社会正气，传承优秀文化，倡导下列行为：（一）参与文化教育、生态环保、赛会服务、社会治理等志愿服务活动；（二）采取合法、适当的方式，在力所能及的范围内，实施见义勇为行为；
按引导语核对前两项的归属
-/
def check_33408a3b4faf_18 : Rule :=
  ⟨"鼓励公民弘扬社会正气，传承优秀文化，倡导下列行为", .member, "参与文化教育、生态环保、赛会服务、社会治理等志愿服务活动", "采取合法、适当的方式，在力所能及的范围内，实施见义勇为行为"⟩
theorem rule_33408a3b4faf_18 (e : Evidence) (i : Position) :
    review check_33408a3b4faf_18 e i = .listed ↔
    e.applies check_33408a3b4faf_18 i (words check_33408a3b4faf_18 i) = .yes ∧
    e.fact check_33408a3b4faf_18 i (words check_33408a3b4faf_18 i) = .yes :=
  positive_iff check_33408a3b4faf_18 e i
example : tests check_33408a3b4faf_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第三十三条（节选）　违反本条例第二十六条规定的，按下列规定处理：（一）不按照规定停放车辆，城市道路范围内由公安机关交通管理部门给予警告、令其立即驶离，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，依法拖移，并处100元的罚款；城市道路沿线区域由城市管理执法部门给予警告、令其立即驶离，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处100元的罚款；（二）不按照规定缴纳道路停车泊位停车费用的，由城市管理执法部门进行催缴;逾期未缴的，责令补缴，并处200元的罚款。
按引导语核对前两项的归属
-/
def check_daadd49ada24_33 : Rule :=
  ⟨"违反本条例第二十六条规定的，按下列规定处理", .member, "不按照规定停放车辆，城市道路范围内由公安机关交通管理部门给予警告、令其立即驶离，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，依法拖移，并处100元的罚款；城市道路沿线区域由城市管理执法部门给予警告、令其立即驶离，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处100元的罚款", "不按照规定缴纳道路停车泊位停车费用的，由城市管理执法部门进行催缴;逾期未缴的，责令补缴，并处200元的罚款"⟩
theorem rule_daadd49ada24_33 (e : Evidence) (i : Position) :
    review check_daadd49ada24_33 e i = .listed ↔
    e.applies check_daadd49ada24_33 i (words check_daadd49ada24_33 i) = .yes ∧
    e.fact check_daadd49ada24_33 i (words check_daadd49ada24_33 i) = .yes :=
  positive_iff check_daadd49ada24_33 e i
example : tests check_daadd49ada24_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十八条（节选）　使用电动自行车从事快递、外卖等网约配送活动的相关企业应当落实安全生产主体责任，遵守下列规定：（一）使用符合强制性国家标准的电动自行车并已依法办理登记；（二）将电动自行车安全管理纳入内部安全生产规章制度，明确安全责任人；
按引导语核对前两项义务
-/
def check_fb02ac69ccf7_28 : Rule :=
  ⟨"使用电动自行车从事快递、外卖等网约配送活动的相关企业应当落实安全生产主体责任，遵守下列规定", .must, "使用符合强制性国家标准的电动自行车并已依法办理登记", "将电动自行车安全管理纳入内部安全生产规章制度，明确安全责任人"⟩
theorem rule_fb02ac69ccf7_28 (e : Evidence) (i : Position) :
    review check_fb02ac69ccf7_28 e i = .fulfilled ↔
    e.applies check_fb02ac69ccf7_28 i (words check_fb02ac69ccf7_28 i) = .yes ∧
    e.fact check_fb02ac69ccf7_28 i (words check_fb02ac69ccf7_28 i) = .yes :=
  positive_iff check_fb02ac69ccf7_28 e i
example : tests check_fb02ac69ccf7_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
