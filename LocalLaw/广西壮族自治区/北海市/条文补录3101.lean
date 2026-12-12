import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二十六条（节选）　在不破坏合浦汉墓群本体和景观环境的前提下，合浦县人民政府可以通过设立国家考古遗址公园、博物馆等方式对合浦汉墓群及其出土文物进行合理、适度展示。
可选办理方式
-/
def check_8db319d20e08_26 : Rule := ⟨"在不破坏合浦汉墓群本体和景观环境的前提下，合浦县人民政府", none, none, .method, "通过", "设立国家考古遗址公园、博物馆等方式对合浦汉墓群及其出土文物进行合理、适度展示"⟩
theorem rule_8db319d20e08_26 (e : Evidence) (c : Claim) :
    review check_8db319d20e08_26 e c = .supported ↔ supported check_8db319d20e08_26 e c :=
  supported_iff check_8db319d20e08_26 e c
example : tests check_8db319d20e08_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_321b9ca12ad7_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_321b9ca12ad7_28 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_28 e c = .supported ↔ supported check_321b9ca12ad7_28 e c :=
  supported_iff check_321b9ca12ad7_28 e c
example : tests check_321b9ca12ad7_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_321b9ca12ad7_30 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_321b9ca12ad7_30 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_30 e c = .supported ↔ supported check_321b9ca12ad7_30 e c :=
  supported_iff check_321b9ca12ad7_30 e c
example : tests check_321b9ca12ad7_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十六条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_321b9ca12ad7_36 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_321b9ca12ad7_36 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_36 e c = .supported ↔ supported check_321b9ca12ad7_36 e c :=
  supported_iff check_321b9ca12ad7_36 e c
example : tests check_321b9ca12ad7_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十九条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_321b9ca12ad7_39 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_321b9ca12ad7_39 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_39 e c = .supported ↔ supported check_321b9ca12ad7_39 e c :=
  supported_iff check_321b9ca12ad7_39 e c
example : tests check_321b9ca12ad7_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_321b9ca12ad7_40 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_321b9ca12ad7_40 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_40 e c = .supported ↔ supported check_321b9ca12ad7_40 e c :=
  supported_iff check_321b9ca12ad7_40 e c
example : tests check_321b9ca12ad7_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第五十一条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大分歧意见而搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_321b9ca12ad7_51 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大分歧意见而搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_321b9ca12ad7_51 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_51 e c = .supported ↔ supported check_321b9ca12ad7_51 e c :=
  supported_iff check_321b9ca12ad7_51 e c
example : tests check_321b9ca12ad7_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估，
可选组织及规划
-/
def check_321b9ca12ad7_73 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", none, none, .organization, "组织", "对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_321b9ca12ad7_73 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_73 e c = .supported ↔ supported check_321b9ca12ad7_73 e c :=
  supported_iff check_321b9ca12ad7_73 e c
example : tests check_321b9ca12ad7_73 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动可以委托有关专家、教学科研单位、社会组织等第三方进行。
可选委托、授权及邀请
-/
def check_321b9ca12ad7_78 : Rule := ⟨"市人民代表大会及其常务委员会在立法过程中的相关调研、评估等活动", none, none, .entrust, "委托", "有关专家、教学科研单位、社会组织等第三方进行"⟩
theorem rule_321b9ca12ad7_78 (e : Evidence) (c : Claim) :
    review check_321b9ca12ad7_78 e c = .supported ↔ supported check_321b9ca12ad7_78 e c :=
  supported_iff check_321b9ca12ad7_78 e c
example : tests check_321b9ca12ad7_78 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第七条（节选）　根据工作需要，对城乡社区内较大商务楼宇、各类园区、商圈、市场、学校、医院、景区以及有关企事业单位可以设置专属网格；
可选组织及规划
-/
def check_bd1c3c02e585_7 : Rule := ⟨"根据工作需要，对城乡社区内较大商务楼宇、各类园区、商圈、市场、学校、医院、景区以及有关企事业单位", some "根据工作需要", none, .organization, "设置", "专属网格"⟩
theorem rule_bd1c3c02e585_7 (e : Evidence) (c : Claim) :
    review check_bd1c3c02e585_7 e c = .supported ↔ supported check_bd1c3c02e585_7 e c :=
  supported_iff check_bd1c3c02e585_7 e c
example : tests check_bd1c3c02e585_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
