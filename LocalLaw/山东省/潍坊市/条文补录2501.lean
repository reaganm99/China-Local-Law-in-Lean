import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_644c50a64345_13 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_644c50a64345_13 (e : Evidence) :
    review check_644c50a64345_13 e = .met ↔ fulfilled check_644c50a64345_13 e :=
  met_iff check_644c50a64345_13 e
example : tests check_644c50a64345_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二十条（节选）　新建公园绿地和道路附属绿地应当全面推广海绵城市建设技术应用，
办理程度核对
-/
def check_4dd4e4997210_20 : Rule := ⟨"新建公园绿地和道路附属绿地", .quality, "全面", "推广海绵城市建设技术应用"⟩
theorem rule_4dd4e4997210_20 (e : Evidence) :
    review check_4dd4e4997210_20 e = .met ↔ fulfilled check_4dd4e4997210_20 e :=
  met_iff check_4dd4e4997210_20 e
example : tests check_4dd4e4997210_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十五条（节选）　博物馆、图书馆、纪念馆、档案馆、学校和其他文物收藏单位应当妥善保管收藏的文物，
办理程度核对
-/
def check_5ff8c5397f83_25 : Rule := ⟨"博物馆、图书馆、纪念馆、档案馆、学校和其他文物收藏单位", .quality, "妥善", "保管收藏的文物"⟩
theorem rule_5ff8c5397f83_25 (e : Evidence) :
    review check_5ff8c5397f83_25 e = .met ↔ fulfilled check_5ff8c5397f83_25 e :=
  met_iff check_5ff8c5397f83_25 e
example : tests check_5ff8c5397f83_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十六条（节选）　在海洋牧场海域内从事观光、垂钓、娱乐、科普展示等休闲活动的，应当按照规定配备船舶、船员、码头，
行动与明示依据核对
-/
def check_ffb29b320ede_16 : Rule := ⟨"在海洋牧场海域内从事观光、垂钓、娱乐、科普展示等休闲活动的，", .reference, "按照规定", "配备船舶、船员、码头"⟩
theorem rule_ffb29b320ede_16 (e : Evidence) :
    review check_ffb29b320ede_16 e = .met ↔ fulfilled check_ffb29b320ede_16 e :=
  met_iff check_ffb29b320ede_16 e
example : tests check_ffb29b320ede_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十八条（节选）　海洋牧场平台应当严格执行安全生产、消防安全等管理规定，
办理程度核对
-/
def check_ffb29b320ede_18 : Rule := ⟨"海洋牧场平台", .quality, "严格", "执行安全生产、消防安全等管理规定"⟩
theorem rule_ffb29b320ede_18 (e : Evidence) :
    review check_ffb29b320ede_18 e = .met ↔ fulfilled check_ffb29b320ede_18 e :=
  met_iff check_ffb29b320ede_18 e
example : tests check_ffb29b320ede_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十一条（节选）　建设单位组织建设工程竣工验收时，应当按照规定对建设工程是否符合消防要求进行查验，
行动与明示依据核对
-/
def check_7e65bc0b89c6_31 : Rule := ⟨"建设单位组织建设工程竣工验收时，", .reference, "按照规定", "对建设工程是否符合消防要求进行查验"⟩
theorem rule_7e65bc0b89c6_31 (e : Evidence) :
    review check_7e65bc0b89c6_31 e = .met ↔ fulfilled check_7e65bc0b89c6_31 e :=
  met_iff check_7e65bc0b89c6_31 e
example : tests check_7e65bc0b89c6_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十三条（节选）　不可移动红色文化资源保护范围和建设控制地带内应当严格控制项目建设和工程施工。
办理程度核对
-/
def check_0aed0c475d80_13 : Rule := ⟨"不可移动红色文化资源保护范围和建设控制地带内", .quality, "严格", "控制项目建设和工程施工"⟩
theorem rule_0aed0c475d80_13 (e : Evidence) :
    review check_0aed0c475d80_13 e = .met ↔ fulfilled check_0aed0c475d80_13 e :=
  met_iff check_0aed0c475d80_13 e
example : tests check_0aed0c475d80_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五条（节选）　各级人民政府及其有关部门、车辆所属单位应当依法落实道路交通安全责任制。
行动合法性核对
-/
def check_3b38080ff161_5 : Rule := ⟨"各级人民政府及其有关部门、车辆所属单位", .lawful, "依法", "落实道路交通安全责任制"⟩
theorem rule_3b38080ff161_5 (e : Evidence) :
    review check_3b38080ff161_5 e = .met ↔ fulfilled check_3b38080ff161_5 e :=
  met_iff check_3b38080ff161_5 e
example : tests check_3b38080ff161_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十条（节选）　市、县（市、区）人民政府应当充分利用文化创意产业园区扶持风筝文化产业的发展。
办理程度核对
-/
def check_167b85096c28_10 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "利用文化创意产业园区扶持风筝文化产业的发展"⟩
theorem rule_167b85096c28_10 (e : Evidence) :
    review check_167b85096c28_10 e = .met ↔ fulfilled check_167b85096c28_10 e :=
  met_iff check_167b85096c28_10 e
example : tests check_167b85096c28_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
