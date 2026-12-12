import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第三十四条（节选）　发现托管学生生病、受伤或者其他紧急情况时应当及时予以救助，
及时办理
-/
def check_3b7ebb80b7b3_34 : Rule := ⟨.time, "发现托管学生生病、受伤或者其他紧急情况时", "及时", "予以救助"⟩
theorem rule_3b7ebb80b7b3_34 (e : Evidence) :
    review check_3b7ebb80b7b3_34 e = .complete ↔ fulfilled check_3b7ebb80b7b3_34 e :=
  complete_iff check_3b7ebb80b7b3_34 e
example : tests check_3b7ebb80b7b3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第七十条（节选）　地方性法规公布后，其文本以及有关草案的说明、审议结果报告等，应当及时在常务委员会公报、《绥化日报》上全文刊载。
及时办理
-/
def check_6afa2c987780_70 : Rule := ⟨.time, "地方性法规公布后，其文本以及有关草案的说明、审议结果报告等，", "及时", "在常务委员会公报、《绥化日报》上全文刊载"⟩
theorem rule_6afa2c987780_70 (e : Evidence) :
    review check_6afa2c987780_70 e = .complete ↔ fulfilled check_6afa2c987780_70 e :=
  complete_iff check_6afa2c987780_70 e
example : tests check_6afa2c987780_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第二十二条（节选）　城市公园应当免费向社会开放。
免费办理
-/
def check_e1337683b5ad_22 : Rule := ⟨.free, "城市公园", "免费", "向社会开放"⟩
theorem rule_e1337683b5ad_22 (e : Evidence) :
    review check_e1337683b5ad_22 e = .complete ↔ fulfilled check_e1337683b5ad_22 e :=
  complete_iff check_e1337683b5ad_22 e
example : tests check_e1337683b5ad_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三十五条（节选）　经营活动结束后，应当及时恢复原貌，
及时办理
-/
def check_210b5451dcb0_35 : Rule := ⟨.time, "经营活动结束后，", "及时", "恢复原貌"⟩
theorem rule_210b5451dcb0_35 (e : Evidence) :
    review check_210b5451dcb0_35 e = .complete ↔ fulfilled check_210b5451dcb0_35 e :=
  complete_iff check_210b5451dcb0_35 e
example : tests check_210b5451dcb0_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第九条（节选）　市人民政府及其有关部门编制涉及安肇新河流域治理与保护等规划、标准，应当书面征求大庆市人民政府及其有关部门的意见。
书面方式
-/
def check_3807ba8aef1f_9 : Rule := ⟨.written, "市人民政府及其有关部门编制涉及安肇新河流域治理与保护等规划、标准，", "书面", "征求大庆市人民政府及其有关部门的意见"⟩
theorem rule_3807ba8aef1f_9 (e : Evidence) :
    review check_3807ba8aef1f_9 e = .complete ↔ fulfilled check_3807ba8aef1f_9 e :=
  complete_iff check_3807ba8aef1f_9 e
example : tests check_3807ba8aef1f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第十三条（节选）　市、流域内的县（市）人民政府及其有关部门对大庆市同级人民政府及其有关部门书面提出的协助执法请求，应当及时办理并书面告知办理结果。
及时办理
-/
def check_3807ba8aef1f_13 : Rule := ⟨.time, "市、流域内的县（市）人民政府及其有关部门对大庆市同级人民政府及其有关部门书面提出的协助执法请求，", "及时", "办理并书面告知办理结果"⟩
theorem rule_3807ba8aef1f_13 (e : Evidence) :
    review check_3807ba8aef1f_13 e = .complete ↔ fulfilled check_3807ba8aef1f_13 e :=
  complete_iff check_3807ba8aef1f_13 e
example : tests check_3807ba8aef1f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第二十三条（节选）　流域内的县（市）城镇排水与污水处理主管部门应当定期组织对雨水管网、污水管网进行排查；
周期办理
-/
def check_3807ba8aef1f_23 : Rule := ⟨.period, "流域内的县（市）城镇排水与污水处理主管部门", "定期", "组织对雨水管网、污水管网进行排查"⟩
theorem rule_3807ba8aef1f_23 (e : Evidence) :
    review check_3807ba8aef1f_23 e = .complete ↔ fulfilled check_3807ba8aef1f_23 e :=
  complete_iff check_3807ba8aef1f_23 e
example : tests check_3807ba8aef1f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
