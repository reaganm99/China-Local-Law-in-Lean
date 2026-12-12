import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织有关部门、群团组织、医疗卫生机构、学校、媒体等开展献血公益宣传活动。
组织职责核对
-/
def check_393ad164f86e_10 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门、群团组织、医疗卫生机构、学校、媒体等开展献血公益宣传活动"⟩
theorem rule_393ad164f86e_10 (e : Evidence) :
    review check_393ad164f86e_10 e = .met ↔ fulfilled check_393ad164f86e_10 e :=
  met_iff check_393ad164f86e_10 e
example : tests check_393ad164f86e_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十八条（节选）　交易会、展销会、博览会等大型活动的举办方，以及大型商场、农贸市场、旅游景区等人员密集场所的管理者，应当加强组织管理，
加强工作力度核对
-/
def check_12aaa2da370d_18 : Rule := ⟨"交易会、展销会、博览会等大型活动的举办方，以及大型商场、农贸市场、旅游景区等人员密集场所的管理者，", .strengthen, "加强", "组织管理"⟩
theorem rule_12aaa2da370d_18 (e : Evidence) :
    review check_12aaa2da370d_18 e = .met ↔ fulfilled check_12aaa2da370d_18 e :=
  met_iff check_12aaa2da370d_18 e
example : tests check_12aaa2da370d_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第四十二条（节选）　矛盾纠纷多元化解工作应当加强信息化建设，
加强工作力度核对
-/
def check_12aaa2da370d_42 : Rule := ⟨"矛盾纠纷多元化解工作", .strengthen, "加强", "信息化建设"⟩
theorem rule_12aaa2da370d_42 (e : Evidence) :
    review check_12aaa2da370d_42 e = .met ↔ fulfilled check_12aaa2da370d_42 e :=
  met_iff check_12aaa2da370d_42 e
example : tests check_12aaa2da370d_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第八条（节选）　常务委员会法制工作机构编制立法规划项目库和拟订年度立法计划，应当会同市人民代表大会专门委员会、常务委员会工作机构、市人民政府法制工作机构进行研究论证，
会同职责核对
-/
def check_b2672f70f034_8 : Rule := ⟨"常务委员会法制工作机构编制立法规划项目库和拟订年度立法计划，", .coordination, "会同", "市人民代表大会专门委员会、常务委员会工作机构、市人民政府法制工作机构进行研究论证"⟩
theorem rule_b2672f70f034_8 (e : Evidence) :
    review check_b2672f70f034_8 e = .met ↔ fulfilled check_b2672f70f034_8 e :=
  met_iff check_b2672f70f034_8 e
example : tests check_b2672f70f034_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十七条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b2672f70f034_37 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b2672f70f034_37 (e : Evidence) :
    review check_b2672f70f034_37 e = .met ↔ fulfilled check_b2672f70f034_37 e :=
  met_iff check_b2672f70f034_37 e
example : tests check_b2672f70f034_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十一条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_b2672f70f034_41 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_b2672f70f034_41 (e : Evidence) :
    review check_b2672f70f034_41 e = .met ↔ fulfilled check_b2672f70f034_41 e :=
  met_iff check_b2672f70f034_41 e
example : tests check_b2672f70f034_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
