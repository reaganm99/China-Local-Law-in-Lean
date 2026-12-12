import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_1d64eb3027bf_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_1d64eb3027bf_5 (e : Evidence) :
    review check_1d64eb3027bf_5 e = .met ↔ fulfilled check_1d64eb3027bf_5 e :=
  met_iff check_1d64eb3027bf_5 e
example : tests check_1d64eb3027bf_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十六条（节选）　各级人民政府应当逐步改善农业技术推广机构工作条件，
办理程度核对
-/
def check_d819d76c342a_36 : Rule := ⟨"各级人民政府", .quality, "逐步", "改善农业技术推广机构工作条件"⟩
theorem rule_d819d76c342a_36 (e : Evidence) :
    review check_d819d76c342a_36 e = .met ↔ fulfilled check_d819d76c342a_36 e :=
  met_iff check_d819d76c342a_36 e
example : tests check_d819d76c342a_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十九条（节选）　住建、自然资源、发展改革、文广旅游、城市管理等行政主管部门应当严格执行保护规划，
办理程度核对
-/
def check_7677cf8e5ebb_19 : Rule := ⟨"住建、自然资源、发展改革、文广旅游、城市管理等行政主管部门", .quality, "严格", "执行保护规划"⟩
theorem rule_7677cf8e5ebb_19 (e : Evidence) :
    review check_7677cf8e5ebb_19 e = .met ↔ fulfilled check_7677cf8e5ebb_19 e :=
  met_iff check_7677cf8e5ebb_19 e
example : tests check_7677cf8e5ebb_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十五条（节选）　城市的建设和发展，应当合理确定城镇布局、建设规模和时序，
办理程度核对
-/
def check_50564963874a_25 : Rule := ⟨"城市的建设和发展，", .quality, "合理", "确定城镇布局、建设规模和时序"⟩
theorem rule_50564963874a_25 (e : Evidence) :
    review check_50564963874a_25 e = .met ↔ fulfilled check_50564963874a_25 e :=
  met_iff check_50564963874a_25 e
example : tests check_50564963874a_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十七条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_5234542de907_17 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_5234542de907_17 (e : Evidence) :
    review check_5234542de907_17 e = .met ↔ fulfilled check_5234542de907_17 e :=
  met_iff check_5234542de907_17 e
example : tests check_5234542de907_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第二十三条（节选）　破坏旅游资源、生态环境，损坏旅游设施的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_ce9593fa4c29_23 : Rule := ⟨"破坏旅游资源、生态环境，损坏旅游设施的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_ce9593fa4c29_23 (e : Evidence) :
    review check_ce9593fa4c29_23 e = .met ↔ fulfilled check_ce9593fa4c29_23 e :=
  met_iff check_ce9593fa4c29_23 e
example : tests check_ce9593fa4c29_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十三条（节选）　档案馆和其他档案机构提供利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_a537dee8cf8f_13 : Rule := ⟨"档案馆和其他档案机构提供利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_a537dee8cf8f_13 (e : Evidence) :
    review check_a537dee8cf8f_13 e = .met ↔ fulfilled check_a537dee8cf8f_13 e :=
  met_iff check_a537dee8cf8f_13 e
example : tests check_a537dee8cf8f_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
