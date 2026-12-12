import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第二十条（节选）　依法破产的企业，所欠职工的住房公积金本息，应当优先予以清偿，
行动优先性核对
-/
def check_ed219cc9e0fa_20 : Rule := ⟨"依法破产的企业，所欠职工的住房公积金本息，", .priority, "优先", "予以清偿"⟩
theorem rule_ed219cc9e0fa_20 (e : Evidence) :
    review check_ed219cc9e0fa_20 e = .met ↔ fulfilled check_ed219cc9e0fa_20 e :=
  met_iff check_ed219cc9e0fa_20 e
example : tests check_ed219cc9e0fa_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十五条（节选）　市管理中心应当依法接受审计部门的审计监督。
行动合法性核对
-/
def check_ed219cc9e0fa_35 : Rule := ⟨"市管理中心", .lawful, "依法", "接受审计部门的审计监督"⟩
theorem rule_ed219cc9e0fa_35 (e : Evidence) :
    review check_ed219cc9e0fa_35 e = .met ↔ fulfilled check_ed219cc9e0fa_35 e :=
  met_iff check_ed219cc9e0fa_35 e
example : tests check_ed219cc9e0fa_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第六条（节选）　中小企业应当严格履行法定义务，
办理程度核对
-/
def check_0463d0d9bf6c_6 : Rule := ⟨"中小企业", .quality, "严格", "履行法定义务"⟩
theorem rule_0463d0d9bf6c_6 (e : Evidence) :
    review check_0463d0d9bf6c_6 e = .met ↔ fulfilled check_0463d0d9bf6c_6 e :=
  met_iff check_0463d0d9bf6c_6 e
example : tests check_0463d0d9bf6c_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三十条（节选）　市、县（市）区人民政府应当充分发挥中小企业培训示范机构、基地的示范作用，
办理程度核对
-/
def check_0463d0d9bf6c_30 : Rule := ⟨"市、县（市）区人民政府", .quality, "充分", "发挥中小企业培训示范机构、基地的示范作用"⟩
theorem rule_0463d0d9bf6c_30 (e : Evidence) :
    review check_0463d0d9bf6c_30 e = .met ↔ fulfilled check_0463d0d9bf6c_30 e :=
  met_iff check_0463d0d9bf6c_30 e
example : tests check_0463d0d9bf6c_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十条（节选）　调解员应当充分听取双方当事人对事实和理由的陈述，
办理程度核对
-/
def check_64ea01b7d744_20 : Rule := ⟨"调解员", .quality, "充分", "听取双方当事人对事实和理由的陈述"⟩
theorem rule_64ea01b7d744_20 (e : Evidence) :
    review check_64ea01b7d744_20 e = .met ↔ fulfilled check_64ea01b7d744_20 e :=
  met_iff check_64ea01b7d744_20 e
example : tests check_64ea01b7d744_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十八条（节选）　各级人民政府在购买社会组织服务时，同等条件下，应当优先安排具有资质的志愿服务组织承担相关项目。
行动优先性核对
-/
def check_984b0df7da74_28 : Rule := ⟨"各级人民政府在购买社会组织服务时，同等条件下，", .priority, "优先", "安排具有资质的志愿服务组织承担相关项目"⟩
theorem rule_984b0df7da74_28 (e : Evidence) :
    review check_984b0df7da74_28 e = .met ↔ fulfilled check_984b0df7da74_28 e :=
  met_iff check_984b0df7da74_28 e
example : tests check_984b0df7da74_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第十三条（节选）　开办扰动地表、损坏和影响地貌植被的生产建设项目，生产建设单位应当依法编制水土保持方案，
行动合法性核对
-/
def check_bb56fd22be1f_13 : Rule := ⟨"开办扰动地表、损坏和影响地貌植被的生产建设项目，生产建设单位", .lawful, "依法", "编制水土保持方案"⟩
theorem rule_bb56fd22be1f_13 (e : Evidence) :
    review check_bb56fd22be1f_13 e = .met ↔ fulfilled check_bb56fd22be1f_13 e :=
  met_iff check_bb56fd22be1f_13 e
example : tests check_bb56fd22be1f_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第十七条（节选）　生产建设单位应当按照批准的水土保持方案实施预防和治理措施。
行动与明示依据核对
-/
def check_bb56fd22be1f_17 : Rule := ⟨"生产建设单位", .reference, "按照批准的水土保持方案", "实施预防和治理措施"⟩
theorem rule_bb56fd22be1f_17 (e : Evidence) :
    review check_bb56fd22be1f_17 e = .met ↔ fulfilled check_bb56fd22be1f_17 e :=
  met_iff check_bb56fd22be1f_17 e
example : tests check_bb56fd22be1f_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二十七条（节选）　责任人应当按照规定设置生活垃圾收集容器，
行动与明示依据核对
-/
def check_6b4fdfd03549_27 : Rule := ⟨"责任人", .reference, "按照规定", "设置生活垃圾收集容器"⟩
theorem rule_6b4fdfd03549_27 (e : Evidence) :
    review check_6b4fdfd03549_27 e = .met ↔ fulfilled check_6b4fdfd03549_27 e :=
  met_iff check_6b4fdfd03549_27 e
example : tests check_6b4fdfd03549_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十九条（节选）　城市的绿地、树木、花卉用水应当逐步采取滴灌、喷灌等节水灌溉方式，
办理程度核对
-/
def check_28f13bc2917b_19 : Rule := ⟨"城市的绿地、树木、花卉用水", .quality, "逐步", "采取滴灌、喷灌等节水灌溉方式"⟩
theorem rule_28f13bc2917b_19 (e : Evidence) :
    review check_28f13bc2917b_19 e = .met ↔ fulfilled check_28f13bc2917b_19 e :=
  met_iff check_28f13bc2917b_19 e
example : tests check_28f13bc2917b_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十五条（节选）　在城市污水集中处理设施服务范围内的城市绿化、工业、环境、建筑业和农业灌溉用水，应当优先使用经城市污水集中处理设施处理后产生的再生水。
行动优先性核对
-/
def check_28f13bc2917b_25 : Rule := ⟨"在城市污水集中处理设施服务范围内的城市绿化、工业、环境、建筑业和农业灌溉用水，", .priority, "优先", "使用经城市污水集中处理设施处理后产生的再生水"⟩
theorem rule_28f13bc2917b_25 (e : Evidence) :
    review check_28f13bc2917b_25 e = .met ↔ fulfilled check_28f13bc2917b_25 e :=
  met_iff check_28f13bc2917b_25 e
example : tests check_28f13bc2917b_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十一条（节选）　生产用能较高的产品的单位，应当严格执行国家、省制定的单位产品能耗限额。
办理程度核对
-/
def check_8849bf7d82dd_11 : Rule := ⟨"生产用能较高的产品的单位，", .quality, "严格", "执行国家、省制定的单位产品能耗限额"⟩
theorem rule_8849bf7d82dd_11 (e : Evidence) :
    review check_8849bf7d82dd_11 e = .met ↔ fulfilled check_8849bf7d82dd_11 e :=
  met_iff check_8849bf7d82dd_11 e
example : tests check_8849bf7d82dd_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
